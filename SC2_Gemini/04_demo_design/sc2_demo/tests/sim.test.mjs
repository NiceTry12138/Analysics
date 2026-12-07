import assert from 'node:assert/strict';
import test from 'node:test';
import { toFixed, fromFixed, vecLenFx } from '../src/fixed.js';
import { Simulation, STATE_IDLE } from '../src/simulation.js';
import { WPN_IDLE, WPN_DAMAGE_POINT, WPN_BACKSWING, ORDER_ATTACK, ORDER_ATTACK_MOVE } from '../src/combat.js';

test('Stage 0: Bit-exact determinism across two independent 250-tick runs', () => {
  const runOnce = () => {
    const sim = new Simulation(32, 22);
    sim.loadPreset('arrival_ball');
    for (let t = 0; t < 250; t++) sim.tick();
    return sim.computeStateHash();
  };
  assert.equal(runOnce(), runOnce());
});

test('Stage 1: On-the-fly radius clearance CDT A* (Marine takes narrow choke, Ultralisk takes wide choke)', () => {
  const sim = new Simulation(32, 22);
  const startX = toFixed(9.0), startY = toFixed(2.7);
  const goalX = toFixed(19.0), goalY = toFixed(2.7);

  const marinePath = sim.pathfinder.findPath(startX, startY, goalX, goalY, toFixed(0.375));
  const ultraPath = sim.pathfinder.findPath(startX, startY, goalX, goalY, toFixed(1.0));

  assert.ok(marinePath.waypoints.length > 0 && marinePath.cost > 0);
  assert.ok(ultraPath.waypoints.length > 0 && ultraPath.cost > 0);
  assert.ok(fromFixed(marinePath.cost) < 12.0);
  assert.ok(fromFixed(ultraPath.cost) > 15.0);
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
  const blocker = sim.spawnUnit('marine', 6.5, 6.5, 1);
  sim.tick();

  const b = sim.placeBuildingWithSpiral(5, 5, 3, 3, 1);
  assert.ok(b !== null);
  assert.ok(sim.nav.isWalkable(blocker.x, blocker.y));

  const spawned = sim.spawnFromBuilding(b, 'marine', 1);
  assert.ok(spawned !== null && sim.nav.isWalkable(spawned.x, spawned.y));

  assert.ok(sim.nav.removeBuilding(b.id));
  assert.ok(sim.nav.isWalkable(toFixed(6.5), toFixed(6.5)));
});

test('Stage 4a: Weapon 5-State FSM & Stutter-Step Backswing Cancel (bit 22 DamagePoint vs Backswing)', () => {
  const sim = new Simulation(32, 22);
  // Marauder has 2-tick DamagePoint (0.125s) and 0.60s Backswing -> ideal to verify both windows!
  const marauder = sim.spawnUnit('marauder', 8.0, 11.0, 1);
  const enemy = sim.spawnUnit('ultralisk', 11.5, 11.0, 2);
  sim.issueAttackTarget(marauder, enemy);

  // Tick until Marauder enters DamagePoint (State 2, bit 22 == 1)
  let sawDamagePoint = false;
  let sawBackswing = false;
  for (let t = 0; t < 20; t++) {
    sim.tick();
    if (marauder.weapon.state === WPN_DAMAGE_POINT) {
      sawDamagePoint = true;
      assert.equal(marauder.weapon.uninterruptible, true, 'DamagePoint must be uninterruptible (bit 22 = 1)');
    }
    if (marauder.weapon.state === WPN_BACKSWING) {
      sawBackswing = true;
      assert.equal(marauder.weapon.uninterruptible, false, 'Backswing must be cancellable (bit 22 = 0)');
      const cdBefore = marauder.weapon.cooldown;
      assert.ok(cdBefore > 0 && marauder.weapon.stageTimer > 0);
      // Issue Move right-click during Backswing -> must immediately cancel backswing & preserve cooldown!
      sim.issueMove(marauder, toFixed(4.0), toFixed(11.0));
      assert.equal(marauder.weapon.state, WPN_IDLE, 'Move during Backswing must immediately snap weapon to Idle');
      assert.equal(marauder.weapon.stageTimer, 0, 'Backswing stageTimer must be zeroed immediately');
      assert.equal(marauder.weapon.cooldown, cdBefore, 'Period cooldown must continue ticking independently');
      assert.equal(marauder.weapon.backswingCancels, 1);
      break;
    }
  }
  assert.ok(sawDamagePoint, 'Should have observed DamagePoint windup state');
  assert.ok(sawBackswing, 'Should have observed and cancelled Backswing state');
  assert.equal(marauder.weapon.shotsFired, 1);
});

test('Stage 4b: Shift Order Queue + Attack-Move Parent/Child Preemption + AcquireLeashRadius Return', () => {
  const sim = new Simulation(32, 22);
  const marine = sim.spawnUnit('marine', 5.0, 11.0, 1);
  // Enemy Zealot slightly off-path pulls Marine; then Zealot runs far away (> leash 5.5 + 2*0.375)
  const bait = sim.spawnUnit('zealot', 9.0, 11.0, 2);
  sim.issueAttackMove(marine, toFixed(20.0), toFixed(11.0));
  sim.issueMove(marine, toFixed(20.0), toFixed(18.0), false, true); // Shift-queued!
  assert.equal(marine.orderQueue.length, 2);

  // Tick until Marine auto-acquires Zealot as child ORDER_ATTACK preempting ORDER_ATTACK_MOVE
  let preempted = false;
  for (let t = 0; t < 10; t++) {
    sim.tick();
    if (marine.orderQueue[0]?.type === ORDER_ATTACK && marine.orderQueue[1]?.type === ORDER_ATTACK_MOVE) {
      preempted = true;
      break;
    }
  }
  assert.ok(preempted, 'Attack-Move should push child ORDER_ATTACK to front of queue');

  // Pull Marine far away from leash anchor -> child ORDER_ATTACK must cancel and resume parent ORDER_ATTACK_MOVE!
  marine.x = toFixed(18.0);
  marine.y = toFixed(11.0);
  bait.x = toFixed(25.0);
  sim.tick();
  assert.equal(marine.orderQueue[0]?.type, ORDER_ATTACK_MOVE, 'Exceeding AcquireLeashRadius must pop child attack and resume parent');
});

test('Stage 4c: Phoenix AllowedMovement==2 fires while moving + Independent CTurret tracks target', () => {
  const sim = new Simulation(32, 22);
  const phoenix = sim.spawnUnit('phoenix', 8.0, 11.0, 1);
  const muta = sim.spawnUnit('mutalisk', 11.0, 14.0, 2);
  // Fly Phoenix straight east (away from south-east Mutalisk) using plain Move order!
  sim.issueMove(phoenix, toFixed(26.0), toFixed(11.0));

  for (let t = 0; t < 35; t++) sim.tick();

  assert.ok(phoenix.weapon.shotsFired >= 1, 'Phoenix (AllowedMovement=2, onlyInAttackOrder=false) must fire while moving');
  assert.ok(fromFixed(phoenix.x) > 12.0, 'Phoenix must keep moving smoothly without stopping to shoot');
  assert.ok(phoenix.turret.relYaw !== 0, 'Independent CTurret must track off-axis target independently of hull');
});

test('Stage 4d: Stimpack CBehavior stat modifier (+50% speed/atkSpeed) & Full Combat Determinism', () => {
  const runCombat = () => {
    const sim = new Simulation(32, 22);
    sim.loadPreset('stutter_step');
    const firstMarine = sim.units[0];
    const baseSpeed = firstMarine.maxSpeed;
    assert.ok(sim.activateStimpack(firstMarine));
    sim.tick();
    assert.ok(firstMarine.maxSpeed > baseSpeed, 'Stimpack CBehavior must boost maxSpeed via two-level bitmask');
    for (let t = 0; t < 120; t++) sim.tick();
    return sim.computeStateHash();
  };
  assert.equal(runCombat(), runCombat(), 'Full combat + RNG + behaviors must remain bit-exact deterministic');
});
