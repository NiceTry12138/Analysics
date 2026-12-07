/**
 * SC2-style 16 Hz Deterministic Movement, Local Avoidance, 4-Pass Circle Push & Spiral Placement Engine
 *
 * Directly mirrors our verified Base96242 findings (04/05/06_pathfinding docs):
 * - UnitMoveTick_Top 6-Phase pipeline (FUN_140739990)
 * - Dual-waypoint W0/W1 fast path + discrete braking stopVec = t_brake * vel / 2 (FUN_140735840 + FUN_140737b10)
 * - Ground local avoidance: max 3 obstacles, 16-tick lookahead (FUN_14072f210) + blocked lateral intervals
 *   with 4x wall-side inflation (FUN_14072f700 + FUN_14072fbc0) + 5:1:4 blend + LateralAcceleration clamp
 * - Air soft separation (FUN_140730f9c) with IsSameFlock (50x rule, FUN_140731e90) & Unit-ID tie-break
 * - 4-Pass iterative circle push projection with 0%/12.5%/50%/87.5%/100% split & immediate dual maxSpeed clamp (FUN_14073b3f6)
 * - NavMesh wall projection + X-only / Y-only axis slide fallback (FUN_14073c070)
 * - 2D circle-packing arrival radius expansion (0x14073725b) & pushed-idle return-to-post (0x140739fc9)
 * - Grid Archimedean spiral building placement (FUN_1406b97a0), polygon-expanded Euclidean ring spawn (FUN_1406ba0b3),
 *   and friendly blocker evacuation (FUN_1406b6390)
 */

import {
  FP_ONE, FP_HALF, FP_EPS, toFixed, mulFx, divFx, vecLenFx, distSqRaw,
  normalizeFx, dotFx, crossFx, clampFx, absFx,
  wrapAngle15, atan2Angle15, sinAngle15, cosAngle15,
} from './fixed.js';
import { Quadtree } from './quadtree.js';
import { CNavMesh, makeBuildingPolygon } from './navmesh.js';
import { PathFinder } from './pathfinder.js';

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

// Unit Archetypes scaled to Q20.12 per-tick units (16 Hz)
export const UNIT_TYPES = {
  marine: {
    name: 'Marine',
    color: '#4ea8ff',
    radius: toFixed(0.375),
    innerRadius: toFixed(0.375),
    separationRadius: toFixed(0.375),
    maxSpeed: toFixed(2.25 / TICK_HZ),      // 2.25 tiles/sec -> 0.1406/tick
    accel: toFixed(0.14),                   // snappy SC2 infantry accel
    decel: toFixed(0.10),
    lateralAccel: toFixed(0.08),
    turningRate: 1800,                      // CFangle per tick
    pushPriority: 10,
    alliedPushPriority: 10,
    collide: COLLIDE_GROUND,
    isAir: false,
  },
  marauder: {
    name: 'Marauder',
    color: '#ffb74d',
    radius: toFixed(0.5625),
    innerRadius: toFixed(0.5625),
    separationRadius: toFixed(0.5625),
    maxSpeed: toFixed(2.25 / TICK_HZ),
    accel: toFixed(0.11),
    decel: toFixed(0.08),
    lateralAccel: toFixed(0.065),
    turningRate: 1400,
    pushPriority: 10,
    alliedPushPriority: 12,
    collide: COLLIDE_GROUND,
    isAir: false,
  },
  ultralisk: {
    name: 'Ultralisk',
    color: '#c77dff',
    radius: toFixed(1.0),
    innerRadius: toFixed(0.95),
    separationRadius: toFixed(1.0),
    maxSpeed: toFixed(2.95 / TICK_HZ),
    accel: toFixed(0.09),
    decel: toFixed(0.07),
    lateralAccel: toFixed(0.045),
    turningRate: 900,
    pushPriority: 30,                       // Hard-pushes smaller units with 0% pushback!
    alliedPushPriority: 30,
    collide: COLLIDE_GROUND,
    isAir: false,
  },
  mutalisk: {
    name: 'Mutalisk',
    color: '#4ade80',
    radius: toFixed(0.5),
    innerRadius: toFixed(0.0),
    separationRadius: toFixed(0.75),
    maxSpeed: toFixed(3.75 / TICK_HZ),
    accel: toFixed(0.055),
    decel: toFixed(0.045),
    lateralAccel: toFixed(0.032),           // smooth gliding curves
    turningRate: 1100,
    pushPriority: 10,
    alliedPushPriority: 10,
    collide: COLLIDE_AIR,
    isAir: true,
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
    this.forceFields = []; // optional static circular blockers: { x, y, radius }
    this.lastDebug = { avoidIntervals: new Map() };

    this.loadDefaultMap();
  }

  /** Default SC2-style test map with wide ramp (3.2 tiles), narrow choke (1.4 tiles), and center pillar */
  loadDefaultMap() {
    this.units = [];
    this.forceFields = [];
    this.nav.buildings = [];
    this.tickCount = 0;
    this.nextUnitId = 1;
    this.nextBuildingId = 1;

    const rectPoly = (x0, y0, x1, y1) => [
      { x: toFixed(x0), y: toFixed(y0) },
      { x: toFixed(x1), y: toFixed(y0) },
      { x: toFixed(x1), y: toFixed(y1) },
      { x: toFixed(x0), y: toFixed(y1) },
    ];

    // Upper-left wall + Lower-left wall creating:
    // - Top narrow gap: y in [2.0 .. 3.45] -> width 1.45 tiles (Marine r=0.375 fits, Ultralisk r=1.0 blocked!)
    // - Middle wide gap: y in [10.0 .. 14.0] -> width 4.0 tiles (everyone fits!)
    // - Center octagonal pillar for local avoidance / funnel bending tests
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
      x, y,
      prevX: x, prevY: y,
      vx: 0, vy: 0,
      facing: 0,
      radius: type.radius,
      innerRadius: type.innerRadius,
      maxSpeed: type.maxSpeed,
      state: STATE_IDLE,
      holdPos: false,
      // Destination & Home
      destX: x, destY: y,
      homeX: x, homeY: y,
      // Cached Funnel waypoints + W0/W1 (mirrors CUnit +0xC8/+0xD0)
      waypoints: [],
      wpIdx: 0,
      navVersion: 0,
      // SC2 arrival & settling counters
      arrivalBase: 0,
      arrivalBonus: 0,       // [unit + 0xF8]
      idlePushTimer: 0,      // [unit + 0xF4] when idle & displaced
      stuckCount: 0,         // [unit + 0xF0]
      // Per-tick flags (mirrors CUnit +0x33)
      flagPushed: false,     // bit 2 (0x04)
      flagWallHit: false,    // bit 3 (0x08)
      flagActive: false,     // bit 4 (0x10)
      selected: false,
      lastCorridor: [],
      lastAvoidVec: { x: 0, y: 0 },
    };
    this.units.push(u);
    return u;
  }

  issueMove(unit, txFx, tyFx, interruptible = false) {
    unit.destX = clampFx(txFx | 0, FP_ONE >> 2, this.nav.widthFx - (FP_ONE >> 2));
    unit.destY = clampFx(tyFx | 0, FP_ONE >> 2, this.nav.heightFx - (FP_ONE >> 2));
    unit.homeX = unit.destX;
    unit.homeY = unit.destY;
    unit.holdPos = false;
    unit.state = STATE_MOVE;
    unit.arrivalBase = 0;
    unit.arrivalBonus = 0;
    unit.idlePushTimer = 0;
    unit.stuckCount = 0;
    unit.waypoints = [];
    unit.wpIdx = 0;
    unit.navVersion = 0;
    unit.interruptible = interruptible;
  }

  issueHold(unit) {
    unit.holdPos = true;
    unit.state = STATE_HOLD;
    unit.vx = 0;
    unit.vy = 0;
    unit.destX = unit.x;
    unit.destY = unit.y;
    unit.homeX = unit.x;
    unit.homeY = unit.y;
    unit.waypoints = [];
  }

  issueStop(unit) {
    unit.holdPos = false;
    unit.state = STATE_IDLE;
    unit.vx = 0;
    unit.vy = 0;
    unit.destX = unit.x;
    unit.destY = unit.y;
    unit.homeX = unit.x;
    unit.homeY = unit.y;
    unit.waypoints = [];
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
   * Main 16 Hz Simulation Step — Mirrors SC2 UnitMoveTick_Top (FUN_140739990)
   */
  tick() {
    this.tickCount++;
    this.lastDebug.avoidIntervals.clear();

    // Rebuild spatial Quadtree from current positions
    this.quadtree.clear();
    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      u.prevX = u.x;
      u.prevY = u.y;
      this.quadtree.insert(u);
    }

    // === PER-UNIT MOVEMENT DECISION (FUN_140735840 / FUN_140730f9c) ===
    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      u.lastAvoidVec.x = 0;
      u.lastAvoidVec.y = 0;
      if (u.state >= STATE_MOVE) {
        if (u.type.isAir) {
          this._tickAirUnit(u);
        } else {
          this._tickGroundUnit(u);
        }
      } else {
        // Stationary damping
        u.vx = 0;
        u.vy = 0;
      }
    }

    // === PHASE 1: Facing Turn Update + Active Collidable Collection (FUN_140739990) ===
    const activeUnits = [];
    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      if (u.vx !== 0 || u.vy !== 0) {
        this._updateFacing(u);
      }
      u.flagActive = (u.vx !== 0 || u.vy !== 0 || u.flagPushed || u.flagWallHit);
      u.flagPushed = false;
      u.flagWallHit = false;
      activeUnits.push(u);
    }

    // === PHASE 2: 4-Pass Iterative Circle Collision Projection (FUN_14073afc0 -> 0x14073b3f6) ===
    // Pass 1: Active / Moving units
    for (let i = 0; i < activeUnits.length; i++) {
      if (activeUnits[i].flagActive) this._resolveCircleCollisions(activeUnits[i]);
    }
    // Pass 2: Units pushed or wall-hit in Pass 1 (push-wave propagation)
    for (let i = 0; i < activeUnits.length; i++) {
      if (activeUnits[i].flagPushed || activeUnits[i].flagWallHit) {
        this._resolveCircleCollisions(activeUnits[i]);
      }
    }
    // Pass 3 & 4: Stationary / Idle relaxation
    for (let pass = 0; pass < 2; pass++) {
      for (let i = 0; i < activeUnits.length; i++) {
        const u = activeUnits[i];
        if (!u.flagActive && u.state < 5 && u.vx === 0 && u.vy === 0) {
          this._resolveCircleCollisions(u);
        }
      }
    }

    // === PHASE 3: Pushed-Idle Return-to-Post + Final Speed Clamp + NavMesh Wall Slide (FUN_14073c070) ===
    for (let i = 0; i < activeUnits.length; i++) {
      const u = activeUnits[i];
      // Idle pushed-away return-to-post logic (0x140739fc9..0x14073a3f4)
      if (u.state <= 1 && !u.holdPos) {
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

    // === PHASE 4: Static Circle Obstacles Tangential Sliding (FUN_14073ce47) ===
    if (this.forceFields.length > 0) {
      for (let i = 0; i < activeUnits.length; i++) {
        const u = activeUnits[i];
        if (!u.type.isAir) this._resolveStaticCircles(u);
      }
    }

    // === PHASE 5: Position Commit & Playable Map Clamping ===
    const minX = FP_ONE >> 2;
    const minY = FP_ONE >> 2;
    const maxX = this.nav.widthFx - (FP_ONE >> 2);
    const maxY = this.nav.heightFx - (FP_ONE >> 2);

    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      if (u.vx === 0 && u.vy === 0) continue;
      const nx = clampFx((u.x + u.vx) | 0, minX, maxX);
      const ny = clampFx((u.y + u.vy) | 0, minY, maxY);
      u.vx = (nx - u.x) | 0;
      u.vy = (ny - u.y) | 0;
      u.x = nx;
      u.y = ny;
    }
  }

  /**
   * Dual-Waypoint Path Follower + Repath Trigger (FUN_140737b10)
   */
  _updateGroundWaypoints(u) {
    // Re-path if NavMesh version changed or no waypoints
    const needRepath = u.navVersion !== this.nav.version || u.waypoints.length === 0;
    if (!needRepath && u.wpIdx < u.waypoints.length) {
      // 1. Lookahead W1 shortcut (corner cutting)
      if (u.wpIdx + 1 < u.waypoints.length) {
        const w1 = u.waypoints[u.wpIdx + 1];
        const wideR = Math.max(u.innerRadius, 0x200);
        if (this.nav.hasLineOfSight(u.x, u.y, w1.x, w1.y, wideR)) {
          u.wpIdx++;
          return u.waypoints[u.wpIdx];
        }
      }
      // 2. Advance W0 if close enough
      const w0 = u.waypoints[u.wpIdx];
      const d2 = distSqRaw(w0.x - u.x, w0.y - u.y);
      const reachR = Math.max(u.radius, u.maxSpeed * 2);
      if (u.wpIdx + 1 < u.waypoints.length && d2 <= BigInt(reachR) * BigInt(reachR)) {
        u.wpIdx++;
        return u.waypoints[u.wpIdx];
      }
      // 3. O(1) fast path if current W0 still has LOS
      if (this.nav.hasLineOfSight(u.x, u.y, w0.x, w0.y, 0)) {
        return w0;
      }
    }

    // 4. Full 6-Step CDT A* + Funnel
    const res = this.pathfinder.findPath(u.x, u.y, u.destX, u.destY, u.innerRadius);
    u.navVersion = this.nav.version;
    u.lastCorridor = res.corridor;
    if (res.waypoints.length > 0) {
      u.waypoints = res.waypoints;
      u.wpIdx = 0;
      return u.waypoints[0];
    }
    // Unreachable -> stop gracefully
    u.state = STATE_IDLE;
    u.vx = 0;
    u.vy = 0;
    return null;
  }

  /**
   * SC2 Ground Unit Per-Tick Controller (FUN_140735840)
   */
  _tickGroundUnit(u) {
    // 1. Update Arrival Packing Area Expansion (0x14073725b..0x140737586)
    this._updateArrivalPackingBonus(u);

    const wp = this._updateGroundWaypoints(u);
    if (!wp) return;

    const dxDest = u.destX - u.x;
    const dyDest = u.destY - u.y;
    const distDest = vecLenFx(dxDest, dyDest);
    const arrivalR = (u.arrivalBase + u.arrivalBonus) | 0;

    // Reached destination (within arrival circle + half tick step)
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

    // 2. Discrete Braking Distance: stopVec = (t_brake * vel) / 2 (0x140735bca..0x140735cc4)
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

    // 3. Desired direction toward current waypoint W0
    const desDir = normalizeFx(wp.x - u.x, wp.y - u.y);
    if (desDir.len === 0) return;

    const curDir = curSpeed >= 0x40 ? normalizeFx(u.vx, u.vy) : desDir;

    // 4. Smooth heading: normalize(15 * curDir + 16 * desDir) (0x140736333)
    const smoothDir = normalizeFx(
      (15 * curDir.x + 16 * desDir.x) | 0,
      (15 * curDir.y + 16 * desDir.y) | 0,
    );

    // 5. Ground Local Avoidance (FUN_14072fbc0) & exact 5:1:4 blend (0x1407363ea)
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

    // 6. Independent Lateral Acceleration Clamp (0x140736482..0x1407365af)
    if (curSpeed >= 0x40) {
      const dvx = targetVx - u.vx;
      const dvy = targetVy - u.vy;
      // Perpendicular to current velocity: (-curDir.y, curDir.x)
      const perpX = -curDir.y;
      const perpY = curDir.x;
      const latDelta = dotFx(dvx, dvy, perpX, perpY);
      const maxLat = u.type.lateralAccel << 2; // SC2 [type+0x1dc] << 2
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

  /**
   * SC2 Arrival Circle 2D Area Packing Expansion (0x14073725b..0x140737586)
   * Eliminates outer-ring orbiting when 30+ units click the same point!
   */
  _updateArrivalPackingBonus(u) {
    const arrivalR = (u.arrivalBase + u.arrivalBonus) | 0;
    const triggerDist = arrivalR + u.radius * 10;
    const dDestSq = distSqRaw(u.destX - u.x, u.destY - u.y);
    if (dDestSq > BigInt(triggerDist) * BigInt(triggerDist)) {
      return;
    }

    const queryR = (u.radius + arrivalR) | 0;
    const neighbors = this.quadtree.queryCircle(u.destX, u.destY, queryR, u);

    const aCap = Math.max(mulFx(arrivalR, arrivalR), mulFx(u.radius, u.radius));
    let occArea = mulFx(u.radius, u.radius);

    for (let i = 0; i < neighbors.length; i++) {
      const b = neighbors[i];
      if ((b.type.collide & u.type.collide) === 0) continue;
      // Neighbor must be near u's destination
      const bToDestSq = distSqRaw(b.x - u.destX, b.y - u.destY);
      const boundR = (arrivalR + b.radius) | 0;
      if (bToDestSq > BigInt(boundR) * BigInt(boundR)) continue;

      const stationary = b.state < 8 || b.holdPos;
      const sameDest = distSqRaw(u.destX - b.destX, u.destY - b.destY) <
                       BigInt(u.radius + b.radius) * BigInt(u.radius + b.radius);
      if (stationary || sameDest) {
        const rbPad = (b.radius + 0x200) | 0; // +0.125 tile SC2 padding
        occArea = (occArea + mulFx(rbPad, rbPad)) | 0;
      }
    }

    if (occArea > aCap) {
      while (occArea > aCap) {
        u.arrivalBonus = (u.arrivalBonus + u.radius) | 0;
        occArea = (occArea - aCap) | 0;
      }
    } else if (!u.flagPushed && !u.flagWallHit && u.arrivalBonus > 0) {
      // Gently shrink back if destination opened up
      u.arrivalBonus = Math.max(0, (u.arrivalBonus - (u.radius >> 2)) | 0);
    }
  }

  /**
   * SC2 Ground Local Avoidance Combiner (FUN_14072fbc0 + FUN_14072f210 + FUN_14072f700)
   * - Caps obstacles at 3 (0x14072fdb7)
   * - 16-tick predictive lateral repulsion
   * - Blocked lateral interval projection & merging with 4x NavMesh wall penalty
   */
  _computeGroundAvoidance(u, dir) {
    const qCenterX = (u.x + mulFx(dir.x, u.radius * 2)) | 0;
    const qCenterY = (u.y + mulFx(dir.y, u.radius * 2)) | 0;
    const qRadius = (u.radius * 2 + u.maxSpeed * 6) | 0;

    const neighbors = this.quadtree.queryCircle(qCenterX, qCenterY, qRadius, u);
    const intervals = []; // { lo, hi }
    let forceX = 0, forceY = 0;
    let firstSideSign = 0;
    let remainingBudget = 3; // SC2 exact cap of 3 obstacles!

    const perpX = -dir.y;
    const perpY = dir.x;

    for (let i = 0; i < neighbors.length && remainingBudget > 0; i++) {
      const b = neighbors[i];
      if ((b.type.collide & u.type.collide) === 0) continue;

      const relX = (b.x - u.x) | 0;
      const relY = (b.y - u.y) | 0;
      // Forward half-plane check
      if (dotFx(relX, relY, dir.x, dir.y) < 0) continue;

      // Hard PushPriority override: higher-priority unit doesn't steer around lower-priority unit!
      if (u.type.pushPriority > b.type.pushPriority && !b.holdPos) continue;

      // Same-flock moving units don't avoid each other
      if (u.player === b.player && b.state === STATE_MOVE && this.isSameFlock(u, b)) continue;

      const rSum = (u.radius + b.radius - 0x100) | 0; // -0.0625 SC2 tolerance

      // Check if b is sitting on u's destination -> expand arrival instead of orbiting
      const bToDestSq = distSqRaw(b.x - u.destX, b.y - u.destY);
      if (bToDestSq < BigInt(rSum) * BigInt(rSum)) {
        if (distSqRaw(relX, relY) < BigInt(rSum + u.maxSpeed * 2) * BigInt(rSum + u.maxSpeed * 2)) {
          u.arrivalBonus = (u.arrivalBonus + (rSum >> 1)) | 0;
        }
        continue;
      }

      // Predict neighbor next-tick pos (FUN_14072f210 / FUN_14072f700)
      const predX = (b.x + b.vx - u.x) | 0;
      const predY = (b.y + b.vy - u.y) | 0;
      const fwd = dotFx(predX, predY, dir.x, dir.y);
      const lookahead = (u.maxSpeed * 16 + rSum) | 0; // 16 ticks = 1.0 sec
      if (fwd <= 0 || fwd > lookahead) continue;

      remainingBudget--;

      // Lateral projection: cross(dir, pred) = dir.x * predY - dir.y * predX
      const lat = crossFx(dir.x, dir.y, predX, predY);
      let lo = (lat - rSum) | 0;
      let hi = (lat + rSum) | 0;

      // Wall-side 4x inflation check (0x140730a62..0x140730b08)
      const probeR = Math.max(u.innerRadius, 0x200);
      if (hi > 0) {
        const rightProbeX = (b.x + mulFx(perpX, rSum + probeR)) | 0;
        const rightProbeY = (b.y + mulFx(perpY, rSum + probeR)) | 0;
        if (this.nav.circleHitsWall(rightProbeX, rightProbeY, probeR)) {
          hi = ((rSum + probeR) << 2) | 0; // 4x penalty -> forces steering left!
        }
      }
      if (lo < 0) {
        const leftProbeX = (b.x - mulFx(perpX, rSum + probeR)) | 0;
        const leftProbeY = (b.y - mulFx(perpY, rSum + probeR)) | 0;
        if (this.nav.circleHitsWall(leftProbeX, leftProbeY, probeR)) {
          lo = (-((rSum + probeR) << 2)) | 0; // 4x penalty -> forces steering right!
        }
      }

      // Merge into up to 4 interval slots (FUN_14072e550)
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

      // Predictive lateral repulsion (FUN_14072f210)
      const absLat = absFx(lat);
      if (absLat < rSum) {
        const denom = (rSum + 0x200) | 0;
        const weight = divFx(denom - absLat, denom);
        const mag = mulFx(weight, u.maxSpeed);
        const side = lat >= 0 ? -1 : 1;
        if (firstSideSign === 0) firstSideSign = side;
        const fx = mulFx(perpX, mag * firstSideSign);
        const fy = mulFx(perpY, mag * firstSideSign);
        forceX = (forceX + fx) | 0;
        forceY = (forceY + fy) | 0;
      }
    }

    if (intervals.length > 0) {
      this.lastDebug.avoidIntervals.set(u.id, { dir, intervals });
    }

    // Scan merged intervals straddling 0 (0x1407302a9..0x1407302f3)
    let minLo = 0, maxHi = 0;
    for (let k = 0; k < intervals.length; k++) {
      if (intervals[k].lo <= 0 && intervals[k].hi >= 0) {
        if (intervals[k].lo < minLo) minLo = intervals[k].lo;
        if (intervals[k].hi > maxHi) maxHi = intervals[k].hi;
      }
    }

    if (minLo !== maxHi) {
      // Pick side closer to 0 + 0.25 tile (0x400) margin
      let offset = (minLo + maxHi >= 0) ? minLo : maxHi;
      offset = offset >= 0 ? (offset + 0x400) : (offset - 0x400);
      const vx = mulFx(mulFx(perpX, offset), u.maxSpeed);
      const vy = mulFx(mulFx(perpY, offset), u.maxSpeed);
      return { active: true, x: vx, y: vy };
    }

    if (forceX !== 0 || forceY !== 0) {
      return { active: true, x: forceX, y: forceY };
    }
    return { active: false, x: 0, y: 0 };
  }

  /**
   * SC2 Air Unit Steering + Soft Separation (FUN_140730f9c + FUN_140731a8c)
   */
  _tickAirUnit(u) {
    const dx = u.destX - u.x;
    const dy = u.destY - u.y;
    const dist = vecLenFx(dx, dy);

    const arrivalR = (u.arrivalBase + u.arrivalBonus) | 0;
    const curSpeed = vecLenFx(u.vx, u.vy);

    // Check separation from nearby air units of same flock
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

      // Only separate if destinations are also close
      if (distSqRaw(u.destX - b.destX, u.destY - b.destY) >= BigInt(rSep) * BigInt(rSep)) continue;

      if (b.state <= STATE_HOLD || b.state === STATE_BRAKE) {
        u.arrivalBonus = (u.arrivalBonus + (u.radius >> 2)) | 0;
      }

      // Same-heading filter: 2 * dot(vA, vB) >= |vA|^2 (0x1407317d6)
      if (curSpeed > 0) {
        const dotAB = dotFx(u.vx, u.vy, b.vx, b.vy);
        const vASq = dotFx(u.vx, u.vy, u.vx, u.vy);
        if (dotAB * 2 < vASq) continue;
      }

      if (d === 0) {
        // Exact overlap: deterministic Unit-ID symmetry breaking (0x140731853)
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
    let desiredSpeed = (dist <= stopDist + arrivalR)
      ? Math.max(0, curSpeed - u.type.decel)
      : Math.min(u.maxSpeed, curSpeed + u.type.accel);

    let tvx = (mulFx(des.x, desiredSpeed) + sepX) | 0;
    let tvy = (mulFx(des.y, desiredSpeed) + sepY) | 0;

    // Velocity-frame forward + lateral acceleration clamp (FUN_140731a8c)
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

  /**
   * SC2 Fixed-Angle Facing Controller (FUN_14073d770 / 0x14073d7a8)
   * 15-bit CFangle with 0x100 (2.81 deg) deadzone and <0x200 (5.62 deg) 1/4 fine damping.
   */
  _updateFacing(u) {
    const targetAng = atan2Angle15(u.vy, u.vx);
    const diff = wrapAngle15(targetAng - u.facing);
    const absDiff = diff < 0 ? -diff : diff;
    if (absDiff < 0x100) return; // 2.8125 deg deadzone

    let rate = u.type.turningRate;
    if (absDiff < 0x200) {
      rate = Math.max(1, rate >> 2); // 1/4 damping when nearly aligned
    }
    if (absDiff <= rate) {
      u.facing = targetAng;
    } else {
      u.facing = wrapAngle15(u.facing + (diff > 0 ? rate : -rate));
    }
  }

  /**
   * SC2 Unit-vs-Unit Circle Collision Projection & Asymmetric Push Split (FUN_14073afc0 -> 0x14073b3f6)
   * Exact weights: 0% (0x000), 12.5% (0x200), 50% (0x800), 87.5% (0xE00), 100% (0x1000)
   * Followed by IMMEDIATE dual maxSpeed clamp on both A and B!
   */
  _resolveCircleCollisions(a) {
    if (a.type.isAir) return; // Air units use soft separation, not hard circle push

    const neighbors = this.quadtree.queryCircle(a.x, a.y, a.radius * 2 + a.maxSpeed * 2, a);
    for (let i = 0; i < neighbors.length; i++) {
      const b = neighbors[i];
      if ((a.type.collide & b.type.collide) === 0) continue;

      const rSum = (a.radius + b.radius - 0x100) | 0; // -0.0625 SC2 overlap tolerance
      const axNext = (a.x + a.vx) | 0;
      const ayNext = (a.y + a.vy) | 0;
      const bxNext = (b.x + b.vx) | 0;
      const byNext = (b.y + b.vy) | 0;

      let dx = (axNext - bxNext) | 0;
      let dy = (ayNext - byNext) | 0;
      const d2 = distSqRaw(dx, dy);
      if (d2 >= BigInt(rSum) * BigInt(rSum)) continue;

      // Center pass-through sign check vs current positions
      const curDx = (a.x - b.x) | 0;
      const curDy = (a.y - b.y) | 0;
      if (dotFx(dx, dy, curDx, curDy) < 0) {
        dx = curDx;
        dy = curDy;
      }

      let nx, ny, dist;
      const len = vecLenFx(dx, dy);
      if (len === 0) {
        // Zero-distance deterministic fallback using unit ID / facing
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

      const targetDist = (rSum + FP_EPS) | 0; // +4 (+0.001 tile)
      const pen = (targetDist - dist) | 0;
      if (pen <= 0) continue;

      const sepX = mulFx(nx, pen);
      const sepY = mulFx(ny, pen);

      // Compute exact SC2 fixed-point split ratio w (fraction applied to B, 1-w to A)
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

  /**
   * Exact SC2 Push Split Ratio Decision Tree (0x14073b8f0..0x14073ba80)
   * Returns w in Q20.12 = fraction pushed onto B: {0x000, 0x200, 0x800, 0xE00, 0x1000}
   */
  _computePushSplitWeight(a, b) {
    const W_0 = 0x000;
    const W_125 = 0x200;  // 12.5%
    const W_50 = 0x800;   // 50%
    const W_875 = 0xe00;  // 87.5%
    const W_100 = 0x1000; // 100%

    const aHold = a.holdPos && a.vx === 0 && a.vy === 0;
    const bHold = b.holdPos && b.vx === 0 && b.vy === 0;
    if (bHold && !aHold) return W_0;
    if (aHold && !bHold) return W_100;

    // Hard PushPriority (e.g. Ultralisk vs Marine -> 100% / 0%)
    if (a.type.pushPriority > b.type.pushPriority) return W_100;
    if (a.type.pushPriority < b.type.pushPriority) return W_0;

    const aMoving = a.state >= 8;
    const bMoving = b.state >= 8;

    // Enemies: stationary takes 0%, moving takes 100%
    if (a.player !== b.player) {
      if (aMoving && !bMoving) return W_0;
      if (!aMoving && bMoving) return W_100;
      return W_50;
    }

    // Mutually allied: moving vs idle -> 12.5% on moving, 87.5% on idle!
    if (aMoving && !bMoving) return W_875;
    if (!aMoving && bMoving) return W_125;

    // Both moving: AlliedPushPriority -> radius -> maxSpeed -> |vel|^2
    if (a.type.alliedPushPriority !== b.type.alliedPushPriority) {
      return a.type.alliedPushPriority > b.type.alliedPushPriority ? W_875 : W_125;
    }
    if (a.radius !== b.radius) {
      return a.radius > b.radius ? W_875 : W_125;
    }
    if (a.maxSpeed !== b.maxSpeed) {
      return a.maxSpeed > b.maxSpeed ? W_875 : W_125;
    }
    const vASq = distSqRaw(a.vx, a.vy);
    const vBSq = distSqRaw(b.vx, b.vy);
    if (vASq !== vBSq) {
      return vASq > vBSq ? W_875 : W_125;
    }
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

  /**
   * SC2 NavMesh Wall Clamping & X/Y Axis-Separated Slide Fallback (FUN_14073c070 + FUN_140733180)
   */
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

    // Axis-separated slide fallback if stuck on diagonal corner (0x14073c557..0x14073c5c1)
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

  /**
   * SC2 Static Circle Obstacle Tangential Sliding (FUN_14073ce47)
   */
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

      // If destination inside blocker -> expand arrival; else preserve speed (tangential slide!)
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
  // BUILDING PLACEMENT SPIRAL (FUN_1406b97a0), POLYGON RING SPAWN (FUN_1406ba0b3)
  // & FRIENDLY BLOCKER EVACUATION (FUN_1406b6390)
  // =========================================================================

  /** Check if a w x h grid-aligned building can be placed at (gx, gy) */
  canPlaceBuildingAt(gx, gy, w, h, allowEvacuateFriendly = true, player = 1) {
    if (gx < 0 || gy < 0 || gx + w > this.widthTiles || gy + h > this.heightTiles) {
      return { ok: false, blockers: [] };
    }
    for (let dy = 0; dy < h; dy++) {
      for (let dx = 0; dx < w; dx++) {
        if (this.nav.isTileBlocked(gx + dx, gy + dy)) {
          return { ok: false, blockers: [] };
        }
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
      // Circle vs AABB overlap test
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

  /**
   * SC2 Grid-Aligned Building Placement Spiral Search (FUN_1406b97a0)
   * Exact 1, 1, 2, 2, 3, 3, ... integer Archimedean square spiral!
   */
  findBuildingPlacementSpiral(startGx, startGy, w = 3, h = 3, maxSteps = 120, player = 1) {
    let gx = startGx | 0;
    let gy = startGy | 0;
    let dirX = 1, dirY = 0;
    let stepCount = 0;
    let segLimit = 1;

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

  /**
   * Place building using spiral search + SC2 Friendly Blocker Evacuation (FUN_1406b6390)
   */
  placeBuildingWithSpiral(targetGx, targetGy, w = 3, h = 3, player = 1) {
    const res = this.findBuildingPlacementSpiral(targetGx, targetGy, w, h, 120, player);
    if (!res.found) return null;

    const b = this.nav.addBuilding(this.nextBuildingId++, res.gx, res.gy, w, h);

    // Evacuate friendly mobile blockers (FUN_1406b6390)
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
      // Immediately nudge out of footprint if overlapping, and issue interruptible move
      u.x = safe.x;
      u.y = safe.y;
      this.issueMove(u, safe.x, safe.y, true);
    }
    return b;
  }

  /**
   * SC2 Polygon-Expanded Euclidean-Sorted Ring Spawn (FUN_1406ba0b3 + FUN_1406b2e80)
   * Includes the signature `pathCost <= 2 * ceil(euclideanDist)` anti-wall-jump check!
   */
  spawnFromBuilding(building, typeKey = 'marine', player = 1) {
    const type = UNIT_TYPES[typeKey];
    const cx = toFixed(building.gx + building.w * 0.5);
    const cy = toFixed(building.gy + building.h * 0.5);
    const step = toFixed(0.6);
    const minStepSq = BigInt(step) * BigInt(step);
    const MITER_FACTOR = 0x6a0; // 1696 / 4096 ≈ sqrt(2) - 1 (exact SC2 constant @ 0x1406ba28c)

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
        // Outward normal (for CW screen poly: (en.y, -en.x))
        const nx = en.y;
        const ny = -en.x;
        const ext = mulFx(offset, MITER_FACTOR);
        const ax = (p0.x + mulFx(nx, offset) - mulFx(en.x, ext)) | 0;
        const ay = (p0.y + mulFx(ny, offset) - mulFx(en.y, ext)) | 0;
        const bx = (p1.x + mulFx(nx, offset) + mulFx(en.x, ext)) | 0;
        const by = (p1.y + mulFx(ny, offset) + mulFx(en.y, ext)) | 0;
        candidates.push({ x: ax, y: ay, d2: distSqRaw(ax - cx, ay - cy) });
        subdivide(ax, ay, bx, by, candidates);
      }

      // Deterministic sort: (distSq asc, y asc, x asc) — exact SC2 insertion sort key!
      candidates.sort((a, b) => {
        if (a.d2 !== b.d2) return a.d2 < b.d2 ? -1 : 1;
        if (a.y !== b.y) return a.y - b.y;
        return a.x - b.x;
      });

      // Reference anchor just south of building (rally side)
      const refX = cx;
      const refY = toFixed(building.gy + building.h + 0.75);
      const refWalkable = this.nav.isWalkable(refX, refY);

      for (const c of candidates) {
        if (c.x < FP_ONE || c.y < FP_ONE || c.x > this.nav.widthFx - FP_ONE || c.y > this.nav.heightFx - FP_ONE) {
          continue;
        }
        if (!type.isAir && this.nav.circleHitsWall(c.x, c.y, type.innerRadius)) continue;

        // Stage 8: Anti-wall-jump check (pathCost <= 2 * euclideanDist)
        if (!type.isAir && refWalkable) {
          const euc = vecLenFx(c.x - refX, c.y - refY);
          if (euc > FP_ONE) {
            const pRes = this.pathfinder.findPath(refX, refY, c.x, c.y, type.innerRadius);
            if (pRes.cost < 0 || pRes.cost > euc * 2) continue;
          }
        }

        // Stage 9: Dynamic unit clearance check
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
        if (!blocked) {
          const unit = this.spawnUnit(typeKey, c.x / FP_ONE, c.y / FP_ONE, player);
          return unit;
        }
      }
    }
    return null;
  }

  // =========================================================================
  // PRESET SC2 FEEL VERIFICATION SCENARIOS
  // =========================================================================

  loadPreset(name) {
    this.loadDefaultMap();
    if (name === 'arrival_ball') {
      // 30 Marines clicking the exact same point -> verify 2D area-packing settling!
      for (let i = 0; i < 30; i++) {
        const u = this.spawnUnit('marine', 3 + (i % 6) * 0.9, 8 + Math.floor(i / 6) * 0.9, 1);
        this.issueMove(u, toFixed(25), toFixed(11));
      }
    } else if (name === 'radius_choke') {
      // Marines (r=0.375) vs Ultralisks (r=1.0) moving across the map:
      // Marines take the narrow top choke (1.45 tiles); Ultralisks route through the wide mid choke!
      for (let i = 0; i < 8; i++) {
        const m = this.spawnUnit('marine', 8 + (i % 4) * 0.9, 2.0 + Math.floor(i / 4) * 0.9, 1);
        this.issueMove(m, toFixed(20), toFixed(2.7));
      }
      for (let i = 0; i < 3; i++) {
        const ul = this.spawnUnit('ultralisk', 5 + i * 2.2, 3.0, 1);
        this.issueMove(ul, toFixed(20), toFixed(2.7));
      }
    } else if (name === 'ultra_parting') {
      // 24 idle Marines blocking road, 2 Ultralisks march through -> Marines part & return to post!
      for (let i = 0; i < 24; i++) {
        this.spawnUnit('marine', 17 + (i % 4) * 0.95, 9.5 + Math.floor(i / 4) * 0.95, 1);
      }
      const u1 = this.spawnUnit('ultralisk', 9, 11.2, 1);
      const u2 = this.spawnUnit('ultralisk', 9, 13.0, 1);
      this.issueMove(u1, toFixed(27), toFixed(11.5));
      this.issueMove(u2, toFixed(27), toFixed(12.8));
    } else if (name === 'stack_unpack') {
      // 20 Marines spawned on the exact same pixel -> smooth maxSpeed-clamped unpack, no explosions!
      for (let i = 0; i < 20; i++) {
        this.spawnUnit('marine', 8.0, 12.0, 1);
      }
      // Plus 8 stacked Mutalisks flying right -> ID symmetry breaking + soft separation
      for (let i = 0; i < 8; i++) {
        const muta = this.spawnUnit('mutalisk', 6.0, 6.0, 1);
        this.issueMove(muta, toFixed(26), toFixed(15));
      }
    } else if (name === 'hold_flank') {
      // 3 Hold-Position Marauders blocking upper half of mid choke; Marines flank cleanly around open lower half!
      for (let i = 0; i < 3; i++) {
        const h = this.spawnUnit('marauder', 14.0, 10.6 + i * 0.95, 1);
        this.issueHold(h);
      }
      for (let i = 0; i < 12; i++) {
        const m = this.spawnUnit('marine', 5 + (i % 4) * 0.9, 10.2 + Math.floor(i / 4) * 0.9, 1);
        this.issueMove(m, toFixed(25), toFixed(11.5));
      }
    }
  }

  /** Deterministic FNV-1a 32-bit state hash across all units (verifies bit-exact Lockstep!) */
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
    for (let i = 0; i < this.units.length; i++) {
      const u = this.units[i];
      mix(u.id);
      mix(u.x); mix(u.y);
      mix(u.vx); mix(u.vy);
      mix(u.facing);
      mix(u.state);
      mix(u.arrivalBonus);
    }
    return (h >>> 0).toString(16).padStart(8, '0');
  }
}
