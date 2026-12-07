# SC2 核心算法逆向分析与 90% 复刻 Demo 项目（SC2_Gemini）

> **工作目录**：`/Users/cong/Desktop/AIProject/Analysics/SC2_Gemini`  
> **目标游戏目录**：`/Volumes/新加卷/StarCraft II`  
> **分析工具链**：REA (`rea@6.10.1`) + Rizin (`0.9.1_2`) + Capstone 5 (`scripts/sc2_re.py`)

---

## 1. 项目目标

通过 REA 对本地 StarCraft II（SC2）客户端二进制与数据架构进行**独立、可验证的静态逆向分析**，深入学习经典 RTS 引擎的三大核心子系统，并最终通过 Clean-Room 方式复刻一个达到 **~90% 核心体验与机制还原度** 的可运行 RTS Demo，用于个人工程与算法能力提升：

1. **寻路与移动系统（Pathfinding & Movement）**
   - 地形静态数据层与 CDT 导航网格（`CPathWorld` / `CNavMesh` / `CPathPlane` / `triToRegion`）
   - 路径搜索与平滑（单层 CDT 局部净空 A\* + Simple Stupid Funnel + 拐点半径推离）
   - 建筑动态 Footprint 增量刻录与移除重放、单位体型净空、局部避让与碰撞推挤
2. **网络同步系统（Network Synchronization）**
   - 确定性帧同步（Deterministic Lockstep）架构与 Turn/Command 调度机制
   - Q20.12 定点数数学体系（`CFixed`）与跨端确定性保障
   - 状态校验（Desync Checksum / Sync Hash）与指令序列化 / 录像回放原理
3. **角色/单位行为控制系统（Unit Behavior & Control）**
   - 数据驱动的指令队列（Order Queue）与 `Abil` / `Behavior` / `Effect` 管线
   - 单位战斗状态机（索敌优先级、攻击前摇/可取消后摇、炮塔/转向）与微操手感

---

## 2. 分析原则与纪律

- **严禁直接照搬历史记录**：`/Volumes/新加卷/StarCraft II/SCII` 中的既有分析记录仅作为背景与方法论参考，**绝不直接复制其结论、地址或代码**。本目录下所有结论均由本项目独立运行 REA / Rizin / 自研脚本重新验证并留存证据。
- **证据分级**：严格区分 **观察（Observed）**、**推断（Inferred）** 与 **未知（Unknown）**。

---

## 3. 目录结构

```text
SC2_Gemini/
├── README.md          # 项目总览与分析规范（本文件）
├── PLAN.md            # 四阶段研究路线图与 Demo 复刻目标拆解
├── TARGETS.md         # 目标游戏目录与二进制独立盘点（含熵值/SHA-256/导入表）
├── ENVIRONMENT.md     # REA 环境与原生后端（Rizin/Capstone/Ghidra）配置状态
├── LOG.md             # 按时间线记录的会话与取证日志
├── 01_pathfinding/    # 主题 1：地形数据结构、CDT 寻路、体型净空、建筑更新、避让推挤
├── 02_networking/     # 主题 2：确定性帧同步、定点数、指令流与 Desync 校验
├── 03_behavior/       # 主题 3：单位指令队列、技能/行为管线、战斗 AI 与状态机
├── 04_demo_design/    # 主题 4：90% 效果复刻 Demo 架构设计、数值契约与原型
├── evidence/          # REA 导出的结构化 Evidence JSON 原始证据
└── scripts/           # 本项目独立编写的二进制扫描/反汇编辅助脚本
```

---

## 4. 当前进度总览（2026-12-08）

| 模块 | 状态 | 说明 |
|---|---|---|
| 项目目录与记录体系 | 已完成 | `SC2_Gemini` 目录与核心文档已建立 |
| 目标二进制独立盘点 | 已完成 | 已确认 `Base96242/SC2_x64.exe` 为明文 x86-64（`.text` 熵 6.468），`Base97563` 为加密（熵 8.000） |
| REA 工具链与原生后端 | **已就绪** | 已安装 `rizin 0.9.1_2` + `capstone 5.0.9`，接入 `rea-env.sh`（`REA_RIZIN_COMMAND`）并产出 REA Evidence |
| 静态全景测绘 | **已完成** | 已提取 219,682 个 `.pdata` 函数边界、3,006 项 RTTI vtable、三专题字符串+xref 索引与引擎反射元数据 |
| 01 寻路与移动系统（全栈） | **全部完成 (6/6)** | 已产出 [01 地形与数据结构](01_pathfinding/01_terrain_and_navmesh_structures.md)、[02 寻路算法与体型净空](01_pathfinding/02_pathfinding_algorithm_and_radius.md)、[03 建筑动态更新](01_pathfinding/03_building_footprint_and_dynamic_updates.md)、[04 移动 Tick 与到达收敛](01_pathfinding/04_movement_tick_and_steering.md)、[05 局部避让与圆推挤投影](01_pathfinding/05_local_avoidance_and_push_separation.md)、[06 建筑放置螺旋与疏散](01_pathfinding/06_building_placement_spiral_and_evacuation.md) |
| 02 网络同步与帧锁步 | **核心闭环完成 (2/2)** | 已产出 [01 Lockstep Turn 与 74 维 Desync Checksum](02_networking/01_lockstep_turns_and_desync_checksums.md)、[02 双库 15 流 PRNG 与 4 质数周期核心算法](02_networking/02_deterministic_prng_and_lockstep_demo_design.md) + REA 证据 [rz-lockstep-sync-96242.json](evidence/rz-lockstep-sync-96242.json) |
| 03 角色行为控制 | **核心闭环完成 (3/3)** | 已产出 [01 全局Tick与指令队列](03_behavior/01_unit_tick_and_order_queue.md)、[02 武器走A与独立炮塔](03_behavior/02_weapon_stutter_step_and_turrets.md)、[03 索敌技能与Behavior修改器](03_behavior/03_target_acquire_abil_and_behaviors.md) |
| 04 Demo 复刻与学习路径 | **Stage 0~4 已落地** | 已建立 [学习路径](LEARNING_PATH.md) 与可运行确定性 2D 沙盒 [sc2_demo](04_demo_design/sc2_demo/README.md)（已集成指令队列、Attack-Move 回拉、5 态走 A 武器 FSM、独立炮塔、凤凰移动射击与兴奋剂 Behavior，**9/9 自动化测试通过**）；下一步接入 Stage 5 Lockstep Turn 队列、录像回放与分类 Checksum 校验 |
