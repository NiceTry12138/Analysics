# 02 ECS 架构实证与全项目运行驱动机制

> **核心结论**：Overwatch 并非“所有玩法都写死在 C++ System 里”的传统朴素 ECS，而是 **「多世界 `EntityAdmin` 隔离的纯数据 ECS + 全反射 `STU`（7,444 类 / 45,207 字段）数据层 + 位打包增量同步（2,054 结构体）+ 确定性 `CommandFrame` 回滚循环 + `Statescript` 节点状态机」** 共同构成的工业级 FPS 架构。

---

## 1. REA 二进制静态实证：Overwatch 的 ECS 架构指纹

尽管 `Overwatch.exe` 的 `.text` 已加密，但 `.rdata` 与 `.data` 中留存了极其完整的运行时数据结构，直接证明了 Overwatch ECS 的落地方式与工程规模：

### 1.1 多世界隔离：`ClntLive` / `ClntReplay` / `ClntGlobal`

在 `.rdata` `0x142ea2698..0x142ea26b8` 连续出现三个世界实例标识字符串：
- **`ClntGlobal`**（`0x142ea26b8`）：全局常驻 ECS 世界，承载大厅、商城、社交与战网连接管理。`.rdata` 中观测到的 `StoreSystem_C`、`LobbySystem_C`、`NetworkEventSystem_C`、`ClientLobbyMessageSystem_C` 即是挂载于客户端世界的 `_C`（Client-only）系统。
- **`ClntLive`**（`0x142ea2698`）：实时对战 ECS 世界，承载对局内全部英雄、投射物（`ecProj`）、护盾、机关实体与本地预测模拟。
- **`ClntReplay`**（`0x142ea26a8`）：回放 / 死亡回放 / 全场最佳（PotG）专用 ECS 世界。因为所有组件状态与单例（物理世界、时间、规则变量）均封装在各自的 `EntityAdmin` 内，客户端可以无缝并行或切换运行 `ClntReplay`，而不污染 `ClntLive` 的实体池（实证字段：`commandframe`、`tickMS`、`stepMS`、`keyframes`、`chunks`、`fastforward`）。

### 1.2 实体分离与变量分层实证

- **轻量实体句柄**：`teEntityID`（`0x1432bbef0`）作为 `teStructuredData` 的基础内置值类型存在，说明 Entity 本质上只是一个轻量 ID，而非庞大面向对象继承树节点。
- **组件前缀与系统后缀**：
  - 组件：`ecProj`（`0x14302f420`，`(ecProj: %08x) (f: %.3f) (fR: %.3f) ...`）体现 `ec*`（Entity Component）命名体系；
  - 系统：`StoreSystem_C` / `LobbySystem_C` / `NetworkEventSystem_C` 体现 `*_C`（Client System）命名约定（对应服务端 `*_S` 与双端共享的逻辑系统）。
- **Singleton Admin + Controller/Body 实体分离**：在 `game/Core/Utilities/Protobuf/CustomGame.proto`（`0x1434f9880..0x1434fa300`）中直接观测到以下核心字段：
  - `globalAdminVars` —— 直接印证 **挂在 `EntityAdmin` 上的全局单例状态（Singleton Component）**；
  - `controllerVars` —— 对应 **玩家控制器实体（Player Controller Entity）**，跨英雄切换持续存活；
  - `bodyVars` / `allHeroBodyVars` —— 对应 **英雄躯体实体（Hero Body Entity）**，随死亡或换英雄销毁重建。

### 1.3 虚表聚类与反射表量化实证（`.rdata` & `.data`）

通过对 `Overwatch.exe` `.rdata` 中全部指向 `.text` 的 64-bit 指针进行共享基类方法聚类，以及对 `.data` 固定步长结构体进行扫描，测得如下精确结构规模：

| 二进制观测结构 | 地址范围 | 精确规模 | 内存结构特征 | 在 ECS / Tank 中的角色 |
| :--- | :--- | :--- | :--- | :--- |
| **`STUInstance` 19 槽虚表族** | `.rdata` `0x142e9eb58..0x1432b90a0` | **`7,444` 个派生类** | 步长 `0x98`（19×8B）；槽位 5/6/8/9/16/17 恒指向同一组基类方法（`0x1421659c0` 等） | Tank 全反射数据对象体系：涵盖所有实体蓝图（`003`）、组件配置（`STUEntityComponent`）、Statescript 节点（`006`）、`ConfigVar` 表达式与英雄/技能资产 |
| **STU 字段哈希元数据表** | `.data` `0x14373f1c8..0x143a594c8` | **`45,207` 条记录** | 步长 `0x18`（24B），首 DWORD 恒为 `0x01000007` + 32-bit 哈希 + 索引（均值 `6.07` 字段/类） | 编译期生成的 STU 字段反射目录（零售版剥离明文，仅在 `CompilerIDFilter` / `FieldAttributeKey*` 等极少数元数据处留存字符串） |
| **位打包反射/同步结构表** | `.data` `0x143783d90..0x143a53d18` | **`2,054` 组结构体 / `12,708` 字段** | 每字段 `0x30`（48B），以 `0x142e9c200` 开头，含类型枚举（`0..15`）、结构内偏移、字节大小、子结构指针及 **位宽（`1 / 32 / 64 / 128 / 224 bit`）**，组尾以 `0x11` 终止 | 网络快照增量压缩（Bit-packed Delta Compression）、组件状态序列化与 JAM 消息的声明式反射 Schema |
| **重型运行时多态族 A** | `.rdata` `0x142f67b88..0x1432b1ca0` | **`483` 个派生类** | 步长 `0x1c8`（**57 个虚函数槽**），共享 `0x1420f26e0` 等 5 个基类方法 | 高度对应拥有完整生命周期钩子的重型运行时组件/状态节点族（初始化、Tick、快照应用、回滚、事件响应、销毁） |
| **运行时多态族 B / C / D / E** | `.rdata` `0x142eaa560..0x1432bc1b8` | **`2,189` / `1,786` / `966` / `663` 类** | 分别具有 `15` 槽（`0x78`）、`7` 槽（`0x38`）、`9` 槽（`0x48`）、`12` 槽（`0x60`） | 对应 Statescript 节点求值器（`ConfigVar`）、事件处理器、ECS Component/System 及网络消息处理器家族 |

---

## 2. Overwatch 如何用 ECS 驱动整个项目运行

结合上述 REA 二进制实证与暴雪官方 GDC 架构披露（Timothy Ford 2017《Overwatch Gameplay Architecture and Netcode》、Dan Reed 2018《Networking Scripted Weapons and Abilities in Overwatch》），Overwatch 驱动整个游戏运行的核心机制可归结为 **四条硬原则 + 一条确定性主循环**：

### 2.1 四条核心 ECS 工程原则

1. **组件零逻辑、系统无状态（Strict Data/Logic Separation）**：
   - `Component` 只存纯数据，严格划分 **模拟状态（Simulation State，参与 `2,054` 组位打包快照同步与预测回滚）** 与 **本地表现状态（Presentation State，仅客户端渲染/音频插值使用）**。
   - `System` 不持有跨帧业务状态，只声明其依赖的 Component Tuple 与 Singleton，按确定的拓扑顺序运行。
2. **用 Singleton Component 彻底消灭全局变量**：
   - 物理世界（`Domino dmWorld`）、全局规则（`globalAdminVars`）、输入队列、帧时钟、伤害/事件中转缓冲全部作为 **Singleton Component** 挂载在对应的 `EntityAdmin` 上。
   - 这使得主程序可以在同一进程内同时维护 `ClntGlobal`、`ClntLive`、`ClntReplay` 三个独立世界，甚至支持服务端单进程多实例与客户端毫秒级切换死亡回放。
3. **实体组合与拆分（Composition over Inheritance）**：
   - 任何可交互对象（英雄、屏障盾牌、炮台、投射物 `ecProj`、伤害区 `Damage Zone`、运载目标）均由一个 `003` STU 实体蓝图装配若干组件而成。
   - 玩家本身被拆为 **Controller Entity** 与 **Body Entity**（再关联武器/护盾等子实体），使“换英雄”、“阵亡观战”、“操控 D.Va 机甲/小D.Va”、“操控狂鼠轮胎”本质上只是切换 Controller 绑定的受控 Body `teEntityID`。
4. **ECS 之上架设 `Statescript` 作为玩法编排大脑**：
   - 纯 ECS 擅长批处理规则统一的系统（移动、物理、生命值、同步），但不擅长表达数十位英雄上百种高度异构的技能状态流转。
   - Overwatch 为实体挂载 **`StatescriptComponent`**，由 **`StatescriptSystem`** 在 ECS 主循环内统一推进基于 STU 资产构建的节点图（资产 `006`，在二进制中留下 `Unknown Statescript Event` 分发入口及数千个 `STUInstance` 节点类）。
   - **分工极其清晰**：`Statescript` 决定“何时进入某状态、向哪个组件写入修饰器、何时生成投射物/触发伤害”；底层 `ECS System` 负责把这些数据变化确定性地结算为位移、碰撞、扣血与网络同步。

### 2.2 端到端单帧驱动流程（`CommandFrame` + 预测回滚）

结合实证中的 **`High Tick Input Thread`**、**`NetThread`**、**`FRAMETRANSPORT`**、**`commandframe`**、**`stepMS`（62.5 Hz / 16 ms 固定模拟步长）**、**`Domino dmWorld`** 与 **`Job Manager`**，客户端每一帧的驱动链路如下：

```mermaid
sequenceDiagram
    participant Input as High Tick Input Thread
    participant Net as NetThread (FRAMETRANSPORT)
    participant Admin as EntityAdmin (ClntLive)
    participant Sys as Ordered ECS Systems
    participant SS as StatescriptSystem
    participant Phys as Domino Physics (dmWorld)
    participant Pres as Render / Audio (pm_dx12 + Wwise)

    Input->>Admin: 1. 采集高频键鼠输入 -> 写入当前 CommandFrame 输入缓冲
    Net->>Admin: 2. 接收服务端权威增量快照 (位打包反射解包)
    alt 本地预测状态与服务端权威快照存在偏差 (Misprediction)
        Admin->>Admin: 3. Rollback: 将所有参与预测的 Component 回滚至权威帧快照
        loop 重演 [确认帧 + 1 .. 当前帧] (Re-simulation)
            Admin->>Sys: 按固定拓扑顺序执行核心模拟 Systems (stepMS = 16ms)
            Sys->>SS: 推进 Statescript 图 (技能前摇/Buff/冷却/状态修饰)
            Sys->>Phys: 执行 Domino 确定性物理步进 (dmSweep / dmContact)
        end
    end
    Admin->>Sys: 4. 推进当前 CommandFrame 的完整 System 管线
    Note over Sys: Input -> Statescript -> Movement -> Projectile(ecProj) -> Combat/Damage -> Health -> Cleanup
    Sys-->>Pres: 5. 生成表现层插值快照 -> Job Manager 并行分发 pm_dx12 渲染与 Wwise 音频任务
```

### 2.3 系统执行的确定性拓扑序（典型一帧管线）

为了保证重演（Re-simulation）与客户端/服务端双端一致，单帧 `CommandFrame` 内主要 ECS System 遵循严格的有向无环依赖顺序：
1. **输入与网络应用层**：解析本地输入命令与服务端确认快照，必要时触发回滚重演。
2. **决策与规则层（`StatescriptSystem` & `Workshop/PBCGLogic`）**：响应按键/事件触发技能状态机，更新组件上的活跃修饰器（Modifier）、状态标记（Status Flags）与实体生成请求。
3. **移动与物理层（`MovementSystem` + `Domino dmWorld`）**：聚合移动速度与强制位移覆盖（冲锋/击退/盾击），执行胶囊体扫掠（`dmSweep`）与碰撞解析。
4. **投射物与命中检测层（`ProjectileSystem / ecProj` + Hitscan）**：推进弹道、触发射线检测（服务端叠加延迟补偿回溯）与 `Damage Zone` 区域判定。
5. **战斗与生命值结算层（`CombatSystem` / `HealthSystem`）**：统一消费本帧产生的 `DamageEvent` / `HealEvent`，按血池层级扣血、触发护甲减伤、更新大招充能与击杀广播。
6. **表现与同步层**：客户端做渲染插值（`pm_dx12` + `Enlighten`）与空间音频（`Wwise`）；服务端通过 `2,054` 组位打包反射元数据对脏组件字段做 Delta 压缩下发。
