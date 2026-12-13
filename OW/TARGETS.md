# 目标安装目录与二进制独立盘点（TARGETS）

> **目标根目录**：`/Volumes/新加卷/Overwatch`  
> **构建信息（`.build.info` / CASC Build Config）**：
> - `Product`: `pro`（`Prometheus`）
> - `Branch`: `kr`（语言标签含 `zhCN text/speech`）
> - `Version`: `2.23.1.0.151752`（`build-name = prometheus-2_23_1_0-151752`）
> - `Build Key`: `b818541a98973a64dec00435dc6a2205`
> - `Root CKey`: `b7223290ae1c3e560a7067099d945617`
> - `Encoding CKey / EKey`: `c865bfb5243ad3d751e0cb6e8ee4a95d` / `c4106cd7bae673c44992bf3cdecc376d`

---

## 1. 全目录 PE 可执行文件与 DLL 清单（共 30 个）

通过 `rea inspect-desktop-application /Volumes/新加卷/Overwatch`（Evidence ID: `ev_414399d9d41b268daad693954fa310501928df81ed420227f2d7821454a4626a`）共扫描 `1,364` 个目录项，识别出全部 `30` 个 PE 模块：

| 分类 | 相对路径 | 角色说明 |
| :--- | :--- | :--- |
| **启动引导** | `Overwatch Launcher.exe` | 32-bit PE32 (4.94 MB)，战网 Bootstrapper 引导器 |
| **核心主程序** | `_retail_/Overwatch.exe` | 64-bit PE32+ (64.44 MB)，Tank 引擎 + Prometheus 客户端主体 |
| **保护/加载器** | `_retail_/Overwatch_loader.dll` | 64-bit PE32+ (9.33 MB)，Blizzard Eidolon / Warden Aegis 运行时解密加载器 |
| **DirectX 12** | `_retail_/D3D12/D3D12Core.dll`<br>`_retail_/D3D12/d3d12SDKLayers.dll` | DirectX 12 Agility SDK 运行时与调试层 |
| **NVIDIA 超分** | `_retail_/nvngx_dlss.dll`<br>`_retail_/sl/nvngx_dlss.dll`<br>`_retail_/sl/nvngx_dlssg.dll`<br>`_retail_/sl/sl.common.dll`<br>`_retail_/sl/sl.dlss.dll`<br>`_retail_/sl/sl.dlss_g.dll`<br>`_retail_/sl/sl.interposer.dll` | NVIDIA DLSS & Streamline 帧生成框架（SL Interposer / DLSS-G） |
| **AMD 超分** | `_retail_/amd_fidelityfx_loader_dx12.dll`<br>`_retail_/amd_fidelityfx_upscaler_dx12.dll`<br>`_retail_/amd_fidelityfx_framegeneration_dx12.dll` | AMD FidelityFX FSR DX12 超分与帧生成 |
| **Intel 超分** | `_retail_/libxess.dll` | Intel XeSS 超分辨率库 (77.80 MB) |
| **音视频中间件** | `_retail_/bink2w64.dll`<br>`_retail_/vivoxsdk.dll` | RAD Bink 2 视频播放器 + Vivox 队内语音 SDK |
| **嵌入式浏览器** | `_retail_/BlizzardBrowser/BlizzardBrowser.exe`<br>`_retail_/BlizzardBrowser/libcef.dll` (254.58 MB)<br>`_retail_/BlizzardBrowser/chrome_elf.dll`<br>`_retail_/BlizzardBrowser/libEGL.dll`<br>`_retail_/BlizzardBrowser/libGLESv2.dll`<br>`_retail_/BlizzardBrowser/d3dcompiler_47.dll` | 独立 CEF 浏览器子进程，用于商城/活动/WebView 模态页 |
| **崩溃上报** | `_retail_/ErrorReporting/x64/CrashMailer_64.exe`<br>`_retail_/ErrorReporting/x64/dbghelp.dll`<br>`_retail_/ErrorReporting/x64/msdia100.dll`<br>`_retail_/ErrorReporting/x64/msvcp100.dll`<br>`_retail_/ErrorReporting/x64/msvcr100.dll`<br>`_retail_/ErrorReporting/x86/BlizzardError.exe` | 独立崩溃采集与符号上报进程 |

---

## 2. 核心三大 PE 二进制深度测绘（REA 实证）

### 2.1 `Overwatch.exe`

- **SHA-256**：`e357f910ed896789c4b5a45325eced5b18ac04f955d1ac2e863a56781bd3738e`
- **基本属性**：PE32+ (AMD64)，`64,438,992` bytes，ImageBase `0x140000000`，编译时间 `2026-07-16 22:28:42 UTC+8`，MSVC Linker `14.44`
- **PDB 路径**：`D:\Madness\production\Worker\2_23_1_0\_Bin\Overwatch.pdb`
- **安全特性**（`ev_f8444f20...`）：`DYNAMIC_BASE`、`HIGH_ENTROPY_VA`、`NX_COMPAT`、`IMAGE_GUARD_CF_INSTRUMENTED`、Authenticode 签名存在、Debug Directory 存在
- **导入表**（`ev_4013a262...`）：
  - **普通导入仅 1 项**：`Overwatch_loader.dll` Ordinal `#1`（IAT VA `0x142e502c0`）
  - **延迟导入 2 项**：`dbghelp.dll` (`MiniDumpWriteDump`, `EnumerateLoadedModules64`)
- **入口点与 TLS 回调**（`ev_e4281598...` / `ev_34775f0a...`）：
  - OEP：`0x14265a4f8`（静态反汇编为加密乱码）
  - 3 个 TLS 回调：`0x14265a50c`、`0x14265ac38`、`0x1426b1670`（均位于加密的 `.text` 内）
- **`.pdata` 异常展开表**：包含 **`197,039`** 个有效 `RUNTIME_FUNCTION` 条目，覆盖 `43,850,373` 字节代码（平均函数长度 `222.5` 字节）

| 节区名 | 虚拟地址 (RVA) | 虚拟大小 | 原始大小 | Shannon 熵值 | 分段采样熵 `[0%,25%,50%,75%,95%]` | 静态可读性 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `.text` | `0x00001000` | `0x02e4e3ac` | `0x02e4e400` (46.3 MB) | **`7.9998`** | `[8.00, 8.00, 8.00, 8.00, 8.00]` | **全量加密（不可静态反汇编）** |
| `.rdata` | `0x02e50000` | `0x008ee424` | `0x008ee600` (8.9 MB) | `6.3164` | `[4.23, 3.92, 1.60, 4.34, 6.16]` | **明文（含 145,316 字符串 + 虚表集群）** |
| `.data` | `0x0373f000` | `0x00c9557c` | `0x0031c400` (3.1 MB) | `4.5290` | `[6.71, 6.23, 1.16, 3.08, 2.29]` | **明文（含 STU 反射表 + 位打包表）** |
| `.pdata` | `0x043d5000` | `0x00241434` | `0x00241600` (2.3 MB) | `7.0265` | `[6.05, 6.51, 6.11, 6.53, 6.43]` | **明文（197,039 函数边界）** |
| `_RDATA` | `0x04617000` | `0x000202e0` | `0x00020400` (129 KB) | `6.0051` | — | 明文 |
| `.rodata` | `0x04638000` | `0x00001260` | `0x00001400` (5 KB) | `5.5017` | — | 明文 |
| `.rsrc` | `0x0463a000` | `0x0000d0b0` | `0x0000d200` (52.5 KB) | `5.8292` | — | 明文（资源） |
| `.reloc` | `0x04648000` | `0x000a87ec` | `0x000a8800` (674 KB) | `5.4664` | — | 明文（基址重定位） |

### 2.2 `Overwatch_loader.dll`

- **SHA-256**：`b08d5e28000a3668315e8900b43c654780d96ecfeb58e82e3bcf6a0fcdaad6ae`
- **基本属性**：PE32+ (AMD64)，`9,334,480` bytes，ImageBase `0x180000000`，编译时间 `2026-04-02 04:17:56 UTC+8`
- **PDB 路径**：`D:\Jenkins\workspace\eidolon-generator_main\pro_retail_workspace\__build\vs2022\RelWithDebInfo\loader.pdb`
- **导出表**（`ev_00975bff...`）：
  1. Ordinal `#1`: `eidolon_run` @ `0x180071da0` —— REA 反汇编（`ev_14866437...`）证实其仅含一条 `ret` 指令（作为导入锚点触发 `DllMain`），紧随其后（`0x180071db0`）为 MBA 混淆的初始化/解密例程。
  2. Ordinal `#2`: `g_warden_aegis_crash_callback_export` @ `0x1804db098` —— Warden Aegis 反作弊崩溃回调导出。
- **关键自定义节区**：`.eid`（`0x180540000`，原始大小 `0x428000` = `4.15 MB`，熵值 `7.5041`），存放 Eidolon 加密元数据、重定位/IAT 修复信息与密钥材料。
- **导入表**（`ev_28562a85...`）：30 个 DLL（每个仅显式导入 1 个代表函数，如 `BCryptDecrypt`、`LdrLockLoaderLock`、`AcquireSRWLockExclusive`、`D3D11CreateDevice`、`RegOpenKeyExW`、`SfcIsFileProtected` 等），且所有 IAT 指向同一槽位 `0x1804aca28` —— 典型保护壳“伪装导入+动态解析”特征。

### 2.3 `Overwatch Launcher.exe`

- **SHA-256**：`f597bb8d6254d7dddf6b86a49a7a085369745d79155bc09b125074c232a33cb2`
- **基本属性**：PE32 (i386, 32-bit)，`4,942,968` bytes，ImageBase `0x00400000`，编译时间 `2023-08-04 09:40:15 UTC+8`
- **PDB 路径**：`D:\BuildServer\bna-2\work-git\bootstrapper-repository\src\Release\Bootstrapper.pdb`

---

## 3. CASC 资产存储盘点（`data/casc/`）

通过只读解析 `data/casc/data/*.idx`（16 个桶）与 BLTE 压缩流，确认如下数据规模与加密状态：

- **本地 CASC 索引总条目数**：**`960,298`** 条（跨 `data.000`..`data.XXX`，总磁盘占用 ~205 GB）。
- **`encoding` 文件**（EKey `c4106cd7bae673c44992bf3cdecc376d`）：BLTE 明文/Zlib 解压成功，解压大小 `103,599,614` bytes。
- **`root` 清单**（CKey `b7223290...` -> EKey `5439d406dbf744f0a579703746dea06f`）：BLTE 解压成功（`40,417` bytes），包含 `279` 个条目（含客户端二进制、`Manifest/*.cmf`、`Manifest/*.trg`）。
- **核心 Tank 资产清单（KR + zhCN）**：
  - `Win_SPWin_RKR_EExt.cmf`（`35,364,640` bytes，魔数 `\x1bfmc` = **CMF v27**，Build `151293`）：头部记录 **`1,219,224`** 个资产数据条目与 `354` 个包条目；头部后载荷熵值 `7.9972`（加密）。
  - `Win_SPWin_RKR_LzhCN_text_EExt.cmf`（`3,416,976` bytes，CMF v27）：头部记录 **`117,825`** 个简体中文文本资产条目；载荷熵值 `7.9972`（加密）。
  - `Win_SPWin_RKR_EExt.trg`（`46,803,080` bytes，魔数 `\rtrg` = **TRG v13**，Tank Resource Graph 资产依赖图）：载荷熵值 `7.9970`（加密）。
- **数据块抽样**：对 `data.000` 前 8 MB 的 BLTE 块头抽样显示 `Z` (zlib) 与 `N` (raw) 块直接可读，未在 BLTE 层整体加密，但索引映射关系受 CMF v27 / TRG v13 加密保护。
