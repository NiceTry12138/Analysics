# REA 工具链与分析环境状态（ENVIRONMENT）

> 最近更新：2026-12-07（Session 2）  
> 宿主环境：macOS（工作区 `/Users/cong/Desktop/AIProject`）

---

## 1. 当前已就绪的组件

通过 `/Users/cong/Desktop/AIProject/rea-env.sh` 已配置：

| 组件 | 版本 / 路径 | 状态 |
|---|---|---|
| REA CLI / MCP | `rea@6.10.1` (`/Users/cong/Desktop/AIProject/rea/scripts/rea.mjs`) | 已就绪 |
| Node.js | `v24.22.1` (`/Users/cong/Desktop/AIProject/.nvm/versions/node/v24.22.1/bin/node`) | 已就绪 |
| **Rizin（REA 原生反汇编后端）** | `0.9.1_2` (`/opt/homebrew/bin/rizin`，已写入 `rea-env.sh` 的 `REA_RIZIN_COMMAND`) | **已就绪并实测通过** |
| **Capstone / Zydis** | `capstone 5.0.9` (`/opt/homebrew/opt/capstone/lib/libcapstone.5.dylib`) | **已就绪**（驱动自研 `scripts/sc2_re.py` 毫秒级反汇编与全二进制 xref） |
| OpenJDK 21 & 27 | `openjdk@21` (21.0.13.1) / `openjdk` (27.0.1.1) | 已就绪（满足 jadx 及 Ghidra 12.2 JDK 25+ 要求） |
| REA 内置 PE 静态解析器 | `inspect-pe-imports`, `inspect-binary-hardening` 等 | 已就绪并已留存 JSON 证据 |

### 已验证的 REA Native Evidence 链路
- `rea execute-rizin-command` 已在 `Versions/Base96242/SC2_x64.exe` 上实测通过：
  - `ev_0ef337cdd41b9899bd289050a7db3f6df9970dfd35068833f0fd43bcd57f5d87`（`ForceOldPathingCalc` 入口反汇编）
  - [rz-navmesh-regions-96242.json](evidence/rz-navmesh-regions-96242.json)（`PointPathingIsConnected` 与 `FloodFillRegion` 取证）

---

## 2. 可选增强后端：Ghidra 12.2（未下载完，按需补充）

| Provider | 当前状态 | 说明 |
|---|---|---|
| **Ghidra 12.2** | 暂缓（GitHub Release CDN 限速 ~10 KB/s，543 MB 预计 >4 小时） | 当前通过 **REA + Rizin 0.9.1 + Capstone 5 (`scripts/sc2_re.py`)** 已可高速完成函数边界解析、精确反汇编、调用者回溯与全局 RIP-relative xref，**不阻塞任何核心算法分析**。若后续需要复杂 10KB+ 函数的高级 C 伪代码视图，可通过高速代理下载官方包并解压至 `/Users/cong/Desktop/AIProject/tools/ghidra_12.2_PUBLIC`： |

Ghidra 12.2 官方直链（需 JDK 25+，本机已有 `/opt/homebrew/opt/openjdk` 27.0.1.1）：
- `https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip`
- 配置变量：
  ```bash
  export GHIDRA_INSTALL_DIR="/Users/cong/Desktop/AIProject/tools/ghidra_12.2_PUBLIC"
  export REA_GHIDRA_CHECKPOINT_DIR="/Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/.ghidra-cache"
  export REA_GHIDRA_STARTUP_TIMEOUT_MS=600000
  ```

---

## 3. 本项目自研独立静态工具（`scripts/`）

- [static_map.py](scripts/static_map.py)：PE64 `.pdata`（219,682 函数边界）、MSVC x64 RTTI/vtable（3,006 项）、三专题 `.rdata` 字符串 + `.text` RIP-relative LEA 交叉引用测绘。
- [extract_natives_and_enums.py](scripts/extract_natives_and_enums.py)：引擎反射元数据（`CFootprint`/`EPathingType`/`CMover` 等）与地图文件层注册表提取。
- [sc2_re.py](scripts/sc2_re.py)：基于 Capstone 5 + `.pdata` 的秒级交互式逆向工具（支持 `disasm`、`callers`、`xref`、`bytes` 四类查询，自动解析 `.rdata` 字符串、浮点常量与 `.data/.bss` 全局变量）。
