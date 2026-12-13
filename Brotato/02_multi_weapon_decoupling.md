# 02. 角色配置多种武器与五层解耦机制

Brotato 支持极具差异化的角色武器机制：
- 常规角色：6 把武器，可近战/远程混搭
- **Multitasker（多面手）**：12 把武器，每多一把武器 `-5%` 伤害
- **One-Armed（独臂）**：仅 1 把武器
- **Bull（公牛）**：0 把武器，靠受击爆炸输出
- **Arms Dealer（军火商）**：每波销毁全部武器
- **禁近战 / 禁远程 / 禁止重复武器 / 锁定当前武器** 等限制

但在源码 `res://entities/units/player/player.gd` 中，**不存在任何针对特定角色或特定武器的 `if/else` 硬编码分支**。这归功于其严谨的 **五层解耦设计**。

---

## 1. 类与对象关系总图

```mermaid
classDiagram
    class CharacterData {
        +Array~Effect~ effects
        +Array~WeaponData~ starting_weapons
        +Array~ItemData~ starting_items
    }
    class PlayerRunData {
        +Array~WeaponData~ weapons
        +Dictionary effects
        +Dictionary active_sets
        +Array active_set_effects
    }
    class WeaponData {
        +String weapon_id
        +Type type
        +Array~SetData~ sets
        +PackedScene scene
        +WeaponStats stats
        +Array~Effect~ effects
        +WeaponData upgrades_into
        +int tracked_value
    }
    class Player {
        +Array~Weapon~ current_weapons
        +WeaponsContainer _weapons_container
        +apply_items_effects()
        +add_weapon(WeaponData, pos)
    }
    class WeaponsContainer {
        +update_weapons_positions(weapons)
    }
    class Weapon {
        +WeaponStats stats
        +WeaponStats current_stats
        +Area2D _range
        +Hitbox _hitbox
        +WeaponShootingBehavior _shooting_behavior
        +attach(pos, idle_angle)
        +init_stats(at_wave_begin)
        +shoot()
    }
    class WeaponShootingBehavior {
        +shoot(distance)
    }

    CharacterData ..> PlayerRunData : apply effects
    PlayerRunData o-- "*" WeaponData : 跨波次持久化持有
    Player ..> PlayerRunData : 开波次读取 weapons
    Player *-- WeaponsContainer
    WeaponsContainer *-- "*" Weapon : 动态实例化 scene
    Weapon ..> WeaponData : 信号回写 tracked_value
    Weapon *-- WeaponShootingBehavior : 组合开火策略
    WeaponShootingBehavior <|-- MeleeWeaponShootingBehavior
    WeaponShootingBehavior <|-- RangedWeaponShootingBehavior
    RangedWeaponShootingBehavior <|-- BoomerangShootingBehavior
    RangedWeaponShootingBehavior <|-- CarbonBowShootingBehavior
```

---

## 2. 第一层解耦：角色武器槽位规则「全数据驱动」

- `CharacterData`（`res://items/characters/character_data.gd`）直接继承 `ItemData` —— **角色在架构上就是一件开局自动装备的道具**。
- `PlayerRunData.init_stats()` 与 `init_effects()`（`res://singletons/player_run_data.gd`）为所有武器规则预置了默认键值：
  - `weapon_slot_hash = 6`（默认总槽位）
  - `max_melee_weapons = 999` / `max_ranged_weapons = 999`（按类型限制槽位）
  - `no_melee_weapons = 0` / `no_ranged_weapons = 0` / `no_duplicate_weapons = 0`
  - `lock_current_weapons = 0` / `destroy_weapons = 0` / `min_weapon_tier = 0` / `max_weapon_tier = 99`
- **以 12 槽位角色 Multitasker 为例**（`res://items/characters/multitasker/multitasker_data.tres`），它仅配置了 3 个 `Effect` 资源文件：
  - `multitasker_effect_0.tres`：`key = "stat_percent_damage"`, `value = 20`, `storage_method = SUM (0)`
  - `multitasker_effect_1.tres`：`key = "weapon_slot"`, `value = 12`, `storage_method = REPLACE (2)`
  - `multitasker_effect_2.tres`：`key = "stat_percent_damage"`, `value = -5`, `custom_key = "additional_weapon_effects"`, `storage_method = KEY_VALUE (1)`
- 商店购买与装备校验全部收口在 `RunData.has_weapon_slot_available()` 与 `can_take_weapon()`（`res://singletons/run_data.gd`）：
  ```gdscript
  func has_weapon_slot_available(shop_weapon: WeaponData, player_index: int) -> bool:
      var effects := get_player_effects(player_index)
      var weapons := get_player_weapons_ref(player_index)
      if get_player_effect_bool(Keys.no_duplicate_weapons_hash, player_index):
          if shop_weapon.weapon_id in get_unique_weapon_ids(player_index):
              return false
      # 校验总槽位 + 近战/远程分类槽位上限
      var max_slots = effects[Keys.max_melee_weapons_hash] if shop_weapon.type == WeaponType.MELEE else effects[Keys.max_ranged_weapons_hash]
      return weapons.size() < effects[Keys.weapon_slot_hash] and nb < min(effects[Keys.weapon_slot_hash], max_slots)
  ```

---

## 3. 第二层解耦：静态配置（`WeaponData`）与运行时节点（`Weapon`）分离

### 3.1 `WeaponData`（纯数据与跨波次载体）
位置：`res://items/global/weapon_data.gd`（继承 `ItemParentData`）

核心字段：
- `weapon_id` / `weapon_id_hash`：同种武器的逻辑标识（不含品阶，如 `"weapon_smg"`，区别于含品阶的 `my_id = "weapon_smg_1"`）
- `type`：`MELEE` 或 `RANGED`
- `sets: Array`：所属武器套装列表（如 `[gun_set_data.tres]`）
- `scene: PackedScene`：战斗时要实例化的武器场景
- `stats: WeaponStats`：不可变基准数值资源（如 `smg_stats.tres`）
- `effects: Array`：该武器独有特效列表
- `upgrades_into: WeaponData`：指向下一品阶 `WeaponData` 的链式指针（二合一升级直接取此字段）
- `dmg_dealt_last_wave`、`tracked_value`：跨波次统计数据

### 3.2 战斗实例化与依赖注入
波次开始生成 `Player` 后，`Player.apply_items_effects()` 遍历 `RunData.get_player_weapons_ref(player_index)`，逐一调用 `Player.add_weapon(weapon: WeaponData, pos: int)`（`res://entities/units/player/player.gd`）：

```gdscript
func add_weapon(weapon: WeaponData, pos: int) -> void:
    var instance = weapon.scene.instance()
    instance.weapon_pos = pos
    instance.stats = weapon.stats.duplicate()        # 独立拷贝，避免同种多把武器互相污染
    instance.weapon_id = weapon.weapon_id
    instance.weapon_id_hash = weapon.get_weapon_id_hash()
    instance.tier = weapon.tier
    instance.weapon_sets = weapon.sets
    instance.is_cursed = weapon.is_cursed

    # 信号倒置：运行时事件反向回写数据层或交由玩家处理
    instance.connect("tracked_value_updated", weapon, "on_tracked_value_updated")
    instance.connect("tracked_value_set", weapon, "on_tracked_value_set")
    instance.connect("wanted_to_break", self, "on_weapon_wanted_to_break")
    instance.connect("wanted_to_spawn_structure", self, "on_weapon_wanted_to_spawn_structure")

    for effect in weapon.effects:
        instance.effects.push_back(effect.duplicate())

    _weapons_container.add_child(instance)
    current_weapons.push_back(instance)
    _weapons_container.update_weapons_positions(current_weapons)
```

**解耦收益**：
- 商店、背包、图鉴、存读档只操作轻量的 `WeaponData`，不触碰任何场景节点。
- 战斗中武器损坏（`wanted_to_break`，如玻璃武器）只需发信号，由 `Player` 负责扣减 `RunData`、重排剩余 `weapon_pos` 与释放节点。

---

## 4. 第三层解耦：槽位空间排布由 `WeaponsContainer` 接管

位置：`res://entities/units/player/weapons_container.gd`

`Player` 不计算武器坐标，而是全权委托给子节点 `$Weapons`（`WeaponsContainer`）：
- **1 ~ 6 把武器**：使用在 `player.tscn` 中手工摆好的锚点（`$One/Attach1` ~ `$Six/Attach6`），确保常规配装在视觉上最具美感。
- **大于 6 把武器（如 Multitasker 的 7 ~ 12 把或 Mod 扩展的任意数量）**：自动切换为极坐标均匀环形排布，半径随数量线性外扩防止重叠：

$$r = 60 + (N - 6) \times 5, \qquad \theta_i = i \cdot \frac{2\pi}{N}, \qquad \text{pos}_i = (r\cos\theta_i,\; r\sin\theta_i)$$

- **握把锚点补偿**：每把武器场景内都有一个 `$Sprite/Attach` (`Position2D`)，挂载时执行：
  ```gdscript
  func attach(attach_to: Vector2, attach_idle_angle: float) -> void:
      position = attach_to - _attach.position
      _idle_angle = attach_idle_angle
  ```
  因此无论武器贴图长短、重心偏左还是偏右，都能精确对准角色环绕槽位。

---

## 5. 第四层解耦：武器完全自治（独立索敌 + 独立冷却 + 错峰防齐射）

位置：`res://weapons/weapon.gd`

`Player` **不会轮询或驱动任何武器的攻击**；每把武器是挂在 `$Weapons` 下的自治个体：

1. **独立索敌区域**：每把武器自带 `$Range`（`Area2D`），碰撞体 `CircleShape2D` 设置了 `resource_local_to_scene = true`，初始化时动态将半径设为 `current_stats.max_range + DETECTION_RANGE (200)`。敌人进入/离开或死亡时更新该武器私有的 `_targets_in_range`，通过 `Utils.get_nearest_no_max()` 按碰撞体最近边缘点锁敌。
2. **独立转向与翻转**：每帧自动根据目标角度或手动瞄准方向旋转，并根据朝向翻转 `sprite.flip_v`，空闲时随角色面向镜像 `_idle_angle`。
3. **独立冷却与多武器错峰抖动**：若玩家装备 6 把同类武器，完全同步开火会导致伤害严重溢出且打击感单一。`get_next_cooldown()` 引入了随武器数缩放的随机扰动：

$$\text{max\_rand} = \min\!\left(\frac{\min(N_{\text{weapons}}, 6) \cdot \text{cd}}{5.0},\; \min(N_{\text{weapons}}, 6) \times 5.0\right)$$

$$\text{next\_cd} \sim \mathcal{U}\!\Big(\max(1,\; \text{cd} - \text{max\_rand}),\; \text{cd} + \text{max\_rand}\Big)$$

---

## 6. 第五层解耦：场景模板继承 + 开火策略组合（Strategy 模式）

观察 `res://weapons/weapon.tscn` 与各具体武器场景（`smg.tscn`、`stick.tscn`、`boomerang.tscn`）：

```text
Weapon (Node2D)                   # 挂 weapon.gd / melee_weapon.gd / ranged_weapon.gd
├── Sprite                        # 武器贴图 + 品质描边 ShaderMaterial
│   ├── Hitbox (Area2D)           # 近战伤害判定盒（远程可禁用）
│   ├── Muzzle (Position2D)       # 枪口 / 诅咒粒子挂点
│   └── Attach (Position2D)       # 握把对齐锚点
├── Tween / Tween_animations      # 位移/旋转动画与暴击闪光
├── Range (Area2D)                # 独立索敌圆（resource_local_to_scene = true）
└── ShootingBehavior (Node2D)     # 【核心扩展点】可替换的开火策略脚本！
```

- **近战 vs 远程的开火逻辑被彻底剥离出 `Weapon` 基类**，转移到 `$ShootingBehavior`（继承自 `WeaponShootingBehavior`）：
  - `MeleeWeaponShootingBehavior`：用 `Tween` 编排前摇后坐 → 开启 `_hitbox` → 突刺（`THRUST`）或弧形横扫（`SWEEP`）→ 收回武器 → 关闭 `_hitbox`。
  - `RangedWeaponShootingBehavior`：按 `nb_projectiles` 循环调用 `WeaponService.spawn_projectile()` 从对象池发射弹丸，触发 `projectile_shot` 信号供 `RangedWeapon` 绑定击杀/命中/暴击回调，并播放枪身后坐力动画。
  - **特殊武器扩展**：回旋镖只需把 `$ShootingBehavior` 换为 `BoomerangShootingBehavior`，碳弓换为 `CarbonBowShootingBehavior`，鞭子/连枷换为 `AnimatedHitboxShootingBehavior` —— **无需改动 `Weapon` 主循环或 `Player`**；而 90% 以上的常规武器甚至完全不需要新建脚本，只需继承 `weapon.tscn` + 填写 `.tres` 数据即可。

---

## 7. 武器套装与数量联动闭环

每当 `RunData.add_weapon()` 或 `after_weapon_removed()` 触发时，系统自动执行一条**全量幂等重算链**（`res://singletons/run_data.gd`）：

```mermaid
flowchart LR
    A["add_weapon / remove_weapon"] --> B["apply / unapply\n武器自身 Effects"]
    B --> C["update_sets()\n撤销全部旧套装 → 重数标签\n→ >=2 时激活阶梯 set_bonuses"]
    C --> D["update_item_related_effects()\n重算 4 类数量加成:\nUnique / Additional / Tier IV / Tier I"]
    D --> E["LinkedStats.reset_player()\n刷新依赖空槽位等联动属性"]
    E --> F["Utils.reset_stat_cache()\n失效缓存并触发面板重算"]
```

- **幂等撤销策略**：`PlayerRunData` 专门保存上一次应用过的 `active_set_effects`、`unique_effects`、`additional_weapon_effects`、`tier_iv_weapon_effects`、`tier_i_weapon_effects`。每次武器栏变化时，**先完整回滚旧条目，再按当前武器数组全量重算并记录新条目**，从根源上杜绝武器合成、回收、波次中损坏导致的属性残留 Bug。
