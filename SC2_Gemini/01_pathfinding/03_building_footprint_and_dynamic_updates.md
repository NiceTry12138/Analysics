# 03. SC2 建筑 Footprint、搭建/移除与动态地形寻路更新机制

> **核心函数链（独立实测定位）**：
> - Footprint 反射元数据：`0x1403cd520`（`CFootprint` / `SFootprintLayer` / `SFootprintShape` / `SFootprintBitSet`）
> - 建筑放置合法性校验入口：`UnitTypePlacementFromPoint` (`0x14086bee0`) -> `FUN_14086b9b0` -> `FUN_1406b78a0`
> - 建筑搭建写入路径世界：`FUN_1406dafc3`（483B）
> - 动态层写入（单建筑增量刻录）：`FUN_140796610` -> `FUN_140795d00` + `FUN_140795d3c` -> `FUN_1407a01e0`（插点）+ `FUN_140796020`（强制约束边翻转）+ `FUN_140792ac0`（内部涂色）
> - 静态层写入（永久/地形模式）：`FUN_140795730` -> `FUN_140794d90` -> `FUN_1407922a0`（CDT 重整 + 区域重泛洪）
> - 建筑移除/摧毁/起飞回滚重建：`FUN_1406dbf00` -> `FUN_1407a1210` -> `FUN_1407922a0` -> `FUN_1406db6e0`（遍历全局活跃建筑链表 `DAT_143b9dc40` 重放刻录）

---

## 1. 建筑占地的双重数据表达：`CFootprint`（Observed）

从引擎反射注册函数 `0x1403cd520` 和 CDT 刻录函数 `0x140795d3c` 共同还原出 SC2 建筑占地的**双重表达**：

1. **栅格位图层（`SFootprintLayer` / `CTileGridRow` / `SFootprintBitSet` / `SPlacementBits`）**
   - 用于**建筑放置判定（Placement Validation）**：检查目标格是否满足 `Ground`、`NoBuild`、`Creep`、`Power`、`CliffLevel`、是否与其他建筑/单位重叠等位掩码条件（`Test / Have / Mask`）。
   - 支持 `Positive` / `Negative` 集合及多层（如 `Pathing` 层与 `Placement` 层分离：建筑建造中和建成后可切换不同层，死亡后切换 `DeadFootprint`）。
2. **精确几何多边形轮廓（`SFootprintShape` / `TFootprintOffsets` / `TFootprintBorders`）**
   - 直接服务于 **CDT NavMesh 实时刻录**，在 `FUN_140795d3c` 中直接观测到其精确内存布局：
   ```c
   struct SFootprintPathingPolygon {
       uint32_t header[2];           // +0x000..0x007
       uint32_t vertexCount;         // +0x008: 轮廓顶点数
       CFixed2D verts[96];           // +0x00C..0x30B: 相对建筑中心的局部顶点 (Q20.12, 每项 8B)
       uint32_t edgeCount;           // +0x30C: 轮廓边数
       struct {
           uint32_t vStart;          // +0x00: 起点顶点索引
           uint32_t vEnd;            // +0x04: 终点顶点索引
           uint8_t  surfaceTag;      // +0x08: 写入三角形的通行标签 (1=忽略/透传, 2=动态建筑阻挡等)
           uint8_t  pad[3];
       } edges[];                    // +0x310: 每条边 12 字节
   };
   ```

> **为什么需要多边形轮廓而不直接按整数格切方框？**  
> 星际 2 许多建筑（如水晶塔、补给站、气矿、高地斜坡卡口建筑）采用**切角八边形（Octagon）** Footprint，而不是生硬的矩形！这正是 SC2 著名的“切角建筑间能漏小狗、但漏不进狂热者”机制的底层几何根源。

---

## 2. 建筑搭建/移除如何影响地形与寻路：双 NavMesh 分层机制（Observed）

SC2 的地形静态数据（`t3SyncHeightMap` / `t3SyncCliffLevel`）**绝不会被普通建筑修改**。相反，建筑对寻路的影响完全发生在 `CPathWorld` 内部的两张 `CNavMesh` 上：

| 层级 | 位置（`CPathWorld` 内） | 存储内容 | 更新频率 |
|---|---|---|---|
| **Layer 0：静态基底网** (`navMesh0`) | `+0x0004D8`（句柄 `+0x0004D0`） | 原始地图地形 + `t3CellFlags` + 悬崖边界 + 永久地形阻挡（如模式 `2` Footprint） | 仅在地图加载或永久地形改变时更新 |
| **Layer 1：动态运行网** (`navMesh1`) | `+0x1208F0`（句柄 `+0x1208E8`） | 静态基底网 + **当前所有存活建筑 / 可摧毁岩石 / 力场** 的精确 CDT 轮廓 | 随建筑搭建、起飞、降落、摧毁实时更新 |

### 场景 A：搭建新建筑（增量直接刻录，极快！）
由 `FUN_1406dafc3`（路径 B，`mode != 2`）-> `FUN_140796610` -> `FUN_140795d00` / `FUN_140795d3c` 执行 **三阶段 CDT 实时增量刻录**：

```mermaid
flowchart LR
    P1["Pass 1: 顶点平移与 1/8 格量化\n((worldPos >> 8) + 1) & 0xFFE\n调用 FUN_1407a01e0 插入 CDT"] --> P2["Pass 2: 约束边强制翻转\n遍历 footprint.edges[i]\n调用 FUN_140796020 (Delaunay Edge Flip)"]
    P2 --> P3["Pass 3: 内部三角形涂色\n调用 FUN_140792ac0 将多边形内部\n三角形 surfaceTag 标为阻挡"]
    P3 --> P4["Pass 4: 版本号递增\nworld->versionByte++\n更新 defaultPlaneId (+0x448) 使旧缓存失效"]
```

1. **Pass 1（`0x140795d5b..0x140795ecc`）**：将多边形每个局部顶点加上建筑世界坐标 `[unit + 0x110]`，量化到 **1/8 格偶数子格** `((v >> 8) + 1) & 0xFFE`，调用 `FUN_1407a01e0` 执行增量德劳内插点（自动劈分所在三角形并继承最小悬崖等级）。
2. **Pass 2（`0x140795ee0..0x140795f44`）**：对每条建筑轮廓边 `(vStart, vEnd)`，调用 `FUN_140796020`（1,516B）通过局部对角线翻转（Edge Flipping）强制在 CDT 中恢复出该约束边，并置位 `bit 15 (0x8000)`。
3. **Pass 3（`0x140795f60..0x140795fe8`）**：对所有 `surfaceTag != 1` 的轮廓边，调用 `FUN_140792ac0` 对多边形内部被切出的三角形涂上阻挡 `surfaceTag`。
4. **Pass 4（`0x140796636..0x14079664b`）**：递增 `world->versionByte`（`1..255` 循环）并写入 `world->defaultPlaneId = (version << 24) | 8`，触发正在寻路/缓存路径的单位感知地形已变化。

> **为什么普通搭建是增量刻录？**  
> 德劳内三角网的“增量插点 + 局部边翻转”仅影响建筑周边的几个到十几个三角形，复杂度接近 **O(k)**（k 为建筑顶点数，通常 4~8），耗时在微秒级！

---

### 场景 B：建筑摧毁 / 取消建造 / 人族建筑起飞 / 补给站降下（无退化重置 + 重放！）
CDT 逆向删除顶点（Vertex Deletion + Un-constraining）在重合顶点、共线边、多层建筑贴边相接时极易产生拓扑退化或边界残留。  
SC2 在 `FUN_1406dbf00` + `FUN_1406db6e0` 中展示了一个**极其稳健的工程取舍**：

1. **重置基底（`FUN_1407a1210` + `FUN_1407922a0`）**：
   - 将静态基底网 `navMesh0` 的所有边界约束边重整/复制到动态网 `navMesh1`（恢复到“零动态建筑”的纯净地形状态），并同步重算 `triToRegion[65536]` 泛洪连通区域（`FUN_1407852c0`）。
2. **遍历全局活跃建筑链表重放刻录（`FUN_1406db6e0`）**：
   - 从全局表头 **`DAT_143b9dc40`** 出发，沿着单位对象池 `DAT_143f92e40` 中的侵入式单向链表（下一个节点索引在 `[unit + 4]`，`0xFFFF` 终止）遍历所有带有“活跃 Footprint”标志（`[unit + 0x31] & 2`）的存活建筑。
   - 跳过刚刚被移除的建筑，对其余每个存活建筑重新调用 `FUN_140796610` 将其 Footprint 多边形刻录进 `navMesh1`。
3. **为什么这招在实战中极快且绝对稳定（Inferred）？**
   - 典型 SC2 对局同屏建筑总数仅约 **30–150 座**，整张 `CNavMesh` 才 1.13 MiB 且全驻留 L2/L3 缓存，重放 100 个 4~8 边形耗时仅毫秒级；
   - 更关键的是，它保证**无论建筑以何种顺序搭建、贴边、重叠、起飞、被炸，最终生成的 CDT 拓扑与每比特状态永远 100% 确定、绝无历史残留碎片**！

---

### 场景 C：永久/地形级 Footprint 变更（`mode == 2`，如特殊地形障碍）
在 `FUN_1406dafc3` 的路径 A（`cmp dword ptr [rdx + 0x409c], 2`）：
1. 直接刻录进**静态基底网 `navMesh0`**（`FUN_140795730` -> `FUN_140794d90`）；
2. 调用 **`FUN_1407922a0`** 重整 CDT 并对 `triToRegion` 重新做全局连通区域泛洪；
3. 调用 **`FUN_1406db6e0`** 将所有动态建筑重新叠加到 `navMesh1`。

---

## 3. 初始静态地形网格是如何转为 CDT `navMesh0` 的？（Observed）

在 `FUN_1406d9a0d`（4,181B）与 `FUN_142399ba0`（2,002B）中观察到地图加载时从栅格到 CDT 的转换管线：
1. 读取地图 `256 × 256` 栅格（步长 `0x400`，每格包含精细子格通行标志，检验字节值 `1` / `4` 等可走状态）。
2. 将相邻不可通行/悬崖/不同通行属性的格点轮廓追踪合并为多边形边界线段（Contour Extraction）。
3. 调用 `FUN_142399ba0` -> `FUN_140795900` 将轮廓线段作为约束边插入初始 `CNavMesh`。
4. 调用 `FUN_1407922a0` 清理冗余内点、赋予每顶点 4-bit 悬崖等级（来自 `DAT_143f95040`）、并对 `surfaceTag == 1` 的可走三角形泛洪生成 `triToRegion[65536]` 连通区域表。

---

## 4. 下一步待深挖（寻路专题收尾项）

至此，**地形数据分层、CDT 导航网格、单层带半径净空 A\*、漏斗拉直、建筑搭建增量刻录与移除重放机制**均已从二进制完成闭环验证。本专题尚余两块紧密耦合的运行时微观运动层待下轮补齐：
1. **微观运动与群体协作层**：单位每帧移动 Tick（`FUN_140737b10` / `FUN_1407f5390`）、局部避让（Local Avoidance）、圆形碰撞位置投影推挤（大体型推开小体型、`PushPriority` / `AlliedPushPriority` / `SeparationRadius`）以及群体目标点分配。
2. **建筑放置螺旋搜索细节**：`FUN_1406b78a0` 内部针对“目标点被占/单位阻挡”时的螺旋寻点与驱离友方单位逻辑（`UnitTypeMoveBlockersFromPoint` `0x14086b760`）。
