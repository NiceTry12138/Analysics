# 01. Brotato 项目结构与模块设计

## 1. 运行时与资源包概览

通过 `rea inspect-artifact` 对 `/Volumes/新加卷/Brotato/Brotato.pck` 清点得到的元数据：

- **引擎版本**：Godot **3.7.0**（PCK 格式 v1，`pack_flags = 0`，未加密）
- **文件总数**：`12,078` 个归档条目（完整性校验 0 冲突）
- **外部文件**：`Brotato.exe`（39.5 MB）、`Brotato.pck`（281.8 MB）、`GodotWorkshopUtility.exe`、`steam_api64.dll`、`steam_data.json`
- **入口配置**（来自 `project.binary`）：
  - `application/run/main_scene = "res://pause.tscn"`
  - `display/window/size = 1920 x 1080`（`stretch/mode = "2d"`, `aspect = "keep"`）
  - 物理步长固定 **60 ticks/s**（`Utils.TICKS_PER_SECOND = 60`）

### 1.1 文件类型分布

| 扩展名 | 数量 | 说明 |
|---|---:|---|
| `.tres` | 5,036 | Godot 文本资源（角色/道具/武器数据、数值面板、Effect 配置、套装定义） |
| `.import` | 2,613 | 资产导入元数据 |
| `.stex` | 2,164 | 压缩流式纹理 |
| `.gdc` | 598 | 编译后的 GDScript 字节码（GDSC v13） |
| `.remap` | 598 | 脚本重映射指针（`.gd` → `.gdc`） |
| `.tscn` | 555 | Godot 文本场景（实体、武器、投射物、UI、特效） |
| `.sample` / `.mp3str` / `.oggstr` | 314 | 音效与背景音乐 |
| `.res` | 134 | 二进制资源 |
| `.gd` | 37 | 明文 GDScript（主要集中在 `items/global/`、`weapons/weapon_stats/`、`effects/items/` 等基础数据类） |
| `.binary` | 1 | `project.binary`（`ECFG` 项目配置） |

### 1.2 顶层目录职责划分

| 顶层目录 | 文件数 | 架构分层与职责 |
|---|---:|---|
| `items/` | 2,905 | **静态数据层**：角色（`characters/`）、道具（`all/`）、武器基类数据（`global/weapon_data.gd`）、套装（`sets/`）、升级项（`upgrades/`）、消耗品（`consumables/`）、难度（`difficulties/`）、金币材料（`materials/`） |
| `entities/` | 1,522 | **运行时实体层**：`Entity` → `Unit` → `Player` / `Enemy` / `Pet` / `Structure`（炮台、地雷）以及移动（`movement_behaviors/`）、索敌（`target_behavior/`）、敌人攻击（`attack_behaviors/`）组件 |
| `weapons/` | 1,209 | **武器系统层**：`weapon.tscn` 基类场景、`weapon.gd`、`MeleeWeapon`、`RangedWeapon`、`weapon_stats/`、`shooting_behaviors/` 及各武器子目录 |
| `zones/` | 1,197 | **波次与关卡层**：`ZoneData`、`WaveData`、`WaveGroupData`、`WaveUnitData`、`WaveManager` 与随机地形装饰生成 |
| `dlcs/` | 778 | **DLC 隔离扩展层**：`dlc_1`、`dlc_2`，通过 `DLCData` 挂载额外内容与机制（如进化、诅咒、机械部件），尽量不侵入主目录 |
| `ui/` | 769 | **表现与商店层**：HUD、单人/4 人联机商店（`menus/shop/`）、选人/选武器/选难度（`menus/run/`）、升级弹窗、图鉴 |
| `projectiles/` | 229 | **投射物与爆炸层**：`Projectile`、`PlayerProjectile`、`EnemyProjectile`、`PlayerExplosion`、弹幕生成器与对象池载体 |
| `effects/` & `effect_behaviors/` | 190 | **效果双层系统**：`effects/` 为数据态 `Effect` 资源子类；`effect_behaviors/` 为挂载于场景节点树上的运行时 `Node` 行为（火焰路径、击退光环、魅惑、诅咒、挖掘点等） |
| `singletons/` | 118 | **全局 Autoload 单例层**：35 个常驻服务，管理跨场景持久化数据、配置注册表、属性与武器计算、联机、输入与平台适配 |
| `global/` | 38 | **战斗场景局部管理器**：`StatsManager`、`EntitySpawner`、`EffectsManager`、`GPESpawner`、`MyCamera`、`MyTileMap` 等 |
| `addons/` | 86 | **工具与 Mod 生态**：官方内置 `mod_loader`、`brotatools`、`tres_to_json`、`JSON_Schema_Validator` |
| `overlap/` | 6 | **战斗判定层**：`Hitbox` / `Hurtbox`（通用受击/攻击盒信号协议） |

---

## 2. 三层架构总览

Brotato 采用 **「静态数据资源层（Resource）+ 全局 Autoload 单例层 + 战斗场景节点组合层」** 的清晰分层：

```mermaid
flowchart TD
    subgraph DataLayer["1. 静态数据层 (Resource / .tres)"]
        CharData["CharacterData\n(角色配置/初始武器/Effects)"]
        WeapData["WeaponData\n(武器元数据/套装/Scene/Stats)"]
        ItemData["ItemData / SetData\n(道具/套装阶梯效果)"]
        EffectRes["Effect 继承树\n(数值/规则/触发条件)"]
        StatsRes["WeaponStats\n(Melee / Ranged)"]
    end

    subgraph SingletonLayer["2. 全局单例层 (Autoload Singletons)"]
        Keys["Keys\n(DJB2 Int Hash 字典键)"]
        ItemService["ItemService\n(全量配置注册表/合成/商店池)"]
        RunData["RunData + PlayerRunData[4]\n(局内永久状态/装备/Effects)"]
        TempStats["TempStats\n(局内临时属性)"]
        LinkedStats["LinkedStats\n(派生联动属性)"]
        Utils["Utils\n(属性聚合入口 + Per-Player 缓存)"]
        WeaponService["WeaponService\n(武器面板计算/投射物生成/爆炸)"]
    end

    subgraph SceneLayer["3. 战斗场景运行时层 (Main.tscn)"]
        Main["Main\n(战斗总控 + 对象池 + 0.5s 定时器)"]
        StatsManager["StatsManager\n(分帧预算重算调度器)"]
        EntitySpawner["EntitySpawner + WaveManager\n(刷怪/炮台/宠物)"]
        Player["Player (Unit)\n(移动/受击/外观)"]
        WeaponsContainer["WeaponsContainer\n(多武器槽位布局)"]
        WeaponNode["Weapon[N]\n(自动索敌/CD/ShootingBehavior)"]
        Combat["Hitbox / Hurtbox / Projectile\n(物理碰撞与伤害结算)"]
    end

    DataLayer --> ItemService
    ItemService --> RunData
    CharData & WeapData & ItemData --> EffectRes
    EffectRes -->|apply / unapply| RunData
    RunData & TempStats & LinkedStats --> Utils
    Utils --> WeaponService
    RunData -->|stats_updated 信号| Main
    Main --> StatsManager
    StatsManager -->|update_player_stats| Player
    StatsManager -->|init_stats| WeaponNode
    Player --> WeaponsContainer --> WeaponNode
    WeaponNode --> WeaponService --> Combat
```

---

## 3. 核心模块职责与设计亮点

### 3.1 全局 Autoload 单例分组（共 35 个）

来自 `project.binary` 的 `autoload/*` 注册表，可划分为 6 大子系统：

| 分组 | 核心单例 | 职责 |
|---|---|---|
| **基础与键索引** | `Keys`, `Utils`, `Text` | `Keys` 将全部属性/特效/道具字符串键预哈希为 `int`（DJB2，`empty_hash = 5381`），消除运行期字符串哈希开销；`Utils` 封装属性查询门面与几何/输入/随机工具 |
| **局内状态与属性** | `RunData`, `TempStats`, `LinkedStats` | `RunData` 持有 4 玩家槽位的 `PlayerRunData`（天然兼容单人/本地联机），管理永久属性、装备、武器、套装与存档序列化；`TempStats` 与 `LinkedStats` 负责临时与派生属性 |
| **静态资产与规则服务** | `ItemService`, `WeaponService`, `ZoneService`, `ChallengeService`, `EffectBehaviorService`, `EntityService`, `PetService` | 只读配置目录、商店权重刷新、武器最终面板与投射物工厂、关卡波次查询、挂件行为注册 |
| **持久化与进度** | `ProgressData`, `MenuData`, `SkinManager` | 跨局存档（兼容 v1/v2/v3/beta 加载器）、解锁进度、皮肤映射 |
| **平台、联机与输入** | `Platform`, `CoopService`, `InputService`, `CursorManager`, `FocusEmulatorSignal`, `OS_Seaven` | Steam/Epic/GOG/主机适配、多人手柄映射与独立 UI 焦点模拟（`FocusEmulator`） |
| **音频、UI 与诊断** | `SoundManager`, `SoundManager2D`, `MusicManager`, `SoundService`, `UIService`, `PopinManager`, `AnnouncementManager`, `ModLoader`, `DebugService`, `CrashReporter`, `BugReporter` | 音频池、全局 UI 提示、官方 ModLoader 加载管线与崩溃上报 |

### 3.2 模块间解耦的四大设计模式

1. **统一 Effect 写入协议（Command / Modifier 模式）**
   - 位置：`res://items/global/effect.gd`
   - 角色特性、商店道具、升级选项、武器附加特效、套装奖励全部继承自 `Effect`，统一实现 `apply(player_index)` / `unapply(player_index)`。
   - 通过 `StorageMethod` 枚举覆盖全部状态变更模式：
     - `SUM`：数值累加（绝大多数基础属性与计数器）
     - `KEY_VALUE`：按 key 合并累加二元组 `[key_hash, value]`（如每把额外武器加成、静止临时属性）
     - `REPLACE`：覆写默认值并记录 `base_value` 以便撤销（如 Multitasker 将 `weapon_slot` 从 `6` 覆写为 `12`）
     - `APPEND_KEY` / `APPEND_KEY_VALUE`：向列表追加条目
   - **收益**：`RunData` 不关心某条属性来自角色、道具还是武器套装，所有增删、商店预览、撤销（如回收/合成/变异）逻辑完全复用。

2. **数据态 Effect 与运行时 EffectBehavior 分离**
   - 简单数值/标志位写入 `PlayerRunData.effects` 字典即可（零节点开销）。
   - 需要持续碰撞、定时器或视觉表现的复杂机制（如火焰路径 `FireTrailEffectBehavior`、击退光环 `KnockbackAuraEffectBehavior`、诅咒/挖掘点）则通过 `EffectBehaviorService` 注册场景，在单位或战斗场景生成时按条件 `should_add_on_spawn()` 动态挂载为子节点。

3. **实体行为组件化（Composition over Inheritance）**
   - `Entity (RigidBody2D)` → `Unit` → `Player` / `Enemy` / `Pet`，不靠深层继承硬编码逻辑。
   - 移动（`MovementBehavior`）、索敌（`TargetBehavior`）、敌人攻击（`AttackBehavior`）、武器开火（`WeaponShootingBehavior`）全部是挂载在节点树下的可插拔 `Behavior` 组件，通过 `behavior.init(parent)` 注入宿主引用。

4. **场景中介者 + 对象池 + 信号倒置**
   - 战斗主控 `res://main.gd` 统一桥接 `RunData`、`EntitySpawner`、`WaveManager`、`StatsManager`、`FloatingTextManager` 与各 `Player`。
   - 高频对象（玩家子弹、敌人子弹、爆炸、金币、消耗品、粒子）统一走 `Main.get_node_from_pool(pool_id, parent)` 复用节点，以 `scene.get_instance_id()` 或资源路径哈希作为池 ID，避免战斗中频繁实例化/GC 卡顿。
   - 物理碰撞层在 `res://singletons/utils.gd` 中通过位掩码常量严格隔离（`NEUTRAL_BIT = 1`、`PLAYER_BIT = 2`、`ENEMIES_BIT = 4`、`PLAYER_PROJECTILES_BIT = 8`、`ENEMY_PROJECTILES_BIT = 16`、`ITEMS_BIT = 32`、`GOLD_BIT = 64`、`OBSTACLES_BIT = 128`、`PETS_BIT = 512`、`STRUCTURES_BIT = 2048`）。
