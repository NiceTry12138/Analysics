# 02. 武器 5 态 FSM、走 A（后摇取消）二进制机理与独立炮塔

> **分析目标**: `Versions/Base96242/SC2_x64.exe`（ImageBase `0x140000000`）  
> **证据来源**: `03_behavior/static_index/weapon_fsm_and_multiweapon.asm`、`weapon_legacy.asm`、`weapon_fire_and_acquire.asm`、`turret_tick2.asm`、`turret_aim.asm`、`evidence/rz-weapon-and-abil-fsm-96242.json`  
> **结论分级**: 全部 FSM 状态值、计时器公式、位标志与炮塔模式均为实证（**Observed**）；手感解读标明推断（**Inferred**）。

---

## 1. `CWeaponLegacy` 精确 5 态状态机 (`FUN_1408f4b10`)

SC2 的武器控制不是简单的“冷却到了就扣血”，而是一套精确到单个 Q20.12 子帧的 **5 态状态机（`byte [weapon + 0x4C]` ∈ `{0, 1, 2, 3, 4}`）**，且支持**单帧内跨状态连续直通（Zero-Tick Tail Jump）**（Observed）：

```mermaid
stateDiagram-v2
    [*] --> S0: Idle / Fire Init (FUN_1408f3820)
    S0 --> S1: 冷却归零 & 朝向/射程/AllowedMovement 通过<br/>计算 Period + RandomDelay + 压缩比 [+0x9C]
    S1 --> S2: Pre-Swing 校验 (0x1408f4c2e -> FUN_1408f49a0)<br/>装入 DamagePoint 计时器 & 不可打断窗 [+0xA4]
    S2 --> S3: DamagePoint 归零 ([+0x98] <= 0)<br/>同帧尾跳 FUN_1408f31a0!
    S3 --> S4: 伤害/弹道/引导完成<br/>装入 Backswing 计时器 ([cat+0x118])<br/>同帧调用 FUN_1408f4820!
    S4 --> S0: Backswing 归零 ([+0x98] <= 0)<br/>同帧尾跳 FUN_1408f3820!
    S4 --> S0: 玩家移动打断 (FUN_1408f3020)<br/>bit 22 == 0 -> 立刻清零 [+0x98]=0, [+0x4C]=0!
```

### 1.1 关键运行时计时器与攻速/随机延迟公式（Observed）

- **时间流逝（`0x1408f4b2e..0x1408f4b95`）**：每帧按单位时间缩放 `[CUnit + 0x208]`（或常量 `0x1000`）同时递减两个 Q12 计时器：
  - `[weapon + 0x98]`：当前阶段倒计时（`DamagePoint` 或 `Backswing`）；
  - `[weapon + 0xA4]`：**不可打断窗口倒计时**。
- **攻速与随机攻击间隔（`FUN_1408f3820` @ `0x1408f4099..0x1408f418f`）**：
  1. 攻速缩放：`speedScale = ([unitMod + 0x80] * max(1, [cat_sub + 0xF0])) >> 12`；`period = (basePeriod << 12) / speedScale`。
  2. **齐射去同步抖动（`RandomDelayMin/Max`）**：从确定性 RNG 流 `0x0E` 抽取 `[cat_base+0x1B0 .. cat_base+0x1B4]` 叠加到 `period`（防止 30 个机枪兵永远在同一帧齐射产生过量溢出伤害！）。
  3. **子帧余数结转（Carryover）**：`period += remainingCooldown`（开火时剩余冷却通常为微小负数，结转到下次冷却，使 16 Hz 离散帧下的长期 DPS **完全精确不掉速**！）。
  4. **单帧下限保护**：`period = max(period, 0x100)`（`0x100 / 4096 = 1/16 s`，即 1 tick 下限）。
  5. **高攻速动画/前后摇自动压缩（`[weapon + 0x9C]`）**：当 `DamagePoint + Backswing > ceil(period)` 时，自动计算压缩比 `((sumDurations << 12) / periodCeil) + 1`，防止兴奋剂等超高攻速下前摇+后摇比冷却还长导致卡攻速。

---

## 2. SC2 招牌微操“走 A（Stutter-Step / Backswing Cancel）”的二进制真相

为什么 SC2 的机枪兵、追猎者甩枪（走 A）手感举世无双？答案就藏在 **3 条汇编指令**与 **bit 22 (`0x00400000`)** 中（Observed，已通过 Rizin 留证 [rz-weapon-and-abil-fsm-96242.json](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/evidence/rz-weapon-and-abil-fsm-96242.json)）：

### 2.1 不可打断窗判定 (`0x1408f4b95..0x1408f4bbf`)

每帧递减计时器后，引擎实时刷新 `[weapon + 0x48]` 的 **bit 22（`Uninterruptible`）**：
```c
bool uninterruptible = (0 < weapon->unintTimer_0xA4) &&
                       (weapon->unintTimer_0xA4 <= weapon->unintUpper_0xA0);
set_bit(weapon->flags_0x48, 22, uninterruptible);
```
并把该位向上镜像到 `COrderAttack` 的 `[order + 0x1D]` bit 1（`0x14074df26`），供指令队列查询 `IsUninterruptible()`。

### 2.2 取消路径 (`FUN_1408f3020` @ `0x1408f304b..0x1408f30be`)

当玩家在攻击过程中按下右键移动（下达取消/替换命令）调用 `FUN_1408f3020` 时：
1. **阶段 A — 处于 `DamagePoint` 前摇期（State 1/2，子弹未出膛）**：
   - 此时 `bit 22 == 1`！
   - `FUN_1408f3020` 仅置位 **bit 23（`0x00800000` 延迟取消标记）** 并直接返回，**绝不重置 `[weapon + 0x4C]` 或 `[weapon + 0x98]`**，保护这发正在抬手的子弹打完（或由移动打断规则按延迟取消生效）。
2. **阶段 B — 子弹刚出膛，进入 `Backswing` 后摇期（State 4）**：
   - 此时 `[weapon + 0xA4]` 已归零，**`bit 22 == 0`**！
   - `FUN_1408f3020` 直接执行：
     ```asm
     mov dword ptr [rbx + 0x98], 0   ; 瞬间清零 Backswing 倒计时!
     mov byte  ptr [rbx + 0x4c], 0   ; 瞬间切回 State 0 (Idle)!
     ```
   - 单位在**同一逻辑帧**立即解禁移动，而武器自身的 **`Period` 冷却计时器完全独立在后台继续走表**！等冷却走完玩家一按 A 键，单位瞬间无缝抬手开下一枪——这就是 SC2 极速甩枪（Stutter-Step）的全部底层数学原理！

---

## 3. 多武器互斥、联动冷却与“移动开火”控制

### 3.1 多武器调度 (`FUN_140749db0`, Observed)

每个单位的 `CAbilAttack` 在 `+0x90` 持有 `CWeaponContainer`（最多 64 把武器，64-bit 活跃位图）：
- **独占开火槽（`[container + 0x0D]`, 哨兵 `0x40`）**：带 `OnlyFireWhileInAttackOrder`（`[weapon+0x48]` bit 7）的武器互斥占用该槽，防止对地/对空双武器同时抬手打架。
- **联动冷却同步（`LinkedCooldown`, `[weapon+0x48]` bit 2）**：两轮扫描——第 1 轮取所有激活联动武器的最大冷却 `maxCooldown`，第 2 轮统一通过 `FUN_1408f0b40` 同步给所有开启的联动武器（如雷神对地炮与对空炮共享冷却）。

### 3.2 `AllowedMovement` 移动开火开关 (`[cat_sub + 0x114]`, Observed @ `0x1408f3b7a..0x1408f3ca1`)

| 枚举值 | 名称（Inferred） | 汇编实证行为（Observed） | 典型兵种 |
|---:|---|---|---|
| **`0`** | `Slowing` | 若 `vx \| vy != 0`，除非状态 ∈ `{5, 6, 10}` 且 `vx² + vy² < decel²`，否则禁止开火 | 机枪兵、坦克、大多数地面单位 |
| **`1`** | `Restricted` | 仅允许在状态 `<= 4` 或 ∈ `{5, 6, 10}` 开火 | 需降速/停稳的重型单位 |
| **`2`** | `Moving` | **完全跳过速度与移动状态拦截**，直接进入朝向/射界检查 `FUN_1408efc00`！ | **凤凰、响尾蛇（移动射击）** |

> **凤凰/响尾蛇移动开火的完整配方（Observed + Inferred）**：`AllowedMovement == 2` + `OnlyFireWhileInAttackOrder == 0`（移动指令期间武器仍独立 Tick）+ 独立 `CTurret` 360° 追踪目标。

---

## 4. 独立炮塔运行时 (`CTurret`, `FUN_140818790` / `FUN_1407493d0`)

### 4.1 炮塔核心数据与世界朝向公式（Observed）

- 目录字段（`FUN_14048c630`）：`Idle`（`+0x8C`）、`YawStart`（`+0x90`）、`YawArc`（`+0x94`）、`YawRate`（`+0x98`）、`YawIdleRate`（`+0x9C`）、`Fidget`（`+0xA0..+0xBB`）。
- 运行时实例：`[turret + 0x38]` 保存相对车体的 15-bit 定点偏航角 `relYaw`；
  **世界炮口朝向** = `wrap15(unit->facing_0x84 + turret->relYaw_0x38)`（实证 @ `0x1408edd6f`）。
- **射界扇区判定公式（Observed @ `0x140819957..0x140819989`）**：
  - `Arc == 0x8000`（360°）直接跳过检查；
  - 否则：`d = wrap15(atan2(dx, -dy) - worldHeading)`，检查 `2 * |d| <= Arc`。

### 4.2 6 种 `ETurretIdle` 归位模式 (`FUN_140818790`, Observed)

| `Idle` 值 | 模式（Inferred） | 实证行为（Observed @ `0x140818811..0x1408189be`） |
|---:|---|---|
| **`0`** | `Reset` | 始终按 `YawIdleRate` 转回 `YawStart` |
| **`1`** | `ResetIfMoving` | 若 `[CUnit + 0x93] >= 8`（移动中）则回正到 `YawStart`；静止时保持并允许 Fidget |
| **`2`** | `Spin` | 每帧持续累加 `YawIdleRate` 旋转（雷达塔/装饰旋转） |
| **`3`** | `Hold` | 停留在最后一次开火的角度（如攻城坦克停火后炮口保持指向敌方） |
| **`4`** | `FollowMovement` | 炮口随速度向量 `(vx, vy)` 朝向行进方向 |
| **`5`** | `FollowMovementReverse` | 炮口指向 `-vel`（车尾方向） |

### 4.3 多武器炮塔 3-Pass 瞄准同步 (`FUN_1407493d0`, Observed)

1. **Pass 1**：快照各炮塔旧目标并清空；
2. **Pass 2**：对所有已锁定目标的激活武器，优先让匹配主攻击指令目标的武器抢占对应 `CTurret` 瞄准通道（`FUN_140818ca0 -> FUN_140818ccd`，通道优先级守卫 `[turret+0x42]`）；
3. **Pass 3**：对比快照，触发炮塔目标丢失/锁定事件回调与视觉演员同步。
