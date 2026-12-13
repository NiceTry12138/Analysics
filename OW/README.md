# Overwatch 核心架构与 ECS / 战斗属性逆向分析（OW）

> **工作目录**：`/Users/cong/Desktop/AIProject/Analysics/OW`  
> **目标游戏目录**：`/Volumes/新加卷/Overwatch`（产品代号 `Prometheus` / `pro`，Build `2.23.1.0.151752`，分支 `kr`）  
> **分析工具链**：REA (`rea@6.10.1`) + Rizin (`0.9.1_2`) + 只读 PE / CASC 解析

---

## 1. 分析目标

通过 REA 对本地 Overwatch 2（`Prometheus` / Tank 引擎）客户端安装包、核心二进制与 CASC 资产清单进行**独立、可验证的静态逆向分析**，聚焦以下四大问题：

1. **项目结构与模块设计**
   - 客户端安装目录、子进程边界、图形/音视频中间件与 CASC 存储布局
   - `Overwatch_loader.dll`（Eidolon / Warden Aegis）运行时保护与加载链路
   - `Tank` 自研引擎、`Prometheus` 游戏层、`Domino` 物理引擎、`pm_*` 渲染抽象层及 `ProTelemetry` 源码模块划分
2. **ECS 框架落地与全项目驱动机制**
   - 多世界 `EntityAdmin`（`ClntLive` / `ClntReplay` / `ClntGlobal`）隔离实证
   - `STU`（`teStructuredData`）全反射对象体系、位打包同步反射表与多态虚表类族测绘
   - 固定步长 `CommandFrame` 客户端预测回滚主循环与 `Statescript` 节点图驱动
3. **属性计算方案与典型战斗效果实现**
   - 四级 `varGUID` 变量作用域与非侵入式 `Modifier Stack` 逐帧重算管线
   - Buff / Debuff、移动速度、伤害结算（多血池与护甲）、眩晕（Stun）打断、盾击（Shield Bash）的端到端 ECS 协同机制

---

## 2. 分析原则与证据边界

- **严格分级**：所有结论均明确区分 **观察（Observed，直接来自 REA 静态分析）**、**推断（Inferred）** 与 **机制还原（Architectural Synthesis，结合实证锚点与暴雪官方 GDC Tank/Statescript 披露）**。
- **静态分析边界**：
  - `Overwatch.exe` 的 `.text` 代码段（46.3 MB）在磁盘上全量加密（Shannon 熵值 `7.9998`），由 `Overwatch_loader.dll`（`.eid` 4.15 MB）在运行时解密；
  - `data/casc/` 内的核心资产清单 `Win_SPWin_RKR_EExt.cmf`（CMF v27）与 `Win_SPWin_RKR_EExt.trg`（TRG v13）主体同样加密（熵值 `7.997`）；
  - **但 `Overwatch.exe` 的 `.rdata`（8.9 MB）、`.data`（3.1 MB 原始 / 12.6 MB 虚拟）、`.pdata`（2.3 MB，197,039 个函数范围）、`.reloc` 均未加密**，为模块结构、ECS 世界锚点、STU/网络反射元数据与虚表类族提供了高置信度的静态二进制证据。

---

## 3. 目录结构

```text
OW/
├── README.md                                        # 项目总览、分析规范与目录索引（本文件）
├── TARGETS.md                                       # 目标安装目录、30 个 PE 二进制、节区熵值、导入表与 CASC 盘点
├── 01_architecture/
│   └── 01_project_structure_and_modules.md          # 项目目录结构、Eidolon 启动保护链与 Tank/Prometheus 模块设计
├── 02_ecs/
│   └── 01_ecs_architecture_and_runtime_drive.md     # ECS 多世界实证、STU/位打包反射表、CommandFrame 与 Statescript 驱动
├── 03_combat_attributes/
│   └── 01_attributes_buffs_and_combat_effects.md    # 属性计算管线与 Buff/伤害/移速/眩晕/盾击实现方案
└── evidence/
    └── rea-evidence-summary.json                    # 本次 REA 静态分析核心 Evidence ID 与量化指标索引
```

---

## 4. 分析进度总览（2026-12-13）

| 模块 | 状态 | 产出文档与核心实证 |
| :--- | :--- | :--- |
| 目标目录与二进制盘点 | **已完成** | [TARGETS.md](TARGETS.md) —— 扫描 `1,364` 条目 / `30` 个 PE，确认 `.text` 熵 `7.9998`、`197,039` 个 `.pdata` 函数、`960,298` 条 CASC 索引 |
| 01 项目结构与模块设计 | **已完成** | [01_project_structure_and_modules.md](01_architecture/01_project_structure_and_modules.md) —— 还原 Eidolon 加载链、`Tank`/`Domino`/`pm_dx12`/`Wwise`/`Enlighten`/`bsNetwork`/`ProTelemetry` 分层架构 |
| 02 ECS 与运行驱动机制 | **已完成** | [02_ecs_architecture_and_runtime_drive.md](02_ecs/01_ecs_architecture_and_runtime_drive.md) —— 实证 `ClntLive/ClntReplay/ClntGlobal`、`7,444` `STUInstance` 类、`45,207` 字段记录、`2,054` 位打包结构体与 `CommandFrame` + `Statescript` 驱动 |
| 03 属性计算与战斗效果 | **已完成** | [03_combat_attributes/01_attributes_buffs_and_combat_effects.md](03_combat_attributes/01_attributes_buffs_and_combat_effects.md) —— 基于 `CustomGame.proto` 四级 `varGUID` 与 `Modifier Stack` 剖析 Buff/移速/伤害/眩晕/盾击实现 |
| REA 证据归档 | **已完成** | [rea-evidence-summary.json](evidence/rea-evidence-summary.json) —— 记录全部 REA Evidence ID、SHA-256、虚表统计与关键 VA |
