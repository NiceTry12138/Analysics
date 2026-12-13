# 01 项目结构、运行时保护与模块设计

> **证据基础**：基于 REA (`rea@6.10.1`) 对 `Overwatch.exe`（`173,213` 条提取字符串 / `27,236` 条可读字符串，Evidence ID: `ev_34cf3884...`）、`Overwatch_loader.dll`（`ev_00975bff...`, `ev_14866437...`）及安装目录（`ev_414399d9...`）的静态逆向分析。

---

## 1. 客户端运行态边界与 Eidolon 启动加载链

Overwatch 客户端采用 **「引导器 + 反作弊壳加载器 + 加密主进程 + 独立辅助子进程」** 的多进程与分域架构：

```mermaid
flowchart LR
    Launcher["Overwatch Launcher.exe (32-bit Bootstrapper)"] -->|"拉起主进程"| OS["Windows PE Loader"]
    OS -->|"映射 Overwatch.exe (唯一 IAT 导入 Ordinal #1)"| Loader["Overwatch_loader.dll (Eidolon / Warden Aegis)"]
    Loader -->|"DllMain 抢先执行 + .eid (4.15MB) + BCryptDecrypt"| Decrypt["解密 Overwatch.exe .text (46.3MB) 并重建真实 IAT"]
    Decrypt -->|"移交控制权"| TLS["TLS Callbacks (3个) -> OEP 0x14265a4f8"]
    TLS -->|"初始化 Tank 引擎与多世界 ECS"| Worlds["ClntGlobal / ClntLive / ClntReplay"]
    Worlds -.->|"WebView IPC 桥接"| CEF["BlizzardBrowser.exe (libcef.dll 254MB)"]
    Loader -.->|"Warden Aegis 崩溃回调"| Crash["ErrorReporting/CrashMailer_64.exe"]
```

- **为什么主程序仅导入 `Overwatch_loader.dll` 的 Ordinal `#1`？**
  - REA 反汇编 `Overwatch_loader.dll!eidolon_run`（`0x180071da0`）发现该函数本身仅为单字节 `ret`。它的真正工程目的是作为静态 PE 导入锚点，强制 Windows PE 加载器在执行 `Overwatch.exe` 的任何 TLS 回调或入口代码之前，先完成 `Overwatch_loader.dll` 的映射并触发其 `DllMain`。
  - `Overwatch_loader.dll` 在 `DllMain` 阶段完成 `.text` 的运行时解密（按需或整段解密）、真实 IAT 解析以及 Warden Aegis 反作弊环境初始化，从而阻止离线静态反编译工具直接恢复游戏逻辑代码。

---

## 2. 源码构建树与分层模块设计（REA 静态实证）

通过提取 `Overwatch.exe` `.rdata` 中残留的编译路径（`D:\Madness\production\Worker\2_23_1_0\...` 与 `D:\DEV\Prometheus\...`）、`::` C++ 命名空间符号、`te*` / `dm*` / `pm_*` 引擎前缀及第三方库 RTTI，可清晰还原出 Overwatch 的三层模块架构：

```mermaid
flowchart TD
    subgraph GameLayer["游戏业务层 (game/ & Pro)"]
        Worlds["ECS 多世界管理: ClntGlobal / ClntLive / ClntReplay"]
        ClientSys["Client Systems: StoreSystem_C / LobbySystem_C / NetworkEventSystem_C / ClientLobbyMessageSystem_C"]
        Gameplay["玩法核心层: Statescript 状态图 / ecProj 投射物 / Damage Zone / talentAndPerkCollections / Workshop (PBCGLogic)"]
        WebBridge["UI 与 CEF 网页桥接: HUD / HeroGallery / openCheckout / navigateToHeroSkin"]
    end

    subgraph EngineLayer["Tank 自研引擎核心 (Tank/ & te*)"]
        STU["teStructuredData (STU 全反射与序列化): 7,444 类 / 45,207 字段"]
        ECS["ECS 内核: teEntityID / Component (ec*) / System / EntityAdmin Singleton"]
        JobSys["多线程调度: Job Manager / High Tick Input Thread / Frame Worker / AIO Thread / NetThread"]
        Domino["Domino 确定性物理引擎 (dm*): dmWorld / dmBroadPhase / dmDynamicTree / dmSweep / dmGJKCache / dmSATCache"]
        Render["Tank/Render + pm_* 渲染 HAL: pm_dx12 / pm_dx11 / pm_dxgi / pm_nvidia"]
        Streaming["CASC / TACT 流式资源系统: CMF v27 (1,219,224 资产) / TRG v13 / teStreamingTextureBudgt"]
    end

    subgraph Middleware["公共基础与第三方中间件 (Blizzard/ & 3rdparty/)"]
        Net["Blizzard/bsNetwork + teJam* RPC + Battle.net BGS Protobuf + ProTelemetry (10 域)"]
        Audio["Audiokinetic Wwise 2022 (AK/CAkLEngine/CAkStochasticReflectionEngine) + DolbyWwiseFX + VivoxSDK"]
        GI["Geomerics Enlighten 实时全局光照 (Tank/Render/Enlighten/teEnlightenSystem.cpp)"]
        Upscale["超分与低延迟: NVIDIA Streamline/DLSS/DLSS-G/Reflex + AMD FSR/AGS + Intel XeSS"]
        CoreLibs["通用基础库: Protobuf / SQLite3 / RapidJSON / OpenSSL / libcurl / Bink2 / Steamworks"]
    end

    GameLayer --> EngineLayer
    EngineLayer --> Middleware
```

### 2.1 从编译路径还原的仓库顶级目录结构

在 `.rdata` 中观测到的真实构建树根目录为 `D:\Madness\production\Worker\2_23_1_0\`，下辖以下明确的一级模块：

```text
D:\Madness\production\Worker\2_23_1_0\
├── Tank\                                  # 自研 Tank 跨平台游戏引擎 (te* 前缀)
│   └── Render\Enlighten\                  # teEnlightenSystem.cpp / teEnlightenUpdateManager.cpp / teEnlightenCoreData.cpp
├── game\                                  # Overwatch (Prometheus) 游戏业务层
│   ├── Core\Utilities\Protobuf\           # CustomGame.pb.cc (自定义规则/地图工坊/四级变量作用域)
│   └── BNetCommon\Protobuf\               # Presence.pb.cc / Authentication.pb.cc
├── ProTelemetry\generated_protos\Client\  # 10 大客户端遥测模块 (Engine/Network/Replay/Store/UX/World/...)
├── Blizzard\bsNetwork\src\                # bsConnectionNetSelect.cpp (暴雪底层网络传输库)
├── _Generated\telemetry-sdk-cpp\          # 遥测 C++ SDK
├── 3rdparty\                              # Battle.net.client (BGS) / Battle.net.labs (Voice) / protobuf / EnlightenSDK / ...
└── _Bin\Overwatch.pdb                     # 构建产物符号目录
```

---

## 3. 各核心子系统设计要点与二进制证据

| 子系统 | 二进制实证锚点（VA / 符号） | 核心设计特征 |
| :--- | :--- | :--- |
| **Tank 反射与基础类型 (`te*`)** | `0x1432b93f8` `teStructuredData`<br>`0x1432bae88..0x1432bc0c8` `teVec2/3/3A/4`, `teMtx43A`, `teQuat`, `teColorRGB/A`, `teUUID`, `teEntityID`, `teStructuredDataDateAndTime`<br>`0x1431994b8` `teConfigVarValue` | 统一数据结构底座；零售版关闭引擎 C++ RTTI（`/GR-`，仅 Enlighten/Wwise/std 保留 79 条 `.?AV` RTTI），改由自研 STU 反射系统承担序列化、热更与数据绑定。 |
| **Domino 物理引擎 (`dm*`)** | `0x1434f4e78..0x1434f67a8`: `dmWorld`, `dmBody`, `dmFixture`, `dmFilter`, `dmBroadPhase`, `dmDynamicTree`, `dmSweep`, `dmSphere`, `dmCapsule`, `dmPolytope`, `dmManifold`, `dmContact`, `dmGJKCache`, `dmSATCache`, `dmHullBuilder` | 暴雪自研确定性物理引擎，专为 FPS 客户端预测回滚设计（需支持单帧重演与无历史污染的 `dmSweep` 扫掠碰撞与 `dmFilter` 过滤规则）。 |
| **渲染抽象层 (`pm_*`)** | `0x1433a4780..0x1433ac3f8`: `pm_dxgi::Instance`, `pm_dx12::Device`, `pm_dx11`, `pm_nvidia`, `pmHeapMemoryAllocatorImpl`, `DescriptorHeapRingBuffer`, `BuildBottomAccel`, `GBuffer.Albedo/Attrib.15`, `variableRateShadingTier` | 命名空间 `pm`（Prometheus）封装 DX12 / DX11 渲染后端，支持 Compute/Copy/Direct 多命令队列、描述符环缓冲、光追加速结构与 VRS，并解耦接入 DLSS/FSR/XeSS。 |
| **多线程与任务调度** | `High Tick Input Thread`, `Job Manager`, `Frame Worker`, `AIO Thread`, `NetThread %d`, `AK::IOThread`, `CAkLEngine::VoiceTaskParallelAsync`, `use_numa_nodes` | 输入采集独立于渲染主线程（`High Tick Input Thread` 降低操作延迟）；物理、光照求解（Enlighten）、音频（Wwise）与帧任务均下沉至 Job Manager 线程池。 |
| **双栈网络与通信** | `FRAMETRANSPORT_STATE_*`, `CONNECTION_STATE_*`, `teJamServerMonitor/DirectoryLink/ControllerLink`, `Unhandled JamMessage`, `ccomgmsg`, `bgs.protocol.*`, `us/eu/kr/cn.actual.battle.net:1119` | **控制面**：战网 BGS Protobuf + JAM RPC（大厅、匹配、商城、社交）；**数据面**：自定义 `FRAMETRANSPORT` 帧传输通道，承载实时输入上报与位打包增量快照下发。 |
| **音频与全局光照** | `Audiokinetic/Wwise2022`, `CAkAudioMgr`, `CAkStochasticReflectionEngine`, `DolbyWwiseFX`, `VivoxSDK`; `Geomerics.Enlighten`, `SolveEntireProbeSetTask` | 音频使用 Wwise 2022 + 几何声学反射 + 杜比全景声插件；光照使用 Enlighten 实时辐射度/探针插值。 |
| **Web / 商城 / 热更运维** | `StoreSystem_C::*`（49 项符号）, `openCheckout`, `navigateToHeroSkin`, `fragment.battle.net`, `HotfixEvent.pb.cc`, `stadium_build_recommender_prod.json` | 商城与活动页通过 `BlizzardBrowser` (CEF) + 原生 JS Bridge（`addEventListener` / `openModal` / `getQuickPlayHeroStats`）混合渲染；支持不重编译客户端的 `Hotfix` 数据热修。 |
| **遥测体系 (`ProTelemetry`)** | 10 大客户端 Proto 域：`Authentication`, `CustomGameBrowser`, `Engine`, `FTUE`, `MatchmakingQueue`, `Network`, `Replay`, `Store`, `UX`, `World` | 全面覆盖 `BreakableBitmapMismatchDetected`（可破坏物位图一致性校验）、`ServerSwitchLimitReached`、`MapLoadStalled`、`GamePerformance`、`ReplaySeek/ChangeSpeed` 等客户端运行时可观测性。 |
