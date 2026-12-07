# 02. SC2 寻路算法设计方案、实现步骤与单位体型（半径）影响机制

> **核心函数链（独立实测定位）**：
> - 连通性预判：`FUN_1407970a0`（122B）
> - 直线通行快速检测：`FUN_1407909b0` + `FUN_140790a03`（640B）
> - 点定位：`FUN_1407971d0`（226B）+ `FUN_1407972c0`（1,351B）
> - **CDT 三角形 A\* 主体：`FUN_140785660`（15,299B，仅 5 处调用入口）**
> - 窄口/半径净空判定：`FUN_1407946b0` + `FUN_140796c80` + `FUN_140791b80` + `FUN_140792170` + `FUN_140791cc0` + `FUN_1407a0080`
> - 漏斗拉直（String-Pulling）：`FUN_140793550`（1,508B）
> - 带半径通道平滑/行走：`FUN_14079ccc0`（10,274B）与 `FUN_140799440`（14,426B）

---

## 1. 整体寻路架构：为什么 SC2 不用普通格子 A*？

在传统格子 A* 中，不同体型的单位要么需要维护多张膨胀后的网格（内存暴增、建筑更新慢），要么会出现 8 方向锯齿折线。  
从 `Base96242/SC2_x64.exe` 独立逆向确认，SC2 采用了一套非常经典的 **「单层 CDT 约束德劳内三角网 + 实时局部净空（Local Clearance）A\* + 漏斗拉直（Funnel）+ 墙体半径推离」** 架构（与 Marcelo Kallmann 2005 *Path Planning in Triangulations* 思想高度同源）：

```mermaid
flowchart TD
    A["路径请求 SPathRequest(start, goal, unitRadius, goalRange, maxCost)"] --> B["Step 1: 16x16 Hint 缓存 + 三角形行走点定位 (FUN_1407971d0)"]
    B --> C["Step 2: O(1) Region 连通分量预检 (triToRegion -> regionToComponent)"]
    C -- "不同连通分量" --> Z1["立即返回不可达 (0 次 A* 展开)"]
    C -- "同一连通分量" --> D["Step 3: 起点终点同三角形 / 直线无阻挡快判 (FUN_1407909b0)"]
    D -- "直线畅通" --> Z2["直接返回直线段 + 精确整数 isqrt 距离"]
    D -- "存在阻挡" --> E["Step 4: 单层 CDT 三角形 A* 搜索 (FUN_140785660)\n- 实时按 unitRadius 过滤窄口边\n- 栈内二叉最小堆, 上限 2048 节点"]
    E --> F["Step 5: Simple Stupid Funnel 漏斗拉直 (FUN_140793550)\n+ 拐点按 unitRadius 向三角形内缩与推墙 (FUN_1407a0080 / 140792170)"]
    F --> G["输出写入 32 槽环形路径缓冲 CPathResultRing (DAT_1442a8390)"]
```

---

## 2. 六步详细算法与二进制实现细节（Observed）

### Step 1：O(1) 热身缓存 + 三角形定向行走点定位（`FUN_1407971d0` + `FUN_1407972c0`）
1. 将 Q20.12 世界坐标 `(x, y)` 右移 8 位转为 12-bit 子格 `(x_sub, y_sub)`。
2. 按 `shiftX / shiftY` 映射到 `16 × 16` 空间桶，查 `mesh->hintGrid[by * 16 + bx]` 取得起始猜测三角形 `seedTri`。
3. 调用 `WalkToTriangle(mesh, pt, seedTri)`（`0x1407972c0`）：
   - 利用 64 位整数叉积判断 `pt` 位于当前三角形哪条边的外侧，跨边跳入对应 `neighborTri`，直至三边叉积均在内侧。
4. 命中后把新 `triIdx` 回写 `hintGrid[by * 16 + bx]`（极适合同队单位连续查询，命中率极高）。

### Step 2：O(1) 两级连通分量剪枝（`FUN_1407970a0` / `FUN_140798ed0`）
```c
uint16_t regA  = world->triToRegion[triStart];       // +0x240D1A
uint16_t compA = world->regionToComponent[regA];     // +0x260D1A
if (compA == 0) return false;                        // 不可走区
uint16_t regB  = world->triToRegion[triGoal];
uint16_t compB = world->regionToComponent[regB];
if (compA != compB) return false;                    // 跨岛/被封死，直接剪枝！
```
这一步保证了点击高地/孤岛/完全封口建筑群内部时，**不会触发 2048 次无效 A* 泛洪**。

### Step 3：直线通行快判（`FUN_1407909b0` + `FUN_140790a03`）
- 若起点与终点在同一三角形，或沿 CDT 三角形逐步做射线穿越检测（全 64 位整数叉积，不触碰任何 `isConstrained` / 不可转移边）直达终点三角形，则跳过 A*，直接返回欧氏直线距离 `isqrt(dx² + dy²) >> 12`。

### Step 4：单层 CDT 三角形 A\* 搜索（`FUN_140785660`）

#### 输入契约 `SPathRequest`（`rsi`，实测偏移）
| 偏移 | 类型 | 含义 |
|---|---|---|
| `+0x00` | `CFixed2D` (8B) | 起点坐标 `(x, y)`（Q20.12） |
| `+0x08` | `CFixed2D` (8B) | 终点坐标 `(x, y)`（Q20.12） |
| `+0x10` | `CFixed` (4B) | **`unitRadius`（单位碰撞/寻路半径，Q20.12）** |
| `+0x14` | `CFixed` (4B) | `goalRange`（到达判定半径，转为子格平方用于提前终止） |
| `+0x18` | `int32_t` (4B) | `maxCost`（最大搜索代价预算，0 时默认 `0x10000`） |
| `+0x1C` | `CFixed` (4B) | 步长/权重系数（默认 `0x1000 = 1.0`） |

#### 零堆分配 + 确定性工程细节（非常值得 Demo 学习！）
1. **静态节点表 + 代际戳（Generation Stamp）**：
   - `DAT_14436abb0[65536]`（64 KiB）：每个三角形 1 字节的 `visitedGen`。
   - `DAT_143ba2802`（1 字节）：全局搜索版本号 `gen`，每次寻路 `++gen`；仅当 `gen` 溢出回绕时才 `memset` 清空 64 KiB，平时 O(1) 重置！
   - `DAT_14437abb0[65536]`：每三角形 12 字节 `SAStarNode { uint32 parentTri; uint32 entryPointPacked; int32 gScore; }`。
2. **栈分配二叉最小堆（`sub rsp, 0x8390`）**：
   - 堆元素 12 字节 `{ triIdx, fScore, entryPoint/g }`，在栈上原地 `sift-up` / `sift-down`，无任何动态内存分配。
3. **硬算力上限**：
   - `cmp eax, 0x800; jg stop`（`0x140785a64`）：**单次 A\* 严格限制最多展开 2,048 个三角形**，防止极端迷宫卡死逻辑帧；超限时回溯至启发距离最近的最优局部终点。
4. **硬件加速 + 100% 确定性开方启发函数 `h`（`0x14078582e..0x140785859`）**：
   ```c
   // 先用 SSE sqrtss 快速近似，再用两段整数 while 循环校正为严格的 floor(sqrt(distSq))!
   int32_t h = (int32_t)sqrtf((float)distSq);
   while ((h + 1) * (h + 1) <= distSq) ++h;
   while (h * h > distSq) --h;
   ```
   既享受到硬件单周期 `sqrtss` 的速度，又彻底消除了跨 CPU/编译器浮点舍入差异导致的联机 Desync！

---

## 3. 角色体型大小（`unitRadius`）如何影响路线规划？（核心揭秘）

**结论（Observed）**：SC2 **没有**为不同体型预计算多张“膨胀地图”，而是将单位半径 `unitRadius` 直接传入**单张 CDT NavMesh 的实时几何计算**中，通过 **4 个环节** 精确控制大体型与小体型的路线分化：

### 环节 1：有效半径与最小通道直径换算（`0x14078578c..0x1407857b1`）
```c
int32_t  effR      = max(0, request->unitRadius - 0x100);   // 扣除 1/16 格 (0.0625) 宽容容差
uint32_t rSubSq    = (effR * effR + 0xFFFF) >> 16;          // 换算到 1/16 子格空间的 R^2 (向上取整)
uint32_t diamSubSq = rSubSq * 4;                            // (2 * R_sub)^2 = 最小可通行宽度平方
```

### 环节 2：A\* 展开阶段的窄口净空剪枝（`FUN_1407946b0` + `FUN_140796c80`）
在 `FUN_140785660` 尝试从当前三角形跨过共享边（Portal）进入邻接三角形时：
1. 先检查边标志 `bit 15 (0x8000)` 与 `CPathPlane::canTransition[classA][classB]` 矩阵，阻挡边直接拒绝。
2. 调用 **`FUN_1407946b0(plane, pt, diamSubSq, tri)`** -> 内部调用 **`FUN_140796c80`** 计算穿行点到该三角形内**所有约束阻挡边（壁面）的精确 64 位整数点到线段距离平方**。
3. **若窄口两侧阻挡边间距 `< 2 * effR`**（即圆盘无法挤过该三角通道），A* 在搜索阶段直接剪枝该分支！
   - 因此 **大体型单位（如雷神、巨像、坦克、雷兽）在规划阶段就会自动绕行宽口**；
   - **小体型单位（如机枪兵、小狗）则判定净空充足，直接穿行窄缝**（如建筑物间 1 格缝隙）。

### 环节 3：基于半径的 Portal 边收缩投影（`FUN_140791b80`）
在估算跨过一条 Portal 边 `[vA, vB]` 的实际穿行点（决定 `g` 代价与路径锚点）时：
- 若 `|vB - vA|² < 4 * rSubSq`（门宽不足两倍半径）：直接取 Portal **中点 `(vA + vB) / 2`**，逼迫单位走通道正中。
- 若门足够宽：用移位迭代二分法求出长度 `≤ R` 的缩进向量 `margin`，将 Portal 有效区间向内收缩为 **`[vA + margin, vB - margin]`**，再将当前点投影到收缩后的线段上（`FUN_1407918d0`）。
- 效果：大体型单位计算出的路径代价天然更偏向**远离墙角的宽阔走线**，不会紧贴障碍顶点“蹭角”。

### 环节 4：拐点内缩与递归多三角形推离墙体（`FUN_1407a0080` + `FUN_140792170` + `FUN_140791cc0`）
在生成最终平滑路径拐点时：
1. **`FUN_1407a0080`**：计算拐角所在三角形的精确质心 `C = ((v0 + v1 + v2) << 8) / 3`，将原本紧贴障碍顶点的漏斗拐点沿「顶点 → 质心」单位方向**向三角形内部拉入 `unitRadius`**（若质心距离小于半径则直接取质心）。
2. **`FUN_140792170` + `FUN_140791cc0`**：以 `(pt, radius)` 为圆，在当前三角形及所有距离 `< radius` 的**邻接可通行三角形中递归 DFS**，检测圆盘是否侵犯任何邻近障碍边；若侵犯则将拐点推离障碍边并重新校验所在三角形通行性。

---

## 4. 路径平滑：Simple Stupid Funnel 漏斗拉直（`FUN_140793550`）

从 `0x14079358f..0x140793671` 直接观察到标准 **Simple Stupid Funnel Algorithm**：
1. 沿 `DAT_14437abb0` 中的 `parentTri` 链表回溯 A* 找到的三角形通道（Corridor）。
2. 维护三个点：`apex`（漏斗顶点）、`left`（左边界射线端点）、`right`（右边界射线端点）。
3. 依次取出通道中每条共享 Portal 边的左右端点，使用 **64 位整数 2D 叉积** 判断漏斗是否收窄：
   - 若新左点在当前左边界右侧且未越过右边界 → 更新 `left`；
   - 若新左点越过右边界（漏斗反转/塌缩）→ 将 `right` 输出为确认拐点，累加 `isqrt(dx² + dy²)`，令 `apex = right` 并从此处重启漏斗；右点对称处理。
4. 配合环节 4 的 `radius + 0x200`（`+0.125` 格安全边距）推离与 `FUN_14079ccc0` 的带半径走廊检查，最终输出**最短、顺滑、不蹭墙角、且满足单位体型净空**的折线拐点序列。

---

## 5. Demo 复刻映射指南（90% 还原度方案）

要在我们的 Demo 中复刻 SC2 级别的寻路手感，推荐严格遵循以下 4 条核心设计：
1. **底层数据结构**：采用 **CDT（Constrained Delaunay Triangulation）** 或精确的多边形三角剖分作为唯一寻路图，每条边带 `isConstrained` 与 `neighborTri`；外加 `16×16` 桶缓存加速点定位 + `triToRegion` 连通分量表做 O(1) 不可达剪枝。
2. **寻路内核**：在 CDT 三角形图上跑 **固定预算（如 2048 节点）的定点数 A\***，边展开时实时执行 **圆盘净空检查**（`edgeWidth >= 2*R` 且三角形内部到对边/阻挡边距离 `>= R`），彻底免去多份膨胀网格。
3. **路径平滑**：在三角形走廊上执行 **Simple Stupid Funnel**，并对每个转角拐点执行 **向内偏移 `R + margin`**（及圆盘推离相邻障碍边）。
4. **动态层叠加（将在下文 03 与后续局部避让文档补齐）**：单位实际移动时，宏观跟踪 Funnel 拐点，微观叠加上 **Steering 转向 + 局部避让 + 圆形位置投影推挤（按 `PushPriority` 与半径和分离）**。
