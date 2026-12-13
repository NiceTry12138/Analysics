# Brotato 架构与逆向分析（基于 REA）

本目录存放对 **Brotato（Godot 3.7.0，Steam PC 版）** 的静态逆向与架构分析成果，重点围绕：
1. **项目结构与模块设计**
2. **角色配置多种武器与解耦机制**
3. **属性（Stats）聚合计算、战斗公式与性能优化管线**

---

## 文档导航

| 文档 | 核心内容 |
|---|---|
| [01_project_structure_and_modules.md](./01_project_structure_and_modules.md) | `Brotato.pck` 资源全量清点、顶层目录职责、35 个 Autoload 单例分层、三层架构与通信/解耦机制 |
| [02_multi_weapon_decoupling.md](./02_multi_weapon_decoupling.md) | 角色配置多武器的五层解耦设计（数据驱动槽位、数据/实例分离、`WeaponsContainer` 布局、武器自治、开火策略组合）与套装闭环 |
| [03_stats_calculation.md](./03_stats_calculation.md) | 三层属性 DAG（`RunData` / `TempStats` / `LinkedStats`）、武器最终面板 8 步重算流水线、伤害/护甲/攻速/回血精确公式、四级节流与分帧预算调度 |
| [scripts/decompile_gdc.py](./scripts/decompile_gdc.py) | Godot 3.x GDSC v13 字节码（`.gdc`）反编译器与 `project.binary`（`ECFG`）解码脚本 |

---

## 逆向目标与证据摘要

- **目标目录**：`/Volumes/新加卷/Brotato`
- **主归档文件**：`Brotato.pck`（281,847,328 bytes，Godot PCK v1，Engine `3.7.0`，未加密 `pack_flags = 0`）
- **SHA-256**：`4456fdcb3584f8edec87d3cdc2be943ad4c18d9214b6f9eb1b3702fc26a2d2a7`
- **分析工具链**：
  - `rea@6.10.1`：`inspect-artifact` 完成 12,078 个归档文件全量清点与 MD5/SHA-256 校验（0 完整性冲突）；`extract-artifact` 提取 312 个核心脚本、场景、配置资源与 `project.binary`。
  - `scripts/decompile_gdc.py`：将提取出的 155 个 `.gdc`（GDSC v13）脚本全部无损反编译为可读 GDScript，并解码 `project.binary`（119 项配置）。

---

## 核心工程启示速览

1. **角色即道具**：`CharacterData` 继承自 `ItemData`，与道具、升级、套装共享同一套 `Effect` 驱动协议，武器槽位数量（如 0 / 1 / 6 / 12 槽）与禁用规则完全数据驱动。
2. **武器四层分离**：静态配置（`WeaponData`）、纯数据面板（`WeaponStats`）、自治战斗节点（`Weapon`）、可插拔开火策略（`WeaponShootingBehavior`）彻底解耦，90% 以上普通武器无需编写专属脚本。
3. **三层属性 DAG 防死循环**：`RunData + TempStats → LinkedStats`，派生联动层严格禁止回读自身，配合按玩家隔离的 O(1) 缓存与 `int` 键哈希（DJB2）。
4. **纯函数重算 + 分帧调度**：武器面板永远从基准配置重新计算，杜绝增量修改漂移；运行期通过「帧末脏标合并 + 0.5s 降频 + `StatsManager` 分帧预算队列 + 同模板炮台/宠物复用」保障高密度场景稳定 60 FPS。
