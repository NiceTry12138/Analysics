# SC2 寻路与微操控制复刻沙盒（Stage 0 ~ Stage 4）

零外部依赖的纯 ES Module + HTML5 Canvas 确定性 RTS 仿真原型，严格按 `01_pathfinding/01..06` 与 `03_behavior/01..03` 的 SC2 逆向结论逐项复刻，方便一边对照文档学习、一边在画布上直观验证每个算法参数对手感的影响。

## 快速运行

### 1. 运行自动化单元测试与确定性校验（9/9 项全覆盖，Node 20+）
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
| `src/fixed.js` | Stage 0 | Q20.12 定点数、纯整数 `isqrt64`、15-bit `CFangle`（`01_pathfinding/01`） |
| `src/quadtree.js` | Stage 0 | 空间四叉树 + `0x2D5` 缓冲半径 + 按 Unit ID 排序确定性迭代（`01_pathfinding/05`） |
| `src/navmesh.js` | Stage 1 & 3 | 双层地形 + Exact BigInt CDT + `16×16` Hint + `triToRegion` + 建筑拆除 Reset+Replay（`01_pathfinding/01,03`） |
| `src/pathfinder.js` | Stage 1 | 6 步寻路管线：Hint 定位 → O(1) 连通域剪枝 → 宽射线 LOS → `unitRadius` 即兴净空 A* → Simple Stupid Funnel → 拐点内缩（`01_pathfinding/02`） |
| `src/combat.js` | Stage 4 | 确定性 PRNG 流（`0x0E`）、`CWeaponLegacy` 5 态 FSM（含 bit 22 `DamagePoint` 不可打断 vs `Backswing` 瞬时取消走 A、`RandomDelay`、子帧余数结转、高攻速压缩）、`AllowedMovement`（凤凰移动射击）、独立 `CTurret`、4 槽仇恨缓存索敌与两级位图 `CBehavior`（兴奋剂）（`03_behavior/01..03`） |
| `src/simulation.js` | Stage 2, 3 & 4 | SC2 **3-Pass 全局同步 Tick**（Behaviors + Shift/Preempt 指令队列 + Attack-Move `AcquireLeashRadius` 回拉 → Speed 重算 & 避让 → 6 阶段移动/4-Pass 非对称圆推挤/X-Y 贴墙/2D 面积到达圈 → 炮塔更新与死亡回收），内置 8 个一键测试预设与 Lockstep FNV-1a 状态哈希 |
| `src/app.js` / `index.html` | 调试可视化 | 60 FPS 插值渲染 + 智能右键/Shift 排队/`A` 攻击移动/`P` 巡逻/`H` 站岗/`T` 兴奋剂/`B` 造建筑 + 实时 CDT/路径/射程/前摇后摇状态点叠加层 |
