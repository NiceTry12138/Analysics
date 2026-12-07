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
