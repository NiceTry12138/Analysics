# 06. 建筑放置校验、螺旋寻点、友军自动疏散与 90% 还原 Demo 蓝图

> **分析目标**: `Versions/Base96242/SC2_x64.exe`（ImageBase `0x140000000`）  
> **证据来源**: `01_pathfinding/static_index/placement_spiral_blockers.asm`、`placement_validator.asm`、`evidence/rz-push-and-spiral-96242.json`  
> **结论分级**: 汇编流程、掩码与算法步长均为实证（**Observed**）；第 5 节为面向 90% 还原度 Demo 的综合工程设计蓝图（**Inferred**）。

---

## 1. 建筑放置总校验管道 (`FUN_1406b7925`, 7,522 B)

建筑建造、空降、折跃、产兵出舱都会进入统一放置模块（`0x1406b2e80..0x1406bb1dc`），其核心总控为 `FUN_1406b7925`（Observed）：

1. **三层网格位掩码校验（Grid Layer Mask Tests）**:
   - `FUN_1406b4be0`（686 B）、`FUN_1406b4820`（476 B）、`FUN_1406b4a00`（472 B）：将建筑的 `CFootprint` 放置层（`PlacementFootprint`, `[type+0x4D0]`）与全局地形网格逐格做位与校验，覆盖 `NoBuild`、悬崖、斜坡、水面、菌毯（Creep `FUN_1406bbf20`）、水晶塔能量场（Power）与战争迷雾可见性。
2. **动态单位与已有建筑重叠扫描**:
   - 通过四叉树（`FUN_1405933c0` / `FUN_1405953d0`）查找 Footprint 范围内的所有单位与建筑；
   - 区分**不可疏散硬阻挡**（建筑、敌方单位、定身单位、资源矿脉）与**可疏散友军移动单位**（调用 `FUN_1406b6390` 自动让位）。
3. **按类型分派两套截然不同的螺旋/环扫寻点引擎**:
   - **网格对齐建筑自动寻点** → `FUN_1406b97a0`（1,632 B，整数阿基米德方螺旋）
   - **自由坐标单位/产兵/空投寻点** → `FUN_1406b9e00` → `FUN_1406ba0b3`（4,393 B，多边形外扩 + 欧氏距离排序环扫）

---

## 2. 引擎一：网格对齐建筑放置螺旋寻点 (`FUN_1406b97a0`, 1,632 B)

当建筑（或 AI/触发器放置带 `CFootprint` 的单位）目标点不可放且允许自动搜附近空位时，调用 `FUN_1406b97a0`（Observed，Rizin 留证见 [rz-push-and-spiral-96242.json](file:///Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/evidence/rz-push-and-spiral-96242.json)）：

### 2.1 带偏置初始方向的精确整数方螺旋（`0x1406b97da..0x1406b9ad5`）

1. **首步方向偏置**：根据参考点与目标点差值 `(dx, dy)`，选绝对值更大的主轴作为初始单位步进向量 `(dirX, dirY) ∈ {(±1,0), (0,±1)}`（优先向玩家/母基地偏置方向搜索）。
2. **经典 `1, 1, 2, 2, 3, 3, 4, 4, ...` 螺旋步进状态机（Observed @ `0x1406b9a96..0x1406b9ad5`）**：
   ```c
   // 每次循环按 1 整格步进（坐标 << 12 转为 Q20.12）
   gx += dirX;
   gy += dirY;
   stepCount += 2;
   if (stepCount >= segLimit) {
       segLimit += 1;
       // 逆时针/顺时针旋转 90°
       int oldDirX = dirX;
       dirX = -dirY;
       dirY =  oldDirX;
       stepCount = 1 - (segLimit & 1); // 奇偶交替，实现每两段边长 +1
   }
   ```
   每次步进正好走 `1, 1, 2, 2, 3, 3, 4, 4...` 格，严密覆盖以目标格为中心的离散网格。

### 2.2 每候选格的栈上 32×32 局部位图快速验证（`0x1406b9990..0x1406b9dc1`）

对螺旋访问的每个整格 `(gx, gy)`：
1. **搜索半径终止检查**：`FUN_1406b43b0` 判定是否已超出最大搜索范围；超出即终止并返回错误码 `0x28`（`CantPlace`）。
2. **地图越界快筛**：检查 `0 <= x <= mapW && 0 <= y <= mapH`。
3. **栈上局部 32×32（`uint32[32][32]`，行跨度 `0x80` B）冲突网格**：
   - 将建筑 Footprint 包围盒平移到 `(gx, gy)` 并截断至最大 `32×32`；
   - `FUN_1406b4570` 写入地形/静态阻挡违例位，`FUN_1406b38e0` 写入动态单位/建筑违例位；
   - 紧凑双层循环把包围盒内所有 `uint32` 全部按位 OR（`0x1406b9b70..0x1406b9b9f`）：只要结果非 0，立刻淘汰进入下一螺旋格！
4. **精细验证**：
   - 若单位有 `InnerRadius > 0`：查 NavMesh 可通行性（`FUN_140790890`）并尝试 `FUN_140792dc0` 边缘微调；
   - 可见性（`FUN_140599da0`）、NavMesh 连通域 ID（`FUN_1407970a0`）、悬崖高度差 `< 1.0`（`FUN_1406db450`）；
   - 可选锚点距离限制（如水晶塔能量范围 / 建造者距离）与总搜索半径平方上限检验；
   - **首个全通过的格点即最优解**，写入输出坐标并返回 `0`（成功）。

---

## 3. 引擎二：多边形外扩 + 欧氏排序环扫寻点 (`FUN_1406ba0b3` + `FUN_1406b2e80`)

当兵营产兵出舱、运输机卸载、闪现落点或无网格单位寻找最近合法落脚点时，SC2 不使用简单格子螺旋，而是采用精度极高、天然贴合任意建筑形状的**多边形外扩欧氏环扫算法**（Observed）：

### 3.1 逐环外扩与递归二分边采样 (`0x1406ba0d0..0x1406bac4a`)

外层循环 `ring = 0 .. maxRings - 1`，每环外扩距离 `offset = (2 * ring + 1) * step`：
1. **有建筑多边形轮廓时（`[rsi + 0x30C] > 0`）**：
   - 遍历建筑 Footprint 多边形的每一条边，计算单位法向量并向外平移 `offset`；
   - **拐角斜接延长因子 `0x6A0 / 0x1000 = 0.4140625 ≈ √2 - 1`**（`imul rdx, rax, 0x6a0` @ `0x1406ba28c`），精确对应八边形/45° 倒角的外扩拐角延伸！
2. **无多边形时**：生成以中心为基准的正方形四条边。
3. **递归二分中点采样 (`FUN_1406b2e80`, 234 B)**：
   对每条外扩线段 $(A, B)$：
   ```c
   void SubdivideEdge(Vec2 A, Vec2 B, uint64 minStepSq, CandidateList* out) {
       while (DistSq(A, B) >= minStepSq) {
           Vec2 M = (A + B) / 2;
           out->push({ M.x, M.y, (uint64)M.x*M.x + (uint64)M.y*M.y });
           SubdivideEdge(A, M, minStepSq, out);
           A = M; // 尾递归消除为循环处理右半段 (M, B)
       }
   }
   ```
4. **确定性欧氏距离排序（Observed @ `0x1406bac80..0x1406bacff`）**：
   用插入排序将当前环内所有 16 字节候选 `{dx, dy, distSq}` 严格按三元组 **`(distSq 升序, dy 升序, dx 升序)`** 排序——把方形/多边形环扫转化为**近似精确的欧氏同心圆扩张**，且完全确定性无平局歧义！

### 3.2 9 级快衰验证流水线（含 2× 绕路比防跨墙生成！`0x1406baf10..0x1406bb1ba`）

按排序顺序遍历候选点 `cand = center + (dx, dy)`，全部通过立刻返回：

| 阶段 | 地址 / 调用 | 校验内容（Observed） |
|---:|---|---|
| **1** | `0x1406baf2b` (`FUN_140563600`) | 地图可玩边界检查 |
| **2** | `0x1406baf58` (`FUN_1406db450`) | 悬崖高度差 `|h(cand) - h(origin)| < 0x1000` (1.0) |
| **3** | `0x1406baf88` (`FUN_140599da0`) | 玩家视野/地形权限校验 |
| **4** | `0x1406bafd6` | **菌毯需求校验**：查 `256×256` 菌毯图 `byte & 0x0F > 0` |
| **5** | `0x1406bb00a` | **禁建/反菌毯掩码校验**：查 `0x1442829c4` 16-bit 掩码 `& 0x3FFF == 0` |
| **6** | `0x1406bb024` (`FUN_140794280`) | **NavMesh 连通域 ID 一致性**：`region(cand) == region(origin)`（O(1) 排除孤岛） |
| **7** | `0x1406bb062` (`FUN_1406b5d50`) | 静态 NavMesh `InnerRadius`（`+0x258`）净空校验 |
| **8** | `0x1406bb08a` + `0x1406bb112` | **连通性 + 2× 绕路比防跨墙**：先查 `PointPathingIsConnected`（`FUN_1407970a0`），再调 `PointPathingCost`（`FUN_140798ba0`），**拒绝 `pathCost < 0` 或 `pathCost > 2 * ceil(euclideanDist)`**！防止兵营在薄墙另一侧生成单位！ |
| **9** | `0x1406bb165` (`FUN_1406b5e50`) | 动态单位 `Radius`（`+0x250`）与 `Collide` 掩码无碰撞校验 |

---

## 4. 建造点友军自动疏散 (`FUN_1406b6390`, 2,552 B)

当你把新建筑放在自家部队脚下（或农民正要去放基地时矿区旁边有部队站着），SC2 不会冷冰冰地报错"位置被阻挡"，而是调用 `FUN_1406b6390` 自动驱散占位友军（Observed）：

1. 遍历建筑 Footprint 范围内的所有友方非建筑、可移动单位。
2. 对每个挡路单位，以建筑中心向外扩展 `footprintRadius + 4.0 格`（`+0x4000`）作为搜索圈，调用 `FUN_140798120` 寻找最近的外部可站立逃离点：
   - 第 1 次尝试：用宽松半径 `unitRadius + 0.375 格`（`+0x600`）找空位；
   - 第 2 次回退：降级为 `InnerRadius`（`+0x258` / `+0x25C`）；
   - 第 3 次兜底：沿当前朝向径向推离。
3. 通过 `FUN_140763800` → `FUN_140762ce0` 给挡路单位下发一条**低优先级、可被玩家随时打断**的移动指令，让友军自动散开让出施工场地！

---

## 5. 90% 还原度 RTS 寻路与移动 Demo 综合复刻蓝图（Inferred）

综合 `01_pathfinding/` 全部 6 篇逆向文档，要从零复刻出具备 **SC2 90% 手感**（丝滑穿阵、群体不震荡、任意体型不卡缝、动态建拆不卡顿、建筑自动避让友军）的 RTS 寻路与移动引擎，推荐采用以下最小完备架构：

### 5.1 核心数据结构清单

1. **全链路 Q20.12 定点数（`int32`）**：坐标、速度、半径、距离全用 `SCALE = 4096` 定点整数（中间乘积用 `int64`），保证跨平台确定性与后续锁步网络同步无缝对接。
2. **双层地形表达**：
   - `256×256` 网格层：存储 `cliffLevel`、`buildableMask`、`creepLevel`、`powerMask`（用于建筑放置与螺旋寻点 O(1) 查询）。
   - **双份 CDT NavMesh**（`staticNavMesh` + `dynamicNavMesh`）：每个三角形存 3 顶点索引、3 邻接索引、3 边约束标记位（bit 15）与预计算连通域 `regionId`；配套 `16×16` 空间提示网格实现 O(1) 点定位。
3. **动态建筑变更策略**：
   - 建造完成/开工：对 `dynamicNavMesh` 执行增量多边形打孔（插入约束边 + 局部 CDT 翻转 + 标记内部不可走 + 局部刷新连通域）。
   - 建筑拆除/起飞：直接 `memcpy(dynamicNavMesh, staticNavMesh)` 再重放当前活跃建筑链表（几十栋建筑仅需 `< 1 ms`，零退化边维护风险！）。
4. **空间四叉树（Quadtree）**：每帧 Phase 5 同步单位位置，供避让、推挤、到达堆积与建造检测共享。

### 5.2 单帧（16 Hz）核心主循环伪代码

```cpp
void SimulationTick_PathingAndMovement() {
    // 0. 提交本帧建筑增删对 dynamicNavMesh 的变更，更新版本号
    NavWorld_CommitPendingChanges();

    // 1. 单单位决策：双路点快路径 + 刹车 + 局部避让 + 侧向加速度限制
    for (Unit* u : activeMobileUnits) {
        if (u->isAir) {
            ComputeAirDesiredVelocity(u);
            ApplyAirSoftSeparation(u);         // FUN_140730f9c + IsSameFlock(50x) + ID破对称
            ClampForwardAndLateralAccel(u);    // FUN_140731a8c
        } else {
            UpdateTwoWaypointsOrRepath(u);     // FUN_140737b10: W1前瞻LOS -> W0快路径 -> CDT A* + Funnel
            UpdateArrivalPackingBonus(u);      // 0x14073725b: 2D圆面积堆积扩张 arrivalRadiusBonus
            ComputeBrakingAndDesiredSpeed(u);  // FUN_140735840: stopVec = t_brake * vel / 2
            Vec2 avoid = ComputeGroundAvoid(u);// FUN_14072fbc0: 最多3障碍, 16-tick预测 + 区间合并 + 靠墙4x惩罚
            BlendHeading_5_1_4_AndClampLat(u, avoid);
        }
        UpdateFixedAngleFacing(u);             // FUN_14073d770: 15-bit CFangle + 2.8°死区 + 5.6° 1/4阻尼
    }

    // 2. 4-Pass 迭代圆碰撞投影推挤 (FUN_140739990 Phase 2)
    for (Unit* u : activeUnits) if (u->flags & ACTIVE)             ResolveCirclePush(u); // Pass 1
    for (Unit* u : activeUnits) if (u->flags & PUSHED_OR_WALL)     ResolveCirclePush(u); // Pass 2
    for (int p = 0; p < 2; ++p)
        for (Unit* u : activeUnits) if (u->isIdleZeroVel())        ResolveCirclePush(u); // Pass 3 & 4
    // 注：ResolveCirclePush 内按 0%/12.5%/50%/87.5%/100% 分配冲量，并立刻对双方 clamp(|vel| <= maxSpeed)!

    // 3. 归位守卫 + NavMesh 贴墙滑动 + 静态圆形阻挡
    for (Unit* u : activeUnits) {
        CheckPushedIdleReturnToPost(u);        // 偏离 > 2r 且满 8 ticks 自动归位
        ClampSpeed(u);
        ClampVelocityToNavMeshWithXYSlide(u);  // FUN_14073c070: 主投影 -> X-only -> Y-only -> 双验证
    }
    ResolveStaticCircleBlockers();             // FUN_14073ce47: 力场切向保速滑行

    // 4. 提交位置、钳位可玩区、更新四叉树
    for (Unit* u : allMobileUnits) {
        u->pos = ClampToPlayableBounds(u->pos + u->vel);
        Quadtree_Update(u);
    }
}
```

### 5.3 最值得优先复刻的 5 个"决定性手感细节"

1. **A* 边宽即兴剪枝 + Funnel 拐点内缩**：无需为不同半径烘焙多套 NavMesh，一套 CDT 即可支持小狗、蟑螂、雷兽无缝混编。
2. **4-Pass 非对称圆推挤 + 双端 `maxSpeed` 即时钳位**：同时获得"大兵碾小兵"、"友军丝滑让路"与"绝不弹飞"三重特性。
3. **2D 面积守恒到达圈扩张（`occupiedArea > max(R_arr², r²)`）**：仅 20 行代码彻底消灭 RTS 群体终点绕圈抖动。
4. **横向阻塞区间 + 靠墙 4× 惩罚**：让地面部队面对一排站岗友军或墙角时，干净利落地从开阔侧绕过去。
5. **双螺旋/环扫放置 + `pathCost <= 2 * dist` 防跨墙 + 友军疏散**：确保造建筑和产兵的交互体验达到商业 3A RTS 水准。
