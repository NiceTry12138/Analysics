# SC2 网络同步与帧锁步逆向分析（一）：Lockstep Turn 接收、74 维 Checksum 体系与 Desync 分区诊断

> **逆向基准**：`StarCraft II Versions/Base96242/SC2_x64.exe`（ImageBase `0x140000000`）  
> **独立证据源**：
> - [rz-lockstep-sync-96242.json](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/evidence/rz-lockstep-sync-96242.json)（REA Rizin 机器级证据）
> - [lockstep_receive_turn_desync.asm](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/02_networking/static_index/lockstep_receive_turn_desync.asm)（`FUN_14136f92e` / `FUN_14136b9af` / `FUN_14136bfac` / `FUN_141371540`）
> - [gameloop_checksum_rng.asm](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/02_networking/static_index/gameloop_checksum_rng.asm)（`FUN_1405609d0` / `FUN_14069fde0`）
> - [weapon_legacy.asm](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/03_behavior/static_index/weapon_legacy.asm)（`FUN_1408f4d80`）
>
> 本文严格区分 **Observed（汇编直接观测）**、**Inferred（基于强结构证据推断）** 与 **Gap（尚未展开的函数边界）**。

---

## 1. 整体架构概览：Turn × GameLoop 双层锁步时钟

StarCraft II 采用经典的**确定性帧同步（Deterministic Lockstep）**架构：所有客户端在完全一致的初始状态与随机数种子下，仅在网络层交换**玩家输入指令（Commands）**与轻量**同步校验值（Sync Checksums）**，本地独立推演完整的 16 Hz（Faster 下约 22.4 Hz）逻辑仿真。

```mermaid
flowchart LR
    A["网络 Turn 包<br/>ReceiveTurn (FUN_14136f92e)"] --> B["分发会话事件<br/>0x1002d / 0x10030 / 0x10031"]
    B --> C["推进 1..N 个 GameLoop<br/>(每个 Turn 涵盖若干逻辑 Tick)"]
    C --> D["实体逐项 CRC-32 哈希<br/>CWeaponLegacy::ComputeChecksum<br/>FUN_1408f4d80 (Slicing-by-4)"]
    D --> E["74 维 EGameSync 分类数组<br/>GameChecksums (0x4A 项)"]
    E --> F["16-bit 折叠 GameSyncValue<br/>(crc >> 16) ^ (crc & 0xFFFF)"]
    F --> G{"Peers / Replay<br/>同步值一致?"}
    G -->|一致| H["写入历史环形缓冲区<br/>GameChecksums / SessionChecksums"]
    G -->|失步| I["Desync.Partition 分组诊断<br/>FUN_14136b9af / FUN_141371540 / FUN_14136bfac"]
```

核心双层时间轴（**Observed**）：
- **Turn（网络指令回合）**：位于 Session 对象 `[session + 0x74]`（初始/大厅 Turn）及历史桶头 `[bucket + 0x00]`。一个网络 Turn 可包含多个仿真 `GameLoop`。
- **GameLoop（确定性逻辑帧 Tick）**：位于 Session 对象 `[session + 0x82bd4]` 与全局 `DAT_143b9d7b0`（见 `FUN_1405609d0` `0x140561e2e`）。

---

## 2. Lockstep Turn 接收与会话事件分发（`FUN_14136f92e`）

### 2.1 Observed：事件掩码与三类核心 Session 事件

`FUN_14136f92e`（`0x14136f92e..0x14136fc27`，761 B）是 `ReceiveTurn` 内部的会话事件分发段：
1. **事件大类过滤**（`0x14136f936..0x14136f943`）：检查 `dword [event + 0x10] & 0xFFFF0000 == 0x10000`；进入时递增重入计数 `[session + 0x80]`，退出时递减。
2. **三类会话级事件分发**：

| Event ID | 对应事件名（日志字符串） | 核心字段偏移 | 失步检测逻辑（Observed） |
| :--- | :--- | :--- | :--- |
| **`0x1002d`** | `CSessionUserLeaveEvent` (`0x142c039b8`) | `userId = byte [ev + 0x28]`<br/>`reason = dword [ev + 0x3c]` | `lea eax, [rcx - 6]; test eax, 0xfffffff7; je` 精确匹配 **`reason == 6` (`DESYNC`)** 或 **`reason == 0x0e` (`CATCHUP-DESYNC`)** |
| **`0x10031`** | `CSessionSetHostEvent` (`0x142c03a38`) | `userId = byte [ev + 0x28]` | 清零 `[session + 0x1364c]`；若 `userId < 16`，写入新房主 `[session + 0x1363d] = userId`、`[session + 0x1363c] = 1` |
| **`0x10030`** | `CSessionOverEvent` (`0x142c03a60`) | `userId = byte [ev + 0x28]`<br/>`reason = dword [ev + 0x3c]` | 若 `reason == 6`，记录 `"ReceiveTurn-CSessionOverEvent-DESYNC"` 并调用 `FUN_14136b6b0(session, userId, "SessionOver", 0)` |

### 2.2 Observed：Desync vs Catchup-Desync 门控差异

在 `0x1002d`（`CSessionUserLeaveEvent`）的失步分支（`0x14136fa3b..0x14136faca`）：
- 首先调用虚函数 `[session]->vfunc[+0x320](session)`。
- **关键区别**：若 `vfunc[+0x320]()` 返回非零 **且** `reason != 0x0e`，会跳过失步记录；而 **`reason == 0x0e`（Catchup-Desync，即重连追帧期间失步）会强制绕过该门控**，以 `"ReceiveTurn-CATCHUP-DESYNC"`（`0x142c039f0`）写入日志并调用 `FUN_14136b6b0(session, userId, "UserLeave", 0)`。
- 记录完成后立即将 `dword [ev + 0x3c] = 0`（`0x14136faca`），使下游游戏层把失步断线玩家按常规离场处理（**Inferred**），避免未处理异常中断剩余玩家的正常对局。

---

## 3. Per-Entity Slicing-by-4 CRC-32 与 74 维 Checksum 体系

### 3.1 Observed：Slicing-by-4 CRC-32 查表哈希（`FUN_1408f4d80`）

每个确定性仿真对象都实现 `ComputeChecksum(this, uint32_t* crc)`。以武器子类 `CWeaponLegacy::ComputeChecksum`（`FUN_1408f4d80`，`0x1408f4d80..0x1408f4ecf`，335 B）为例：
1. 先调用基类 `CWeapon::ComputeChecksum`（`FUN_1408e9eb0`）。
2. 加载位于 `.rdata` **`0x142ab95b0`** 的 **4 KB Slicing-by-4 CRC-32 查表**（与 `FUN_1405609d0` `0x1405610e5..0x140561108` 共享同一组表）：
   - `T0 = 0x142ab95b0`（`+0x000`，256×u32）
   - `T1 = 0x142ab99b0`（`+0x400`，256×u32）
   - `T2 = 0x142ab9db0`（`+0x800`，256×u32）
   - `T3 = 0x142aba1b0`（`+0xc00`，256×u32）
3. 依次将 `CWeaponLegacy` 的 4 个确定性定点字段（`+0x98`、`+0xa0`、`+0xa4`、`+0x9c`，即前摇/后摇/冷却定时器与攻速倍率）按 32-bit 整字喂入 CRC-32：

```c
// Observed 逐指令等价还原 @ 0x1408f4da3..0x1408f4de6
static inline void crc32_fold_u32(uint32_t* crc, uint32_t val32) {
    uint32_t x = (*crc) ^ val32;
    *crc = T1[(x >> 16) & 0xFF]
         ^ T2[(x >>  8) & 0xFF]
         ^ T0[(x >> 24) & 0xFF]
         ^ T3[(x      ) & 0xFF];
}
```

- 初始值 `0xFFFFFFFF` 与终态按位取反 `~crc` 在 `FUN_1405609d0`（`0x1405610c8`、`0x140561115`、`0x140561a03`、`0x140561a74`）及 `FUN_141371540`（`0x141371efc`）中均被直接观测到。
- **Gap**：尚未读取 `0x142ab95b0` 处前 16 字节 `.rdata` 原始值，因此尚未最终确认多项式是 IEEE CRC-32（`0xEDB88320`）还是 CRC-32C（`0x82F63B78`）。

### 3.2 Observed：16-bit 紧凑同步值与 74 维分类校验（`FUN_14136bfac`）

为了兼顾**联机带宽极低**与**失步根因精确定位**，SC2 采用**两级 Checksum 结构**：

1. **一级（在线/录像轻量同步值 `GameSyncValue`，16-bit）**：
   在 `FUN_14136bfac`（`0x14136bfbc..0x14136bfd0`）中，将 32-bit 总校验和折叠为 16-bit：
   ```c
   uint16_t gameSyncValue = (uint16_t)((hash32 >> 16) ^ (hash32 & 0xFFFF));
   ```
   只需 **2 字节**即可随网络包或录像事件（`SGameSyncValueEvent`）周期性广播并比对。

2. **二级（74 维全量分类校验数组 `GameChecksums`）**：
   一旦 16-bit 同步值失配，`FUN_14136bfac`（`0x14136c20c..0x14136c408`）逐项遍历 **`0x4A`（74）个分类**（`cmp r14d, 0x4a` @ `0x14136c3b5`），存储在 `BSN::Array<uint32, 255>`（位于 `[session + 0x95f28]`）中，并通过 `FUN_1404fa590` 反查枚举名（对应 `EGameSync`），精确输出哪一个子系统（单位、武器、导航、触发器、经济、AI 等）最先产生分歧：
   ```text
     <local_u32>  vs.  <recorded_u32>  <EGameSync_CategoryName>
   ```

3. **会话层校验数组（`SessionChecksums`，22 维）**：
   在 `FUN_141371540` 中，除游戏仿真层的 `GameChecksums` 外，还独立维护 **`0x16`（22）个 `uint32` 的 `SessionChecksums`**（存于 `BSN::Array<uint32, 32>`，其中 `[0] = ~[session + 0x82bdc]`，由 `FUN_14135b210` 填充），用于区分是“网络指令流本身不一致”还是“相同指令下本地仿真推演不一致”。

---

## 4. 历史环形缓冲区与 `Desync.Partition` 分区诊断

### 4.1 Observed：Session 对象中的双历史环形缓冲区布局

来自 `FUN_14136b9af` 与 `FUN_141371540` 的直接偏移验证（基址 `session`）：

| 偏移 | 类型 / 步长 | 字段含义（Observed） |
| :--- | :--- | :--- |
| `+0x40 / +0x48` | `BSN::BitArray<16>` | 16 个会话玩家槽位的在线位掩码 |
| `+0x74` | `uint32` | 局初 `SessionLobby.Turn` 编号 |
| `+0x398 / +0x3b0` | `BSN::Array<SUserInitialData, 16>`（步长 **`0x810` B**） | 16 位玩家初始元数据（`+0x00` 为玩家名） |
| `+0x82bd4` | `uint32` | 当前 `GameLoop` |
| `+0x82bdc` | `uint32` | 会话态未取反 CRC 累加器 |
| **`+0x95ec8 / +0x95ed8 / +0x95ee4`** | Ring cap / Turn 桶数组（步长 `0x20` B）/ Head 索引 | **`SessionChecksums` 历史环**：每桶指向步长 **`0x90` (144) B** 的条目数组（`+0x00 GameLoop`, `+0x08 BSN::Array<u32, 32>`） |
| **`+0x95ee8 / +0x95ef8 / +0x95f04`** | Ring cap / Turn 桶数组（步长 `0x20` B）/ Head 索引 | **`GameChecksums` 历史环**：每桶指向步长 **`0x410` (1040) B** 的条目数组（`+0x00 GameLoop`, `+0x04 u16 SyncVal`, `+0x08 BSN::Array<u32, 255>`） |
| `+0x95f28` | `BSN::Array<uint32, 255>` | 当前实时 74 维 `GameChecksums` |
| `+0x96330 / +0x96338` | `uint32` / `Event[]`（步长 `0x18` B） | `Desync Events` 事件表：`{ u8 SessionUserId, const char* Reason, u32 GameLoop }` |

> **遍历顺序（Observed）**：两个环形缓冲区均从 `(head + 1) % cap` 开始按 **最旧 → 最新** 顺序转储为 `Desync.History.GameChecksums.Turn<T>.GameLoop<L>` 与 `Desync.History.SessionChecksums.Turn<T>.GameLoop<L>`，让工程师能够沿着时间线回溯到**失步发生前的精确第一个 Turn 与 GameLoop**。

### 4.2 Observed：16 玩家等价类分区（`Desync.Partition<k>`）

在多人联机（最多 16 槽位）发生失步时，`FUN_14136b9af` 与 `FUN_141371540` 会按每个玩家的 16-bit `GameSyncValue` 将所有在线玩家自动划分为若干个**等价类分区（`Desync.Partition<0>`, `Desync.Partition<1>`, ...）**：
- 分区描述符 `[r12 + 0x08]` 给出唯一分区数 `P`，`word [r12 + 0x0c + k*2]` 给出第 `k` 个分区的 16-bit 同步值代表；
- 内层遍历 `slot = 0..15`，凡在线且 `word [r12->users + slot*0x10] == partitionKey` 的玩家全部归入 `[Desync.Partition<k>:]`。
- 这在跨平台联机（PC vs Mac）排查中极其关键——如果 3 个 PC 玩家全部落在 `Partition0`，而 1 个 Mac 玩家落在 `Partition1`，可立即锁定为跨平台确定性差异（如浮点/指令集/资产差异）。

### 4.3 Observed：跨平台诊断转储与调试开关（`FUN_1405609d0` & `FUN_14069fde0`）

- **`FUN_1405609d0`（8796 B，诊断/崩溃/失步状态转储器）**：按序转储 `DataSource`、`Sources`（`Depth/Data/Full/File/Name`）、`Catalogs`（`0x6d` = 109 个目录校验和）、`ScriptChecksum`（Galaxy 脚本 CRC）、`GameLoop`/`GameTime`/`<LoadGameLoop>`、`ThinkingUnit`（正在思考的单位 Tag 与坐标）、16 槽位 **`PC` vs `Mac` 平台标签**（`bt dword [gamePtr + 0x34], slot` @ `0x140562922`）、`ClientDebugFlags` 以及 `Galaxy Ref Overflow`。
  - *注*：`FUN_1405609d0` 是诊断转储器，并非主仿真 Tick 函数（主 GameLoop Tick 调度器仍标记为 Gap）。
- **`FUN_14069fde0`（854 B，控制台调试开关）**：解析 `"checksum"` 命令（`toggleId = 1`，输出 `"Checksum enabled."` / `"Checksum disabled."`），以及 `"charges"`、`"novictory"` 和 `"ForceOldPathingCalc"`（`toggleId = 0xf`，需 `FUN_14055c940() != 0` 门控）。

---

## 5. 对 Demo 复刻的工程启示

1. **双层校验机制值得原样复刻**：日常每 Tick/每 Turn 只交换或记录 **1 个 32-bit（或折叠 16-bit）总 Hash**；一旦发现失步，再展开**按子系统分类的 Checksum 数组**（如 `[Units, Weapons, Turrets, NavMesh, Orders, PRNG]`）和**最近 N 帧环形历史缓冲**，能秒级定位到底是哪个子系统引入了非确定性。
2. **明确分离 Session 校验与 Game 校验**：分别哈希“本帧输入的规范化指令流”与“仿真后世界状态”，可以一眼区分网络丢包/乱序与本地逻辑 bug。
3. **跨端平台差异隔离**：我们的 JS Demo 全程使用 `Q20.12` 定点整数与整数查表（无 `Math.sin`/`Math.cos`/`Math.sqrt` 参与关键逻辑），天生免疫不同 CPU/浏览器引擎的浮点微小舍入差异。
