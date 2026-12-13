# 03 属性计算方案与 Buff / 伤害 / 移速 / 眩晕 / 盾击实现机制

> [!NOTE]
> **证据透明度声明**：因 `Overwatch.exe` `.text`（熵 `7.9998`）与 `CMF v27`（熵 `7.997`）在磁盘上加密，单个英雄具体的指令级数值公式无法静态反编译；本节严格以 **REA 直接实证出的引擎结构**（`CustomGame.proto` 四级 `varGUID` 变量层级、`STU` `7,444` 类/`45,207` 字段、`2,054` 组位打包同步结构、`Statescript`、`Domino dmSweep/dmContact/dmFilter`、`ecProj`、`Damage Zone`、`talentAndPerkCollections`、`Kill Effect`）为骨架，结合暴雪 GDC 公开的 Tank/Statescript 玩法架构，还原其工程落地方案。

---

## 1. 属性计算的核心方案：四级作用域 + 非侵入式 Modifier Stack 逐帧重算

在支持 **62.5 Hz 客户端预测与随时回滚（Rollback & Re-simulation）** 的竞技 FPS 中，绝对不能采用“Buff 开始时直接 `moveSpeed *= 1.3`、结束时再 `moveSpeed /= 1.3`”的就地修改方案——一旦发生网络回滚、Buff 提前驱散或多重叠层，必然产生浮点漂移与永久属性残留。

Overwatch 的工程方案是 **「静态基值 + 多级 `varGUID` 规则覆写 + Statescript 生命周期绑定的 Modifier Stack 逐帧重算」**：

### 1.1 四级参数与变量作用域（实证源自 `CustomGame.proto` `0x1434f9943..0x1434fa22f`）

在 `Overwatch.exe` `.rdata` 的 `CustomGame.proto` 反射描述中，可直接看到每个属性/规则参数均由 64-bit **`varGUID`** 索引，支持 `intValue / floatValue / boolValue / enumGUIDValue / arrayValue` 联合类型，并严格划分为四级作用域：

1. **Layer 0 — 资产基值（STU Static Base）**：来自 `STUHero` / `STUEntityDefinition` 的英雄基础属性（如常规英雄移速 `5.5 m/s`、猎空/源氏 `6.0 m/s`、各层基础生命值/护甲/护盾上限）。
2. **Layer 1 — 模式与全局单例层（`masterVars` & `globalAdminVars`）**：挂载于 `EntityAdmin` 上的对局级规则缩放（如全局移速倍率、全局伤害/治疗倍率、冷却倍率）。
3. **Layer 2 — 玩家控制器与天赋层（`controllerVars` & `talentAndPerkCollections`）**：跨英雄存活的玩家级变量，以及 OW2 的威能/天赋（Perks）静态与动态增益。
4. **Layer 3 — 英雄躯体与实时修饰器层（`bodyVars` & Runtime Modifier List）**：绑定在当前 Hero Body Entity 上的活跃 Buff / Debuff / 技能状态修饰条目。

### 1.2 逐帧无副作用属性聚合管线

```mermaid
flowchart LR
    L0["Layer 0: STU 资产基值 (Base Value)"] --> Eval["每 CommandFrame 对应 System 重算器"]
    L1["Layer 1: masterVars / globalAdminVars"] --> Eval
    L2["Layer 2: controllerVars + talentAndPerkCollections"] --> Eval
    SS["活跃 Statescript State 节点 (Buff/Debuff 生命周期)"] -->|"OnEnter 注册 / OnExit 自动撤销"| Stack["Component Modifier List (带 InstanceID / Source / Priority / Policy)"]
    Stack -->|"按通道聚合 (平加 / 增益池 / 减益池 / 覆盖)"| Eval
    Eval --> Final["Effective Stat (当前帧最终有效属性值)"]
```

每帧聚合公式抽象如下：
$$\text{FinalStat} = \text{Clamp}\Big( \big(\text{Base} + \sum \text{FlatAdd}\big) \times \text{Aggregate}(\text{BoostChannel}, \text{SlowChannel}) \times \text{RulesetScalar},\; \text{Min},\; \text{Max} \Big)$$

- **天然适配回滚**：由于网络同步只需位打包传输“哪些 Statescript State 处于激活态”，客户端在回滚重演时只需恢复 State 的启停状态，活跃 Modifier 列表即自动恢复，下一帧重算出的 `FinalStat` 与服务端逐位一致，彻底消除累积误差。

---

## 2. 五大典型战斗效果的底层实现机制

### 2.1 通用 Buff / Debuff 实现（Statescript State + 声明式 Modifier 挂载）

Overwatch 中不存在把所有技能效果写死的巨型 `switch(buffId)`，而是将 Buff/Debuff 统一抽象为 **挂载在目标实体上的 Statescript 子图 / State 节点**：

- **施加流程**：技能命中的 `Action` 节点向目标 `teEntityID` 派发 **Statescript Event** 或动态 **Attach 子图**（附带 `InstigatorEntity`、`Duration` 与 `Category Tags`）。
- **生效方式**：该 State 节点在 `Active` 期间，向目标实体的专职组件注册一条或多条 Modifier：
  - 例：**安娜纳米激素（Nano Boost）** 的单个 State 同时做四件事：① 瞬间派发 250 点 `HealEvent`；② 向 `CombatModifierComponent` 注册 `DamageDealt +50%`；③ 注册 `DamageTaken -50%`；④ 通知表现层激活蓝电 VFX/音效标签。
- **驱散与免疫（Cleanse / Invulnerable）**：雾子“铃”或查莉娅“粒子屏障”触发净化时，直接按 `Tag/Category`（如 `Debuff`、`CC`、`AntiHeal`）批量终止目标实体上所有匹配的活跃 Statescript State；State 退出时其注册的所有 Modifier 自动销毁，不会遗漏任何残留数值。

---

### 2.2 移动速度（Movement Speed）实现

- **核心组件与系统**：`MovementComponent` + `StatusComponent` + `MovementSystem` + **Domino (`dmWorld / dmSweep`)**。
- **三通道聚合与硬上限设计**：
  1. **加速通道（Boost Channel）**：如卢西奥强音加速、渣客女王号令、雾子狐狸大招。同源或跨源增益按规则聚合后，受全局加速硬上限钳制（通常为 `+75%`），防止极高速导致物理穿墙、动画失真与命中判定异常。
  2. **减速通道（Slow Channel）**：如秩序之光哨戒炮、小美冰霜、拉玛刹贪婪漩涡。多个减速通常采用 **取最强减速（Max Slow）或带下限的乘算**，避免多减速叠加成 0% 锁死（完全不可移动属于独立的 `Rooted` 状态）。
  3. **覆盖/强制位移通道（Override / Impulse Channel）**：如死神幽灵形态、莱因哈特冲锋、布丽吉塔盾击、击退（Knockback）。由高优先级 Statescript Movement State 直接接管运动求解器，将常规地面 WASD 速度切换为 `VelocityOverride` / `Impulse` / `Spline` 轨迹。
- **确定性物理落位**：`MovementSystem` 将本帧期望位移向量提交给 **Domino (`dmSweep`)** 进行胶囊体扫掠，处理贴墙滑动（Wall Slide）、斜坡投影与台阶攀爬，保证预测与权威位置一致。

---

### 2.3 伤害计算管线（Damage Pipeline）

- **核心组件与系统**：`CombatSystem` + `HealthComponent`（分层血池）+ `CombatModifierComponent` + `ecProj`（投射物实体）+ `Damage Zone`（实证字符串 `0x143123718`）。
- **严格有序的 5 阶段结算管线**：

```mermaid
flowchart LR
    S1["1. 命中判定: Hitscan(延迟补偿回溯) / ecProj(dmSweep) / Damage Zone"] --> S2["2. 生成结构化 DamageEvent (Base, Type, HitZone, Flags)"]
    S2 --> S3["3. 距离衰减 + 暴击倍率 (CanCrit & 坦克被动减爆头)"]
    S3 --> S4["4. 攻防倍率聚合 (DamageDealt * DamageTaken, 受减伤硬上限钳制)"]
    S4 --> S5["5. 分层血池扣减 + 护甲减伤 + 广播 OnDamage/OnElimination"]
```

1. **命中与延迟补偿**：服务端执行 Hitscan 判定时，根据射击者 RTT 将目标实体的 `HitboxComponent` 回滚至射击时刻的 `CommandFrame`（Favor the Shooter）；投射物则由 `ecProj` 逐帧在 `dmWorld` 中扫掠。
2. **结构化事件**：所有伤害来源统一归口为 `DamageEvent`（含 `SourceEntity`、`InstigatorEntity`、`TargetEntity`、`BaseDamage`、`DamageType`、`HitZone`、`Flags: CanCrit / IgnoreBarrier / IgnoreArmor`），避免各技能各自改写血量。
3. **衰减与暴击**：按距离曲线计算衰减；命中头部且允许暴击时应用暴击倍率（基础 `2.0x`，特殊技能由 STU `ConfigVar` 配置，并受坦克职责被动减伤修正）。
4. **攻防倍率聚合**：攻击方的增伤池（天使蓝线、纳米、增伤矩阵）与受击方的减伤/易伤池（纳米减伤、铁壁、禅雅塔乱）各自按上限/下限聚合后相乘（防止减伤叠至 100%）。
5. **多血池分层扣减（`HealthComponent`）**：
   $$\text{Overhealth（临时绿甲）} \;\longrightarrow\; \text{Shields（自动回复蓝盾）} \;\longrightarrow\; \text{Armor（黄甲减伤）} \;\longrightarrow\; \text{Health（基础白血）}$$
   - 当伤害落入 **Armor（护甲）** 层时，按 OW2 护甲规则对单发弹丸扣减固定值或百分比减伤（上限不超过单次伤害的 50%；光束/持续伤害按专用系数处理）；
   - 结算完毕后广播 `OnDamageDealt` / `OnDamageTaken` / `OnElimination`，统一驱动大招充能、吸血、助攻统计（`Stat Type` / `Stat Name`）与 `Kill Effect`（`0x1431a3dc8`）。

---

### 2.4 眩晕（Stun）与硬控打断机制

- **状态存储**：`StatusComponent` 维护一组 **引用计数 / 实例化的控制状态标签（Ref-Counted Status Flags）**，如 `Stunned`、`KnockedDown`、`Rooted`、`Hacked`、`Asleep`、`Frozen`、`Unstoppable`。采用实例化计时而非单一布尔值，可防止“后施加的短眩晕覆盖先施加的长眩晕”。
- **免疫拦截**：当目标处于 `Unstoppable / CCImmune`（如奥丽莎强固防御、查莉娅护盾）时，`StatusComponent` 的写入过滤器在入口直接拒绝 `Stunned` 写入。
- **输入封锁与物理接管**：`InputSystem` 与 `MovementSystem` 每帧检测 `Stunned` 标志，屏蔽移动、转向与技能触发输入，保留受重力与残留速度驱动的惯性滑行。
- **Statescript 分级打断策略（Interrupt Policy）**：`StatescriptSystem` 收到 `OnStunned` 事件后，按节点声明的打断属性分类处理：
  - **引导型 / 前摇型技能（`InterruptibleByStun`）**：如死神大招、西格玛大招、莫伊拉大招，立即中止并跳转 `OnInterrupted` 清理分支、进入冷却；
  - **变身型技能（`Transformation`）**：如源氏拔刀、士兵76目镜，状态保持存活但输入被抑制，眩晕结束后可继续操作。

---

### 2.5 盾击（Shield Bash，以布丽吉塔为例）端到端协同链路

盾击完整串联了 **屏障实体状态检查 + Statescript 状态迁移 + 位移覆盖 + Domino 前向扫掠 + 碰撞过滤仲裁 + 伤害/击退/条件眩晕/对撞倒地** 全部子系统：

```mermaid
flowchart TD
    A["1. 输入触发: 持盾状态 (BarrierActive) + 主攻击键"] --> B["2. Statescript 前置守卫: BarrierHP > 0 且 冷却就绪 且 非 Stunned/Hacked"]
    B --> C["3. 激活 ShieldBash Active State (固定持续时间 ~0.3s)"]
    C --> D["4. MovementComponent: 注入前冲速度覆盖 (VelocityOverride) + 锁定常规转向"]
    C --> E["5. Domino (dmSweep): 每 CommandFrame 沿朝向执行盾牌前向碰撞盒扫掠"]
    E --> F{"6. 碰撞目标分类仲裁 (dmFilter)"}
    F -->|"命中敌方 Body Entity"| G["7a. Flags 标记 IgnoreBarrier (穿透常规护盾) -> 派发近战 DamageEvent + Knockback 冲量"]
    G --> H{"8. 查询自身 Statescript: 集结号令 (Rally) Buff 是否激活?"}
    H -->|"是"| I["9a. 向目标 StatusComponent 注入 Stunned (0.5s) -> 触发目标可打断技能 Abort"]
    H -->|"否"| J["9b. 仅结算伤害 + 击退 (不施加 Stunned)"]
    F -->|"命中对等冲撞状态 (莱因哈特冲锋 / 末日铁拳重拳 / 敌方盾击)"| K["7b. 双方同时触发 KnockedDown (倒地硬控 2s) State + 立即中止双方冲锋位移"]
    C --> L["10. 命中或超时退出 State: 撤销 VelocityOverride, 写入 Cooldown, 恢复常规移动与护盾控制"]
```
