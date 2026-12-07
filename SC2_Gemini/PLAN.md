# SC2 核心算法逆向分析与 90% Demo 复刻研究计划（PLAN）

> 本计划面向**学习 RTS 引擎核心算法**与**复刻 90% 核心效果 Demo**两大目标，围绕「寻路与移动」「网络同步」「角色行为控制」三大主线，采用 **由表及里、证据驱动、独立验证、算法闭环** 的推进策略。

---

## 阶段 0：基础建档、环境补齐与静态全景测绘（当前阶段）

### 目标
建立独立记录体系、确认目标二进制与 REA 后端可用性，并构建三大主题的初始代码锚点索引。

### 任务清单
- [x] 建立 `/Users/cong/Desktop/AIProject/Analysics/SC2_Gemini` 目录与基础文档
- [x] 独立核验 `/Volumes/新加卷/StarCraft II` 各版本二进制哈希、节区布局与信息熵
- [x] 通过 REA 采集 `Base96242/SC2_x64.exe` 的 PE 加固与导入表 Evidence JSON
- [ ] 配置 REA 原生反编译后端（推荐 **Ghidra >= 12.2** + `REA_GHIDRA_CHECKPOINT_DIR`），解锁伪代码反编译与精确 xref
- [ ] 构建独立静态索引（`scripts/`）：
  - 解析 `.pdata` 函数边界表（`RUNTIME_FUNCTION`）
  - 扫描 MSVC x64 RTTI 与 vtable（重点筛选 `CPath*` / `CUnit*` / `COrder*` / `CAbil*` / `CBehavior*` / `CEffect*` / `CSync*` / `CNet*` / `CTurn*` / `CFixed*` 等类族）
  - 提取 Galaxy 原生脚本函数注册表（独立解析，用作定位引擎 C++ 内部接口的高精度入口）
  - 针对三大专题分别建立 `.rdata` 字符串 + `.text` RIP-relative 交叉引用索引

---

## 阶段 1：寻路与移动系统逆向（`01_pathfinding/`）

### 核心研究问题
1. **空间分层架构**：静态地形网格、NavMesh（CDT 三角剖分）、Region 连通图、动态阻挡列表（Blocker/Footprint）各自的数据结构与分工。
2. **宏观与微观路径规划**：
   - Region 级连通性预判（快速失败机制）
   - NavMesh 三角网格上的路径搜索（A* 代价函数、边/Portal 净空 Clearance 判定，解释大体型单位为何自动绕开窄口）
   - 路径拉直（Funnel / String-Pulling / Portal Walking）
3. **群体移动与局部避让**：
   - 多单位编队移动的目标点分配（是显式阵型还是“目标点散布 + 局部避让”涌现）
   - Steering（转向、加减速、到达减速）与局部避障（Local Avoidance）
   - 单位间碰撞推挤模型（位置投影分离、PushPriority、SeparationRadius、大体型推开小体型）
4. **动态建筑与地形更新**：
   - 建筑放置/摧毁时 Footprint 光栅化、脏区域标记、NavMesh / Blocker / Region 的增量更新机制

### 预期产出
- 独立验证的数据结构与伪代码走读笔记
- 与实际游戏机制对齐的算法规格说明书（含公式、定点数精度、边界条件）

---

## 阶段 2：网络同步系统逆向（`02_networking/`）

### 核心研究问题
1. **确定性帧同步（Deterministic Lockstep）主循环**：
   - 逻辑帧率（Simulation Tick Rate，如 Faster 速度下 tick 间隔）与渲染帧解耦方式
   - Turn（命令回合）长度、输入延迟缓冲（Command Latency / Turn Delay）、动态网络延迟自适应机制
2. **确定性数学基础（定点数与伪随机）**：
   - 定点数类型（位宽、小数位数，例如 20.12 或类似定点数表示）的加减乘除、开方、三角函数查表实现
   - 确定性伪随机数生成器（PRNG）与状态种子管理
   - 严禁浮点非确定性污染仿真状态的工程约束
3. **指令流、序列化与 Desync 校验**：
   - 玩家命令（Move / Attack / Build / Ability）的编码与 Turn 分发结构
   - 每帧 / 每 Turn 的同步哈希（Sync Checksum）覆盖哪些状态字段，如何检测并报告 Desync
   - 录像（Replay）如何复用同一套确定性指令流实现重放

### 入口锚点线索
- 已通过 REA 导入表确认：`WS2_32.dll` (34 个 Winsock2 导入)、`WINMM.dll::timeGetTime`
- 待扫描 `.rdata` 字符串锚点：`Desync`、`Sync`、`Checksum`、`Turn`、`GameLoop`、`Lockstep`、`Command`、`Replay`、`Fixed`、`Determinis` 等

### 预期产出
- SC2 确定性帧同步状态机与数据流图
- 定点数核心算子规格与校验哈希设计文档

---

## 阶段 3：角色/单位行为控制系统逆向（`03_behavior/`）

### 核心研究问题
1. **数据驱动的能力-行为-效果架构（Catalog / Data-Driven Pipeline）**：
   - `CUnit` 核心内存结构（位置、朝向、半径、生命/护盾、当前指令队列、武器、Buff/Behavior 列表）
   - `COrder`（指令队列：Shift 排队、即时打断、优先级）
   - `CAbil`（技能/命令：`CAbilMove`、`CAbilAttack`、`CAbilStop`、`CAbilBuild` 等）
   - `CBehavior`（持续状态/Buff/光环/周期触发）与 `CEffect`（伤害、搜索范围、发射投射物、瞬时效果链）
2. **单位战斗与微操状态机（Micro Feel 的核心）**：
   - 索敌（Target Acquisition / Scan Range / Threat Priority）与自动追击/拉扯半径（Leash）
   - 攻击生命周期：转向目标 → 攻击前摇（Damage Point）→ 触发效果/弹道 → 攻击后摇（Backswing，可被移动指令取消，实现“走A/甩枪”）→ 武器冷却（Period）
   - 独立炮塔（Turret）与车体朝向解耦（如坦克/不朽者/凤凰的移动射击与转向机制）
3. **编队命令分发与交互响应**：
   - 框选多单位下达 Attack-Move（A 地板）、Move、Hold Position、Patrol 时的命令广播与单位个体决策逻辑

### 预期产出
- `CUnit` / `COrder` / `CAbil` / `CEffect` 关系与状态机文档
- RTS 单位微操手感（攻击前后摇、转向、索敌优先级）核心参数表

---

## 阶段 4：90% 效果可运行 RTS Demo 复刻（`04_demo_design/`）

### 目标定义（何为“90% 效果”）
不追求完整美术资源与全兵种数量，而是追求 **核心仿真内核与操作手感的 90% 机制还原**：
1. **确定性仿真内核**：全定点数运算 + Lockstep Turn/Command 驱动 + 每 Turn 状态哈希校验（支持双端本地联机或录像确定性回放，0 Desync）。
2. **SC2 风格寻路与移动**：
   - 支持不同半径兵种（如机枪兵 / 劫掠者 / 雷神或巨像级大体型）
   - 窄口按单位净空自动绕行，大体型推开小体型，建筑动态放置/摧毁实时更新可通行性
   - 多单位流畅绕障、集群到达不卡死、不无限抖动
3. **SC2 风格单位控制与微操手感**：
   - 支持框选、Move、Attack-Move、Stop、Hold、Shift 队列
   - 完整的索敌优先级 + 攻击前摇/可取消后摇（支持“甩枪/走A”）+ 简单投射物与范围伤害效果链
4. **可视化调试层**：可实时开关显示 NavMesh/网格、路径折线、避让向量、碰撞圆、Turn/Checksum 同步监控面板。

### 技术选型建议（待阶段 1–3 完成后与用户最终拍板）
- 仿真内核与渲染严格分离（例如 Rust / C++ / TypeScript 定点数纯逻辑引擎 + 轻量 2D/WebGL 可视化调试端，方便单步帧调试与双窗口联机验证）。
