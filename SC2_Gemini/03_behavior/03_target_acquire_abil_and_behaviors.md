# 03. 索敌优先级、6 阶段技能施法、资源扣费与 Behavior 属性修改

> **分析目标**: `Versions/Base96242/SC2_x64.exe`（ImageBase `0x140000000`）  
> **证据来源**: `03_behavior/static_index/weapon_acquire_target.asm`、`acquire_0x1408ecd23.asm`、`acquire_0x1408edc00.asm`、`abil_effect_and_behavior.asm`、`attack_fsm_and_effect_stages.asm`、`effect_execute.asm`、`behavior_modify_stat.asm`  
> **结论分级**: 所有地址、掩码与数据结构均为实证（**Observed**）；未反汇编区段已明确标注缺口（**Gap**）与推断（**Inferred**）。

---

## 1. 自动索敌与多级目标排序 (`FUN_14074b030` → `FUN_1408ec630`)

### 1.1 多武器最优目标仲裁与 128-bit 过滤器（Observed）

1. **多武器竞标（`FUN_14074798f`）**：遍历单位所有启用的武器（`[weapon+0x48]` bit 10 置位），逐把调用 `FUN_1408ec630(weapon, &params, &outScore, &outTier)`，按**无符号最高分 `outScore`** 选出胜出目标。
2. **128-bit 双掩码过滤（`Required` + `Excluded`, `0x1408ec6b6..0x1408ec8b6`）**：
   合并基础过滤、武器目录过滤（`+0xE0/+0xE8`）、`CAbilAttack` 过滤（`+0x198`）及按 `acquireType` 选择的专用过滤，并对联盟互斥位（bits 1–4：Self / Player / Ally / Neutral / Enemy）做自动排他归一化。
3. **有效扫描半径（`0x1408ec8b6..0x1408ec997`）**：
   - 若单位可移动：`scanR = max(weaponRange, weaponScanRange_[cat_sub+0x48]) + extraScanRange`；
   - 若单位被定身 / Hold Position：强制锁死在 `weaponRange` 内（绝不索敌射程外目标！）；
   - 再受 `[CAbilAttack + 0x6C]`（动态防卡死上限）与 Behavior 上限钳位。

### 1.2 4 槽“仇恨/受击攻击者”预置 + 两级排序 + Leash 路径验证（Observed）

1. **高优种子预装（`0x1408ecdb4..0x1408ed0d1`）**：
   在全图四叉树范围扫描（`FUN_140574500`）之外，引擎直接把以下目标作为优先候选预装入候选集：
   - 当前正在攻击的目标；
   - 触发反击的单位；
   - **4 槽近期攻击者缓存 `[weapon + 0x60..0x6F]`**（配对威胁等级字节 `[weapon + 0x74..0x77]`）——保证挨打时能瞬时反击威胁者。
2. **24 字节候选条目与排序度量（`0x1408edc0f..0x1408eddb7`）**：
   每条候选 `{ CUnit* unit, uint32 scoreAndFlags, int32 distOrAngle, int32 tier }`：
   - `scoreAndFlags` 的 **bit 2（`0x04`）** 标记“已在射程内可直接开火”；
   - 度量模式 `[cat_base + 0x140]`：`0`=距自身距离、`1`=距当前**炮口朝向**（`unit.facing + turret.relYaw`）的最小角差、`2`=距当前目标距离。
3. **两级排序（`0x1408ede5b..0x1408edff5`）**：
   - 第 1 级：数据驱动的 **`AcquireTargetSorts`**（`FUN_1408ead10`），按目录配置的排序器链（如 `TSPriority` → `TSDistance` → `TSLife`）筛选最优并列集合；
   - 第 2 级：若有多个并列最优，调用内置回退比较器 `0x1408eef20` 决胜。
4. **排序后寻路可达性过滤（`0x1408ee049..0x1408ee139`）**：
   - **零寻路快路径**：若排第 1 的候选已有 **bit 2（射程内）** 或无 Leash 限制，直接返回！
   - **路径距离校验**：否则按排序名次依次调用 `FUN_140733cf0` 测算实际步行距离，返回**第一个满足 `0 <= pathDist <= leashDist` 的候选**——避免近战单位隔着一堵高墙死盯直线距离近却要绕半张图才能打到的敌人！

> **已知缺口（Gap）**：`FUN_1408ec630` 中段（`0x1408ed11e..0x1408edbff`）与 `0x1408eef20` 未包含在当前分段 dump 中，因此 `AttackTargetPriority`（反射确认于 `0x14049d80e`）与“正在攻击我方 vs 非战斗单位 vs 建筑”的具体位移打包方式尚未直接观察到指令级细节；综合已观测的 `[cand+0x08]` 无符号比较、`tier` 字节（默认 `5`）与 `AcquireTargetSorts`，其在 Demo 中可直接采用标准 SC2 分层分值模型：`攻击型单位(20) > 高优辅助/农民(19~20) > 攻击型建筑(20) > 普通建筑(11)` + 射程内加权 + 距离/转向角决胜。

---

## 2. 数据驱动的 6 阶段 `CAbilEffect` 施法管线 (`0x1407c29a0..0x1407c6600`)

SC2 所有主动技能（兴奋剂、立场、闪电、闪现、大和炮等）共用同一套 **6 阶段状态机**（`int32 [order + 0xBC]` ∈ `{0..5}`，初值 `-1`，Observed）：

| 阶段索引 | 语义映射（Inferred） | 实证特征与目录位表（Observed） |
|---:|---|---|
| **`0`** | `Approach`（走向施法距离） | 唯一允许持续移动的阶段；`stage > 0` 除非置 `[order+0x1D] & 0x80`，否则立刻调用 `0x14073cdf0` 刹停 |
| **`1`** | `Prep`（施法准备） | 检查 `UninterruptibleArray`（`[abil_data + 0x2ED]`）与 `CancelableArray`（`[abil_data + 0x2EC]`） |
| **`2`** | `Cast`（施法前摇 `CastIntroTime`） | 扣除技能消耗；完成时触发核心 `CEffect` |
| **`3`** | `Channel`（持续引导） | `stage > 2` 退出时调用引导终止钩子 `FUN_1407c58e0` |
| **`4`** | `Finish`（收招 `FinishTime`） | `stage >= 4` 取消时检查 `[abil_data + 0x182] & 0x20` |
| **`5`** | `Outro`（后摇 `CastOutroTime`） | 释放目标标记 `[order+0xC8]`，发送按阶段索引的视觉事件 `0x14443aea0 + stage*0x28` |

- **数据驱动的打断/取消/退费控制（Observed）**：
  - `UninterruptibleArray`（`+0x2ED`）：每阶段 1 bit，控制该阶段是否拒绝新命令打断（`FUN_1407c4bf0`）；
  - `CancelableArray`（`+0x2EC`）：每阶段 1 bit，控制玩家能否手动按 ESC 取消（`FUN_1407c4f40`）；
  - Refund 位图（`+0x1B8`）：取消时若对应阶段 bit 置位，自动调用 `FUN_1407c5620 -> FUN_140767bb0` 退还消耗。

---

## 3. 统一消耗执行器 (`CCost::Spend`, `FUN_140767bb0`)

技能、产兵、升级的消耗扣费全部收敛到单一函数 `FUN_140767bb0`，按位掩码 `[ctx + 0x9A]` 依次结算（Observed）：
- **Bit 5 (`0x20`)**：Behavior 级充能（Charge）与冷却（Cooldown）；
- **Bit 4 (`0x10`)**：Ability 级充能与冷却；
- **Bit 3 (`0x08`)**：单位 3 项生命值资源（Life / Shields / Energy，`edi = 0..2`）：`cost = flat + ((maxVital * frac_Q12) >> 12)` + 单位级充能/冷却；
- **Bit 0 (`0x01`)**：4 项玩家资源（晶体矿 / 高能瓦斯 / 自定义资源，`esi = 0..3`），支持盟友资源共享池与异或混淆银行表解密。

---

## 4. 两级位图过滤的 `CBehavior` 属性修改器 (`FUN_14071bb70` + `FUN_140824670`)

单位每帧计算移速（`FUN_1405806f0`）、攻速（`FUN_1408f3820`）、索敌范围（`FUN_14074b030`）时，如何避免遍历所有 Buff 造成 CPU 爆炸？SC2 采用了极其精巧的 **两级订阅位图（Two-Level Subscription Bitmask）**（Observed）：

1. **单位级 O(1) 守卫位图（`[unit + 0x118 + 0x0C .. +0x0F]`）**：
   对于任意属性查询编号 `q`（共 42 种，`0x00..0x29`），调用方先用一条指令测试：
   ```c
   if (unit->behaviorContainer.mask[(q - 9) >> 3] & (1 << ((q - 9) & 7))) { ... }
   ```
   - `q = 0x18`（速度/加速度修改）、`q = 0x1A`（时间缩放）、`q = 0x21`（速度乘数）、`q = 0x26`（索敌范围修改）。
   - 如果单位身上没有任何修改移速的 Buff，**零函数调用、1 个分支直接跳过**！
2. **分块级 8-bit 精确过滤（`FUN_14071bb70`）**：
   每个 Behavior 存储块包含最多 8 个实例，块内为每种 `query_id` 维护一个 8-bit 订阅字节（`[chunk + query_id + 0x62]`），只对真正订阅了该 `query_id` 的 Buff 实例调用 `vtable[0x128]`（`ModifyStat`）。
3. **按施法玩家分槽叠层（`FUN_140824670`）**：
   `CBehaviorBuff::ModifyStat` 遍历 `player = 0..16` 的独立叠层计数 `word [buff + 0xB0 + player*2]`，按对应施法者的科技升级目录查表，再由 `FUN_1405b84a0` 按层数缩放应用——确保两位科技不同的玩家给同一目标叠加同类 Buff 时数值依然精确无误！
