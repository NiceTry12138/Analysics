# 01. SC2 地形数据与寻路世界数据结构详解

> **分析目标**：`/Volumes/新加卷/StarCraft II/Versions/Base96242/SC2_x64.exe`（ImageBase `0x140000000`）  
> **分析方式**：独立 PE64 `.pdata` 测绘 + Capstone 5 逐指令走读 + REA Rizin Evidence 验证（[rz-navmesh-regions-96242.json](../evidence/rz-navmesh-regions-96242.json)）  
> **严格区分**：以下凡标明地址与偏移的内容均为**直接二进制观察（Observed）**；设计动机与 Demo 映射标明为**工程推断/建议（Inferred）**。

---

## 1. 数值基础：全引擎 Q20.12 定点数坐标系（Observed）

从地形采样函数 `0x14059ccb0`（悬崖等级）、`0x14059cd40`（高度/坡度）、`0x1407971d0`（NavMesh 点定位）以及 `0x140785660`（A* 主体）中**直接观察到**：

- 世界坐标 `(x, y)` 均以 **32 位有符号定点数 Q20.12 (`CFixed`)** 表示：
  - `1.0` 地图格（Tile）= `0x1000` = `4096`（`sar reg, 0xc` 取整数格坐标）。
  - **NavMesh 内部子格精度**：`sar reg, 8`（即 **1/16 Tile = `0x100` = `0.0625` Tile**），坐标范围 `0..4095`（12-bit），恰好覆盖最大 `256 × 256` 地图格。
  - **建筑 Footprint 顶点量化精度**：`((coord >> 8) + 1) & 0xFFE`（见 `0x140795d9c..0x140795db1`），即 **1/8 Tile = `0.125` Tile**（偶数子格对齐）。
- **核心意义（Inferred）**：所有地形、寻路、碰撞坐标均基于整数位移与 64 位整数乘加，为后续「网络帧同步」的跨平台零误差确定性奠定底层基础。

---

## 2. 地图静态文件层（Observed）

在静态初始化区 `0x140019c00..0x14001a9b0` 独立提取到 SC2 地图包中与地形和寻路直接相关的文件层：

| 地图归档层名称 | 注册地址 | 加载/使用锚点 | 职责说明 |
|---|---|---|---|
| `t3Terrain.xml` | `0x14001a470` | `0x1412713b0` | 地形元数据（`heightMap`, `cliffSetList`, `cliffCellList`, `cliffDoodadList`） |
| `t3HeightMap` | `0x14001a6a0` | `0x141199c10`, `0x14119c6b0` | 渲染用高精度地形高度场 |
| **`t3SyncHeightMap`** | `0x14001a710` | `0x14058ff00` | **同步逻辑层高度场**（最大 `257×257` 顶点，`uint16_t`，`0x20402` 字节） |
| **`t3SyncCliffLevel`** | `0x14001a550` | `0x1405981b2` | **同步逻辑层悬崖高度等级**（`256×256` 格点，`uint8_t`） |
| `t3CellFlags` | `0x14001a4e0` | `0x141199c10` | 地形格子属性标志位（斜坡、不可通行、不可建造、水体等） |
| `PaintedPathingLayer` | `0x14001a0f0` | `0x14001a0f0` | 地图编辑器手绘通行/建造覆盖层 |
| `PaintedCreepLayer` | `0x14001a080` | `0x14001a080` | 初始菌毯层 |
| `t3Water` | `0x14001a8d0` | `0x1411a11e8` | 水体高度与水体通行层 |
| `Regions` | `0x14001a240` | `0x14001a240` | 触发器/脚本区域 |

> **关键设计观察**：SC2 将 **渲染地形（`t3HeightMap`）** 与 **同步仿真地形（`t3SyncHeightMap` / `t3SyncCliffLevel`）** 明确拆分为两套数据。仿真寻路与战斗只读取 `Sync` 层，彻底隔绝显卡/地形形变细节对联机确定性的干扰。

---

## 3. 运行时静态地形全局数组（Observed）

从 `0x14059ccb0`（`PointPathingCliffLevel` 后端）、`0x14059cd40`、`0x14078e950` 与 `0x140792515` 直接确认了运行时的扁平地形数组布局：

| 全局地址（`.bss`） | 类型与尺寸 | 索引公式与用途 |
|---|---|---|
| `0x1441a7490` | `uint16_t[256][256]`（`0x20000` = 128 KiB） | 同步格点高度表（`0x14059cd40` 读取） |
| `0x1441c74b0..bc` | `int32_t minX, minY, maxX, maxY` | 地图逻辑边界矩形；`width = maxX - minX`, `height = maxY - minY` |
| `0x1441c74c0` | `uint8_t[256][256]`（`0x10000` = 64 KiB） | 同步悬崖等级表 `g_syncCliffLevel[(y << 8) + x]`；返回值 `<< 10`（Q20.12，`0x400 = 0.25` 步进） |
| `0x143f95040` | 含 `uint8_t[257][257]`（步长 `0x101 = 257`，偏移 `+0x10`） | 顶点级悬崖等级网格，在 `CPathWorld::Rebuild`（`0x14079257f`）时将 4-bit 悬崖等级写入每个 NavMesh 顶点的 `bits 24..27` |

---

## 4. 核心寻路世界：`CPathWorld` 精确内存布局（Observed）

由 `FUN_140794c60`（分配器，申请精确大小 **`0x280d20` = 2,624,800 字节 ≈ 2.50 MiB**，存入全局单例 **`DAT_1441d9538`**）、`FUN_1407a1210`、`FUN_14078d210`、`FUN_1407970a0` 与 `FUN_1407927a0` 完整还原：

```c
// 全局单例: CPathWorld* g_pathWorld = *(CPathWorld**)0x1441d9538;
// 总大小: 0x280D20 字节 (无一字节缺失)
struct CPathWorld {
    uint8_t      versionByte;               // +0x000000: 动态更新版本号 (1..255 循环, 每次建筑变更递增)
    uint8_t      pad0[0x0F];                // +0x000001..0x0F
    CPathPlane   planes[8];                 // +0x000010..0x00044F: 8 个寻路移动平面 (每项 0x88 = 136 字节)
    uint32_t     defaultPlaneId;            // +0x000448: (versionByte << 24) | 8，用作路径缓存失效哨兵
    uint32_t     pad1;                      // +0x00044C
    CPathPlane   defaultPlane;              // +0x000450..0x0004D7: 默认主地面平面 (0x88 字节)
    // 注: +0x0004D0 处存放 navMesh0 句柄标识; +0x1208E8 处存放 navMesh1 句柄标识
    CNavMesh     navMesh0;                  // +0x0004D8..0x1208E7: 静态基底 CDT 导航网格 (0x120410 字节)
    uint64_t     navMesh1Handle;            // +0x1208E8: 动态网格句柄标识
    CNavMesh     navMesh1;                  // +0x1208F0..0x240CFF: 实时动态 CDT 导航网格 (0x120410 字节, 含建筑)
    void*        extraMeshesPtr;            // +0x240D00: 额外平面/子网格数组指针 (每项 16 字节)
    uint64_t     extraMeshesCount;          // +0x240D08: 额外网格数量
    uint64_t     pad2;                      // +0x240D10
    uint8_t      regionDirtyFlag;           // +0x240D18
    uint8_t      pad3;                      // +0x240D19
    uint16_t     triToRegion[65536];        // +0x240D1A..0x260D19 (128 KiB): 三角形 ID -> 连通区域 Region ID
    uint16_t     regionToComponent[65536];  // +0x260D1A..0x280D19 (128 KiB): Region ID -> 并查集连通分量 ID
};
```

---

## 5. 核心导航网格：`CNavMesh` 字节级精确结构（Observed）

由 `FUN_14078d920`（`CopyNavMesh`）、`FUN_1407971d0`（点定位）、`FUN_1407852c0`（区域泛洪）与 `FUN_1407922a0`（重建）完整还原，**总大小精确为 `0x120410` 字节（≈ 1.13 MiB）**：

```c
struct CNavMesh {
    uint32_t shiftX;            // +0x000000: 12-bit 子格 X -> 16x16 缓存桶的右移位数
    uint32_t shiftY;            // +0x000004: 12-bit 子格 Y -> 16x16 缓存桶的右移位数
    uint32_t vertexCount;       // +0x000008: 当前顶点数 (硬上限 32,768 = 0x8000)
    uint32_t triCount;          // +0x00000C: 当前三角形数 (硬上限 65,536; 索引 0 为无效哨兵)

    // 顶点表 (+0x000010 .. +0x02000F, 128 KiB): 每个顶点仅占 4 字节! (一条缓存行装 16 个顶点)
    uint32_t vertices[32768];
    // 单个 uint32 顶点位布局:
    //   bits  0..11 (0x00000FFF): x_sub (1/16 Tile 坐标, 0..4095 -> Q20.12 = x_sub << 8)
    //   bits 12..23 (0x00FFF000): y_sub (1/16 Tile 坐标, 0..4095 -> Q20.12 = y_sub << 8)
    //   bits 24..27 (0x0F000000): cliffLevel (4-bit 悬崖高度等级, 来源于 257x257 网格)
    //   bits 28..31 (0xF0000000): 顶点标志位

    // 三角形表 (+0x020010 .. +0x12000F, 1 MiB): 每个三角形仅占 16 字节! (一条缓存行装 4 个三角形)
    CNavMeshTri tris[65536];

    // 16x16 空间热身缓存 (+0x120010 .. +0x12040F, 1 KiB):
    //   桶索引 = (bucketY << 4) + bucketX -> 缓存上次命中该桶的 triIdx，使点定位接近 O(1)
    uint32_t hintGrid[256];
};

// 16 字节紧缩 CDT 三角形结构:
struct CNavMeshTri {
    // 3 条半边 (每条 32 位):
    //   bits  0..14 (0x00007FFF): 顶点索引 v[i] (0..32767)
    //   bit      15 (0x00008000): isConstrained — CDT 约束边/不可穿越边界标志!
    //   bits 16..31 (>> 16)     : neighborTri[i] — 跨该边的相邻三角形索引 (0..65535)
    uint32_t halfEdge[3];       // +0x00, +0x04, +0x08
    uint8_t  surfaceTag;        // +0x0C: 地表通行类别 (0=不可走, 1=普通地面, 2=建筑阻挡, 0xFF=未标记等)
    uint8_t  flags[3];          // +0x0D..0x0F
};
```

### 工程设计的精妙之处（Inferred）
1. **极致缓存友好**：顶点 4 字节、三角形 16 字节、整张 65K 三角形的约束德劳内三角网（CDT）仅占 **1.13 MiB**，可完整驻留在现代 CPU 的 L2/L3 缓存中。
2. **零指针图结构**：全部采用 15-bit 顶点索引和 16-bit 三角形索引，没有堆指针碎片，也方便 `memcpy` 整块复制（`FUN_14078d920` 直接 3 次 `memcpy` 复制顶点、三角形与缓存表）。

---

## 6. 多移动平面抽象：`CPathPlane`（Observed）

每个移动平面占 **`0x88` = 136 字节**（见 `0x140790890`、`0x140792170`、`0x1407946b0`、`0x14078589a`）：

```c
struct CPathPlane {
    uint8_t   isImpassable[6];     // +0x00..0x05: 6 种通行类的“是否禁入”查表 (0=可站立)
    uint8_t   canTransition[6][6]; // +0x06..0x29: 6x6 邻接转移矩阵! 决定能否从类 A 跨入类 B
                                   //   访问公式: plane[classB + (classA + 1) * 6] (见 0x14079222d)
    uint8_t   tagToClass[46];      // +0x2A..0x57: 将三角形原始 surfaceTag 映射到 0..5 通行类
    CNavMesh* navMesh;             // +0x58: 指向本平面所绑定的 CDT NavMesh
    uint32_t  mode;                // +0x60: 寻路/Portal 求解模式 (1 切换特殊求解器 FUN_140799440)
    // +0x64..0x87: 其余平面配置字段
};
```

> **如何支持不同兵种的通行规则（如普通地面兵 vs 死神/巨像翻悬崖 vs 掘地单位）？**  
> 引擎不需要为每种兵种维护不同的地形网格！只需为不同移动能力配置不同的 **`CPathPlane`**（不同的 `tagToClass` 映射和 `6×6` `canTransition` 矩阵），全部共享同一套底层 CDT `CNavMesh`！

---

## 7. 寻路结果环形缓存：`CPathResultRing`（Observed）

由 `FUN_140794c60` 分配，大小 **`0x3328` 字节**，存入全局指针 **`DAT_1442a8390`**：
- 固定 **32 个槽位**（`nextSlot = (nextSlot + 1) & 0x1F`），避免单帧内反复 `malloc/free` 路径结果。
- `+0x0004`: `uint8_t slotFlags[32]`（bit 3 = `0x08` 表示路径有效）
- `+0x0324`: `32 × 0x140` 字节（每槽 320 字节，存放平滑后的路径拐点列表）
- `+0x2B28`: `32 × 0x40` 字节（每槽 64 字节 `SPathResultHeader`，存放总代价、终点三角形、状态码）
