# 分析日志（LOG）

---

## Session 1 — 2026-12-07：项目初始化、目标核验与 REA 环境审计

### 完成事项
1. **建立工作区目录结构**：`/Users/cong/Desktop/AIProject/Analysics/SC2_Gemini`（含 `01_pathfinding/`, `02_networking/`, `03_behavior/`, `04_demo_design/`, `evidence/`, `scripts/`）。
2. **独立核验目标游戏目录（`/Volumes/新加卷/StarCraft II`）**：确认 `Versions/Base96242/SC2_x64.exe`（65.81 MiB，x86-64，`.text` 熵 6.468 明文）为主分析目标，`Base97563` 为加密（熵 8.000）。
3. **REA 首批静态取证**：采集 `evidence/pe-hardening-96242.json` 与 `evidence/pe-imports-96242.json`。

---

## Session 2 — 2026-12-07：REA 原生后端补齐、静态全景测绘与寻路/地形核心深挖

### 1. REA 原生反编译后端补齐
- 通过 Homebrew 安装 **`rizin 0.9.1_2` + `capstone 5.0.9` + `zydis 4.1.1`**。
- 更新 `/Users/cong/Desktop/AIProject/rea-env.sh`，导出 `REA_RIZIN_COMMAND="/opt/homebrew/bin/rizin"`。
- 实测 `rea execute-rizin-command` 成功生成 REA Evidence（`ev_0ef337...` 及 `evidence/rz-navmesh-regions-96242.json`）。
- 测试 Ghidra 12.2 官方下载（543 MB），因当前 GitHub Release CDN 限速 ~10 KB/s 暂缓，优先以 **REA + Rizin + 自研 Capstone 5 工具（`scripts/sc2_re.py`）** 高速推进。

### 2. 独立全二进制静态测绘
- 编写并运行 `scripts/static_map.py` 与 `scripts/extract_natives_and_enums.py`：
  - 精确索引 `.pdata` **219,682** 个 x64 函数边界。
  - 还原 **3,006** 个 MSVC x64 RTTI vtable（主要属于 Battle.net SDK / Scaleform GFx / tact / blz；SC2 游戏核心引擎则采用自研反射注册表 + Galaxy 原生注册表）。
  - 提取 `CFootprint` / `EPathingType` / `EPathingConfig` / `EPlacementTest` / `CMover` 等反射字段表及 `t3*` 地图层全表。
  - 定位三大专题 `.rdata` 字符串 + `.text` RIP-relative 交叉引用（寻路/地形 1,498 条 -> 599 函数；网络同步 483 条 -> 197 函数；单位行为 415 条 -> 164 函数）。

### 3. 寻路与地形系统深度逆向成果（全部独立验证）
完成 3 篇专题技术文档：
- `01_pathfinding/01_terrain_and_navmesh_structures.md`：完整还原 Q20.12 定点数体系、静态地形数组（`g_syncHeightMap` / `g_syncCliffLevel` / `257×257` 顶点悬崖网格）、`CPathWorld`（`0x280d20`B @ `DAT_1441d9538`）、`CNavMesh`（`0x120410`B，4B 紧缩顶点 + 16B CDT 三角形 + 16×16 空间缓存）、`CPathPlane`（6×6 通行转移矩阵）与 `CPathResultRing`（32 槽环形缓冲 @ `DAT_1442a8390`）。
- `01_pathfinding/02_pathfinding_algorithm_and_radius.md`：完整还原 6 步寻路管线（16×16 Hint 点定位 -> O(1) Region 并查集剪枝 -> 直线快判 -> `FUN_140785660` 15KB 单层 CDT 局部净空 A* [栈最小堆 + 2048 节点上限 + 代际戳 + `sqrtss` 整数确定性校正] -> `FUN_140793550` Simple Stupid Funnel 漏斗拉直 -> 拐点按半径内缩与多三角形递归推离墙体），彻底阐明单位半径 `unitRadius` 如何在单张 NavMesh 上实现大体型自动绕开窄口。
- `01_pathfinding/03_building_footprint_and_dynamic_updates.md`：完整还原 `CFootprint` 栅格位图 + 切角多边形双表达、双 NavMesh 分层（静态 `navMesh0` vs 动态 `navMesh1`）、建筑搭建时的三阶段实时 CDT 增量刻录（1/8 格量化插点 + Delaunay 约束边翻转 + 内部涂色 + 版本号递增），以及建筑摧毁/起飞时的无退化重置 + 全局活跃链表（`DAT_143b9dc40`）重放机制。

### 下一步计划
1. 补齐寻路专题的微观运动层：单位移动 Tick（`FUN_140737b10`）、局部避让、圆形推挤分离（大体型推开小体型 / `PushPriority`）与建筑放置螺旋搜索（`FUN_1406b78a0`）。
2. 转入 **专题 2（网络同步：确定性 Lockstep、Turn 调度、定点数算子与 Desync Checksum）** 或 **专题 3（角色行为控制：Order/Abil/Behavior/Effect 与微操状态机）**。

---

## Session 3 — 2026-12-07：寻路与移动专题微观层补全（移动 Tick、局部避让、圆推挤与螺旋放置）

### 完成事项
1. **反汇编与算法还原**：深度解析 `UnitMoveTick_Top`（`FUN_140739990`）、单单位地面移动控制（`FUN_140735840` + `FUN_140737b10`）、NavMesh 贴墙滑行（`FUN_14073c070` + `FUN_140733180`）、定点朝向转向（`FUN_14073d770`）、地面局部避让组合器（`FUN_14072fbc0` + `FUN_14072f210` + `FUN_14072f700`）、空中分离（`FUN_140730f9c`）、动态集群判据（`FUN_140731e90`）、4-Pass 单位圆碰撞推挤投影（`FUN_14073afc0` → `FUN_14073b3f6`）、静态圆障碍滑行（`FUN_14073ce47`）、建筑放置校验（`FUN_1406b7925`）、网格方螺旋寻点（`FUN_1406b97a0`）、多边形外扩欧氏环扫寻点（`FUN_1406ba0b3` + `FUN_1406b2e80`）与建造点友军自动疏散（`FUN_1406b6390`）。
2. **REA Rizin 留证**：生成 `evidence/rz-push-and-spiral-96242.json`（覆盖非对称推挤优先级分支与整数螺旋步进机）。
3. **产出 3 篇专题文档（寻路与移动专题 6/6 闭环）**：
   - `01_pathfinding/04_movement_tick_and_steering.md`
   - `01_pathfinding/05_local_avoidance_and_push_separation.md`
   - `01_pathfinding/06_building_placement_spiral_and_evacuation.md`（含 90% 还原度 Demo 综合复刻蓝图）

### 下一步计划
- 转入 **专题 2（网络同步：确定性 Lockstep、Turn 调度、定点数算子与 Desync Checksum）**，或 **专题 3（角色行为控制：Order/Abil/Behavior/Effect 与微操状态机）**。

---

## Session 4 — 2026-12-08：双线并行（03 行为控制全栈逆向 + Stage 0~3 确定性 Demo 落地 + GitHub 同步）

### Track A：角色行为控制专题 (`03_behavior/`, 3/3 闭环)
1. **独立反汇编分析与 REA 留证**：基于 `03_behavior/static_index/` 25 份反汇编与 `evidence/rz-weapon-and-abil-fsm-96242.json`，完成以下 3 篇专题文档：
   - `03_behavior/01_unit_tick_and_order_queue.md`：3-Pass 全局同步单位 Tick（`FUN_14057e900`）、侵入式尾指针循环单链表指令队列（`[unit+0x20]` + bit-0 尾标记 + 延迟析构 `DAT_14436a5e8`）、Shift 排队/抢占（`FUN_14073ea61`）、`CAbilMove` 四命令分发、`SmartPriority`（`FUN_14074c7f0`）与 Attack-Move 父子栈 + `AcquireLeashRadius` 回拉（`FUN_140741576`）。
   - `03_behavior/02_weapon_stutter_step_and_turrets.md`：`CWeaponLegacy` 5 态 FSM（`FUN_1408f4b10`）、攻速缩放 + `RandomDelay` + 子帧余数结转 + `0x100` 下限 + 压缩比 `[+0x9C]`、**走 A 后摇取消二进制机理**（bit 22 不可打断窗 vs `FUN_1408f3020` 清零 `[+0x98]=0, [+0x4C]=0`）、多武器互斥与联动冷却（`FUN_140749db0`）、`AllowedMovement`（移动射击）与 6 模式独立炮塔（`CTurret`, `FUN_140818790` / `FUN_1407493d0`）。
   - `03_behavior/03_target_acquire_abil_and_behaviors.md`：多武器索敌与 128-bit 过滤器（`FUN_1408ec630`）、4 槽近期攻击者缓存、两级排序 + Leash 路径校验、`CAbilEffect` 6 阶段施法、`CCost::Spend`（`FUN_140767bb0`）与两级订阅位图 `CBehavior` 属性修改器（`FUN_14071bb70` / `FUN_140824670`）。

### Track B：学习路径与 Stage 0~3 确定性复刻 Demo (`04_demo_design/sc2_demo/`)
1. 编写系统学习路径 [LEARNING_PATH.md](LEARNING_PATH.md)（Stage 0 ~ Stage 5）。
2. 零依赖纯 ES Module + HTML5 Canvas 复刻 SC2 寻路与移动核心内核：`src/fixed.js`（Q20.12 + 15-bit `CFangle`）、`src/quadtree.js`、`src/navmesh.js`（Exact BigInt CDT + 双层地形 + 拆除重放）、`src/pathfinder.js`（6 步寻路 + `unitRadius` 即兴剪枝 + Funnel）、`src/simulation.js`（16 Hz 6 阶段移动 + 局部避让 + 4-Pass 非对称圆推挤 + 2D 面积到达圈 + 双螺旋建筑与友军疏散）、`src/app.js` + `index.html`。
3. 编写并通过 `tests/sim.test.mjs` 全部 5 项自动化测试（含 250 tick Bit-Exact 确定性哈希一致性、窄口/宽口体型分流、30 机枪兵 30/30 聚团停稳、20 叠兵限速散开零穿墙、建筑螺旋+疏散+拆建恢复）。

### GitHub 同步
- 首次初始化推送 `NiceTry12138/Analysics` (`main`)，并同步提交本次双线并行成果（`62865dd` / `327dc89`）。

---

## Session 5 — 2026-12-08：Round 2 双线并行（02 网络同步逆向闭环 + Stage 4 战斗微操 Demo 升级）

### Track A：网络同步与帧锁步专题 (`02_networking/`, 2/2 闭环)
1. **独立反汇编与 REA 留证**：提取 `lockstep_receive_turn_desync.asm`、`gameloop_checksum_rng.asm`、`prng_core.asm`，并生成 REA Rizin 证据 `evidence/rz-lockstep-sync-96242.json`。
2. **产出 2 篇专题技术文档**：
   - `02_networking/01_lockstep_turns_and_desync_checksums.md`：完整还原 `ReceiveTurn` 会话事件分发（`FUN_14136f92e`: `0x1002d`/`0x10030`/`0x10031`、`DESYNC`/`CATCHUP-DESYNC`）、Slicing-by-4 CRC-32 单对象哈希（`FUN_1408f4d80`, 表 `0x142ab95b0`）、16-bit 折叠 `GameSyncValue` + 74 维（`0x4A`）`GameChecksums` + 22 维 `SessionChecksums` 双环形历史缓冲（`FUN_14136bfac` / `FUN_141371540`）、16 槽位 `Desync.Partition` 等价类分组及 `PC`/`Mac` 跨平台诊断转储（`FUN_1405609d0`）。
   - `02_networking/02_deterministic_prng_and_lockstep_demo_design.md`：完整还原 SC2 双并行库 × 15 路 8 字节 PRNG（`DAT_1443346a8` Sync Bank 0 vs `DAT_144334720` Non-Sync Bank 1，切换标志 `DAT_1443346a4`）、**4 连续质数周期 (`47, 53, 59, 61`) 无乘除查表旋转生成器**（`FUN_1401881e0` 217 B + `0x140188830` 120 B，噪声表 `0x142ab91e0`）、Q20.12 范围映射（`FUN_14216e130`）以及面向 Stage 5 Demo 的 Lockstep 集成蓝图。

### Track B：Demo 升级至 Stage 4 战斗微操内核 (`04_demo_design/sc2_demo/`)
1. 新增 `src/combat.js` 并升级 `src/simulation.js` / `src/app.js` / `index.html`：
   - SC2 3-Pass 全局 Tick、指令队列（Shift 排队 / 抢占 / 智能右键 / Attack-Move 父子栈 + `AcquireLeashRadius` 脱战回拉与 16-tick 宽限防抖）。
   - `CWeaponLegacy` 5 态 FSM：前摇不可打断窗（bit 22 保护）、后摇移动立即取消（Stutter-Step 走 A）、`RandomDelay`、子帧余数结转、`0x100` 下限与压缩比。
   - 独立炮塔 `CTurret`（坦克）与移动射击 `AllowedMovement == 2`（凤凰）、4 槽近期攻击者索敌、两级位图 `CBehavior`（机枪兵兴奋剂 `T` 键 +50% 移速/攻速）。
   - 新增 `stutter_step`、`phoenix_kite`、`attack_move_leash` 三个交互场景预设。
2. 自动化测试 `tests/sim.test.mjs` 扩充至 **9/9 全部通过**（覆盖 Stage 0~4 确定性、寻路、聚团、叠兵、建筑、走 A 取消、Shift/Attack-Move 回拉、凤凰移动射击+独立炮塔、兴奋剂与满编战斗哈希一致性）。

### GitHub 同步
- 提交并推送 Round 2 双线并行全部文档、证据与 Stage 4 Demo 至 `NiceTry12138/Analysics` (`main`)。
