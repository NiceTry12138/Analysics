/**
 * SC2-style 16 Hz Deterministic Simulation Engine (Stage 0 ~ Stage 4)
 *
 * Implements SC2's verified 3-Pass Global Lockstep Barrier (FUN_14057e900):
 * - Pass 1: Behaviors (tickBehaviors) -> Order Queue (Shift/Preempt/Attack-Move+Leash) -> 5-State Weapon FSM (Stutter-Step)
 * - Pass 2: Speed/Accel recalc from two-level Behavior bitmasks (FUN_1405806f0) -> Ground/Air Movement Decisions
 * - Global Movement Barrier (FUN_140739990): Facing -> 4-Pass Asymmetric Circle Push -> NavMesh X/Y Wall Slide -> Commit
 * - Pass 3: Independent CTurret Yaw/Idle Tracking (FUN_140818790) -> Projectile Visuals & Death Cleanup
 */

import {
  FP_ONE, FP_EPS, toFixed, mulFx, divFx, vecLenFx, distSqRaw,
  normalizeFx, dotFx, crossFx, clampFx, absFx,
  wrapAngle15, atan2Angle15, sinAngle15, cosAngle15,
} from './fixed.js';
import { Quadtree } from './quadtree.js';
import { CNavMesh, makeBuildingPolygon } from './navmesh.js';
import { PathFinder } from './pathfinder.js';
import {
  ORDER_MOVE, ORDER_ATTACK, ORDER_HOLD, ORDER_ATTACK_MOVE, ORDER_PATROL,
  WPN_IDLE, WPN_BACKSWING,
  ALLOW_MOVE_SLOWING, ALLOW_MOVE_MOVING,
  TURRET_IDLE_HOLD, TURRET_IDLE_RESET_IF_MOVING,
  BHV_MASK_SPEED, BHV_MASK_ATK_SPEED,
  DetRngStream, createWeaponState, createTurretState,
  getUnitSpeedScale, applyBehavior, tickBehaviors,
  cancelWeapon, acquireTarget, tickWeapon, tickTurret,
} from './combat.js';

export const TICK_HZ = 16;

// Unit movement states (mirrors SC2 CUnit +0x93)
export const STATE_IDLE = 0;
export const STATE_HOLD = 6;
export const STATE_MOVE = 9;
export const STATE_BRAKE = 10;
export const STATE_PUSHED_MOVE = 11;

// Collision layer bitmasks (mirrors CUnitType +0x48)
export const COLLIDE_GROUND = 0x0001;
export const COLLIDE_AIR = 0x10000;

export const STIMPACK_BEHAVIOR = {
  id: 'stimpack',
  mask: BHV_MASK_SPEED | BHV_MASK_ATK_SPEED,
  speedMult: toFixed(1.5),
  attackSpeedMult: toFixed(1.5),
  durationTicks: 176, // 11 sec @ 16 Hz
};

// Unit Archetypes faithfully scaled to Q20.12 (16 Hz)
export const UNIT_TYPES = {
  marine: {
    name: 'Marine',
    color: '#4ea8ff',
    maxHp: 45,
    radius: toFixed(0.375),
    innerRadius: toFixed(0.375),
    separationRadius: toFixed(0.375),
    maxSpeed: toFixed(2.25 / TICK_HZ),
    accel: toFixed(0.14),
    decel: toFixed(0.10),
    lateralAccel: toFixed(0.08),
    turningRate: 2200,
    pushPriority: 10,
    alliedPushPriority: 10,
    attackTargetPriority: 20,
    acquireLeashRadius: toFixed(5.5),
    collide: COLLIDE_GROUND,
    isAir: false,
    canStim: true,
    weapon: {
      name: 'C-14 Gauss Rifle',
      damage: 6,
      range: toFixed(5.0),
      scanRange: toFixed(6.5),
      period: toFixed(0.86),
      damagePoint: toFixed(0.05),       // 1 tick uninterruptible windup
      backswing: toFixed(0.50),         // Cancellable backswing for classic stutter-step!
      randomDelayMin: toFixed(-0.0625),
      randomDelayMax: toFixed(0.125),
      arc: 0x0800,                      // ~22.5 deg cone
      allowedMovement: ALLOW_MOVE_SLOWING,
      onlyInAttackOrder: true,
      canHitGround: true,
      canHitAir: true,
      tracerColor: '#fde047',
    },
    turret: null,
  },
  marauder: {
    name: 'Marauder',
    color: '#ffb74d',
    maxHp: 125,
    radius: toFixed(0.5625),
    innerRadius: toFixed(0.5625),
    separationRadius: toFixed(0.5625),
    maxSpeed: toFixed(2.25 / TICK_HZ),
    accel: toFixed(0.11),
    decel: toFixed(0.08),
    lateralAccel: toFixed(0.065),
    turningRate: 1600,
    pushPriority: 10,
    alliedPushPriority: 12,
    attackTargetPriority: 20,
    acquireLeashRadius: toFixed(6.0),
    collide: COLLIDE_GROUND,
    isAir: false,
    canStim: true,
    weapon: {
      name: 'Punisher Grenades',
      damage: 14,
      range: toFixed(6.0),
      scanRange: toFixed(7.0),
      period: toFixed(1.5),
      damagePoint: toFixed(0.125),      // 2 ticks windup
      backswing: toFixed(0.60),
      randomDelayMin: toFixed(-0.0625),
      randomDelayMax: toFixed(0.125),
      arc: 0x0a00,
      allowedMovement: ALLOW_MOVE_SLOWING,
      onlyInAttackOrder: true,
      canHitGround: true,
      canHitAir: false,
      tracerColor: '#fb923c',
    },
    turret: null,
  },
  zealot: {
    name: 'Zealot',
    color: '#facc15',
    maxHp: 150,
    radius: toFixed(0.5),
    innerRadius: toFixed(0.5),
    separationRadius: toFixed(0.5),
    maxSpeed: toFixed(2.75 / TICK_HZ),  // Fast melee pressure for stutter-step testing
    accel: toFixed(0.14),
    decel: toFixed(0.10),
    lateralAccel: toFixed(0.085),
    turningRate: 2400,
    pushPriority: 12,
    alliedPushPriority: 12,
    attackTargetPriority: 20,
    acquireLeashRadius: toFixed(6.0),
    collide: COLLIDE_GROUND,
    isAir: false,
    weapon: {
      name: 'Psi Blades',
      damage: 16,
      range: toFixed(0.25),             // Melee edge-to-edge
      scanRange: toFixed(6.5),
      period: toFixed(1.2),
      damagePoint: toFixed(0.125),
      backswing: toFixed(0.45),
      randomDelayMin: toFixed(-0.0625),
      randomDelayMax: toFixed(0.125),
      arc: 0x1000,
      allowedMovement: ALLOW_MOVE_SLOWING,
      onlyInAttackOrder: true,
      canHitGround: true,
      canHitAir: false,
      tracerColor: '#38bdf8',
    },
    turret: null,
  },
  tank: {
    name: 'Siege Tank',
    color: '#94a3b8',
    maxHp: 175,
    radius: toFixed(0.875),
    innerRadius: toFixed(0.82),
    separationRadius: toFixed(0.875),
    maxSpeed: toFixed(2.25 / TICK_HZ),
    accel: toFixed(0.08),
    decel: toFixed(0.07),
    lateralAccel: toFixed(0.04),
    turningRate: 750,
    pushPriority: 25,
    alliedPushPriority: 25,
    attackTargetPriority: 20,
    acquireLeashRadius: toFixed(7.5),
    collide: COLLIDE_GROUND,
    isAir: false,
    weapon: {
      name: '90mm Twin Cannon',
      damage: 25,
      range: toFixed(7.0),
      scanRange: toFixed(8.5),
      period: toFixed(1.04),
      damagePoint: toFixed(0.125),
      backswing: toFixed(0.50),
      randomDelayMin: toFixed(-0.0625),
      randomDelayMax: toFixed(0.125),
      arc: 0x0600,
      allowedMovement: ALLOW_MOVE_SLOWING,
      onlyInAttackOrder: true,
      canHitGround: true,
      canHitAir: false,
      tracerColor: '#f87171',
    },
    turret: {
      yawStart: 0,
      yawRate: 1400,                    // Independent turret turns much faster than hull!
      yawIdleRate: 600,
      idleMode: TURRET_IDLE_HOLD,       // Holds last aim angle when idle
    },
  },
  ultralisk: {
    name: 'Ultralisk',
    color: '#c77dff',
    maxHp: 500,
    radius: toFixed(1.0),
    innerRadius: toFixed(0.95),
    separationRadius: toFixed(1.0),
    maxSpeed: toFixed(2.95 / TICK_HZ),
    accel: toFixed(0.09),
    decel: toFixed(0.07),
    lateralAccel: toFixed(0.045),
    turningRate: 900,
    pushPriority: 30,                   // Hard-pushes smaller units with 0% pushback!
    alliedPushPriority: 30,
    attackTargetPriority: 20,
    acquireLeashRadius: toFixed(6.5),
    collide: COLLIDE_GROUND,
    isAir: false,
    weapon: {
      name: 'Kaiser Blades',
      damage: 35,
      range: toFixed(1.0),
      scanRange: toFixed(6.0),
      period: toFixed(0.86),
      damagePoint: toFixed(0.1875),
      backswing: toFixed(0.40),
      randomDelayMin: toFixed(-0.0625),
      randomDelayMax: toFixed(0.125),
      arc: 0x1400,
      allowedMovement: ALLOW_MOVE_SLOWING,
      onlyInAttackOrder: true,
      canHitGround: true,
      canHitAir: false,
      tracerColor: '#e879f9',
    },
    turret: null,
  },
  mutalisk: {
    name: 'Mutalisk',
    color: '#4ade80',
    maxHp: 120,
    radius: toFixed(0.5),
    innerRadius: toFixed(0.0),
    separationRadius: toFixed(0.75),
    maxSpeed: toFixed(3.75 / TICK_HZ),
    accel: toFixed(0.055),
    decel: toFixed(0.045),
    lateralAccel: toFixed(0.032),
    turningRate: 1100,
    pushPriority: 10,
    alliedPushPriority: 10,
    attackTargetPriority: 20,
    acquireLeashRadius: toFixed(7.0),
    collide: COLLIDE_AIR,
    isAir: true,
    weapon: {
      name: 'Glaive Wurm',
      damage: 9,
      range: toFixed(3.0),
      scanRange: toFixed(6.0),
      period: toFixed(1.52),
      damagePoint: toFixed(0.125),
      backswing: toFixed(0.45),
      randomDelayMin: toFixed(-0.0625),
      randomDelayMax: toFixed(0.125),
      arc: 0x0c00,
      allowedMovement: ALLOW_MOVE_SLOWING,
      onlyInAttackOrder: true,
      canHitGround: true,
      canHitAir: true,
      tracerColor: '#86efac',
    },
    turret: null,
  },
  phoenix: {
    name: 'Phoenix',
    color: '#22d3ee',
    maxHp: 180,
    radius: toFixed(0.55),
    innerRadius: toFixed(0.0),
    separationRadius: toFixed(0.75),
    maxSpeed: toFixed(4.25 / TICK_HZ),
    accel: toFixed(0.075),
    decel: toFixed(0.055),
    lateralAccel: toFixed(0.045),
    turningRate: 1500,
    pushPriority: 10,
    alliedPushPriority: 10,
    attackTargetPriority: 20,
    acquireLeashRadius: toFixed(8.0),
    collide: COLLIDE_AIR,
    isAir: true,
    weapon: {
      name: 'Ion Cannons',
      damage: 10,
      range: toFixed(5.5),
      scanRange: toFixed(6.5),
      period: toFixed(1.11),
      damagePoint: toFixed(0.0625),
      backswing: toFixed(0.125),
      randomDelayMin: toFixed(-0.0625),
      randomDelayMax: toFixed(0.125),
      arc: 0x8000,                      // 360-deg turret arc!
      allowedMovement: ALLOW_MOVE_MOVING, // SC2 AllowedMovement == 2: FIRES WHILE MOVING!
      onlyInAttackOrder: false,         // Fires independently during Move orders!
      canHitGround: false,
      canHitAir: true,
      tracerColor: '#22d3ee',
    },
    turret: {
      yawStart: 0,
      yawRate: 4096,
      yawIdleRate: 1200,
      idleMode: TURRET_IDLE_RESET_IF_MOVING,
    },
  },
};

export class Simulation {
  constructor(widthTiles = 32, heightTiles = 22) {
    this.widthTiles = widthTiles;
    this.heightTiles = heightTiles;
    this.nav = new CNavMesh(widthTiles, heightTiles);
    this.pathfinder = new PathFinder(this.nav);
    this.quadtree = new Quadtree(0, 0, widthTiles * FP_ONE, heightTiles * FP_ONE);

    this.tickCount = 0;
    this.nextUnitId = 1;
    this.nextBuildingId = 1;
    this.units = [];
    this.unitMap = new Map();
    this.forceFields = [];
    this.tracers = []; // transient visual weapon shots: { ax, ay, bx, by, color, ttl }
    this.rngWeapon = new DetRngStream(0x5c20000e); // SC2 RNG stream 0x0E
    this.lastDebug = { avoidIntervals: new Map() };

    this.loadDefaultMap();
  }

  getUnitById(id) {
    return this.unitMap.get(id) || null;
  }

  loadDefaultMap() {
    this.units = [];
    this.unitMap.clear();
    this.forceFields = [];
    this.tracers = [];
    this.nav.buildings = [];
    this.tickCount = 0;
    this.nextUnitId = 1;
    this.nextBuildingId = 1;
    this.rngWeapon = new DetRngStream(0x5c20000e);

    const rectPoly = (x0, y0, x1, y1) => [
      { x: toFixed(x0), y: toFixed(y0) },
      { x: toFixed(x1), y: toFixed(y0) },
      { x: toFixed(x1), y: toFixed(y1) },
      { x: toFixed(x0), y: toFixed(y1) },
    ];

    const staticPolys = [
      rectPoly(13.0, 0.0, 15.0, 2.0),
      rectPoly(13.0, 3.45, 15.0, 10.0),
      rectPoly(13.0, 14.0, 15.0, 22.0),
      makeBuildingPolygon(21, 9, 3, 4, 0.45),
    ];
    this.nav.setStaticObstacles(staticPolys);
  }

  spawnUnit(typeKey, xTiles, yTiles, player = 1) {
    const type = UNIT_TYPES[typeKey];
    const x = clampFx(toFixed(xTiles), FP_ONE >> 1, this.nav.widthFx - (FP_ONE >> 1));
    const y = clampFx(toFixed(yTiles), FP_ONE >> 1, this.nav.heightFx - (FP_ONE >> 1));
    const u = {
      id: this.nextUnitId++,
      typeKey,
      type,
      player,
      hp: type.maxHp,
      maxHp: type.maxHp,
      x, y,
      prevX: x, prevY: y,
      vx: 0, vy: 0,
      facing: player === 1 ? 0 : 0x4000,
      radius: type.radius,
      innerRadius: type.innerRadius,
      maxSpeed: type.maxSpeed,
      state: STATE_IDLE,
      holdPos: false,
      destX: x, destY: y,
      homeX: x, homeY: y,
      waypoints: [],
      wpIdx: 0,
      navVersion: 0,
      arrivalBase: 0,
      arrivalBonus: 0,
      idlePushTimer: 0,
      stuckCount: 0,
      flagPushed: false,
      flagWallHit: false,
      flagActive: false,
      selected: false,
      lastCorridor: [],
      lastAvoidVec: { x: 0, y: 0 },
      // Stage 4: Order Queue, Weapon FSM, Independent Turret & Behaviors
      orderQueue: [],
      weapon: createWeaponState(type.weapon),
      turret: createTurretState(type.turret),
      behaviors: [],
      behaviorMask: 0,
    };
    this.units.push(u);
    this.unitMap.set(u.id, u);
    return u;
  }

  // =========================================================================
  // STAGE 4: ORDER QUEUE & SMART COMMAND DISPATCH (03_behavior/01)
  // =========================================================================

  /** Enqueue order with SC2 Shift-Queue vs Replace semantics (FUN_14073ea61) */
  enqueueOrder(unit, order, shiftQueue = false) {
    if (shiftQueue && unit.orderQueue.length > 0) {
      // Shift-Patrol merges waypoint into existing Patrol order (FUN_1407628c0 @ 0x1407629c3)
      if (order.type === ORDER_PATROL) {
        const existingPatrol = unit.orderQueue.find((o) => o.type === ORDER_PATROL);
        if (existingPatrol) {
          existingPatrol.patrolPoints.push({ x: order.x, y: order.y });
          return;
        }
      }
      unit.orderQueue.push(order);
      return;
    }

    // Replace command: attempt weapon cancellation (Stutter-Step Backswing Cancel!)
    cancelWeapon(unit);
    unit.orderQueue.length = 0;
    unit.orderQueue.push(order);
    this._startHeadOrder(unit);
  }

  /** SC2 Smart Right-Click (FUN_14074c7f0): Enemy -> Attack, Ground -> Move */
  issueSmartCommand(unit, targetUnit, txFx, tyFx, shiftQueue = false) {
    if (targetUnit && targetUnit.player !== unit.player && unit.weapon) {
      this.issueAttackTarget(unit, targetUnit, shiftQueue);
    } else {
      this.issueMove(unit, txFx, tyFx, false, shiftQueue);
    }
  }

  issueMove(unit, txFx, tyFx, interruptible = false, shiftQueue = false) {
    const x = clampFx(txFx | 0, FP_ONE >> 2, this.nav.widthFx - (FP_ONE >> 2));
    const y = clampFx(tyFx | 0, FP_ONE >> 2, this.nav.heightFx - (FP_ONE >> 2));
    this.enqueueOrder(unit, { type: ORDER_MOVE, x, y, interruptible }, shiftQueue);
  }

  issueAttackMove(unit, txFx, tyFx, shiftQueue = false) {
    const x = clampFx(txFx | 0, FP_ONE >> 2, this.nav.widthFx - (FP_ONE >> 2));
    const y = clampFx(tyFx | 0, FP_ONE >> 2, this.nav.heightFx - (FP_ONE >> 2));
    this.enqueueOrder(unit, { type: ORDER_ATTACK_MOVE, x, y, acquireLevel: 2 }, shiftQueue);
  }

  issueAttackTarget(unit, targetUnit, shiftQueue = false, noChase = false) {
    if (!targetUnit || !unit.weapon) return;
    this.enqueueOrder(unit, {
      type: ORDER_ATTACK,
      targetId: targetUnit.id,
      noChase,
      explicit: true,
    }, shiftQueue);
  }

  issuePatrol(unit, txFx, tyFx, shiftQueue = false) {
    const x = clampFx(txFx | 0, FP_ONE >> 2, this.nav.widthFx - (FP_ONE >> 2));
    const y = clampFx(tyFx | 0, FP_ONE >> 2, this.nav.heightFx - (FP_ONE >> 2));
    this.enqueueOrder(unit, {
      type: ORDER_PATROL,
      x, y,
      patrolPoints: [{ x: unit.x, y: unit.y }, { x, y }],
      patrolIdx: 1,
    }, shiftQueue);
  }

  issueHold(unit) {
    cancelWeapon(unit);
    unit.orderQueue.length = 0;
    unit.orderQueue.push({ type: ORDER_HOLD, x: unit.x, y: unit.y });
    this._startHeadOrder(unit);
  }

  issueStop(unit) {
    cancelWeapon(unit);
    unit.orderQueue.length = 0;
    this._stopMover(unit);
    unit.holdPos = false;
    unit.homeX = unit.x;
    unit.homeY = unit.y;
  }

  /** Activate Stimpack CBehavior on selected Terran bio unit */
  activateStimpack(unit) {
    if (!unit.type.canStim || unit.hp <= 11) return false;
    unit.hp -= 10;
    applyBehavior(unit, STIMPACK_BEHAVIOR);
    return true;
  }

  _setMoverTarget(unit, tx, ty, arrivalBase = 0) {
    unit.destX = clampFx(tx | 0, FP_ONE >> 2, this.nav.widthFx - (FP_ONE >> 2));
    unit.destY = clampFx(ty | 0, FP_ONE >> 2, this.nav.heightFx - (FP_ONE >> 2));
    unit.homeX = unit.destX;
    unit.homeY = unit.destY;
    unit.holdPos = false;
    unit.state = STATE_MOVE;
    unit.arrivalBase = arrivalBase | 0;
    unit.arrivalBonus = 0;
    unit.idlePushTimer = 0;
    unit.stuckCount = 0;
    unit.waypoints = [];
    unit.wpIdx = 0;
    unit.navVersion = 0;
  }

  _stopMover(unit) {
    unit.state = STATE_IDLE;
    unit.vx = 0;
    unit.vy = 0;
    unit.destX = unit.x;
    unit.destY = unit.y;
    unit.waypoints = [];
  }

  _startHeadOrder(unit) {
    const head = unit.orderQueue[0];
    if (!head) {
      this._stopMover(unit);
      unit.holdPos = false;
      return;
    }
    if (head.type === ORDER_MOVE || head.type === ORDER_ATTACK_MOVE) {
      this._setMoverTarget(unit, head.x, head.y, 0);
    } else if (head.type === ORDER_PATROL) {
      const pt = head.patrolPoints[head.patrolIdx];
      this._setMoverTarget(unit, pt.x, pt.y, 0);
    } else if (head.type === ORDER_HOLD) {
      this._stopMover(unit);
      unit.holdPos = true;
      unit.state = STATE_HOLD;
      unit.homeX = unit.x;
      unit.homeY = unit.y;
    } else if (head.type === ORDER_ATTACK) {
      unit.holdPos = !!head.noChase;
      if (head.noChase) {
        this._stopMover(unit);
        unit.state = STATE_HOLD;
      }
    }
  }

  /** Record hit, apply damage, populate 4-slot recent-attacker threat cache on victim */
  applyWeaponHit(attacker, target, weaponSpec) {
    target.hp -= weaponSpec.damage;
    this.tracers.push({
      ax: attacker.x, ay: attacker.y,
      bx: target.x, by: target.y,
      color: weaponSpec.tracerColor || '#fde047',
      ttl: 4,
    });
    // Populate 4-slot recent-attacker cache on victim's weapon ([weapon + 0x60..+0x6F])
    if (target.weapon) {
      const ra = target.weapon.recentAttackers;
      const idx = ra.indexOf(attacker.id);
      if (idx >= 0) ra.splice(idx, 1);
      ra.unshift(attacker.id);
      if (ra.length > 4) ra.length = 4;
    }
  }

  /**
   * SC2 IsSameFlock (FUN_140731e90):
   * 50 * |destA - destB|^2 <= |destA - posA|^2 + |destB - posB|^2
   */
  isSameFlock(a, b) {
    const dDest = distSqRaw(a.destX - b.destX, a.destY - b.destY);
    const dA = distSqRaw(a.destX - a.x, a.destY - a.y);
    const dB = distSqRaw(b.destX - b.x, b.destY - b.y);
    return 50n * dDest <= dA + dB;
  }

  /**
   * SC2 3-Pass Global Lockstep Tick (FUN_14057e900 + FUN_140739990)
   */
  tick() {
    this.tickCount++;
    this.lastDebug.avoidIntervals.clear();

    // Age visual tracers
    for (let i = this.tracers.length - 1; i >= 0; i--) {
      if (--this.tracers[i].ttl <= 0) this.tracers.splice(i, 1);
    }

    // Rebuild spatial Quadtree from current positions
    this.quadtree.clear();
    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      u.prevX = u.x;
      u.prevY = u.y;
      this.quadtree.insert(u);
    }

    // === PASS 1: Behaviors -> Order Queue & Attack-Move Leash -> 5-State Weapon FSM ===
    const unitAimTargets = new Map();
    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      if (u.hp <= 0) continue;

      tickBehaviors(u);
      const aimTarget = this._tickOrderQueueAndWeapon(u);
      if (aimTarget) unitAimTargets.set(u.id, aimTarget);
    }

    // === PASS 2: Speed Stat Recalc (FUN_1405806f0) + Per-Unit Movement Decisions ===
    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      if (u.hp <= 0) continue;

      // Recalculate effective maxSpeed from two-level Behavior bitmasks (e.g. Stimpack +50%)
      u.maxSpeed = mulFx(u.type.maxSpeed, getUnitSpeedScale(u));

      u.lastAvoidVec.x = 0;
      u.lastAvoidVec.y = 0;
      // If weapon is locked in DamagePoint windup (bit 22 == 1) and Slowing, hold velocity
      const weaponLocked = u.weapon && u.weapon.uninterruptible &&
        u.weapon.spec.allowedMovement === ALLOW_MOVE_SLOWING;

      if (u.state >= STATE_MOVE && !weaponLocked) {
        if (u.type.isAir) {
          this._tickAirUnit(u);
        } else {
          this._tickGroundUnit(u);
        }
      } else {
        u.vx = 0;
        u.vy = 0;
      }
    }

    // === GLOBAL MOVEMENT BARRIER (FUN_140739990: UnitMoveTick_Top) ===
    const activeUnits = [];
    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      if (u.hp <= 0) continue;
      if (u.vx !== 0 || u.vy !== 0) {
        this._updateFacing(u);
      }
      u.flagActive = (u.vx !== 0 || u.vy !== 0 || u.flagPushed || u.flagWallHit);
      u.flagPushed = false;
      u.flagWallHit = false;
      activeUnits.push(u);
    }

    // Phase 2: 4-Pass Iterative Circle Collision Projection
    for (let i = 0; i < activeUnits.length; i++) {
      if (activeUnits[i].flagActive) this._resolveCircleCollisions(activeUnits[i]);
    }
    for (let i = 0; i < activeUnits.length; i++) {
      if (activeUnits[i].flagPushed || activeUnits[i].flagWallHit) {
        this._resolveCircleCollisions(activeUnits[i]);
      }
    }
    for (let pass = 0; pass < 2; pass++) {
      for (let i = 0; i < activeUnits.length; i++) {
        const u = activeUnits[i];
        if (!u.flagActive && u.state < 5 && u.vx === 0 && u.vy === 0) {
          this._resolveCircleCollisions(u);
        }
      }
    }

    // Phase 3: Pushed-Idle Return-to-Post + Final Speed Clamp + NavMesh Wall Slide
    for (let i = 0; i < activeUnits.length; i++) {
      const u = activeUnits[i];
      if (u.state <= 1 && !u.holdPos && u.orderQueue.length === 0) {
        if (u.vx === 0 && u.vy === 0) {
          u.idlePushTimer += FP_ONE;
          const distHomeSq = distSqRaw(u.homeX - u.x, u.homeY - u.y);
          const r2 = BigInt(u.radius * 2);
          const r4 = BigInt(u.radius * 4);
          if ((u.idlePushTimer >= 8 * FP_ONE && distHomeSq > r2 * r2) ||
              (u.idlePushTimer >= 32 * FP_ONE && distHomeSq > BigInt(u.radius) * BigInt(u.radius)) ||
              distHomeSq > r4 * r4) {
            this.issueMove(u, u.homeX, u.homeY, true);
          }
        } else {
          u.idlePushTimer = 0;
        }
      }

      this._clampVelocity(u);
      if (!u.type.isAir && (u.vx !== 0 || u.vy !== 0)) {
        this._clampVelocityToNavMesh(u);
      }
    }

    // Phase 4: Static Circle Obstacles Tangential Sliding
    if (this.forceFields.length > 0) {
      for (let i = 0; i < activeUnits.length; i++) {
        const u = activeUnits[i];
        if (!u.type.isAir) this._resolveStaticCircles(u);
      }
    }

    // Phase 5: Position Commit & Playable Map Clamping
    const minX = FP_ONE >> 2;
    const minY = FP_ONE >> 2;
    const maxX = this.nav.widthFx - (FP_ONE >> 2);
    const maxY = this.nav.heightFx - (FP_ONE >> 2);

    for (let i = 0; i < activeUnits.length; i++) {
      const u = activeUnits[i];
      if (u.vx === 0 && u.vy === 0) continue;
      const nx = clampFx((u.x + u.vx) | 0, minX, maxX);
      const ny = clampFx((u.y + u.vy) | 0, minY, maxY);
      u.vx = (nx - u.x) | 0;
      u.vy = (ny - u.y) | 0;
      u.x = nx;
      u.y = ny;
    }

    // === PASS 3: Independent CTurret Updates + Death Cleanup ===
    for (let i = this.units.length - 1; i >= 0; i--) {
      const u = this.units[i];
      if (u.hp <= 0) {
        this.unitMap.delete(u.id);
        this.units.splice(i, 1);
        continue;
      }
      if (u.turret) {
        tickTurret(this, u, unitAimTargets.get(u.id) || null);
      }
    }
  }

  /**
   * Order Queue Tick + Attack-Move Parent/Child Leash + Weapon FSM (FUN_140740575 + FUN_140741576 + FUN_14074de50)
   * Returns current aim target CUnit* (for CTurret tracking in Pass 3).
   */
  _tickOrderQueueAndWeapon(u) {
    let head = u.orderQueue[0] || null;
    const second = u.orderQueue[1] || null;

    // 1. SC2 AcquireLeashRadius Check (FUN_140741576 @ 0x140741581):
    // If head is auto-acquired child ORDER_ATTACK under an ORDER_ATTACK_MOVE/PATROL parent:
    if (head && head.type === ORDER_ATTACK && !head.explicit && second &&
        (second.type === ORDER_ATTACK_MOVE || second.type === ORDER_PATROL)) {
      const leash = (u.radius * 2 + u.type.acquireLeashRadius) | 0;
      const anchorX = head.leashX !== undefined ? head.leashX : second.x;
      const anchorY = head.leashY !== undefined ? head.leashY : second.y;
      if (distSqRaw(u.x - anchorX, u.y - anchorY) > BigInt(leash) * BigInt(leash)) {
        // Exceeded leash -> set SC2 leash-broken flag ([parent + 0x1D] |= 0x20), cancel child, resume parent!
        cancelWeapon(u);
        second.leashBrokenTicks = 16;
        u.orderQueue.shift();
        this._startHeadOrder(u);
        head = u.orderQueue[0] || null;
      }
    }

    if (head && head.leashBrokenTicks > 0) {
      head.leashBrokenTicks--;
    }

    // 2. Check completion of Move / Attack-Move / Patrol orders
    if (head && (head.type === ORDER_MOVE || head.type === ORDER_ATTACK_MOVE)) {
      if (u.state === STATE_IDLE && u.vx === 0 && u.vy === 0) {
        u.orderQueue.shift();
        this._startHeadOrder(u);
        head = u.orderQueue[0] || null;
      }
    } else if (head && head.type === ORDER_PATROL) {
      if (u.state === STATE_IDLE && u.vx === 0 && u.vy === 0) {
        head.patrolIdx = (head.patrolIdx + 1) % head.patrolPoints.length;
        const nextPt = head.patrolPoints[head.patrolIdx];
        this._setMoverTarget(u, nextPt.x, nextPt.y, 0);
      }
    }

    // 3. Auto-Acquire trigger for Idle, Hold, Attack-Move, Patrol (FUN_140740575)
    if (u.weapon) {
      const canAutoAcquire =
        (!head ||
         ((head.type === ORDER_ATTACK_MOVE || head.type === ORDER_PATROL) && !(head.leashBrokenTicks > 0)) ||
         head.type === ORDER_HOLD);

      if (canAutoAcquire) {
        const leashAnchor = head && head.type === ORDER_ATTACK_MOVE ? { x: u.x, y: u.y } : null;
        const found = acquireTarget(this, u, leashAnchor, 0);
        if (found) {
          if (head && head.type === ORDER_HOLD) {
            // Hold Position: fire only if already in weapon range (ECmdFlags bit 26 no-chase!)
            const d = vecLenFx(found.x - u.x, found.y - u.y);
            if (Math.max(0, d - u.radius - found.radius) <= u.weapon.spec.range) {
              tickWeapon(this, u, found, true);
              return found;
            }
          } else {
            // Push child ORDER_ATTACK to front (preempts & suspends Attack-Move/Patrol parent!)
            u.orderQueue.unshift({
              type: ORDER_ATTACK,
              targetId: found.id,
              noChase: false,
              explicit: false,
              leashX: u.x,
              leashY: u.y,
            });
            head = u.orderQueue[0];
          }
        }
      }

      // 4. Fire-while-moving weapons (Phoenix/Diamondback: onlyInAttackOrder == false)
      // Tick independently even during Move orders!
      if (head && head.type === ORDER_MOVE && !u.weapon.spec.onlyInAttackOrder) {
        const movingTarget = acquireTarget(this, u);
        tickWeapon(this, u, movingTarget, !!movingTarget);
        return movingTarget;
      }

      // 5. Execute ORDER_ATTACK 5-state approach/in-range FSM (FUN_14074de50)
      if (head && head.type === ORDER_ATTACK) {
        const tgt = this.getUnitById(head.targetId);
        if (!tgt || tgt.hp <= 0) {
          cancelWeapon(u);
          u.orderQueue.shift();
          this._startHeadOrder(u);
          tickWeapon(this, u, null, false);
          return null;
        }

        const centerDist = vecLenFx(tgt.x - u.x, tgt.y - u.y);
        const edgeDist = Math.max(0, centerDist - u.radius - tgt.radius);

        if (edgeDist > u.weapon.spec.range) {
          if (head.noChase) {
            cancelWeapon(u);
            u.orderQueue.shift();
            this._startHeadOrder(u);
            tickWeapon(this, u, null, false);
            return null;
          }
          // Approach target (State 1/5)
          const desiredRange = Math.max(0, u.weapon.spec.range - 0x200);
          if (u.state < STATE_MOVE || distSqRaw(u.destX - tgt.x, u.destY - tgt.y) > BigInt(0x800) * BigInt(0x800)) {
            this._setMoverTarget(u, tgt.x, tgt.y, desiredRange + u.radius + tgt.radius);
          }
          tickWeapon(this, u, tgt, false);
          return tgt;
        } else {
          // State 3: In Range -> Stop mover (0x14073cdf0) unless AllowedMovement == MOVING!
          if (u.weapon.spec.allowedMovement !== ALLOW_MOVE_MOVING && u.state >= STATE_MOVE) {
            this._stopMover(u);
          }
          tickWeapon(this, u, tgt, true);
          return tgt;
        }
      }

      // Always keep weapon background cooldown ticking!
      tickWeapon(this, u, null, false);
    }
    return null;
  }

  // =========================================================================
  // GROUND & AIR MOVEMENT, LOCAL AVOIDANCE, CIRCLE PUSH & NAVMESH WALL SLIDE
  // =========================================================================

  _updateGroundWaypoints(u) {
    const needRepath = u.navVersion !== this.nav.version || u.waypoints.length === 0;
    if (!needRepath && u.wpIdx < u.waypoints.length) {
      if (u.wpIdx + 1 < u.waypoints.length) {
        const w1 = u.waypoints[u.wpIdx + 1];
        const wideR = Math.max(u.innerRadius, 0x200);
        if (this.nav.hasLineOfSight(u.x, u.y, w1.x, w1.y, wideR)) {
          u.wpIdx++;
          return u.waypoints[u.wpIdx];
        }
      }
      const w0 = u.waypoints[u.wpIdx];
      const d2 = distSqRaw(w0.x - u.x, w0.y - u.y);
      const reachR = Math.max(u.radius, u.maxSpeed * 2);
      if (u.wpIdx + 1 < u.waypoints.length && d2 <= BigInt(reachR) * BigInt(reachR)) {
        u.wpIdx++;
        return u.waypoints[u.wpIdx];
      }
      if (this.nav.hasLineOfSight(u.x, u.y, w0.x, w0.y, 0)) {
        return w0;
      }
    }

    const res = this.pathfinder.findPath(u.x, u.y, u.destX, u.destY, u.innerRadius);
    u.navVersion = this.nav.version;
    u.lastCorridor = res.corridor;
    if (res.waypoints.length > 0) {
      u.waypoints = res.waypoints;
      u.wpIdx = 0;
      return u.waypoints[0];
    }
    u.state = STATE_IDLE;
    u.vx = 0;
    u.vy = 0;
    return null;
  }

  _tickGroundUnit(u) {
    this._updateArrivalPackingBonus(u);

    const wp = this._updateGroundWaypoints(u);
    if (!wp) return;

    const dxDest = u.destX - u.x;
    const dyDest = u.destY - u.y;
    const distDest = vecLenFx(dxDest, dyDest);
    const arrivalR = (u.arrivalBase + u.arrivalBonus) | 0;

    const stopTol = Math.max(arrivalR, u.maxSpeed >> 1);
    if (distDest <= stopTol) {
      u.state = STATE_IDLE;
      u.vx = 0;
      u.vy = 0;
      u.homeX = u.x;
      u.homeY = u.y;
      u.waypoints = [];
      return;
    }

    const curSpeed = vecLenFx(u.vx, u.vy);
    const decel = u.type.decel;
    let tBrake = decel > 0 ? Math.floor(curSpeed / decel) : 1;
    if (u.state === STATE_BRAKE) tBrake += 1;
    const stopX = (u.x + ((tBrake * u.vx) >> 1)) | 0;
    const stopY = (u.y + ((tBrake * u.vy) >> 1)) | 0;
    const distStopToDest = vecLenFx(u.destX - stopX, u.destY - stopY);

    let nextSpeed = curSpeed;
    const isFinalLeg = (u.wpIdx === u.waypoints.length - 1);
    if (isFinalLeg && distStopToDest <= arrivalR && distDest <= arrivalR + curSpeed * (tBrake + 1)) {
      u.state = STATE_BRAKE;
      nextSpeed = Math.max(0, curSpeed - decel);
      if (nextSpeed === 0) {
        u.state = STATE_IDLE;
        u.vx = 0;
        u.vy = 0;
        u.homeX = u.x;
        u.homeY = u.y;
        return;
      }
    } else {
      u.state = STATE_MOVE;
      nextSpeed = Math.min(u.maxSpeed, curSpeed + u.type.accel);
    }

    const desDir = normalizeFx(wp.x - u.x, wp.y - u.y);
    if (desDir.len === 0) return;

    const curDir = curSpeed >= 0x40 ? normalizeFx(u.vx, u.vy) : desDir;
    const smoothDir = normalizeFx(
      (15 * curDir.x + 16 * desDir.x) | 0,
      (15 * curDir.y + 16 * desDir.y) | 0,
    );

    const avoid = this._computeGroundAvoidance(u, smoothDir);
    let finalDir = smoothDir;
    if (avoid.active) {
      u.lastAvoidVec.x = avoid.x;
      u.lastAvoidVec.y = avoid.y;
      const avoidN = normalizeFx(avoid.x, avoid.y);
      finalDir = normalizeFx(
        (5 * curDir.x + 1 * smoothDir.x + 4 * avoidN.x) | 0,
        (5 * curDir.y + 1 * smoothDir.y + 4 * avoidN.y) | 0,
      );
    }

    let targetVx = mulFx(finalDir.x, nextSpeed);
    let targetVy = mulFx(finalDir.y, nextSpeed);

    if (curSpeed >= 0x40) {
      const dvx = targetVx - u.vx;
      const dvy = targetVy - u.vy;
      const perpX = -curDir.y;
      const perpY = curDir.x;
      const latDelta = dotFx(dvx, dvy, perpX, perpY);
      const maxLat = u.type.lateralAccel << 2;
      if (latDelta > maxLat) {
        const excess = latDelta - maxLat;
        targetVx = (targetVx - mulFx(excess, perpX)) | 0;
        targetVy = (targetVy - mulFx(excess, perpY)) | 0;
      } else if (latDelta < -maxLat) {
        const excess = latDelta + maxLat;
        targetVx = (targetVx - mulFx(excess, perpX)) | 0;
        targetVy = (targetVy - mulFx(excess, perpY)) | 0;
      }
    }

    u.vx = targetVx;
    u.vy = targetVy;
  }

  _updateArrivalPackingBonus(u) {
    const arrivalR = (u.arrivalBase + u.arrivalBonus) | 0;
    const triggerDist = arrivalR + u.radius * 10;
    const dDestSq = distSqRaw(u.destX - u.x, u.destY - u.y);
    if (dDestSq > BigInt(triggerDist) * BigInt(triggerDist)) return;

    const queryR = (u.radius + arrivalR) | 0;
    const neighbors = this.quadtree.queryCircle(u.destX, u.destY, queryR, u);

    const aCap = Math.max(mulFx(arrivalR, arrivalR), mulFx(u.radius, u.radius));
    let occArea = mulFx(u.radius, u.radius);

    for (let i = 0; i < neighbors.length; i++) {
      const b = neighbors[i];
      if ((b.type.collide & u.type.collide) === 0) continue;
      const bToDestSq = distSqRaw(b.x - u.destX, b.y - u.destY);
      const boundR = (arrivalR + b.radius) | 0;
      if (bToDestSq > BigInt(boundR) * BigInt(boundR)) continue;

      const stationary = b.state < 8 || b.holdPos;
      const sameDest = distSqRaw(u.destX - b.destX, u.destY - b.destY) <
                       BigInt(u.radius + b.radius) * BigInt(u.radius + b.radius);
      if (stationary || sameDest) {
        const rbPad = (b.radius + 0x200) | 0;
        occArea = (occArea + mulFx(rbPad, rbPad)) | 0;
      }
    }

    if (occArea > aCap) {
      while (occArea > aCap) {
        u.arrivalBonus = (u.arrivalBonus + u.radius) | 0;
        occArea = (occArea - aCap) | 0;
      }
    } else if (!u.flagPushed && !u.flagWallHit && u.arrivalBonus > 0) {
      u.arrivalBonus = Math.max(0, (u.arrivalBonus - (u.radius >> 2)) | 0);
    }
  }

  _computeGroundAvoidance(u, dir) {
    const qCenterX = (u.x + mulFx(dir.x, u.radius * 2)) | 0;
    const qCenterY = (u.y + mulFx(dir.y, u.radius * 2)) | 0;
    const qRadius = (u.radius * 2 + u.maxSpeed * 6) | 0;

    const neighbors = this.quadtree.queryCircle(qCenterX, qCenterY, qRadius, u);
    const intervals = [];
    let forceX = 0, forceY = 0;
    let firstSideSign = 0;
    let remainingBudget = 3;

    const perpX = -dir.y;
    const perpY = dir.x;

    for (let i = 0; i < neighbors.length && remainingBudget > 0; i++) {
      const b = neighbors[i];
      if ((b.type.collide & u.type.collide) === 0) continue;

      const relX = (b.x - u.x) | 0;
      const relY = (b.y - u.y) | 0;
      if (dotFx(relX, relY, dir.x, dir.y) < 0) continue;
      if (u.type.pushPriority > b.type.pushPriority && !b.holdPos) continue;
      if (u.player === b.player && b.state === STATE_MOVE && this.isSameFlock(u, b)) continue;

      const rSum = (u.radius + b.radius - 0x100) | 0;
      const bToDestSq = distSqRaw(b.x - u.destX, b.y - u.destY);
      if (bToDestSq < BigInt(rSum) * BigInt(rSum)) {
        if (distSqRaw(relX, relY) < BigInt(rSum + u.maxSpeed * 2) * BigInt(rSum + u.maxSpeed * 2)) {
          u.arrivalBonus = (u.arrivalBonus + (rSum >> 1)) | 0;
        }
        continue;
      }

      const predX = (b.x + b.vx - u.x) | 0;
      const predY = (b.y + b.vy - u.y) | 0;
      const fwd = dotFx(predX, predY, dir.x, dir.y);
      const lookahead = (u.maxSpeed * 16 + rSum) | 0;
      if (fwd <= 0 || fwd > lookahead) continue;

      remainingBudget--;

      const lat = crossFx(dir.x, dir.y, predX, predY);
      let lo = (lat - rSum) | 0;
      let hi = (lat + rSum) | 0;

      const probeR = Math.max(u.innerRadius, 0x200);
      if (hi > 0) {
        const rightProbeX = (b.x + mulFx(perpX, rSum + probeR)) | 0;
        const rightProbeY = (b.y + mulFx(perpY, rSum + probeR)) | 0;
        if (this.nav.circleHitsWall(rightProbeX, rightProbeY, probeR)) {
          hi = ((rSum + probeR) << 2) | 0;
        }
      }
      if (lo < 0) {
        const leftProbeX = (b.x - mulFx(perpX, rSum + probeR)) | 0;
        const leftProbeY = (b.y - mulFx(perpY, rSum + probeR)) | 0;
        if (this.nav.circleHitsWall(leftProbeX, leftProbeY, probeR)) {
          lo = (-((rSum + probeR) << 2)) | 0;
        }
      }

      let merged = false;
      for (let k = 0; k < intervals.length; k++) {
        if (lo <= intervals[k].hi && hi >= intervals[k].lo) {
          intervals[k].lo = Math.min(intervals[k].lo, lo);
          intervals[k].hi = Math.max(intervals[k].hi, hi);
          merged = true;
          break;
        }
      }
      if (!merged && intervals.length < 4) {
        intervals.push({ lo, hi });
      }

      const absLat = absFx(lat);
      if (absLat < rSum) {
        const denom = (rSum + 0x200) | 0;
        const weight = divFx(denom - absLat, denom);
        const mag = mulFx(weight, u.maxSpeed);
        const side = lat >= 0 ? -1 : 1;
        if (firstSideSign === 0) firstSideSign = side;
        forceX = (forceX + mulFx(perpX, mag * firstSideSign)) | 0;
        forceY = (forceY + mulFx(perpY, mag * firstSideSign)) | 0;
      }
    }

    if (intervals.length > 0) {
      this.lastDebug.avoidIntervals.set(u.id, { dir, intervals });
    }

    let minLo = 0, maxHi = 0;
    for (let k = 0; k < intervals.length; k++) {
      if (intervals[k].lo <= 0 && intervals[k].hi >= 0) {
        if (intervals[k].lo < minLo) minLo = intervals[k].lo;
        if (intervals[k].hi > maxHi) maxHi = intervals[k].hi;
      }
    }

    if (minLo !== maxHi) {
      let offset = (minLo + maxHi >= 0) ? minLo : maxHi;
      offset = offset >= 0 ? (offset + 0x400) : (offset - 0x400);
      return {
        active: true,
        x: mulFx(mulFx(perpX, offset), u.maxSpeed),
        y: mulFx(mulFx(perpY, offset), u.maxSpeed),
      };
    }

    if (forceX !== 0 || forceY !== 0) {
      return { active: true, x: forceX, y: forceY };
    }
    return { active: false, x: 0, y: 0 };
  }

  _tickAirUnit(u) {
    const dx = u.destX - u.x;
    const dy = u.destY - u.y;
    const dist = vecLenFx(dx, dy);

    const arrivalR = (u.arrivalBase + u.arrivalBonus) | 0;
    const curSpeed = vecLenFx(u.vx, u.vy);

    const neighbors = this.quadtree.queryCircle(u.x, u.y, u.type.separationRadius * 2, u);
    let sepX = 0, sepY = 0;
    let sepCount = 0;

    for (let i = 0; i < neighbors.length; i++) {
      const b = neighbors[i];
      if (!b.type.isAir) continue;
      if (!this.isSameFlock(u, b)) continue;

      const rSep = (u.type.separationRadius + b.type.separationRadius) | 0;
      const rx = (u.x - b.x) | 0;
      const ry = (u.y - b.y) | 0;
      const d = vecLenFx(rx, ry);
      if (d >= rSep) continue;

      if (distSqRaw(u.destX - b.destX, u.destY - b.destY) >= BigInt(rSep) * BigInt(rSep)) continue;

      if (b.state <= STATE_HOLD || b.state === STATE_BRAKE) {
        u.arrivalBonus = (u.arrivalBonus + (u.radius >> 2)) | 0;
      }

      if (curSpeed > 0) {
        const dotAB = dotFx(u.vx, u.vy, b.vx, b.vy);
        const vASq = dotFx(u.vx, u.vy, u.vx, u.vy);
        if (dotAB * 2 < vASq) continue;
      }

      if (d === 0) {
        const sign = b.id < u.id ? 1 : -1;
        sepX = (sepX + sign * ((u.vx >> 2) || 64)) | 0;
        sepY = (sepY + sign * ((u.vy >> 2) || 64)) | 0;
      } else {
        const n = normalizeFx(rx, ry);
        const push = mulFx(b.maxSpeed, rSep - d);
        sepX = (sepX + mulFx(n.x, push)) | 0;
        sepY = (sepY + mulFx(n.y, push)) | 0;
      }
      sepCount++;
    }

    if (dist <= Math.max(arrivalR, u.maxSpeed >> 1) && sepCount === 0) {
      u.state = STATE_IDLE;
      u.vx = 0;
      u.vy = 0;
      return;
    }

    const des = normalizeFx(dx, dy);
    const tBrake = u.type.decel > 0 ? Math.floor(curSpeed / u.type.decel) : 1;
    const stopDist = (tBrake * curSpeed) >> 1;
    const desiredSpeed = (dist <= stopDist + arrivalR)
      ? Math.max(0, curSpeed - u.type.decel)
      : Math.min(u.maxSpeed, curSpeed + u.type.accel);

    const tvx = (mulFx(des.x, desiredSpeed) + sepX) | 0;
    const tvy = (mulFx(des.y, desiredSpeed) + sepY) | 0;

    if (curSpeed >= 0x40) {
      const curDir = normalizeFx(u.vx, u.vy);
      const dvx = tvx - u.vx;
      const dvy = tvy - u.vy;
      const fwdDelta = clampFx(dotFx(dvx, dvy, curDir.x, curDir.y), -(u.type.decel), u.type.accel);
      const perpX = -curDir.y, perpY = curDir.x;
      const latDelta = clampFx(dotFx(dvx, dvy, perpX, perpY), -u.type.lateralAccel, u.type.lateralAccel);
      u.vx = (u.vx + mulFx(curDir.x, fwdDelta) + mulFx(perpX, latDelta)) | 0;
      u.vy = (u.vy + mulFx(curDir.y, fwdDelta) + mulFx(perpY, latDelta)) | 0;
    } else {
      u.vx = tvx;
      u.vy = tvy;
    }
    this._clampVelocity(u);
  }

  _updateFacing(u) {
    const targetAng = atan2Angle15(u.vy, u.vx);
    const diff = wrapAngle15(targetAng - u.facing);
    const absDiff = diff < 0 ? -diff : diff;
    if (absDiff < 0x100) return;

    let rate = u.type.turningRate;
    if (absDiff < 0x200) rate = Math.max(1, rate >> 2);
    u.facing = absDiff <= rate
      ? targetAng
      : wrapAngle15(u.facing + (diff > 0 ? rate : -rate));
  }

  _resolveCircleCollisions(a) {
    if (a.type.isAir) return;

    const neighbors = this.quadtree.queryCircle(a.x, a.y, a.radius * 2 + a.maxSpeed * 2, a);
    for (let i = 0; i < neighbors.length; i++) {
      const b = neighbors[i];
      if ((a.type.collide & b.type.collide) === 0) continue;

      const rSum = (a.radius + b.radius - 0x100) | 0;
      const axNext = (a.x + a.vx) | 0;
      const ayNext = (a.y + a.vy) | 0;
      const bxNext = (b.x + b.vx) | 0;
      const byNext = (b.y + b.vy) | 0;

      let dx = (axNext - bxNext) | 0;
      let dy = (ayNext - byNext) | 0;
      const d2 = distSqRaw(dx, dy);
      if (d2 >= BigInt(rSum) * BigInt(rSum)) continue;

      const curDx = (a.x - b.x) | 0;
      const curDy = (a.y - b.y) | 0;
      if (dotFx(dx, dy, curDx, curDy) < 0) {
        dx = curDx;
        dy = curDy;
      }

      let nx, ny, dist;
      const len = vecLenFx(dx, dy);
      if (len === 0) {
        const ang = (a.facing + ((a.id * 4099) & 0x7fff)) & 0x7fff;
        nx = cosAngle15(ang);
        ny = sinAngle15(ang);
        dist = 0;
      } else {
        const n = normalizeFx(dx, dy);
        nx = n.x;
        ny = n.y;
        dist = len;
      }

      const targetDist = (rSum + FP_EPS) | 0;
      const pen = (targetDist - dist) | 0;
      if (pen <= 0) continue;

      const sepX = mulFx(nx, pen);
      const sepY = mulFx(ny, pen);

      const w = this._computePushSplitWeight(a, b);
      const wA = (FP_ONE - w) | 0;

      if (w > 0) {
        b.vx = (b.vx - mulFx(sepX, w)) | 0;
        b.vy = (b.vy - mulFx(sepY, w)) | 0;
        b.flagPushed = true;
        this._clampVelocity(b);
      }
      if (wA > 0) {
        a.vx = (a.vx + mulFx(sepX, wA)) | 0;
        a.vy = (a.vy + mulFx(sepY, wA)) | 0;
        a.flagPushed = true;
        this._clampVelocity(a);
      }
    }
  }

  _computePushSplitWeight(a, b) {
    const W_0 = 0x000, W_125 = 0x200, W_50 = 0x800, W_875 = 0xe00, W_100 = 0x1000;
    const aHold = a.holdPos && a.vx === 0 && a.vy === 0;
    const bHold = b.holdPos && b.vx === 0 && b.vy === 0;
    if (bHold && !aHold) return W_0;
    if (aHold && !bHold) return W_100;

    if (a.type.pushPriority > b.type.pushPriority) return W_100;
    if (a.type.pushPriority < b.type.pushPriority) return W_0;

    const aMoving = a.state >= 8;
    const bMoving = b.state >= 8;
    if (a.player !== b.player) {
      if (aMoving && !bMoving) return W_0;
      if (!aMoving && bMoving) return W_100;
      return W_50;
    }

    if (aMoving && !bMoving) return W_875;
    if (!aMoving && bMoving) return W_125;
    if (a.type.alliedPushPriority !== b.type.alliedPushPriority) {
      return a.type.alliedPushPriority > b.type.alliedPushPriority ? W_875 : W_125;
    }
    if (a.radius !== b.radius) return a.radius > b.radius ? W_875 : W_125;
    if (a.maxSpeed !== b.maxSpeed) return a.maxSpeed > b.maxSpeed ? W_875 : W_125;
    const vASq = distSqRaw(a.vx, a.vy);
    const vBSq = distSqRaw(b.vx, b.vy);
    if (vASq !== vBSq) return vASq > vBSq ? W_875 : W_125;
    return W_50;
  }

  _clampVelocity(u) {
    const spd2 = distSqRaw(u.vx, u.vy);
    const max2 = BigInt(u.maxSpeed) * BigInt(u.maxSpeed);
    if (spd2 > max2) {
      const n = normalizeFx(u.vx, u.vy);
      u.vx = mulFx(n.x, u.maxSpeed);
      u.vy = mulFx(n.y, u.maxSpeed);
    }
  }

  _clampVelocityToNavMesh(u) {
    const r = u.innerRadius;
    const tryMove = (tx, ty) => {
      const p = this.nav.pushOutFromWalls(tx, ty, r);
      if (this.nav.isWalkable(p.x, p.y) && this.nav.hasLineOfSight(u.x, u.y, p.x, p.y, 0)) {
        return p;
      }
      return null;
    };

    const targetX = (u.x + u.vx) | 0;
    const targetY = (u.y + u.vy) | 0;
    let res = tryMove(targetX, targetY);

    if (!res || (res.x === u.x && res.y === u.y)) {
      const xSlide = tryMove(targetX, u.y);
      if (xSlide && (xSlide.x !== u.x || xSlide.y !== u.y)) {
        res = xSlide;
        u.flagWallHit = true;
      } else {
        const ySlide = tryMove(u.x, targetY);
        if (ySlide && (ySlide.x !== u.x || ySlide.y !== u.y)) {
          res = ySlide;
          u.flagWallHit = true;
        }
      }
    }

    if (!res) {
      u.vx = 0;
      u.vy = 0;
      u.flagWallHit = true;
      if (u.state === STATE_PUSHED_MOVE) u.arrivalBonus += u.radius;
      return;
    }

    if (res.pushed) u.flagWallHit = true;
    u.vx = (res.x - u.x) | 0;
    u.vy = (res.y - u.y) | 0;
  }

  _resolveStaticCircles(u) {
    for (const ff of this.forceFields) {
      const rSum = (ff.radius + u.radius) | 0;
      const nx = (u.x + u.vx) | 0;
      const ny = (u.y + u.vy) | 0;
      const dx = (nx - ff.x) | 0;
      const dy = (ny - ff.y) | 0;
      if (distSqRaw(dx, dy) >= BigInt(rSum) * BigInt(rSum)) continue;

      const origSpeed = vecLenFx(u.vx, u.vy);
      const n = normalizeFx(dx, dy);
      const outX = (ff.x + mulFx(n.x, rSum + FP_EPS)) | 0;
      const outY = (ff.y + mulFx(n.y, rSum + FP_EPS)) | 0;
      u.vx = (outX - u.x) | 0;
      u.vy = (outY - u.y) | 0;

      if (distSqRaw(u.destX - ff.x, u.destY - ff.y) < BigInt(rSum) * BigInt(rSum)) {
        u.arrivalBonus += u.radius;
      } else if (origSpeed > 0) {
        const vn = normalizeFx(u.vx, u.vy);
        u.vx = mulFx(vn.x, origSpeed);
        u.vy = mulFx(vn.y, origSpeed);
      }
    }
  }

  // =========================================================================
  // BUILDING PLACEMENT SPIRAL, POLYGON RING SPAWN & FRIENDLY EVACUATION
  // =========================================================================

  canPlaceBuildingAt(gx, gy, w, h, allowEvacuateFriendly = true, player = 1) {
    if (gx < 0 || gy < 0 || gx + w > this.widthTiles || gy + h > this.heightTiles) {
      return { ok: false, blockers: [] };
    }
    for (let dy = 0; dy < h; dy++) {
      for (let dx = 0; dx < w; dx++) {
        if (this.nav.isTileBlocked(gx + dx, gy + dy)) return { ok: false, blockers: [] };
      }
    }

    const x0 = toFixed(gx), y0 = toFixed(gy);
    const x1 = toFixed(gx + w), y1 = toFixed(gy + h);
    const cx = (x0 + x1) >> 1;
    const cy = (y0 + y1) >> 1;
    const halfDiag = vecLenFx(x1 - cx, y1 - cy);
    const nearby = this.quadtree.queryCircle(cx, cy, halfDiag);
    const blockers = [];

    for (const u of nearby) {
      if (u.type.isAir) continue;
      const clX = clampFx(u.x, x0, x1);
      const clY = clampFx(u.y, y0, y1);
      if (distSqRaw(u.x - clX, u.y - clY) < BigInt(u.radius) * BigInt(u.radius)) {
        if (!allowEvacuateFriendly || u.player !== player || u.holdPos) {
          return { ok: false, blockers: [] };
        }
        blockers.push(u);
      }
    }
    return { ok: true, blockers };
  }

  findBuildingPlacementSpiral(startGx, startGy, w = 3, h = 3, maxSteps = 120, player = 1) {
    let gx = startGx | 0, gy = startGy | 0;
    let dirX = 1, dirY = 0;
    let stepCount = 0, segLimit = 1;

    for (let s = 0; s < maxSteps; s++) {
      const check = this.canPlaceBuildingAt(gx, gy, w, h, true, player);
      if (check.ok) return { found: true, gx, gy, blockers: check.blockers };
      gx += dirX;
      gy += dirY;
      stepCount += 2;
      if (stepCount >= segLimit) {
        segLimit += 1;
        const oldDx = dirX;
        dirX = -dirY;
        dirY = oldDx;
        stepCount = 1 - (segLimit & 1);
      }
    }
    return { found: false, gx: startGx, gy: startGy, blockers: [] };
  }

  placeBuildingWithSpiral(targetGx, targetGy, w = 3, h = 3, player = 1) {
    const res = this.findBuildingPlacementSpiral(targetGx, targetGy, w, h, 120, player);
    if (!res.found) return null;

    const b = this.nav.addBuilding(this.nextBuildingId++, res.gx, res.gy, w, h);
    const cx = toFixed(res.gx + w * 0.5);
    const cy = toFixed(res.gy + h * 0.5);
    const escapeDist = toFixed(Math.max(w, h) * 0.5 + 1.5);
    for (const u of res.blockers) {
      const dir = normalizeFx(u.x - cx, u.y - cy);
      const dx = dir.len > 0 ? dir.x : FP_ONE;
      const dy = dir.len > 0 ? dir.y : 0;
      const rawExitX = (cx + mulFx(dx, escapeDist)) | 0;
      const rawExitY = (cy + mulFx(dy, escapeDist)) | 0;
      const safe = this.nav.pushOutFromWalls(rawExitX, rawExitY, u.radius + 0x600);
      u.x = safe.x;
      u.y = safe.y;
      this.issueMove(u, safe.x, safe.y, true);
    }
    return b;
  }

  spawnFromBuilding(building, typeKey = 'marine', player = 1) {
    const type = UNIT_TYPES[typeKey];
    const cx = toFixed(building.gx + building.w * 0.5);
    const cy = toFixed(building.gy + building.h * 0.5);
    const step = toFixed(0.6);
    const minStepSq = BigInt(step) * BigInt(step);
    const MITER_FACTOR = 0x6a0;

    const subdivide = (ax, ay, bx, by, out) => {
      let curAx = ax, curAy = ay;
      while (distSqRaw(bx - curAx, by - curAy) >= minStepSq) {
        const mx = (curAx + bx) >> 1;
        const my = (curAy + by) >> 1;
        out.push({ x: mx, y: my, d2: distSqRaw(mx - cx, my - cy) });
        subdivide(curAx, curAy, mx, my, out);
        curAx = mx;
        curAy = my;
      }
    };

    for (let ring = 0; ring < 6; ring++) {
      const offset = ((2 * ring + 1) * (type.radius + 0x200)) | 0;
      const candidates = [];
      const poly = building.poly;

      for (let i = 0; i < poly.length; i++) {
        const p0 = poly[i];
        const p1 = poly[(i + 1) % poly.length];
        const en = normalizeFx(p1.x - p0.x, p1.y - p0.y);
        const nx = en.y, ny = -en.x;
        const ext = mulFx(offset, MITER_FACTOR);
        const ax = (p0.x + mulFx(nx, offset) - mulFx(en.x, ext)) | 0;
        const ay = (p0.y + mulFx(ny, offset) - mulFx(en.y, ext)) | 0;
        const bx = (p1.x + mulFx(nx, offset) + mulFx(en.x, ext)) | 0;
        const by = (p1.y + mulFx(ny, offset) + mulFx(en.y, ext)) | 0;
        candidates.push({ x: ax, y: ay, d2: distSqRaw(ax - cx, ay - cy) });
        subdivide(ax, ay, bx, by, candidates);
      }

      candidates.sort((a, b) => {
        if (a.d2 !== b.d2) return a.d2 < b.d2 ? -1 : 1;
        if (a.y !== b.y) return a.y - b.y;
        return a.x - b.x;
      });

      const refX = cx;
      const refY = toFixed(building.gy + building.h + 0.75);
      const refWalkable = this.nav.isWalkable(refX, refY);

      for (const c of candidates) {
        if (c.x < FP_ONE || c.y < FP_ONE || c.x > this.nav.widthFx - FP_ONE || c.y > this.nav.heightFx - FP_ONE) {
          continue;
        }
        if (!type.isAir && this.nav.circleHitsWall(c.x, c.y, type.innerRadius)) continue;
        if (!type.isAir && refWalkable) {
          const euc = vecLenFx(c.x - refX, c.y - refY);
          if (euc > FP_ONE) {
            const pRes = this.pathfinder.findPath(refX, refY, c.x, c.y, type.innerRadius);
            if (pRes.cost < 0 || pRes.cost > euc * 2) continue;
          }
        }
        const near = this.quadtree.queryCircle(c.x, c.y, type.radius * 2);
        let blocked = false;
        for (const u of near) {
          if ((u.type.collide & type.collide) === 0) continue;
          const rSum = u.radius + type.radius;
          if (distSqRaw(u.x - c.x, u.y - c.y) < BigInt(rSum) * BigInt(rSum)) {
            blocked = true;
            break;
          }
        }
        if (!blocked) return this.spawnUnit(typeKey, c.x / FP_ONE, c.y / FP_ONE, player);
      }
    }
    return null;
  }

  // =========================================================================
  // PRESET SC2 FEEL & COMBAT MICRO SCENARIOS (Stage 1 ~ Stage 4)
  // =========================================================================

  loadPreset(name) {
    this.loadDefaultMap();
    if (name === 'arrival_ball') {
      for (let i = 0; i < 30; i++) {
        const u = this.spawnUnit('marine', 3 + (i % 6) * 0.9, 8 + Math.floor(i / 6) * 0.9, 1);
        this.issueMove(u, toFixed(25), toFixed(11));
      }
    } else if (name === 'radius_choke') {
      for (let i = 0; i < 8; i++) {
        const m = this.spawnUnit('marine', 8 + (i % 4) * 0.9, 2.0 + Math.floor(i / 4) * 0.9, 1);
        this.issueMove(m, toFixed(20), toFixed(2.7));
      }
      for (let i = 0; i < 3; i++) {
        const ul = this.spawnUnit('ultralisk', 5 + i * 2.2, 3.0, 1);
        this.issueMove(ul, toFixed(20), toFixed(2.7));
      }
    } else if (name === 'ultra_parting') {
      for (let i = 0; i < 24; i++) {
        this.spawnUnit('marine', 17 + (i % 4) * 0.95, 9.5 + Math.floor(i / 4) * 0.95, 1);
      }
      const u1 = this.spawnUnit('ultralisk', 9, 11.2, 1);
      const u2 = this.spawnUnit('ultralisk', 9, 13.0, 1);
      this.issueMove(u1, toFixed(27), toFixed(11.5));
      this.issueMove(u2, toFixed(27), toFixed(12.8));
    } else if (name === 'stack_unpack') {
      for (let i = 0; i < 20; i++) this.spawnUnit('marine', 8.0, 12.0, 1);
      for (let i = 0; i < 8; i++) {
        const muta = this.spawnUnit('mutalisk', 6.0, 6.0, 1);
        this.issueMove(muta, toFixed(26), toFixed(15));
      }
    } else if (name === 'hold_flank') {
      for (let i = 0; i < 3; i++) {
        const h = this.spawnUnit('marauder', 14.0, 10.6 + i * 0.95, 1);
        this.issueHold(h);
      }
      for (let i = 0; i < 12; i++) {
        const m = this.spawnUnit('marine', 5 + (i % 4) * 0.9, 10.2 + Math.floor(i / 4) * 0.9, 1);
        this.issueMove(m, toFixed(25), toFixed(11.5));
      }
    } else if (name === 'stutter_step') {
      // Stage 4 Preset 6: 10 Player-1 Marines (pre-selected!) vs 8 Player-2 Attack-Moving Zealots!
      for (let i = 0; i < 10; i++) {
        const m = this.spawnUnit('marine', 10 + (i % 2) * 0.9, 8.5 + Math.floor(i / 2) * 0.95, 1);
        m.selected = true;
      }
      for (let i = 0; i < 8; i++) {
        const z = this.spawnUnit('zealot', 20 + (i % 2) * 1.1, 8.5 + Math.floor(i / 2) * 1.1, 2);
        this.issueAttackMove(z, toFixed(6), toFixed(11));
      }
    } else if (name === 'phoenix_kite') {
      // Stage 4 Preset 7: 5 Phoenixes (AllowedMovement == 2: Fire-While-Moving!) kiting 6 Mutalisks
      for (let i = 0; i < 5; i++) {
        const p = this.spawnUnit('phoenix', 10 + i * 0.8, 10 + (i % 2) * 1.0, 1);
        p.selected = true;
        this.issuePatrol(p, toFixed(24), toFixed(6));
        this.issuePatrol(p, toFixed(24), toFixed(17), true);
        this.issuePatrol(p, toFixed(8), toFixed(17), true);
      }
      for (let i = 0; i < 6; i++) {
        const m = this.spawnUnit('mutalisk', 18 + (i % 3) * 1.0, 11 + Math.floor(i / 3) * 1.0, 2);
        this.issueAttackMove(m, toFixed(8), toFixed(11));
      }
    } else if (name === 'attack_move_leash') {
      // Stage 4 Preset 8: Combined arms (Marines + Siege Tanks with independent Hold turrets) Attack-Move clash
      for (let i = 0; i < 8; i++) {
        const m = this.spawnUnit('marine', 5 + (i % 2) * 0.9, 9 + Math.floor(i / 2) * 0.9, 1);
        this.issueAttackMove(m, toFixed(27), toFixed(11));
      }
      for (let i = 0; i < 2; i++) {
        const t = this.spawnUnit('tank', 3.5, 10.2 + i * 2.2, 1);
        this.issueAttackMove(t, toFixed(25), toFixed(11.5));
      }
      for (let i = 0; i < 6; i++) {
        const z = this.spawnUnit('zealot', 26 + (i % 2) * 1.1, 9.5 + Math.floor(i / 2) * 1.1, 2);
        this.issueAttackMove(z, toFixed(5), toFixed(11));
      }
      for (let i = 0; i < 4; i++) {
        const m2 = this.spawnUnit('marauder', 28, 9.5 + i * 1.2, 2);
        this.issueAttackMove(m2, toFixed(5), toFixed(11));
      }
    }
  }

  /** Deterministic FNV-1a 32-bit state hash across all units, weapons, turrets & RNG (Lockstep Checksum!) */
  computeStateHash() {
    let h = 0x811c9dc5;
    const mix = (v) => {
      h ^= (v & 0xff); h = Math.imul(h, 0x01000193);
      h ^= ((v >> 8) & 0xff); h = Math.imul(h, 0x01000193);
      h ^= ((v >> 16) & 0xff); h = Math.imul(h, 0x01000193);
      h ^= ((v >> 24) & 0xff); h = Math.imul(h, 0x01000193);
    };
    mix(this.tickCount);
    mix(this.nav.version);
    mix(this.rngWeapon.state);
    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      mix(u.id);
      mix(u.hp);
      mix(u.x); mix(u.y);
      mix(u.vx); mix(u.vy);
      mix(u.facing);
      mix(u.state);
      mix(u.arrivalBonus);
      if (u.weapon) {
        // Mirrors SC2 CWeaponLegacy::ComputeChecksum (FUN_1408f4d80): hashes stageTimer, swingScale, unintUpper, unintTimer!
        mix(u.weapon.state);
        mix(u.weapon.stageTimer);
        mix(u.weapon.cooldown);
        mix(u.weapon.swingScale);
        mix(u.weapon.unintTimer);
      }
      if (u.turret) mix(u.turret.relYaw);
    }
    return (h >>> 0).toString(16).padStart(8, '0');
  }
}
