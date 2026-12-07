# 01. 全局 3-Pass 单位 Tick、侵入式指令队列与智能分派

> **分析目标**: `Versions/Base96242/SC2_x64.exe`（ImageBase `0x140000000`）  
> **证据来源**: `03_behavior/static_index/unit_tick_and_orders.asm`、`unit_update_and_order_queue.asm`、`unit_tick_and_issue_order.asm`、`turret_tick_and_smartcmd.asm`、`attack_order_and_queue.asm`  
> **结论分级**: 所有地址、结构体偏移、位掩码与状态转移均为反汇编直接观察（**Observed**）；语义归纳与 Demo 设计映射标明为推断（**Inferred**）。

---

## 1. 全局 3-Pass 确定性单位更新管线 (`FUN_14057e900`, 4,280 B)

SC2 的每帧单位逻辑更新**不是**单次 `for (unit : units) unit.update()`，而是围绕全局移动求解器 `FUN_140739990`（`UnitMoveTick_Top`）建立的 **3-Pass 全局同步屏障**（Observed @ `0x14057e900..0x14057f837`）：

```mermaid
flowchart TD
    P1["PASS 1 (0x14057e986): 全单位行为与逻辑预更新<br/>1) 休眠单位每 16 tick 错峰唤醒探测 (unit_id & 0xF)<br/>2) FUN_14057e190: 计时器缩放 -> Order PreTick (FUN_140741a00)<br/>   -> Abil 容器更新 (FUN_140721640) -> Behavior Tick (FUN_14071ce70)<br/>3) 死亡/尸体衰减与单位池回收 (18-bit 代际递增)"] --> Mid
    Mid["Pass 间全局任务 (0x14057ee3e)<br/>FUN_1405ff7e0 / FUN_1406034a0 / FUN_140640aa0 (16玩家×15槽)"] --> P2
    P2["PASS 2 (0x14057eed0): 移动属性重算与 Mover 准备<br/>1) FUN_1405806f0: 读取最新 Behavior Buff (q=0x18/0x21) + 菌毯加成<br/>   重算 Speed(+0x104, 上限40.0) / Accel(+0x108) / Decel(+0x10C, 上限15.625)<br/>2) FUN_14057be80: 更新自定义 Mover / 演员速度通知"] --> Move
    Move["全局物理移动与碰撞屏障 (0x14057f247)<br/>FUN_140578790() -> FUN_140739990() (UnitMoveTick_Top 6阶段)"] --> P3
    P3["PASS 3 (0x14057f251): 移动后同步与后置子组件<br/>1) 挂载/运输链 [unit+0x18] 跟随宿主坐标同步 (FUN_14057d930)<br/>2) 子组件后置 Tick (0x14071f740 / 0x1407290b0 / 0x1407676a0)<br/>3) FUN_14057f9c0() 收尾"]
```

> **为什么拆成 3-Pass？（Inferred）**
> 1. **Pass 1** 先执行所有 Buff/Behavior 生命周期与技能逻辑，确保“本帧刚挂上的兴奋剂 / 减速 / 定身 Buff”在 **Pass 2** 被 `FUN_1405806f0` 统一折算进所有单位的 `Speed/Accel/Decel`，避免因单位遍历顺序先后导致同帧速度不一致。
> 2. **Global Movement Barrier (`FUN_140739990`)** 在所有单位算完期望速度后再统一做 4-Pass 圆推挤与贴墙，保证碰撞对称与锁步确定性。
> 3. **Pass 3** 在最终坐标落定之后再同步挂载件（如炮塔、运输机内挂件）与视觉组件，杜绝“一帧滞后（1-frame lag）”。

---

## 2. 侵入式循环单链表指令队列与 `COrder` 布局

### 2.1 零分配尾指针循环链表 (`[unit + 0x20]`, Observed)

每个 `CUnit` 在偏移 `+0x20` 仅存一个 8 字节指针——指向队尾指令的侵入式链接字段 `&tail_order->next`（即 `tail_order + 0x08`），并用**指针最低位 bit 0（`0x1`）标记队尾**：

- **表头定位**：`head_node = (*tail_node) & ~1`，`COrder* head = (COrder*)(head_node - 8)`。
- **Shift 队尾追加（`push_back`, `0x14073eae6`）**：`new_node->next = *tail_node; *tail_node = new_node; unit->orderTail = new_node;`
- **抢占插队（`push_front`, `0x140741061`）**：`new_node->next = (*tail_node) & ~1; *tail_node = new_node | 1;`
- **队头弹出（`pop_front`, `0x140740ad0`）**：若 `head_node->next & 1` 则队列置空，否则 `*tail_node = head_node->next | 1`。
- **重入保护与延迟析构（`DAT_14436a5e0` / `DAT_14436a5e8`）**：
  所有队列变更操作递增嵌套深度计数器 `DAT_14436a5e0`；被移除的 `COrder` 不会立刻 `delete`，而是挂到全局延迟回收循环链表 `DAT_14436a5e8` 上，等最外层嵌套计数归 `0` 时统一调用 `order->vtable[0x10](order, 1)` 析构——彻底防止回调期间迭代器悬空崩溃！

### 2.2 `COrder` 核心内存布局（基础大小 `0xA8` B，Observed）

| 偏移 | 大小 | 字段与观测用途（Observed） |
|---|---:|---|
| `+0x00` | 8 B | `vtable*`（关键虚槽：`[+0x00]` OrderTypeId：`1`=Attack, `0x16`=Attack-Move/Acquire-Move, `0x17`=Patrol；`[+0x48]` `GetAcquireLevel`；`[+0x58]` `GetPreemptPriority`；`[+0x60]` `IsUninterruptible`；`[+0x68]` `IsTransientOrPreempt`；`[+0xF8]` `ExecuteTick`） |
| `+0x08` | 8 B | 侵入式链表 `next` 指针（bit 0 = 队尾标记） |
| `+0x10` | 8 B | `CUnit*` 所属单位 |
| `+0x18` | 4 B | 全局单调递增 `orderId`（来源 `DAT_1441d9520`） |
| `+0x1C` | 1 B | 生命周期标志：`0x01` 已初始化、`0x02` 排队挂起中、`0x08` 待取消、`0x10` 延迟抢占、`0x20` 免疫技能禁用清理 |
| `+0x1D` | 1 B | 执行标志：`0x02` 不可打断/扫描模式、`0x10` 激活交战中、`0x20` **已触发牵引绳（Leash Broken）**、`0x40` 目标失效、`0x80` 取消时保持移动 |
| `+0x38` | 8 B | `CAbil*` 源技能实例 |
| `+0x40..+0x87` | `0x48` B | 内嵌 `CCmd`：`+0x40` `abilLink`、`+0x50..+0x77` `CTarget`（单位句柄/XYZ坐标/标志）、`+0x78` `ECmdFlags`（**bit 1 `0x02`=Shift 排队**、bit 8 `0x100`=自动索敌、bit 15 `0x8000`=抢占、**bit 26 `0x4000000`=禁止追击/Hold Position**）、`+0x80` `abilCmdIndex` |

---

## 3. Shift 排队、优先级抢占与移动指令族

### 3.1 入队决策机 (`FUN_14073ea61`, Observed)

1. **Shift 排队（`ECmdFlags & 0x02 != 0 && head != NULL`）**：直接 `push_back`，置 `[order+0x1C] |= 2`（挂起态），不打断当前队头。
2. **瞬发/高优抢占（`order->vtable[0x68]() != 0`）**：
   - 比较 `head->GetPreemptPriority() < order->GetPreemptPriority()`；
   - 若队头可打断（`!head->IsUninterruptible()` 且 `[unit+0x4C]/[unit+0x4D] <= 0`）：立即弹出取消队头（`FUN_140740a90`），将新指令 `push_front`（若允许立刻执行，则内联同步完成 `FUN_140740fe0`）；
   - 若队头当前处于**不可打断窗口**（如武器前摇或技能 `UninterruptibleArray`）：只打延迟标记 `[head+0x1C] |= 0x10`，等不可打断帧一结束立刻无缝切换！

### 3.2 `CAbilMove` 四大移动命令分发 (`FUN_1407628c0` / `FUN_140762ce0`, Observed)

按 `CCmd.abilCmdIndex`（`[cmd + 0x40]`）分发：
- **`0`（Move / Follow）**：若带合法单位目标且通过跟随检查，生成 `0xC8` B Follow 指令（含 `FollowRange` `+0x1F0` 与 `FollowAcquireRange` `+0x1F4`）；否则生成普通 Move 指令。
- **`1`（Patrol, `OrderType = 0x17`）**：若队列中已有 Patrol 指令且按下 **Shift（`ECmdFlags & 2`）**，不新建指令，而是直接把新坐标追加进原 Patrol 指令的巡逻路径点数组（`FUN_14075f080`）！
- **`2`（Hold Position）**：生成 `0xB0` B Hold 指令（`vtable 0x142ad0e10`），并为后续自动索敌生成的子攻击指令附带 **`ECmdFlags` bit 26 (`0x4000000`, 禁止追击)**。

---

## 4. 智能右键 (`SmartPriority`) 与 Attack-Move 牵引绳 (`AcquireLeashRadius`)

### 4.1 Smart Command 优先级仲裁 (`FUN_14074c7f0`, Observed)

右键点击屏幕时，引擎遍历单位所有技能的 Smart 评估接口（如 `CAbilAttack` 的 `FUN_14074c7f0`）：
1. 读取技能目录的 `SmartPriority`（`[abil_data + 0x18]`），为 `0` 则跳过；
2. 若点击目标是单位，用技能的 `SmartFilters`（`[abil_cat + 0x1A8]`）做位掩码校验；
3. 由外层选择通过校验且 `SmartPriority` 最高的技能执行（右键点敌人 → `Attack` 胜出；点地面 → `Move` 胜出；点矿 → `Harvest` 胜出）。

### 4.2 Attack-Move 父子指令栈与 Leash 回拉 (`FUN_140740575` + `FUN_140741576`, Observed)

SC2 的 **A 键攻击移动（Attack-Move）** 并不是把“移动”和“攻击”揉在一个巨大 `if-else` 里，而是利用**队列父子栈**实现的极其优雅的组合模式：

1. **平时行军**：`OrderType 0x16`（Attack-Move/Acquire-Move）在队头，`AcquireLevel > 1`。
2. **遭遇敌人**：每帧 `FUN_140740575` 检测到 `AcquireLevel > 1`，调用自动索敌 `FUN_14073e680 -> FUN_14074b030`；找到目标后创建一个子 **`COrderAttack`（`OrderType 1`）**，将父 `0x16` 指令挂起（`[parent+0x1C] |= 2`），把子 `COrderAttack` **`push_front` 压在队头执行**！
3. **牵引绳防无限追击（`AcquireLeashRadius`, Observed @ `0x140741581..0x1407417ca`）**：
   每帧执行队头子攻击指令前，`FUN_140741576` 检查队列第 2 项是否为激活的父 `0x16` 指令，计算：
   $$R_{\text{leash}} = 2 \cdot \text{unitRadius} + \text{AcquireLeashRadius} \qquad (\texttt{[unitCatData + 0x404]})$$
   一旦 `dist²(unitPos, parentTargetPos) > R_leash²`，立即置位 `[parent+0x1D] |= 0x20`、**取消并弹出子 `COrderAttack`**，自动恢复父指令继续走回岗位！

### 4.3 `COrderAttack` 5 态战斗移动机 (`FUN_14074de50`, Observed)

`COrderAttack` 每帧调用武器集合状态评估 `FUN_140748200`，若 `ECmdFlags` bit 26（Hold Position 禁追击）置位且需要移动则立即终止；否则按返回状态 `1..5` 驱动移动器：

| 状态 | 行为（Observed @ `0x14074df86..0x14074e151`） | 关键细节 |
|---:|---|---|
| **`1` / `5`** | **追击接近（Approach `desired_range`）** | 若移路受阻或卡停，动态收缩 `[abil + 0x6C]` 最大索敌距离为 `max(0, dist - r1 - r2 - 0.125)`，促使单位自动改打近处够得着的敌人！ |
| **`2`** | **保持最小射程外（MinRange 调整）** | 调用 `FUN_140733fa0(..., min_range)` 拉开最小射程（如攻城坦克最小射程） |
| **`3`** | **射程内站定开火（In Range）** | 首次进入时立即调用 `0x14073cdf0(unit)` 刹停移动器，由武器 FSM 接管开火 |
| **`4`** | **重定位/侧移（Reposition / Strafe）** | 接近临时重定位点 `0.25` 格（`0x400`）时通过 `FUN_14074d700` 刷新闪避/盘旋点 |
