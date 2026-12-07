import assert from 'node:assert/strict';
import test from 'node:test';
import { toFixed, fromFixed, vecLenFx } from '../src/fixed.js';
import { Simulation, STATE_IDLE } from '../src/simulation.js';

test('Stage 0: Bit-exact determinism across two independent 250-tick runs', () => {
  const runOnce = () => {
    const sim = new Simulation(32, 22);
    sim.loadPreset('arrival_ball');
    for (let t = 0; t < 250; t++) sim.tick();
    return sim.computeStateHash();
  };
  const h1 = runOnce();
  const h2 = runOnce();
  assert.equal(h1, h2, `Determinism mismatch: ${h1} vs ${h2}`);
});

test('Stage 1: On-the-fly radius clearance CDT A* (Marine takes narrow choke, Ultralisk takes wide choke)', () => {
  const sim = new Simulation(32, 22);
  const startX = toFixed(9.0), startY = toFixed(2.7);
  const goalX = toFixed(19.0), goalY = toFixed(2.7);

  // Narrow top gap is y in [2.0 .. 3.45] -> width 1.45 tiles
  const marinePath = sim.pathfinder.findPath(startX, startY, goalX, goalY, toFixed(0.375));
  const ultraPath = sim.pathfinder.findPath(startX, startY, goalX, goalY, toFixed(1.0));

  assert.ok(marinePath.waypoints.length > 0 && marinePath.cost > 0, 'Marine should find path');
  assert.ok(ultraPath.waypoints.length > 0 && ultraPath.cost > 0, 'Ultralisk should find path');
  // Marine crosses straight through narrow top gap (~10 tiles); Ultralisk detours through mid gap (>16 tiles)!
  assert.ok(fromFixed(marinePath.cost) < 12.0, `Marine cost too high: ${fromFixed(marinePath.cost)}`);
  assert.ok(fromFixed(ultraPath.cost) > 15.0, `Ultralisk should detour around narrow gap, got ${fromFixed(ultraPath.cost)}`);
});

test('Stage 2a: 30-Marine Arrival Packing settles calmly with zero infinite orbiting', () => {
  const sim = new Simulation(32, 22);
  sim.loadPreset('arrival_ball');
  for (let t = 0; t < 400; t++) sim.tick();

  const settled = sim.units.filter((u) => u.state === STATE_IDLE && u.vx === 0 && u.vy === 0).length;
  assert.equal(settled, 30, `Expected all 30/30 marines settled calmly, got ${settled}/30`);
});

test('Stage 2b: 20-Unit exact stack unpacks smoothly without maxSpeed explosion or wall clip', () => {
  const sim = new Simulation(32, 22);
  sim.loadPreset('stack_unpack');

  for (let t = 0; t < 80; t++) {
    sim.tick();
    for (const u of sim.units) {
      const step = vecLenFx(u.x - u.prevX, u.y - u.prevY);
      assert.ok(step <= u.maxSpeed + 8, `Unit ${u.id} exceeded maxSpeed: ${step} > ${u.maxSpeed}`);
      if (!u.type.isAir) {
        assert.ok(sim.nav.isWalkable(u.x, u.y), `Ground unit ${u.id} clipped outside walkable NavMesh`);
      }
    }
  }
});

test('Stage 3: Building placement spiral, friendly evacuation, dynamic repath & polygon ring spawn', () => {
  const sim = new Simulation(32, 22);
  // Put a friendly Marine right on (6, 6) and place a 3x3 building on (5, 5)
  const blocker = sim.spawnUnit('marine', 6.5, 6.5, 1);
  sim.tick();

  const b = sim.placeBuildingWithSpiral(5, 5, 3, 3, 1);
  assert.ok(b !== null, 'Building placement should succeed');
  assert.ok(sim.nav.isWalkable(blocker.x, blocker.y), 'Evacuated friendly Marine should be on walkable ground');

  // Spawn a unit from the building via polygon-expanded Euclidean ring
  const spawned = sim.spawnFromBuilding(b, 'marine', 1);
  assert.ok(spawned !== null, 'Polygon ring spawn should find clear spot');
  assert.ok(sim.nav.isWalkable(spawned.x, spawned.y), 'Spawned unit must be walkable');

  // Removing building restores static NavMesh cleanly
  const removed = sim.nav.removeBuilding(b.id);
  assert.ok(removed);
  assert.ok(sim.nav.isWalkable(toFixed(6.5), toFixed(6.5)), 'Demolished footprint should be walkable again');
});
