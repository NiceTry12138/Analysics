/**
 * SC2-style Unit Behavior, Order Queue, 5-State Weapon Stutter-Step FSM,
 * Target Acquisition, Independent Turret Runtime, and Two-Level Bitmask Behaviors
 *
 * Directly mirrors our verified Base96242 findings (03_behavior/01..03):
 * - Deterministic PRNG streams (0x0E Weapon RandomDelay, 0x0C Turret Fidget)
 * - Order Queue: Shift-Queue (push_back), Replace, Attack-Move Parent/Child Preempt (push_front) + AcquireLeashRadius
 * - CWeaponLegacy 5-State FSM (FUN_1408f4b10):
 *     State 0 (Idle/FireInit) -> 1 (PreSwing) -> 2 (DamagePoint, bit 22 Uninterruptible!)
 *     -> 3 (Fire/Effect) -> 4 (Backswing, bit 22 = 0!) -> 0, with zero-tick same-frame transitions!
 * - Exact SC2 Stutter-Step Backswing Cancel (FUN_1408f3020):
 *     During DamagePoint (bit 22 == 1): sets pendingCancel (bit 23), does NOT abort current shot;
 *     During Backswing   (bit 22 == 0): zeroes stageTimer=0, snaps state=0 immediately, while Period ticks in background!
 * - AllowedMovement: 0 (Slowing/Stop to fire) vs 2 (Moving: Phoenix/Diamondback fire while moving!)
 * - Independent CTurret Runtime (FUN_140818790): 15-bit relYaw, Idle modes (ResetIfMoving / Hold / FollowMovement)
 * - Two-level subscription bitmask CBehavior stat modifiers (e.g. Stimpack +50% speed & attack speed)
 */

import {
  FP_ONE, toFixed, mulFx, divFx, vecLenFx, distSqRaw,
  wrapAngle15, atan2Angle15, absFx,
} from './fixed.js';

// Order types (mirrors SC2 OrderTypeId)
export const ORDER_MOVE = 0;
export const ORDER_ATTACK = 1;       // Child or explicit attack order
export const ORDER_HOLD = 2;         // Hold Position (no-chase bit 26)
export const ORDER_ATTACK_MOVE = 0x16; // Parent order with AcquireLeashRadius
export const ORDER_PATROL = 0x17;    // Patrol with Shift-appendable waypoints

// Weapon FSM states (mirrors CWeaponLegacy +0x4C)
export const WPN_IDLE = 0;
export const WPN_PRESWING = 1;
export const WPN_DAMAGE_POINT = 2;
export const WPN_FIRE = 3;
export const WPN_BACKSWING = 4;

// Weapon AllowedMovement (mirrors [cat_sub + 0x114])
export const ALLOW_MOVE_SLOWING = 0;
export const ALLOW_MOVE_RESTRICTED = 1;
export const ALLOW_MOVE_MOVING = 2;

// Turret Idle Modes (mirrors ETurretIdle [cat + 0x8C])
export const TURRET_IDLE_RESET = 0;
export const TURRET_IDLE_RESET_IF_MOVING = 1;
export const TURRET_IDLE_HOLD = 3;
export const TURRET_IDLE_FOLLOW_MOVE = 4;

// Behavior subscription bitmask flags (mirrors CBehaviorContainer unit-level mask)
export const BHV_MASK_SPEED = 1 << 0;       // q = 0x18 / 0x21
export const BHV_MASK_ATK_SPEED = 1 << 1;   // weapon speedScale
export const BHV_MASK_ACQUIRE = 1 << 2;     // q = 0x26

/** Deterministic Xorshift32 PRNG per stream (mirrors SC2 FUN_1406a9540 stream separation) */
export class DetRngStream {
  constructor(seed = 0x12345678) {
    this.state = (seed | 0) || 1;
  }
  nextU32() {
    let x = this.state | 0;
    x ^= x << 13;
    x ^= x >>> 17;
    x ^= x << 5;
    this.state = x | 0;
    return x >>> 0;
  }
  /** Deterministic range [minFx, maxFx] inclusive in Q20.12 */
  rangeFx(minFx, maxFx) {
    if (maxFx <= minFx) return minFx;
    const span = (maxFx - minFx + 1) >>> 0;
    return (minFx + (this.nextU32() % span)) | 0;
  }
}

/** Create runtime CWeaponLegacy instance from weapon spec */
export function createWeaponState(spec) {
  if (!spec) return null;
  return {
    spec,
    state: WPN_IDLE,         // [+0x4C] 0..4
    stageTimer: 0,           // [+0x98] Q12 seconds (scaled by 4096)
    cooldown: 0,             // independent Period cooldown in Q12 seconds
    swingScale: FP_ONE,      // [+0x9C] high-attack-speed compression factor
    unintTimer: 0,           // [+0xA4] uninterruptible countdown
    unintUpper: 0,           // [+0xA0] uninterruptible window upper threshold
    uninterruptible: false,  // [+0x48] bit 22 (0x400000)
    pendingCancel: false,    // [+0x48] bit 23 (0x800000)
    targetId: 0,
    recentAttackers: [],     // 4-slot recent-attacker cache [+0x60..+0x6F]
    shotsFired: 0,
    backswingCancels: 0,     // instrumentation for learning & tests!
  };
}

/** Create runtime CTurret instance from turret spec */
export function createTurretState(spec) {
  if (!spec) return null;
  return {
    spec,
    relYaw: spec.yawStart || 0, // [+0x38] 15-bit relative yaw
    targetId: 0,
  };
}

/**
 * SC2 Two-Level Subscription Bitmask Behavior Query (FUN_14071bb70 + FUN_140824670)
 */
export function getUnitSpeedScale(unit) {
  if ((unit.behaviorMask & BHV_MASK_SPEED) === 0) return FP_ONE;
  let scale = FP_ONE;
  for (let i = 0; i < unit.behaviors.length; i++) {
    const b = unit.behaviors[i];
    if (b.mask & BHV_MASK_SPEED) {
      scale = mulFx(scale, b.speedMult);
    }
  }
  return scale;
}

export function getUnitAttackSpeedScale(unit) {
  if ((unit.behaviorMask & BHV_MASK_ATK_SPEED) === 0) return FP_ONE;
  let scale = FP_ONE;
  for (let i = 0; i < unit.behaviors.length; i++) {
    const b = unit.behaviors[i];
    if (b.mask & BHV_MASK_ATK_SPEED) {
      scale = mulFx(scale, b.attackSpeedMult);
    }
  }
  return scale;
}

export function applyBehavior(unit, behavior) {
  // Refresh existing buff of same id if already present
  const existing = unit.behaviors.find((b) => b.id === behavior.id);
  if (existing) {
    existing.remainingTicks = behavior.durationTicks;
    return;
  }
  unit.behaviors.push({
    ...behavior,
    remainingTicks: behavior.durationTicks,
  });
  unit.behaviorMask |= behavior.mask;
}

export function tickBehaviors(unit) {
  if (unit.behaviors.length === 0) return;
  let mask = 0;
  for (let i = unit.behaviors.length - 1; i >= 0; i--) {
    const b = unit.behaviors[i];
    b.remainingTicks--;
    if (b.remainingTicks <= 0) {
      unit.behaviors.splice(i, 1);
    } else {
      mask |= b.mask;
    }
  }
  unit.behaviorMask = mask;
}

/**
 * SC2 Weapon Cancellation / Backswing Cancel (FUN_1408f3020)
 * Returns true if weapon was immediately cancelled, false if protected by bit 22 (DamagePoint)!
 */
export function cancelWeapon(unit) {
  const w = unit.weapon;
  if (!w || w.state === WPN_IDLE) return true;

  if (w.uninterruptible) {
    // Bit 22 == 1: DamagePoint is protected -> defer cancel via bit 23!
    w.pendingCancel = true;
    return false;
  }

  // Bit 22 == 0 (e.g. State 4 Backswing): IMMEDIATELY zero stageTimer & snap to Idle!
  if (w.state === WPN_BACKSWING && w.stageTimer > 0) {
    w.backswingCancels++;
  }
  w.stageTimer = 0;
  w.state = WPN_IDLE;
  w.pendingCancel = false;
  w.targetId = 0;
  return true;
}

/**
 * SC2 Exact 15-bit Fixed-Point Arc Check (FUN_140819733 @ 0x140819957):
 * arcWidth = 2 * |wrap15(theta - worldHeading)| <= weaponArc
 */
export function isWithinWeaponArc(unit, target, arc) {
  if (arc >= 0x8000) return true;
  const worldHeading = wrapAngle15(unit.facing + (unit.turret ? unit.turret.relYaw : 0));
  const theta = atan2Angle15(target.y - unit.y, target.x - unit.x);
  const diff = wrapAngle15(theta - worldHeading);
  const absDiff = diff < 0 ? -diff : diff;
  return (absDiff << 1) <= arc;
}

/**
 * SC2 Target Acquisition & Priority Sorting (FUN_14074b030 -> FUN_1408ec630)
 * - Scans Quadtree within effective scan range (restricted to weaponRange if HoldPosition!)
 * - Pre-seeds 4 recent-attacker slots ([weapon + 0x60..+0x6F])
 * - Ranks by: (inRange bit, AttackTargetPriority, -distance / -angleDiff)
 */
export function acquireTarget(sim, unit, leashAnchor = null, leashRadius = 0) {
  const w = unit.weapon;
  if (!w) return null;
  const spec = w.spec;

  const isImmobile = unit.holdPos;
  const scanRange = isImmobile ? spec.range : Math.max(spec.range, spec.scanRange);

  const candidates = sim.quadtree.queryCircle(unit.x, unit.y, scanRange + sim.quadtree.maxUnitRadius, unit);

  // Also include 4 recent-attacker slots if alive & in range
  const seen = new Set(candidates.map((c) => c.id));
  for (let i = 0; i < w.recentAttackers.length; i++) {
    const attacker = sim.getUnitById(w.recentAttackers[i]);
    if (attacker && attacker.hp > 0 && !seen.has(attacker.id)) {
      candidates.push(attacker);
      seen.add(attacker.id);
    }
  }

  let best = null;
  let bestScore = -1;
  let bestDistSq = 0n;

  for (let i = 0; i < candidates.length; i++) {
    const c = candidates[i];
    if (c.hp <= 0 || c.player === unit.player) continue;
    if (c.type.isAir && !spec.canHitAir) continue;
    if (!c.type.isAir && !spec.canHitGround) continue;

    // Edge-to-edge distance check (SC2 subtracts rA + rB)
    const centerDist = vecLenFx(c.x - unit.x, c.y - unit.y);
    const edgeDist = Math.max(0, centerDist - unit.radius - c.radius);
    if (edgeDist > scanRange) continue;

    // Leash check against Attack-Move parent anchor
    if (leashAnchor && leashRadius > 0) {
      const lSq = distSqRaw(c.x - leashAnchor.x, c.y - leashAnchor.y);
      if (lSq > BigInt(leashRadius) * BigInt(leashRadius)) continue;
    }

    const inRange = edgeDist <= spec.range ? 1 : 0;
    const isAttacker = w.recentAttackers.includes(c.id) ? 1 : 0;
    const prio = c.type.attackTargetPriority || 20;

    // Packed score mirrors [cand + 0x08] unsigned comparison:
    // Priority tier > in-range bit > recent-attacker threat
    const score = (prio << 4) | (inRange << 2) | (isAttacker << 1);
    const dSq = distSqRaw(c.x - unit.x, c.y - unit.y);

    if (score > bestScore || (score === bestScore && dSq < bestDistSq)) {
      bestScore = score;
      bestDistSq = dSq;
      best = c;
    }
  }
  return best;
}

/**
 * SC2 Exact 5-State CWeaponLegacy FSM Tick (FUN_1408f4b10)
 * 1 tick = 1/16 s = 0x100 (256) in Q12 seconds!
 */
export function tickWeapon(sim, unit, targetUnit, canInitiate) {
  const w = unit.weapon;
  if (!w) return;
  const spec = w.spec;
  const DT_Q12 = 0x100; // 1/16 s = 256 / 4096

  // 1. Always decrement timers (cooldown runs independently in background!)
  if (w.cooldown > 0) w.cooldown -= DT_Q12;
  if (w.stageTimer > 0) w.stageTimer -= DT_Q12;
  if (w.unintTimer > 0) w.unintTimer -= DT_Q12;

  // 2. Refresh bit 22 Uninterruptible Window (0x1408f4b95..0x1408f4bbf)
  w.uninterruptible = (w.unintTimer > 0) && (w.unintTimer <= w.unintUpper);

  // Helper to check AllowedMovement ([cat_sub + 0x114] @ 0x1408f3b7a)
  const movementAllowsFire = () => {
    if (spec.allowedMovement === ALLOW_MOVE_MOVING) return true; // Phoenix / Diamondback!
    const spd2 = distSqRaw(unit.vx, unit.vy);
    if (spd2 === 0n) return true;
    const decel = unit.type.decel;
    return spd2 < BigInt(decel) * BigInt(decel);
  };

  // Validate active target still alive & in range (+ small leash tolerance during swing)
  const targetValid = (extraRange = 0) => {
    if (!targetUnit || targetUnit.hp <= 0) return false;
    const d = vecLenFx(targetUnit.x - unit.x, targetUnit.y - unit.y);
    const edgeDist = Math.max(0, d - unit.radius - targetUnit.radius);
    return edgeDist <= spec.range + extraRange;
  };

  // 5-State dispatch with same-tick zero-delay tail transitions!
  let safety = 0;
  while (safety++ < 6) {
    if (w.state === WPN_IDLE) {
      if (!canInitiate || !targetValid(0)) return;
      if (w.cooldown > 0) return;
      if (!movementAllowsFire()) return;
      if (!isWithinWeaponArc(unit, targetUnit, spec.arc)) {
        // Turn hull (if no turret) toward target
        if (!unit.turret) {
          const desired = atan2Angle15(targetUnit.y - unit.y, targetUnit.x - unit.x);
          const diff = wrapAngle15(desired - unit.facing);
          const absD = absFx(diff);
          const rate = unit.type.turningRate;
          unit.facing = absD <= rate ? desired : wrapAngle15(unit.facing + (diff > 0 ? rate : -rate));
        }
        return;
      }

      // Compute Period + RandomDelay + Carryover + 0x100 Floor + Swing Compression (0x1408f4099)
      const atkScale = getUnitAttackSpeedScale(unit);
      let period = divFx(spec.period, atkScale);
      if (spec.randomDelayMax >= spec.randomDelayMin) {
        period += sim.rngWeapon.rangeFx(spec.randomDelayMin, spec.randomDelayMax);
      }
      // Sub-tick fractional carryover (w.cooldown <= 0)
      period += w.cooldown;
      if (period < 0x100) period = 0x100; // 1-tick floor

      const sumDur = spec.damagePoint + spec.backswing;
      const periodCeil = (period + 0xfff) & ~0xfff;
      w.swingScale = (sumDur > periodCeil && periodCeil > 0)
        ? (divFx(sumDur, periodCeil) + 1)
        : FP_ONE;

      w.cooldown = period;
      w.targetId = targetUnit.id;
      w.pendingCancel = false;
      w.state = WPN_PRESWING;
      continue;
    }

    if (w.state === WPN_PRESWING) {
      if (!targetValid(toFixed(0.5))) {
        w.state = WPN_IDLE;
        w.unintTimer = 0;
        w.uninterruptible = false;
        return;
      }
      // Load DamagePoint timer & Uninterruptible window (bit 22 == 1 during windup!)
      const dp = divFx(spec.damagePoint, w.swingScale);
      w.stageTimer = dp;
      w.unintUpper = dp;
      w.unintTimer = dp;
      w.uninterruptible = dp > 0;
      w.state = WPN_DAMAGE_POINT;
      if (w.stageTimer <= 0) continue; // Zero-tick DamagePoint falls straight to Fire!
      return;
    }

    if (w.state === WPN_DAMAGE_POINT) {
      if (w.stageTimer > 0) return;
      w.state = WPN_FIRE;
      continue; // Same-tick tail jump to State 3 (FUN_1408f31a0)!
    }

    if (w.state === WPN_FIRE) {
      // Execute weapon impact / projectile!
      const tgt = sim.getUnitById(w.targetId) || targetUnit;
      if (tgt && tgt.hp > 0) {
        sim.applyWeaponHit(unit, tgt, spec);
        w.shotsFired++;
      }
      // Uninterruptible window expires upon firing -> Backswing is CANCELLABLE (bit 22 = 0)!
      w.unintTimer = 0;
      w.uninterruptible = false;

      if (w.pendingCancel) {
        w.pendingCancel = false;
        w.stageTimer = 0;
        w.state = WPN_IDLE;
        return;
      }

      // Load Backswing timer scaled by attack speed & swingScale
      const atkScale = getUnitAttackSpeedScale(unit);
      w.stageTimer = spec.backswing > 0 ? divFx(spec.backswing, mulFx(atkScale, w.swingScale)) : 0;
      w.state = WPN_BACKSWING;
      continue; // Same-tick call to State 4 (FUN_1408f4820)!
    }

    if (w.state === WPN_BACKSWING) {
      if (w.stageTimer > 0) return;
      w.stageTimer = 0;
      w.state = WPN_IDLE;
      return;
    }
  }
}

/**
 * SC2 Independent CTurret Runtime Tick (FUN_140818790)
 * Updates relative yaw [turret + 0x38] toward active target OR executes ETurretIdle mode.
 */
export function tickTurret(sim, unit, targetUnit) {
  const t = unit.turret;
  if (!t) return;
  const spec = t.spec;

  if (targetUnit && targetUnit.hp > 0) {
    t.targetId = targetUnit.id;
    const worldTheta = atan2Angle15(targetUnit.y - unit.y, targetUnit.x - unit.x);
    const desiredRel = wrapAngle15(worldTheta - unit.facing);
    const diff = wrapAngle15(desiredRel - t.relYaw);
    const absD = absFx(diff);
    t.relYaw = absD <= spec.yawRate
      ? desiredRel
      : wrapAngle15(t.relYaw + (diff > 0 ? spec.yawRate : -spec.yawRate));
    return;
  }

  t.targetId = 0;
  // ETurretIdle switch (0x140818811..0x1408189be)
  if (spec.idleMode === TURRET_IDLE_HOLD) {
    return; // Hold last aiming angle (e.g. Siege Tank)
  }
  if (spec.idleMode === TURRET_IDLE_RESET_IF_MOVING && unit.state < 8) {
    return; // Only reset when moving
  }

  let goalRel = spec.yawStart || 0;
  if (spec.idleMode === TURRET_IDLE_FOLLOW_MOVE && (unit.vx !== 0 || unit.vy !== 0)) {
    const moveAng = atan2Angle15(unit.vy, unit.vx);
    goalRel = wrapAngle15(moveAng - unit.facing);
  }

  const diff = wrapAngle15(goalRel - t.relYaw);
  const absD = absFx(diff);
  const idleRate = spec.yawIdleRate || spec.yawRate;
  t.relYaw = absD <= idleRate
    ? goalRel
    : wrapAngle15(t.relYaw + (diff > 0 ? idleRate : -idleRate));
}
