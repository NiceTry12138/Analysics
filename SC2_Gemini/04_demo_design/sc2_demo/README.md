# SC2 寻路与微操移动复刻沙盒（Stage 0 ~ Stage 3）

零外部依赖的纯 ES Module + HTML5 Canvas 确定性 RTS 仿真原型，严格按 `01_pathfinding/01..06` 的 SC2 逆向结论逐项复刻，方便一边对照文档学习、一边在画布上直观验证每个算法参数对手感的影响。

## 快速运行

### 1. 运行自动化单元测试与确定性校验（Node 20+）
```bash
source /Users/cong/Desktop/AIProject/rea-env.sh
node --test tests/sim.test.mjs
```

### 2. 启动本地交互画布
```bash
python3 -m http.server 8088 -d /Users/cong/Desktop/AIProject/Analysics/SC2_Gemini/04_demo_design/sc2_demo
```
然后在浏览器打开 `http://127.0.0.1:8088`。

## 模块与逆向文档一一对应表

| 源码文件 | 对应学习阶段 | 复刻的 SC2 核心机制与文档参考 |
|---|---|---|
| `src/fixed.js` | Stage 0 | Q20.12 定点数、纯整数 `isqrt64`、15-bit `CFangle`（`01_terrain_and_navmesh_structures.md`） |
| `src/quadtree.js` | Stage 0 | 空间四叉树 + `0x2D5` 缓冲半径 + 按 Unit ID 排序确定性迭代（`05_local_avoidance_and_push_separation.md`） |
| `src/navmesh.js` | Stage 1 & 3 | 双层地形 + Exact BigInt Bowyer-Watson/Sloan CDT + `16×16` Hint + `triToRegion` + 建筑拆除 Reset+Replay（`01`、`03`） |
| `src/pathfinder.js` | Stage 1 | 6 步寻路管线：Hint 定位 → O(1) 连通域剪枝 → 宽射线 LOS → `unitRadius` 即兴净空 A* → Simple Stupid Funnel → 拐点内缩（`02`） |
| `src/simulation.js` | Stage 2 & 3 | 16 Hz 6 阶段 `UnitMoveTick_Top`：双路点快路径、离散刹车、最多 3 障碍避让 + 靠墙 4× 惩罚 + `5:1:4` 混合、空中同向软分离、4-Pass 非对称圆推挤 + 双端限速、X/Y 分轴贴墙、2D 面积堆积到达圈、网格方螺旋 + 多边形环扫出兵 + 友军疏散（`04`、`05`、`06`） |
| `src/app.js` / `index.html` | 调试可视化 | 60 FPS 插值渲染 + 5 个 SC2 手感验收预设 + CDT/连通域/Funnel/到达圈/避让向量实时图层 |
