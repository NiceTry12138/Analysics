# 03. 属性（Stats）计算系统与性能优化管线

Brotato 的属性系统需要同时承载：
- 角色基础属性与「获取倍率修正（Stat Gain）」
- 道具/升级/武器/套装的永久增减与上限裁剪（Caps）
- 战斗中瞬时动态属性（静止、移动、受击、衰减、水坑）
- 跨属性与跨实体联动（如「每 20 金币 +1% 攻速」「每 1 个空武器槽 +X 属性」「每 1 个燃烧敌人 +X 属性」）
- 局内多把武器 + 数十座炮台/宠物的实时面板同步

---

## 1. 三层属性存储与无环派生架构（DAG）

```mermaid
flowchart LR
    subgraph Sources["属性写入来源"]
        S1["角色 / 道具 / 升级\n武器 / 套装 Effects"]
        S2["战斗动态事件\n(静止/移动/受击/衰减)"]
        S3["stat_links 规则\n(GainStatForEveryStatEffect)"]
    end

    subgraph Layers["三层属性字典 (全 int Hash 键)"]
        L1["RunData.effects\n(永久层)"]
        L2["TempStats.player_stats\n(局内临时层)"]
        L3["LinkedStats.player_stats\n(派生联动层, 继承 TempStats)"]
    end

    subgraph Facade["统一查询门面 (Utils)"]
        Gain["× StatGain 修正\n(1 + gain_stat_X / 100)"]
        Sum["Utils.get_stat()\n三层求和"]
        Cache["_stat_caches[player_index]\n按玩家隔离 O(1) 缓存"]
        Cap["Utils.get_capped_stat()\nmin(stat, cap)"]
    end

    S1 --> L1
    S2 --> L2
    S3 --> L3
    L1 -.->|"只读 RunData (+ TempStats)\n绝不读 LinkedStats 防死循环"| L3
    L1 & L2 & L3 --> Gain --> Sum --> Cache --> Cap
```

### 1.1 三层职责与源码对应

1. **永久层：`RunData` / `PlayerRunData.effects`**（`res://singletons/player_run_data.gd`）
   - 存放跨波次持久化的基础属性（如 `stat_max_hp = 10`、`weapon_slot = 6`、`dodge_cap = 60`）与全部效果状态。
   - 所有键均由 `Keys` 单例预哈希为 `int`（DJB2）。
2. **临时层：`TempStats`**（`res://singletons/temp_stats.gd`）
   - 存放仅在当前波次有效的动态属性（如静止加成、移动加成、受击/闪避临时增益、随时间衰减的属性）。
   - 波次开始/玩家死亡时调用 `TempStats.reset()` 清零。
3. **派生联动层：`LinkedStats`**（`res://singletons/linked_stats.gd`，继承 `TempStats`）
   - 专门计算 `GainStatForEveryStatEffect` 写入 `effects[Keys.stat_links_hash]` 的规则：`[target_stat, delta, source_stat, per_n, perm_stats_only]`。
   - 支持的源维度极其丰富：任意基础属性、金币（`materials`）、炮台数（`structure`）、宠物数（`stat_pet`）、燃烧敌人数（`burning_enemy`）、存活敌人数/树数、玩家已损血量百分比（`percent_player_missing_health`）、不同道具数/重复道具数/指定道具数、空武器槽位数（`free_weapon_slots`）。
   - **关键防循环设计**：当 `source_stat` 是另一项属性时，`LinkedStats.reset_player()` 只读 `RunData.get_stat()`（若 `perm_stats_only == false` 则加 `TempStats.get_stat()`），**严禁读取 `LinkedStats` 自身**。从而天然形成两层 DAG，彻底消除「A 联动 B、B 又联动 A」的无限循环。

### 1.2 单项属性最终计算公式

每个属性都支持角色/道具写入对应的倍率修正键 `gain_<stat_name>`（如 `gain_stat_attack_speed`）：

$$\text{Gain}(k) = 1 + \frac{\text{effects}[\text{"gain\_"} + k]}{100.0}$$

查询统一经过 `Utils.get_stat(stat_hash, player_index)`（`res://singletons/utils.gd`）：

$$\text{Stat}_{\text{final}}(k) = \Big(\text{RunData}[k] + \text{TempStats}[k] + \text{LinkedStats}[k]\Big) \times \text{Gain}(k)$$

需要上限裁剪的属性走 `Utils.get_capped_stat()`：

$$\text{Stat}_{\text{capped}}(k) = \min\!\Big(\text{Stat}_{\text{final}}(k),\; \text{effects}[\text{cap\_key}(k)]\Big)$$

受上限约束的 5 项属性：`stat_dodge`（默认上限 `60`）、`stat_max_hp`、`stat_speed`、`stat_crit_chance`、`stat_curse`（其余默认上限 `LARGE_NUMBER`，可被特定角色/道具覆写）。

---

## 2. 武器最终面板 8 步纯函数计算流水线

位置：`res://singletons/weapon_service.gd`（`init_melee_stats` / `init_ranged_stats` / `init_base_stats`）

每把武器在波次初始化或人物属性变化时，**不采用增量修改**，而是以不可变基准 `from_stats` 为输入，纯函数式构造一份全新的 `current_stats`：

| 步骤 | 阶段 | 核心处理逻辑 |
|---|---|---|
| **1** | 基准拷贝 | 创建新的 `MeleeWeaponStats` / `RangedWeaponStats` 并复制基础字段，`scaling_stats` 键名转 `int` 哈希 |
| **2** | 武器类型 & 套装职业加成 | 遍历 `weapon_type_bonus`（按近/远程加成）和 `weapon_class_bonus`（按 `set.my_id_hash` 匹配，例如原始/利刃类武器加基础伤害、攻速、吸血、暴伤；其中百分比伤害累计至 `set_bonus_dmg`） |
| **3** | 武器专属特效 | 处理 `BurningEffect`、`ExplodingEffect`、`WeaponSlowOnHitEffect`、同名武器叠层 `WeaponStackEffect`（如树枝：`stat += value * max(0, same_count - 1)`）、条件倍率 `WeaponDamageMultiplierIfStatEffect`、武器自身属性联动 `WeaponGainStatForEveryStatEffect` |
| **4** | 动态缩放词条注入 | 应用玩家全局 `weapon_scaling_stats`（及宠物兽王特效），将新增的属性缩放权重合并进 `new_stats.scaling_stats` |
| **5** | 攻速与冷却计算 | 结合 `stat_attack_speed + attack_speed_mod` 计算新 `cooldown`（单位：Tick，下限 `2`），同步缩放正攻速下的 `recoil` / `recoil_duration` 与大装填倍率，最后执行最小/最大冷却夹逼 |
| **6** | 伤害缩放与乘区结算 | 先叠加多维 `scaling_stats`（下限 1），再乘以加算合并后的百分比乘区（人物百分比伤害 + 套装百分比伤害 + 爆炸伤害加成） |
| **7** | 暴击 / 精准 / 吸血 / 击退 | 叠加带上限的全局暴击率、额外暴击伤害、精准度、生命窃取，并按正负击退许可与反转开关裁剪 `knockback` |
| **8** | 近战 / 远程特化 | **近战**：吃 **50%** 范围加成（`max_range + stat_range / 2.0`）；**远程**：吃 **100%** 范围加成，并结算多弹丸数、散布、穿透/弹射次数与衰减、弹速随范围成长 |

### 2.1 武器伤害公式

$$D_{\text{scaled}} = \max\!\left(1,\; D_{\text{base}} + \sum_{(s_i, w_i) \in \text{scaling\_stats}} \text{Stat}(s_i) \cdot w_i \right)$$

$$D_{\text{final}} = \max\!\left(1,\; \text{round}\!\Big(D_{\text{scaled}} \times \big(1 + \frac{\text{stat\_percent\_damage}}{100} + \text{set\_bonus\_dmg} + \text{exploding\_dmg\_bonus}\big)\Big)\right)$$

> 说明：当缩放词条为 `stat_levels` 时取玩家等级，为 `stat_evolution` 时取绝对值 `abs(stat)`。套装百分比伤害、人物百分比伤害与爆炸伤害加成处于**同一加算乘区**，避免后期数值爆炸。

### 2.2 攻击速度与冷却周期公式

设总攻速系数 $a = (\text{stat\_attack\_speed} + \text{attack\_speed\_mod}) / 100$（炮台与宠物不吃人物攻速，$a = 0$）：

$$\text{cd}_{\text{final}} = \begin{cases} \max\!\left(2,\; \left\lfloor \dfrac{\text{cd}_{\text{base}}}{1 + a} \right\rfloor\right), & a \ge 0 \\[10pt] \max\!\left(2,\; \left\lfloor \text{cd}_{\text{base}} \cdot (1 + |a|) \right\rfloor\right), & a < 0 \end{cases}$$

**完整出手周期（秒）** = 攻击动画耗时 + $\text{cd}_{\text{final}} / 60$：
- **远程武器**（`res://weapons/shooting_behaviors/ranged_shooting_data.gd`）：动画耗时 $= 2 \times \text{recoil\_duration}$。
- **近战武器**（`res://weapons/shooting_behaviors/melee_shooting_data.gd`）：
  $$\text{range\_factor} = \max\!\left(0,\; \frac{\text{distance}}{\text{clamp}(70 \cdot (1 + a/3),\; 70,\; 120)}\right)$$
  $$\text{atk\_duration} = \frac{\max(0.01,\; 0.2 - a/10) + 0.15 \cdot \text{range\_factor}}{\text{animation\_speed}}$$
  $$\text{total\_anim} = \frac{\text{atk\_duration}}{2} + \text{back\_duration} + \text{recoil\_duration}$$
  > 这也解释了游戏中的经典机制：**近战堆高范围会略微拉长单次挥砍动画时间**，从而稍微降低极限攻速。

---

## 3. 战斗伤害结算与生存公式

| 机制 | 源码位置 | 精确公式与顺序 |
|---|---|---|
| **暴击与一击必杀** | `res://entities/units/unit/unit.gd` | 暴击率判定 + 特殊必暴条件（燃烧必暴/鞭梢必暴）→ 伤害 `round(value * crit_damage)`；触发 `OneShotOnHitEffect` 时直接提至 `max(current_hp, dmg)` |
| **目标条件增伤** | `res://entities/units/unit/unit.gd` | 对高血量/低血量敌人增伤、对燃烧目标非元素增伤、敌人易伤 `EffectBehavior` 累加至 `total_bonus_damage`，乘以 $1 + \text{total\_bonus\_damage}/100$ |
| **敌人护甲** | `res://entities/units/unit/unit.gd` | 线性固定减伤：$\max(1,\; \text{dmg} - \text{armor})$ |
| **玩家护甲（非线性）** | `res://singletons/run_data.gd` (`get_armor_coef`) | 正护甲收益递减，负护甲对称增伤：$$\text{coef} = \frac{10}{10 + |A| / 1.5} = \frac{15}{15 + |A|}$$ 若 $A < 0$ 则承伤系数为 $2 - \text{coef}$，最终承伤 $\max(1, \text{round}(\text{dmg} \times \text{coef}))$ |
| **玩家受击优先级** | `res://entities/units/player/player.gd` | 1) 闪避判定（`randf() < dodge`）→ 2) 护盾抵挡（`_hit_protection` 减 1）→ 3) 护甲减伤 → 4) 无敌帧 `clamp(pct_dmg * max_iframes / 0.15, min_iframes, max_iframes)` |
| **生命再生周期** | `res://singletons/run_data.gd` (`get_hp_regeneration_timer`) | 每回复 1 HP 的间隔（秒，$R > 0$）：$$T_{\text{regen}} = \frac{5.0}{1 + |R - 1| / 2.25}$$ |
| **生命窃取** | `res://singletons/run_data.gd` (`manage_life_steal`) | 每次命中按 `weapon_stats.lifesteal` 概率触发 `lifesteal_effect`（单次固定回 1 HP，双倍吸血回 2 HP），并受玩家 `LifestealTimer` 速率限制 |

---

## 4. 四级节流与分帧预算重算管线

为了在「4 人联机 + 满编武器 + 大量炮台/宠物 + 高频动态属性变化」的极端场景下避免帧率抖动，Brotato 设计了四级节流机制：

```mermaid
sequenceDiagram
    participant Trigger as 属性变更源 (Effect / TempStats / 0.5s Timer)
    participant Cache as Utils._stat_caches
    participant RunData as RunData (_physics_process)
    participant Main as Main
    participant SM as StatsManager (分帧调度器)
    participant Targets as Player / Weapons / Structures / Pets

    Trigger->>Cache: 1. 立即清空对应 player_index 缓存
    Trigger->>RunData: 2. 置位 are_player_stats_dirty[p] = true
    Note over RunData: 同物理帧内多次修改自动合并为 1 次信号
    RunData->>Main: call_deferred("_emit_stats_updated") -> stats_updated(p)
    Main->>SM: reload_stats(player) 入队并记录 enqueue_frame
    loop 每个 _physics_process
        SM->>Targets: 立刻刷新 Player 自身面板
        SM->>Targets: 4. 按队列驻留帧数渐进出队重算 Weapon / Structure / Pet
        Note over SM: 同 filename 非诅咒炮台/宠物复用 structure_cache
    end
```

1. **读缓存（`Utils._stat_caches`）**：每个玩家独立字典缓存，写即清空，读 O(1)。
2. **单帧脏标合批（`RunData._physics_process`）**：通过 `call_deferred("_emit_stats_updated")` 将同一物理帧内来自 `RunData`、`TempStats`、`LinkedStats` 的任意多次变更合并为一次 `stats_updated(player_index)` 信号。
3. **高频外部状态降频（`Main._init_half_second_timers`）**：仅当 `LinkedStats` 检测到玩家存在依赖金币、燃烧敌人数、存活敌人数/树数或已损血量百分比的联动规则时，才启用 0.5 秒定时刷新，且联机模式下按 `0.5 / player_count` 错峰启动。
4. **分帧预算队列 + 模板共享（`res://global/stats_manager.gd`）**：
   - `Player` 本体在当前物理帧立即刷新，确保血量/移速/护甲零延迟生效。
   - 武器、炮台、宠物按队列驻留帧数渐进重算：
     $$\text{allow} \iff (\text{age} > 60) \;\lor\; \left(\text{recalced\_count} < \left\lceil \frac{\text{age}}{8} \right\rceil\right)$$
   - 同场景路径（`filename`）的非诅咒炮台与宠物在单次出队中只调用一次 `reload_data()`，其余同型号实例直接共享 `structure_cache[filename]` / `pet_cache[filename]`。
