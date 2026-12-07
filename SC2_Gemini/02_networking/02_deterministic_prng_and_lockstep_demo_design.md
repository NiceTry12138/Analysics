# SC2 网络同步与帧锁步逆向分析（二）：确定性双库多流 PRNG 与 4 质数周期核心算法

> **逆向基准**：`StarCraft II Versions/Base96242/SC2_x64.exe`（ImageBase `0x140000000`）  
> **独立证据源**：
> - [rz-lockstep-sync-96242.json](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/evidence/rz-lockstep-sync-96242.json)
> - [prng_core.asm](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/02_networking/static_index/prng_core.asm)（`FUN_1401881e0` 217 B + `0x140188830` 120 B）
> - [gameloop_checksum_rng.asm](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/02_networking/static_index/gameloop_checksum_rng.asm)（`0x1406a9540..0x1406a963c` + `FUN_14216e130`）
> - [turret_tick2.asm](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/03_behavior/static_index/turret_tick2.asm) & [weapon_fire_and_acquire.asm](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/03_behavior/static_index/weapon_fire_and_acquire.asm)

---

## 1. 核心发现：双库 × 15 路独立 8 字节 PRNG 架构

在帧同步 RTS 中，最大的确定性杀手之一是**“纯本地表现（UI/特效/视角/音效）意外消费了同步随机数，导致某台客户端的 RNG 序列整体偏移，进而引发全盘 Desync”**。

StarCraft II 通过 **`0x1406a9540`** 族函数实现了极其优雅的**双并行库 × 15 独立流（Dual-Bank × 15 Streams）**隔离设计（**Observed**）：

| 全局符号 | 地址 | 大小 | 语义（Observed） |
| :--- | :--- | :--- | :--- |
| `g_rngInitialized` | `0x1443346a0` | `uint32` | 初始化标志（`InitAllStreams` 写 `1`） |
| `g_rngBankSelect` | `0x1443346a4` | `uint32` | 库选择器：`0` = **Bank 0（同步仿真库）**，非零 = **Bank 1（隔离/非同步库）** |
| **`g_rngBank0[15]`** | `0x1443346a8..0x14433471f` | `15 × 8 B = 120 B` | 主同步流数组，由对局统一 `seed` 初始化（`0x1406a9570`） |
| **`g_rngBank1[15]`** | `0x144334720..0x144334797` | `15 × 8 B = 120 B` | 辅助隔离流数组，固定以 `0` 初始化（`0x1406a9570`） |

### 1.1 Observed：四个管理函数

1. **`GetRandomStream(uint32_t streamId)`（`0x1406a9540`）**：
   ```c
   RngState8B* GetRandomStream(uint32_t streamId) {
       RngState8B* bank = (g_rngBankSelect == 0) ? g_rngBank0 : g_rngBank1;
       return &bank[streamId]; // 步长 8 字节
   }
   ```
2. **`InitAllStreams(uint32_t matchSeed)`（`0x1406a9570`）**：
   - 将 `g_rngInitialized = 1`、`g_rngBankSelect = 0`。
   - 对 `i = 0..14` 调用 `RngSeed(&g_rngBank0[i], matchSeed)`。
   - 对 `i = 0..14` 调用 `RngSeed(&g_rngBank1[i], 0)`。
3. **`IsNonSyncBankActive()`（`0x1406a95f0`）**：返回 `g_rngBankSelect != 0`。
4. **`ReseedActiveBank(uint32_t seed)`（`0x1406a9600`）**：按当前 `g_rngBankSelect` 批量重置对应库全部 15 路流。

### 1.2 Observed：已实证的子系统流 ID

| Stream ID | 调用点 | 用途（Observed） |
| :--- | :--- | :--- |
| **`0x0C` (12)** | `turret_tick2.asm` @ `0x140818a3b` | `CTurret` 待机随机摆动（Fidget）方向：`(nextU32() & 1) * 2 - 1` |
| **`0x0E` (14)** | `weapon_fire_and_acquire.asm` @ `0x1408f411b` | `CWeaponLegacy` 开火后摇随机延迟 `RandomDelayMin..Max` |

> **架构意义（Inferred）**：即使两个子系统都处于同步仿真内，各自独占一路独立的 8 字节流（例如炮塔待机 `0x0C` 不干扰武器攻速抖动 `0x0E`），既降低了跨子系统耦合并发修改时的回放脆弱性，也便于局部确定性调试。

---

## 2. 精确逐指令还原：4 质数周期查表旋转 PRNG（`FUN_1401881e0` & `0x140188830`）

此前常见猜测以为 SC2 使用的是 LCG、Xorshift 或 Mersenne Twister；但直接反汇编 **`FUN_1401881e0`（217 B）** 与 **`0x140188830`（120 B）** 后，我们发现暴雪实现了一种**完全无乘除法、单状态仅 8 字节、周期长达数万亿级别的 4 连续质数查表旋转生成器**！

### 2.1 Observed：8 字节状态布局

```c
typedef struct RngState8B {
    uint32_t accum;        // +0x00: 32-bit 滚动累加器
    uint32_t packedOffsets;// +0x04: 4 个压缩字节偏移 (b3 << 24 | b2 << 16 | b1 << 8 | b0)
} RngState8B;
```

其中 `packedOffsets` 的 4 个字节分别保存指向 `.rdata` 静态 61 项随机噪声表 **`T[0..60]`（地址 `0x142ab91e0`，总长 244 B）** 的 **4 字节对齐偏移**（即 `index * 4`）：

| 字节槽 | 初始种子映射（`0x140188830` Observed） | 步进规则（`FUN_1401881e0` Observed） | 等价元素下标步进 | 周期（质数） |
| :--- | :--- | :--- | :--- | :---: |
| **`b3`** (`>>24`) | `(seed % 47) * 4` *(编译优化为 `(seed + 17*(seed/47)) << 26`，利用 `17 ≡ -47 mod 64`)* | `b3 >= 4 ? b3 - 4 : b3 + 0xB8 (184)` | `i3 = (i3 - 1) mod 47` | **47** |
| **`b2`** (`>>16`) | `(seed % 53) * 4` (`0x35`) | `b2 >= 12 ? b2 - 12 : b2 + 0xC8 (200)` | `i2 = (i2 - 3) mod 53` | **53** |
| **`b1`** (`>>8`) | `(seed % 59) * 4` (`0x3B`) | `b1 >= 24 ? b1 - 24 : b1 + 0xD4 (212)` | `i1 = (i1 - 6) mod 59` | **59** |
| **`b0`** (`&0xFF`) | `(seed % 61) * 4` (`0x3D`) | `b0 >= 28 ? b0 - 28 : b0 + 0xD8 (216)` | `i0 = (i0 - 7) mod 61` | **61** |

### 2.2 Observed：完整等价 C 实现（零误差 1:1 还原）

```c
// 静态噪声表位于 SC2_x64.exe .rdata @ 0x142ab91e0 (61 个 uint32_t)
extern const uint32_t g_sc2NoiseTable[61];

static inline uint32_t rol32(uint32_t v, unsigned s) {
    return (v << s) | (v >> (32u - s));
}

// 对应 0x140188830 (120 B)
void sc2_rng_seed(RngState8B* st, uint32_t seed) {
    st->accum = seed;
    uint32_t b3 = (seed % 47u) * 4u;
    uint32_t b2 = (seed % 53u) * 4u;
    uint32_t b1 = (seed % 59u) * 4u;
    uint32_t b0 = (seed % 61u) * 4u;
    st->packedOffsets = (b3 << 24) | (b2 << 16) | (b1 << 8) | b0;
}

// 对应 FUN_1401881e0 (217 B)
uint32_t sc2_rng_next_u32(RngState8B* st) {
    uint32_t p = st->packedOffsets;
    uint32_t b3 = (p >> 24) & 0xFFu;
    uint32_t b2 = (p >> 16) & 0xFFu;
    uint32_t b1 = (p >>  8) & 0xFFu;
    uint32_t b0 = (p      ) & 0xFFu;

    // 无分支 cmovae 模环回 (周期严格为 47, 53, 59, 61)
    b3 = (b3 >=  4u) ? (b3 -  4u) : (b3 + 0xB8u);
    b2 = (b2 >= 12u) ? (b2 - 12u) : (b2 + 0xC8u);
    b1 = (b1 >= 24u) ? (b1 - 24u) : (b1 + 0xD4u);
    b0 = (b0 >= 28u) ? (b0 - 28u) : (b0 + 0xD8u);

    st->packedOffsets = (b3 << 24) | (b2 << 16) | (b1 << 8) | b0;

    // 4 路表值旋转异或 + 32-bit 滚动累加 (无乘法/无除法!)
    uint32_t mix = rol32(g_sc2NoiseTable[b3 >> 2], 1)
                 ^ rol32(g_sc2NoiseTable[b2 >> 2], 2)
                 ^ rol32(g_sc2NoiseTable[b1 >> 2], 3)
                 ^ g_sc2NoiseTable[b0 >> 2];

    st->accum = (st->accum + mix);
    return st->accum;
}
```

### 2.3 数学特性分析

1. **极大组合周期**：由于 47、53、59、61 是 4 个互质连续质数，4 元索引组合本身的周期为：
   $$47 \times 53 \times 59 \times 61 = 8{,}965{,}109$$
   再与 32-bit `accum` 叠加（只要一个全周期内 `mix` 之和为奇数），总周期可达 $8{,}965{,}109 \times 2^{32} \approx 3.85 \times 10^{16}$，同时每个流仅占用 **8 字节**，全部 15 路流（120 B）可完整放进 2 条 CPU Cache Line！
2. **极佳的低位随机性**：因为 4 路查表值经过 `rol32(..., 1/2/3)` 与 XOR 混合并累加，最低位（`& 1`）与低 12 位（`& 0xFFF`）没有普通 LCG 的低位短周期缺陷，因此 `turret_tick2` 可直接取 `& 1`，`FUN_14216e130` 可直接取 `& 0xFFF`。
3. **跨平台绝对一致**：仅使用无符号 32-bit 加法、位移、旋转与 XOR，在 x86-64 / ARM64 / Apple Silicon / JS `Math.imul`+`>>> 0` 上结果比特级完全相同。

### 2.4 Observed：Q20.12 定点范围映射（`FUN_14216e130`）

`FUN_14216e130`（`0x14216e130..0x14216e179`，73 B）将 32-bit 随机整数映射到 `[min, max]` 定点区间：

```c
// Observed @ 0x14216e13f..0x14216e16b
int32_t sc2_rng_range_fixed(const int32_t range[2], RngState8B* st) {
    int32_t span = range[1] - range[0];               // Q20.12 区间宽度
    uint32_t r   = sc2_rng_next_u32(st);
    int64_t frac = (int64_t)(r & 0xFFFu);             // [0, 4095] / 4096
    return range[0] + (int32_t)((frac * (int64_t)span) >> 12); // signed arithmetic shift
}
```

---

## 3. Clean-Room Lockstep Demo 设计蓝图（面向 Stage 5 集成）

结合 `01_pathfinding`、`03_behavior` 与本专题 `02_networking` 的逆向结论，我们将为 `04_demo_design/sc2_demo/`（Stage 5）落地一套完整的 **Lockstep Turn 引擎 + 录像回放 + 74 维风格分类 Checksum 检验器**：

### 3.1 确定性架构约束（Deterministic Contract）

1. **单一逻辑时钟**：固定 `16 ticks/sec`（`dt = 1/16s`，对应定点 `DT_FIXED = 256`），渲染层仅负责只读插值（Visual Interpolation），绝不回写仿真态。
2. **输入必须经由 Turn Command Queue**：
   - 本地点击（移动、攻击、停火、Shift 队列、建造、兴奋剂）不直接调用 `sim.issueMove(...)`，而是打包成规范化 `NetCommand`：
     `{ playerId, executeTurn, seq, type, unitIds[], xFixed, yFixed, targetId, flags }`
   - 推迟 `turnDelay`（默认 2 个 Turn，每 Turn = 2 Tick，即 4 Tick = 250ms 缓冲，可调为 0 用于单机零延迟）进入 `LockstepTurnBuffer`。
   - **规范排序**：同一 Tick 执行指令前按 `(playerId, seq)` 升序排序，保证不同网络到达顺序在所有客户端执行次序完全一致。
3. **双库多流 PRNG（Clean-Room 4-Prime-Period 实现）**：
   - 在 `combat.js` 中将占位 Xorshift32 升级为 **Clean-Room 4-Prime-Period (`47, 53, 59, 61`) 双库 15 流 PRNG**（使用独立的 Clean-Room 61 项质数混沌表，不拷贝 SC2 `.rdata` 字节），支持 `Bank 0 (Sync)` 与 `Bank 1 (Local UI)` 切换。
4. **分层 Sync Checksum + 历史环形缓冲 + Replay Desync 对比**：
   - 每 Turn 计算分类 Checksum：`[Units, Orders, Weapons, Turrets, Behaviors, Buildings, PRNG]`（每个分类用 CRC-32 折叠），再合成为 32-bit `WorldHash` 与 16-bit `GameSyncValue = (h >>> 16) ^ (h & 0xFFFF)`。
   - 维护 64 帧环形历史缓冲 `GameChecksumsHistory` 与 `SessionChecksumsHistory`。
   - **Replay 录制与一键校验**：录制完整 `{ seed, presetId, commandsByTick, syncCheckpoints }` JSON；回放时在每个 Checkpoint 自动比对本地 vs 录像的 16-bit `GameSyncValue` 及分类数组，支持“故意注入单帧微扰”来演示 Desync 分区与精确定位！
