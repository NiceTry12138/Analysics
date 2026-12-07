# 目标文件与二进制独立盘点（TARGETS）

> 盘点时间：2026-12-07  
> 目标根目录：`/Volumes/新加卷/StarCraft II`  
> 以下所有哈希、节区大小、信息熵、PE 特征均由本项目独立计算及通过 REA 工具链实测获得。

---

## 1. 可执行文件独立核验表

| 文件路径（相对根目录） | 大小 | 架构 | SHA-256（前 16 位） | `.text` 大小 | `.text` 信息熵 | 静态可分析性 |
|---|---:|---|---|---:|---:|---|
| `Versions/Base96242/SC2_x64.exe` | 65.81 MiB | x86-64 | `232146c510ff4f69` | `0x02a9b000` (42.6 MiB) | **6.468** | **明文（首选主目标）** |
| `Versions/Base96242/SC2.exe` | 53.48 MiB | x86 | `47714e81921ec06d` | `0x02463000` (36.4 MiB) | 6.614 | 明文（次选/对照） |
| `Versions/Base97563/SC2_x64.exe` | 61.99 MiB | x86-64 | `c86a6dd6a9295f30` | `0x02d01000` (45.0 MiB) | **8.000** | 加密/加壳（静态不可直接反编译） |
| `Versions/Base97563/SC2.exe` | 48.23 MiB | x86 | `4d7898b67ff1eb9b` | `0x026b4800` (38.7 MiB) | 8.000 | 加密/加壳 |
| `StarCraft II.exe` | 4.99 MiB | x86 | `530c528fffad928e` | `0x002cfa00` (2.8 MiB) | 6.707 | 明文（仅启动器） |
| `StarCraft II Editor_x64.exe` | 0.40 MiB | x86-64 | `6282c9847bd31cd5` | `0x0000a400` (41 KiB) | 6.353 | 明文（编辑器壳） |

- **主分析目标**：`/Volumes/新加卷/StarCraft II/Versions/Base96242/SC2_x64.exe`
  - 完整 SHA-256：`232146c510ff4f69d83e650a74fb0362fe7962de793aec3363ac871f026ee211`
  - 字节数：`69,003,472` bytes；ImageBase：`0x140000000`
  - `.pdata` 函数边界总数：**219,682**（精确界定几乎所有函数起止 RVA）

---

## 2. 主目标 PE 节区布局（`Base96242/SC2_x64.exe`）

| 节区 | VirtualAddress | VirtualSize | RawSize | 熵值 | Characteristics | 逆向价值 |
|---|---:|---:|---:|---:|---:|---|
| `.text` | `0x00001000` | `0x02a9a94c` | `0x02a9b000` | 6.468 | `0x60000020` (R-X) | 引擎全部 x86-64 机器码 |
| `.rdata` | `0x02a9c000` | `0x010f6988` | `0x010f7000` | 7.081 | `0x40000040` (R--) | 字符串、常量、虚表、RTTI、导入表 |
| `.data` | `0x03b93000` | `0x042a60e8` | `0x00272000` | 1.772 | `0xc0000040` (RW-) | 全局单例与大块 BSS 静态表（如地形数组、A\* 节点池） |
| `.pdata` | `0x07e3a000` | `0x00283998` | `0x00284000` | 7.127 | `0x40000040` (R--) | x64 函数起止 RVA 索引表（219,682 项） |
| `_RDATA` | `0x080be000` | `0x00033a04` | `0x00034000` | 5.802 | `0x40000040` (R--) | 编译器元数据 |
| `.rsrc` | `0x080f2000` | `0x00085d68` | `0x00086000` | 5.341 | `0x40000040` (R--) | 版本资源、图标、清单 |
| `.reloc` | `0x08178000` | `0x000890b4` | `0x00089800` | 5.463 | `0x42000040` (R--) | 基址重定位表 |

---

## 3. 已留存的 REA 原始取证文件（`evidence/`）

1. [pe-hardening-96242.json](evidence/pe-hardening-96242.json)：PE64 头与安全特征（`ImageBase = 0x140000000`，ASLR/NX/HighEntropyVA 开启）。
2. [pe-imports-96242.json](evidence/pe-imports-96242.json)：27 个导入 DLL 全表（含 `WS2_32.dll` 34 项、`WINMM.dll::timeGetTime`、`IPHLPAPI.DLL`）。
3. [rz-navmesh-regions-96242.json](evidence/rz-navmesh-regions-96242.json)：通过 `rea execute-rizin-command` 采集的 `PointPathingIsConnected` (`0x1407970a0`) 与 `FloodFillRegion` (`0x1407852c0`) 反汇编证据。
