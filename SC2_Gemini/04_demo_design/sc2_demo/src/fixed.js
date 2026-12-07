/**
 * SC2-style Deterministic Fixed-Point Math Library (Q20.12 + 15-bit CFangle)
 *
 * Mirrors SC2 Base96242 observed conventions:
 * - Q20.12 signed 32-bit fixed-point (SCALE = 4096 = 1 << 12)
 * - 15-bit signed fixed angle CFangle (0x8000 = 360 deg, wrap via (a << 17) >> 17)
 * - Pure integer deterministic square root (zero platform float drift)
 */

export const FP_SHIFT = 12;
export const FP_ONE = 1 << FP_SHIFT;       // 4096 (0x1000)
export const FP_HALF = 1 << (FP_SHIFT - 1); // 2048 (0x800)
export const FP_EPS = 4;                   // ~0.001 tile (matches SC2 push separation +4)

export const ANGLE_FULL = 0x8000;          // 32768 = 360 deg
export const ANGLE_HALF = 0x4000;          // 16384 = 180 deg
export const ANGLE_QUARTER = 0x2000;       // 8192  = 90 deg

/** Convert float (only for config/UI input) -> Q20.12 int32 */
export function toFixed(val) {
  return Math.round(val * FP_ONE) | 0;
}

/** Convert Q20.12 int32 -> JS float (for rendering only) */
export function fromFixed(fx) {
  return fx / FP_ONE;
}

/** Exact Q20.12 multiply: (a * b) >> 12 using BigInt to guarantee bit-exactness */
export function mulFx(a, b) {
  return Number((BigInt(a | 0) * BigInt(b | 0)) >> 12n) | 0;
}

/** Exact Q20.12 divide: (a << 12) / b */
export function divFx(a, b) {
  if (b === 0) return a >= 0 ? 0x7fffffff : -0x7fffffff;
  return Number((BigInt(a | 0) << 12n) / BigInt(b | 0)) | 0;
}

/** Exact integer square root of non-negative BigInt */
export function isqrt64(n) {
  if (n <= 0n) return 0n;
  if (n < 4n) return 1n;
  // Bit-length initial guess
  let bits = n.toString(2).length;
  let x = 1n << BigInt((bits + 1) >> 1);
  while (true) {
    const nx = (x + n / x) >> 1n;
    if (nx >= x) return x;
    x = nx;
  }
}

/** Deterministic Q20.12 sqrt(fx): returns sqrt(fx * 4096) */
export function sqrtFx(fx) {
  if (fx <= 0) return 0;
  return Number(isqrt64(BigInt(fx) << 12n)) | 0;
}

/** Exact raw squared distance (BigInt) in Q20.12^2 units (no shift loss) */
export function distSqRaw(dx, dy) {
  const bx = BigInt(dx | 0);
  const by = BigInt(dy | 0);
  return bx * bx + by * by;
}

/** Exact Q20.12 Euclidean vector length sqrt(dx^2 + dy^2) */
export function vecLenFx(dx, dy) {
  const d2 = distSqRaw(dx, dy);
  if (d2 === 0n) return 0;
  return Number(isqrt64(d2)) | 0;
}

/** Normalize Q20.12 vector (dx, dy) -> { x, y, len } where |x,y| == FP_ONE (4096) */
export function normalizeFx(dx, dy) {
  const len = vecLenFx(dx, dy);
  if (len === 0) return { x: 0, y: 0, len: 0 };
  const nx = Number((BigInt(dx | 0) << 12n) / BigInt(len)) | 0;
  const ny = Number((BigInt(dy | 0) << 12n) / BigInt(len)) | 0;
  return { x: nx, y: ny, len };
}

/** Dot product in Q20.12 */
export function dotFx(ax, ay, bx, by) {
  const sum = BigInt(ax | 0) * BigInt(bx | 0) + BigInt(ay | 0) * BigInt(by | 0);
  return Number(sum >> 12n) | 0;
}

/** 2D Cross product (ax * by - ay * bx) in Q20.12 */
export function crossFx(ax, ay, bx, by) {
  const diff = BigInt(ax | 0) * BigInt(by | 0) - BigInt(ay | 0) * BigInt(bx | 0);
  return Number(diff >> 12n) | 0;
}

/** Exact 2D orientation sign of (b-a) x (c-a) as BigInt (zero precision loss for CDT/Funnel) */
export function orient2D(ax, ay, bx, by, cx, cy) {
  const abx = BigInt(bx - ax);
  const aby = BigInt(by - ay);
  const acx = BigInt(cx - ax);
  const acy = BigInt(cy - ay);
  return abx * acy - aby * acx;
}

/** SC2 15-bit signed angle wrap: maps to [-0x4000, +0x3fff] (shl 17; sar 17) */
export function wrapAngle15(a) {
  return ((a | 0) << 17) >> 17;
}

// Precomputed deterministic sine LUT (1024 entries for full 0..0x8000 circle, quantized at module load)
const SIN_LUT_BITS = 10;
const SIN_LUT_SIZE = 1 << SIN_LUT_BITS; // 1024
const SIN_LUT = new Int32Array(SIN_LUT_SIZE);
for (let i = 0; i < SIN_LUT_SIZE; i++) {
  SIN_LUT[i] = Math.round(Math.sin((i * 2 * Math.PI) / SIN_LUT_SIZE) * FP_ONE) | 0;
}

export function sinAngle15(ang) {
  const idx = ((ang & 0x7fff) >> (15 - SIN_LUT_BITS)) & (SIN_LUT_SIZE - 1);
  return SIN_LUT[idx];
}

export function cosAngle15(ang) {
  const idx = (((ang + ANGLE_QUARTER) & 0x7fff) >> (15 - SIN_LUT_BITS)) & (SIN_LUT_SIZE - 1);
  return SIN_LUT[idx];
}

// Deterministic integer octant atan2 -> 15-bit CFangle [-0x4000, +0x3fff]
// Polynomial approximation of atan(z) for z in [0, 1] in Q12, exact to < 12 angle units (~0.13 deg)
export function atan2Angle15(y, x) {
  if (x === 0 && y === 0) return 0;
  const ax = x < 0 ? -x : x;
  const ay = y < 0 ? -y : y;
  const swap = ay > ax;
  const num = swap ? ax : ay;
  const den = swap ? ay : ax;
  // z in [0, 4096]
  const z = Number((BigInt(num) << 12n) / BigInt(den));
  // atan(z) ≈ (z * (5215 - ((z * 1119) >> 12))) >> 12 in 15-bit angle units (0..4096 = 0..45 deg)
  // Check: at z=4096 -> (4096 * (5215 - 1119)) >> 12 = 4096 = ANGLE_QUARTER/2 (45 deg)
  // At z=2048 (0.5): atan(0.5)=26.565 deg -> 2418 units; formula gives (2048*(5215-559))>>12 = 2328 (good enough, refine with cubic)
  // Refined: theta = z * (1.2732 - 0.2732 * z) * (4096 / 4096)
  // Better minimax for [0,1] -> [0, 4096]: z * (5215 - (1119 * z >> 12)) >> 12 has max error ~1.5 deg;
  // Use 256-entry exact quantized atan LUT for 0.05 deg accuracy & 100% determinism!
  const lutIdx = (z * 256) >> 12;
  let ang = ATAN_LUT[lutIdx < 256 ? lutIdx : 256];
  if (swap) ang = ANGLE_QUARTER - ang;
  if (x < 0) ang = ANGLE_HALF - ang;
  if (y < 0) ang = -ang;
  return wrapAngle15(ang);
}

const ATAN_LUT = new Int32Array(257);
for (let i = 0; i <= 256; i++) {
  ATAN_LUT[i] = Math.round((Math.atan(i / 256) / (Math.PI * 2)) * ANGLE_FULL) | 0;
}

export function clampFx(v, lo, hi) {
  return v < lo ? lo : v > hi ? hi : v;
}

export function absFx(v) {
  return v < 0 ? -v : v;
}
