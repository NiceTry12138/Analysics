# 04. 单位每帧移动 Tick、转向、NavMesh 贴墙与到达收敛

> **分析目标**: `Versions/Base96242/SC2_x64.exe`（ImageBase `0x140000000`，`.text` 明文）  
> **证据来源**: `01_pathfinding/static_index/move_tick_and_avoidance.asm`、`ground_move_and_pathfollow.asm`、`helpers_slide_turn_flock.asm`、`evidence/rz-push-and-spiral-96242.json`  
> **结论分级**: 文中所有地址、结构体偏移、常量与公式均为反汇编直接观察（**Observed**）；架构动机与 Demo 复刻映射标明为推断/设计建议（**Inferred**）。

---

## 1. 宏观每帧移动总控管道 (`FUN_140739990`, `UnitMoveTick_Top`)

### 1.1 全局 6 阶段执行顺序（Observed）

每个逻辑帧（16 Hz，1 tick = 1/16 s），引擎在各单位执行完自身 Order/Ability 决策（含 `FUN_140735840` 算出期望速度 `unit->velocity`）之后，统一调用 `FUN_140739990`（5,504 B）完成全地图的物理碰撞投影、地形贴墙约束与最终位置提交：

```mermaid
flowchart TD
    P0["Phase 0: NavMesh 延迟修改提交<br/>FUN_1407a1410(DAT_1441d9538)"] --> P1
    P1["Phase 1: 遍历全局单位链表 DAT_143b9dc40<br/>1) 外部推力限速 / CMover & 投射物更新<br/>2) 朝向旋转更新 FUN_14073d770<br/>3) 收集可碰撞移动单位 -> activeUnits[0..N-1] (上限16384)"] --> P2
    P2["Phase 2: 4-Pass 迭代圆推挤求解<br/>Pass 1: 活跃/移动单位 (flag & 0x10)<br/>Pass 2: Pass 1 中被推挤单位 (flag & 0x0C)<br/>Pass 3: 静止/待机单位 (state < 5 && vel == 0)<br/>Pass 4: 静止/待机单位二次收敛"] --> P3
    P3["Phase 3: 归位守卫 + 最终限速 + NavMesh 贴墙<br/>1) 被挤偏的 Idle 单位延迟归位 (0x140739fc9)<br/>2) 强制 |vel| <= maxSpeed<br/>3) FUN_14073c070 地形墙面投影 + X/Y 分轴滑动"] --> P4
    P4["Phase 4: 静态圆形障碍推离<br/>FUN_14073ce20 -> FUN_14073ce47 (力场/圆形阻挡切向滑行)"] --> P5
    P5["Phase 5: 位置提交 & 地图边界 Clamp & 空间索引更新<br/>pos = clamp(pos + vel, playableBounds)<br/>写回实际 vel、更新地形高度 FUN_1405814b0 与四叉树"]
```

### 1.2 关键数据结构偏移总表（Observed）

从反射函数 `0x140495700` 与移动模块反汇编交叉验证得到：

| 结构体 | 偏移 | 类型 | 含义（Observed） |
|---|---:|---|---|
| `CUnitType` | `+0x48` | `uint32` | `Collide` 碰撞层掩码（低 16 位地面，高 16 位空中） |
| `CUnitType` | `+0x10C` | `int32` | 硬推挤优先级（大体型/高优先级无反作用力碾压小体型） |
| `CUnitType` | `+0x19C` | `uint32` | 空中分离/高度层组 ID（`0x1407315e0`） |
| `CUnitType` | `+0x1C0` | `CFixed` | `Speed` 基础移速（Q20.12，每 tick 或每秒换算后写入 `unit+0x104`） |
| `CUnitType` | `+0x1D4` | `CFixed` | `Acceleration` 加速度 |
| `CUnitType` | `+0x1DC` | `CFixed` | `LateralAcceleration` 侧向加速度上限 |
| `CUnitType` | `+0x1E0` | `CFangle` | `StationaryTurningRate` 静止转身速率 |
| `CUnitType` | `+0x1E4` | `CFangle` | `TurningRate` 移动转身速率 |
| `CUnitType` | `+0x250` | `CFixed` | `Radius` 动态单位碰撞半径 |
| `CUnitType` | `+0x258` | `CFixed` | `InnerRadius` 静态地形/建筑 NavMesh 贴墙半径 |
| `CUnitType` | `+0x25C` | `CFixed` | 特殊状态（`unit+0x31 & 0x30`）替代地形半径 |
| `CUnitType` | `+0x528` | `CFixed` | `SeparationRadius` 空中单位软分离半径（`0x140731623`） |
| `CUnitType` | `+0x7CD` | `int8` | `AlliedPushPriority` 友军软推挤优先级（`FUN_14073cd80`） |
| `CUnit` | `+0x31` | `uint8` | bit 1 (`0x02`): 拥有激活的 Footprint（建筑态） |
| `CUnit` | `+0x33` | `uint8` | bit 2 (`0x04`): 本帧受圆推挤；bit 3 (`0x08`): 本帧撞墙；bit 4 (`0x10`): 参与活跃碰撞求解 |
| `CUnit` | `+0x38` | `uint8` | bit 0 (`0x01`): 禁止到达半径扩张（如低地向高地寻路）；bit 1 (`0x02`): Hold Position 锁定 |
| `CUnit` | `+0x44` | `uint8` | 所属玩家 ID |
| `CUnit` | `+0x7C, +0x80` | `CFixed2D` | 当前逻辑帧位移速度向量 `vel = (vx, vy)`（Q20.12） |
| `CUnit` | `+0x84` | `CFangle` | 当前朝向角（15-bit 有符号定点数，`0x8000 = 360°`） |
| `CUnit` | `+0x93` | `uint8` | 移动状态枚举：`<=1` Idle，`3..5` 停止/转向，`6` 站定攻击，`8..9` 巡航移动，`0x0A(10)` 到达减速，`0x0B(11)` 阻塞推进 |
| `CUnit` | `+0xC0` | `CFixed2D` | 最终目的地（经 16-way 坐标变换存储，读接口 `FUN_140734730`） |
| `CUnit` | `+0xC8, +0xCC` | `CFixed2D` | 当前 Funnel 路点 `W0`（XOR + 位交错 `0x55555555` + `0x143eab1f0` 查表混淆） |
| `CUnit` | `+0xD0, +0xD4` | `CFixed2D` | 前瞻 Funnel 路点 `W1`（同上混淆） |
| `CUnit` | `+0xF0` | `uint32` | 停滞/未位移计数（位置不变时 `+7`，超阈值 `0x20`/`0x40`/`0x80` 触发重寻路或扩张到达圈） |
| `CUnit` | `+0xF4` | `CFixed` | 订单基础到达半径 / Idle 被挤偏计时器（每帧 `+0x1000`） |
| `CUnit` | `+0xF8` | `CFixed` | **动态到达半径累加器** `arrivalRadiusBonus`（防聚团抖动的核心状态） |
| `CUnit` | `+0x104` | `CFixed` | 当前有效 `maxSpeed`（每 tick 最大步长） |
| `CUnit` | `+0x108` | `CFixed` | 当前有效 `acceleration` |
| `CUnit` | `+0x10C` | `CFixed` | 当前有效 `deceleration` |
| `CUnit` | `+0x110` | `CFixed2D` | 当前世界坐标 `pos`（16-way 变换保护） |

> **说明（Observed）**: 全局单位池 `DAT_143f92e40` 按每块 16 个单位分块，单个 `CUnit` 步长 `0x268` 字节（`imul ebx, ebx, 0x268` @ `0x140739e98`），通过 `word ptr [unit+0x04]` 构成侵入式活跃链表（头节点 `DAT_143b9dc40`）。

---

## 2. 单单位地面移动控制 (`FUN_140735840`) 与双路点快路径 (`FUN_140737b10`)

### 2.1 双路点前瞻跟随与 O(1) 跳过 A* (`FUN_140737b10`, 4,708 B)

SC2 并不会在每一帧都跑 CDT A*，而是把 Funnel 拉直后的最近两个路点缓存为 `W0`（`+0xC8`）与 `W1`（`+0xD0`），每帧按以下优先级快速短路（Observed @ `0x140737fde..0x1407386ad`）：

1. **前瞻跳过（Corner Cutting）**:
   - 用宽射线 `FUN_14079cca0(nav, pos, W1, max(innerRadius, 0x200))`（最小检测半宽 `0.125` 格）检查当前位置能否直接看见下一拐点 `W1`。
   - 若可见，直接推进 `W0 = W1; W1 = dest`，保持移动状态 `9`，**零寻路开销返回**。
2. **当前路点直线快路径**:
   - 若仍朝 `W0` 推进：`dot(W0 - pos, vel) > 0` 且 `|W0 - pos|² > |vel|²`，再做一次点 LOS `FUN_14078ece0(nav, pos, W0)`。
   - 若畅通，直接继续沿 `W0` 走，**零寻路开销返回**。
3. **目的地直连检测**:
   - 检查能否直接看到终点 `dest`（普通地面用 `FUN_14079cca0`，翻崖/特殊移动用 `FUN_140799420`）。畅通则直接设 `W0 = W1 = dest`。
4. **完整 CDT A* + Funnel 重寻路**:
   - 仅当上述全不满足（撞墙、动态建筑阻断、拐过障碍）时，才调用 `FUN_14078d1a0` 构造寻路请求并运行完整的 CDT A* + Funnel 求解器，刷新 `(W0, W1)`。

> **高地防早停守卫（Observed @ `0x1407382c4..0x140738392`）**: 在触发寻路前，代码查 `256×256` 悬崖层表 `DAT_1441a7490 + 0x20030`，比较单位所在格悬崖等级 `cliffPos` 与目标格 `cliffDest`：若 `(cliffPos + 3) << 10 < cliffDest << 10`（目标位于高台之上），置位 `[unit+0x38] |= 1` 并清零 `arrivalRadiusBonus`，防止单位在悬崖底部因为平面欧氏距离近而误判"已到达"。

### 2.2 精确离散刹车距离与移动目标提前量 (`FUN_140735840`, `0x140735bca..0x14073602f`)

SC2 使用**离散定点数运动学刹车模型**（Observed）：
1. 读取当前速率 `v = min(|vel|, maxSpeed)`（低于 `0x40` ≈ `0.0156` 格/帧时归零方向）与减速度 `d = [unit + 0x10C]`。
2. 计算刹停所需帧数：
   $$t_{\text{brake}} = \begin{cases} \lfloor v / d \rfloor, & d > 0 \text{ 且允许减速} \\ 1, & \text{否则} \end{cases}$$
   （若上一帧已处于减速状态 `0x0A`，则 `t_brake += 1` 防止临界震荡。）
3. 计算离散刹停位移向量（等效连续公式 $v^2 / (2d)$ 的定点数免除法形式）：
   $$\vec{S}_{\text{stop}} = \frac{t_{\text{brake}} \cdot \vec{v}}{2}$$
4. **追击移动目标提前量**：若目标是移动单位，叠加提前量 $\vec{L} = (t_{\text{brake}} + 1) \cdot \vec{v}_{\text{target}}$（`0x140735c3d..0x140735c70`）。
5. 当 `pos` 已落入 `arrivalRadius` 内，或预测刹停点 `pos + S_stop` 已越过目标/进入目标 Footprint（`FUN_14056abf0`）时，状态切入 `0x0A`（Braking），每帧速率减去 `decel`（`sub ebx, esi`）。

### 2.3 方向平滑、局部避让 `5:1:4` 混合与侧向加速度限制 (`0x140736333..0x1407365af`)

这是 SC2 单位拐弯丝滑、既不瞬移变向也不打滑甩尾的**核心公式（Observed）**：

1. **航向平滑（`0x140736333..0x140736362`）**:
   $$\vec{d}_{\text{smooth}} = \text{normalize}\!\big(15 \cdot \vec{d}_{\text{cur}} + 16 \cdot \vec{d}_{\text{desired}}\big)$$
2. **叠加局部避让向量（`0x1407363ca..0x140736464`）**:
   调用 `FUN_14072fb20 -> FUN_14072fbc0` 获取避让向量 $\vec{v}_{\text{avoid}}$（详见 [05_local_avoidance_and_push_separation.md](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/01_pathfinding/05_local_avoidance_and_push_separation.md)）。若避让生效，用整数权重 **`5 : 1 : 4`** 混合：
   $$\vec{d}_{\text{final}} = \text{normalize}\!\big(5 \cdot \vec{d}_{\text{cur}} + 1 \cdot \vec{d}_{\text{smooth}} + 4 \cdot \vec{v}_{\text{avoid}}\big)$$
   $$\vec{v}_{\text{target}} = v_{\text{speed}} \cdot \vec{d}_{\text{final}}$$
3. **独立侧向加速度钳位（`0x140736482..0x1407365af` & `FUN_140731a8c`）**:
   将速度增量 $\Delta \vec{v} = \vec{v}_{\text{target}} - \vec{v}_{\text{old}}$ 投影到当前速度的法向量 $\vec{n}_\perp = (-d_y, d_x)$ 上得到侧向分量 $\Delta v_\perp = \Delta \vec{v} \cdot \vec{n}_\perp$：
   - 地面移动（`0x1407364f5`）：钳位在 $\pm 4 \cdot \text{LateralAcceleration}$（`[unitType + 0x1DC] << 2`）；
   - 空中分离（`FUN_140731a8c`）：前向增量钳位在 $\text{accel}/2$，侧向增量严格钳位在 $\pm \text{LateralAcceleration}/2$。
   超出部分沿 $\vec{n}_\perp$ 减去，保证单位在急转弯或规避时不会出现不自然的瞬移横移。

---

## 3. 定点朝向角转向控制器 (`FUN_14073d770` / `0x14073d7a8`)

SC2 的单位朝向 `unit->facing`（`+0x84`）采用 **15-bit 有符号定点角 `CFangle`**（Observed）：
- 整圆 $360^\circ = \texttt{0x8000}$ (32,768)；半圆 $180^\circ = \texttt{0x4000}$。
- 最小角差归一化通过纯位运算完成：`shl edx, 17; sar edx, 17`（映射到 $[-16384, +16383]$）。
- 目标角由确定性 `FixedAtan2(vel.x, -vel.y)`（`0x1401d6cd0`）算出。
- **防抖死区与微调阻尼（Observed @ `0x14073daec..0x14073db5b`）**:
  - 角差绝对值 `< 0x100`（约 $2.8125^\circ$）：直接跳过转向（死区）。
  - 角差在 `[0x100, 0x200)`（$2.8125^\circ \sim 5.625^\circ$）：将有效 `TurningRate`（`[type+0x1E4]` 乘时间缩放）**右移 2 位取 1/4**（最小为 `1`），消除直线行走时的朝向抖动。
  - 纯空中单位（`Collide & 0xFFFF0000 != 0 && Collide & 0xFFFF == 0`，`0x14073d9bc`）：在 `0x16C` ($4^\circ$) 与 `0x2D8` ($8^\circ$) 之间启用半步平滑阻尼（`sar edx, 1`），呈现飞行器的平滑偏航手感。

---

## 4. NavMesh 贴墙投影与 X/Y 分轴滑动回退 (`FUN_14073c070` + `FUN_140733180`)

在 4-Pass 圆推挤之后，单位可能被人群挤向悬崖或建筑墙角。`FUN_14073c070`（1,704 B）保证**任何圆推挤都绝对不会把单位推入不可通行区**（Observed @ `0x14073c38a..0x14073c65e`）：

1. 计算期望落点 `nextPos = pos + vel`。
2. 读取地形半径 `r_inner = [type + 0x258]`（特殊状态取 `+0x25C`）。
3. 若 `r_inner == 0`：只测 NavMesh LOS `FUN_1407909b0(nav, pos, nextPos)`，受阻则速度清零并置撞墙位 `[unit+0x33] |= 0x08`。
4. 若 `r_inner > 0`：
   - **主投影**：调用 `FUN_140733180(navStatic, navDyn, pos, &nextPos, r_inner)`：
     - 用宽射线 `FUN_14079cca0(..., r_inner - 0x140)`（容差 `0.078` 格）检查路径是否畅通；
     - 调用 `FUN_140792dc0`（`NavMesh_PushOutFromEdges`）将 `nextPos` 推离所有近墙边至少 `r_inner` 距离。
   - **X / Y 分轴滑动回退（Observed @ `0x14073c557..0x14073c5c1`）**：
     若主投影把 `nextPos` 卡回了原点 `pos`（常见于斜着撞上建筑或悬崖边），引擎依次尝试：
     1. **仅 X 轴滑动**：测试 `(pos.x + vel.x, pos.y)` 通过 `FUN_140733180`；
     2. 若仍未移动，**仅 Y 轴滑动**：测试 `(pos.x, pos.y + vel.y)` 通过 `FUN_140733180`。
   - **最终双保险验证（`0x14073c5c4..0x14073c605`）**：再次检查 `FUN_1407909b0`（LOS）与 `FUN_140797120`（目标点位于合法三角形内）；任一失败则强制回退 `nextPos = pos` 并设 `[unit+0x33] |= 0x08`。
   - **回写有效速度**：`unit->vel = nextPos - pos`。若单位状态为 `0x0B` 且本帧原地踏步，累加 `arrivalRadiusBonus += unit.radius`。

随后在 **Phase 5（`0x14073a702..0x14073a9a9`）** 中，`UnitMoveTick_Top` 用无分支位运算把 `pos + vel` 钳位在可玩区域 `playableBounds`（`FUN_14055cf60` / `FUN_14055cf30`）内，写回 `unit->pos` 与真实 `unit->vel`，更新地面高度 `FUN_1405814b0` 并通知空间四叉树。

---

## 5. SC2 招牌手感：到达圈面积扩张、动态集群判定与被挤归位

### 5.1 到达圈 2D 圆堆积面积扩张（防大军终点震荡，`0x14073725b..0x140737586`）

**问题**：当玩家框选 30 个机枪兵右键点击同一点时，传统 RTS 单位会在外围不停绕圈抽搐。  
**SC2 实测解法（Observed）**：

1. 当单位距离终点 $\le R_{\text{arr}} + 10 \cdot r_A$（`0x14073728e`）时，以**终点坐标**为圆心、$r_A + R_{\text{arr}}$ 为半径查询空间四叉树（`FUN_1405934a0`）。
2. 计算当前到达圈的**面积容量预算**（省去 $\pi$）：
   $$A_{\text{cap}} = \max\!\big(R_{\text{arr}}^2,\; r_A^2\big)$$
3. 初始化已占面积 $A_{\text{occ}} = r_A^2$，遍历终点圈内每个同层碰撞邻居 $B$：
   - 若 $B$ 已静止/不可推动，**或** $B$ 的目的地也在附近（$\|\text{dest}_A - \text{dest}_B\| < r_A + r_B$）：
     $$A_{\text{occ}} \mathrel{+}= (r_B + 0.125)^2 \qquad (\texttt{add eax, 0x200})$$
4. 循环扩张自身到达圈（`0x14073755f..0x14073757b`）：
   ```c
   while (occupiedArea > A_cap) {
       unit->arrivalRadiusBonus += unit->radius; // [unit + 0xF8] += rA
       occupiedArea -= A_cap;
   }
   ```
5. 当终点前方腾出空位且本帧未碰撞/未撞墙时（`0x140736acc..0x140736af4`），`arrivalRadiusBonus` 逐步回缩 `-unit->radius`（下限不低于基础值 `[unit+0xF4]`）。

> **效果（Inferred）**：这套面积守恒公式让大军到达单点时自然形成致密的同心圆阵并瞬间静止，彻底杜绝"外圈永动绕圈"现象。

### 5.2 动态集群（Flock）同组判定 (`FUN_140731e90`, 800 B)

地空避让与编队共享同一个极其精巧的无状态判据（Observed @ `0x140731efb..0x14073211b`）：
$$\text{IsSameFlock}(A, B) \iff 50 \cdot \|\text{dest}_A - \text{dest}_B\|^2 \;\le\; \|\text{dest}_A - \text{pos}_A\|^2 + \|\text{dest}_B - \text{pos}_B\|^2$$

- **远距离行军时**：右侧很大，即便两单位目的地有偏移（如队形移动或 Magic Box），仍判定为同一集群——地面避让跳过彼此（不互相绕行打架），空中单位启用柔和分离。
- **接近终点时**：右侧迅速缩小，除非两单位目的地几乎重合（误差约 $< 1/5$ 剩余距离），否则自动脱离集群各自独立落位。

### 5.3 被挤偏的静止单位自动归位 (`0x140739fc9..0x14073a3f4`)

在 `UnitMoveTick_Top` Phase 3 中，若某静止单位（`state <= 1`）因给路过的友军让路而被挤离原地 `[unit+0xC0]`：
- 只要停止受推后，每帧给 `[unit+0xF4]` 累加 `0x1000`（1 帧）；
- 达到 `0x8000`（8 帧 = 0.5 秒）且偏离距离 $> 2 \cdot r_A$，或达到 `0x20000`（32 帧 = 2 秒），或偏离 $> 4 \cdot r_A$ 时：
- 自动通过 `FUN_140763800` / `FUN_140762ce0` 下发一条可打断的移动指令走回原驻守点。这正是 SC2 中"友军挤开站岗单位，让完路后站岗单位会自动走回原位"的底层实现。
