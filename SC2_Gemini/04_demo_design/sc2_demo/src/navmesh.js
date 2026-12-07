/**
 * SC2-style Dual-Layer Terrain & Constrained Delaunay Triangulation (CDT) NavMesh
 *
 * Mirrors SC2 Base96242 architecture (01_terrain_and_navmesh_structures.md & 03_building_footprint_and_dynamic_updates.md):
 * - Discrete tile grid (walkable / static cliff / dynamic building) for O(1) placement & spiral search
 * - Constrained Delaunay Triangulation (CDT) with exact BigInt predicates (zero degeneracy drift)
 * - Dual NavMesh pattern: static obstacle polygons + active building list -> fast deterministic rebuild on build/demolish
 * - 16x16 spatial hint grid for O(1) triangle location
 * - Union-Find connected-component regionId (triToRegion) for O(1) reachability pruning
 * - Wall distance push-out (FUN_140792dc0 equivalent) and wide-ray LOS (FUN_14079cca0 equivalent)
 */

import {
  FP_ONE, FP_EPS, toFixed, orient2D, distSqRaw, vecLenFx, clampFx,
} from './fixed.js';

/** Exact BigInt incircle test: >0 if d is inside circumcircle of CCW triangle (a,b,c) */
function inCircleCCW(ax, ay, bx, by, cx, cy, dx, dy) {
  const adx = BigInt(ax - dx);
  const ady = BigInt(ay - dy);
  const bdx = BigInt(bx - dx);
  const bdy = BigInt(by - dy);
  const cdx = BigInt(cx - dx);
  const cdy = BigInt(cy - dy);

  const ad2 = adx * adx + ady * ady;
  const bd2 = bdx * bdx + bdy * bdy;
  const cd2 = cdx * cdx + cdy * cdy;

  const det =
    adx * (bdy * cd2 - cdy * bd2) -
    ady * (bdx * cd2 - cdx * bd2) +
    ad2 * (bdx * cdy - bdy * cdx);
  return det > 0n;
}

/** Check if open segments (a,b) and (c,d) strictly intersect */
function segmentsIntersectStrict(ax, ay, bx, by, cx, cy, dx, dy) {
  const o1 = orient2D(ax, ay, bx, by, cx, cy);
  const o2 = orient2D(ax, ay, bx, by, dx, dy);
  const o3 = orient2D(cx, cy, dx, dy, ax, ay);
  const o4 = orient2D(cx, cy, dx, dy, bx, by);
  return ((o1 > 0n && o2 < 0n) || (o1 < 0n && o2 > 0n)) &&
         ((o3 > 0n && o4 < 0n) || (o3 < 0n && o4 > 0n));
}

/** Closest point on segment (ax,ay)-(bx,by) to (px,py) in Q20.12 */
export function closestPointOnSegmentFx(px, py, ax, ay, bx, by) {
  const abx = BigInt(bx - ax);
  const aby = BigInt(by - ay);
  const len2 = abx * abx + aby * aby;
  if (len2 === 0n) return { x: ax, y: ay };
  const apx = BigInt(px - ax);
  const apy = BigInt(py - ay);
  const dot = apx * abx + apy * aby;
  if (dot <= 0n) return { x: ax, y: ay };
  if (dot >= len2) return { x: bx, y: by };
  const cx = ax + Number((abx * dot) / len2);
  const cy = ay + Number((aby * dot) / len2);
  return { x: cx | 0, y: cy | 0 };
}

/** Point-to-segment squared distance (BigInt raw Q20.12^2) */
export function pointSegDistSqRaw(px, py, ax, ay, bx, by) {
  const c = closestPointOnSegmentFx(px, py, ax, ay, bx, by);
  return distSqRaw(px - c.x, py - c.y);
}

/** Point-in-polygon (ray casting, exact for integer coords) */
function pointInPoly(px, py, poly) {
  let inside = false;
  for (let i = 0, j = poly.length - 1; i < poly.length; j = i++) {
    const xi = poly[i].x, yi = poly[i].y;
    const xj = poly[j].x, yj = poly[j].y;
    if (((yi > py) !== (yj > py))) {
      // Check px < xi + (xj - xi) * (py - yi) / (yj - yi)
      const lhs = BigInt(px - xi) * BigInt(yj - yi);
      const rhs = BigInt(xj - xi) * BigInt(py - yi);
      const cond = yj > yi ? lhs < rhs : lhs > rhs;
      if (cond) inside = !inside;
    }
  }
  return inside;
}

/** Build a chamfered octagonal footprint polygon for a building rectangle (matches SC2 CFootprint) */
export function makeBuildingPolygon(gx, gy, w, h, chamfer = 0.25) {
  const x0 = toFixed(gx);
  const y0 = toFixed(gy);
  const x1 = toFixed(gx + w);
  const y1 = toFixed(gy + h);
  const c = toFixed(chamfer);
  if (c <= 0) {
    return [
      { x: x0, y: y0 },
      { x: x1, y: y0 },
      { x: x1, y: y1 },
      { x: x0, y: y1 },
    ];
  }
  return [
    { x: x0 + c, y: y0 },
    { x: x1 - c, y: y0 },
    { x: x1, y: y0 + c },
    { x: x1, y: y1 - c },
    { x: x1 - c, y: y1 },
    { x: x0 + c, y: y1 },
    { x: x0, y: y1 - c },
    { x: x0, y: y0 + c },
  ];
}

export class CNavMesh {
  constructor(widthTiles, heightTiles) {
    this.widthTiles = widthTiles;
    this.heightTiles = heightTiles;
    this.widthFx = widthTiles * FP_ONE;
    this.heightFx = heightTiles * FP_ONE;
    this.version = 1;

    // Discrete grid: 0 = walkable, 1 = static obstacle, 2 = dynamic building
    this.grid = new Uint8Array(widthTiles * heightTiles);
    this.staticPolys = [];
    this.buildings = []; // { id, gx, gy, w, h, poly }

    // CDT data (mirrors SC2 CNavMesh)
    this.verts = [];         // { x, y } in Q20.12
    this.tris = [];          // { v:[i0,i1,i2], adj:[t0,t1,t2], constrained:[b0,b1,b2], walkable, region }
    this.wallEdges = [];     // list of { ax, ay, bx, by } for fast wall push-out & LOS
    this.hintGridSize = 16;
    this.hintGrid = new Int32Array(this.hintGridSize * this.hintGridSize).fill(-1);
  }

  setStaticObstacles(polys) {
    this.staticPolys = polys;
    this.rebuild();
  }

  addBuilding(id, gx, gy, w, h) {
    const poly = makeBuildingPolygon(gx, gy, w, h, 0.25);
    const b = { id, gx, gy, w, h, poly };
    this.buildings.push(b);
    this.rebuild();
    return b;
  }

  removeBuilding(id) {
    const idx = this.buildings.findIndex((b) => b.id === id);
    if (idx < 0) return false;
    this.buildings.splice(idx, 1);
    this.rebuild(); // SC2 Reset + Replay pattern: zero degenerate-edge risk
    return true;
  }

  isTileBlocked(gx, gy) {
    if (gx < 0 || gy < 0 || gx >= this.widthTiles || gy >= this.heightTiles) return true;
    return this.grid[gy * this.widthTiles + gx] !== 0;
  }

  /** Rebuild discrete grid + CDT NavMesh from staticPolys + active buildings */
  rebuild() {
    this.version++;
    this.grid.fill(0);

    // 1. Rasterize static polygons and buildings onto tile grid
    for (let y = 0; y < this.heightTiles; y++) {
      const cy = y * FP_ONE + (FP_ONE >> 1);
      for (let x = 0; x < this.widthTiles; x++) {
        const cx = x * FP_ONE + (FP_ONE >> 1);
        for (let p = 0; p < this.staticPolys.length; p++) {
          if (pointInPoly(cx, cy, this.staticPolys[p])) {
            this.grid[y * this.widthTiles + x] = 1;
            break;
          }
        }
      }
    }
    for (const b of this.buildings) {
      for (let dy = 0; dy < b.h; dy++) {
        for (let dx = 0; dx < b.w; dx++) {
          const x = b.gx + dx;
          const y = b.gy + dy;
          if (x >= 0 && y >= 0 && x < this.widthTiles && y < this.heightTiles) {
            this.grid[y * this.widthTiles + x] = 2;
          }
        }
      }
    }

    // 2. Collect unique vertices and constraint segments
    const allPolys = [...this.staticPolys, ...this.buildings.map((b) => b.poly)];
    const verts = [];
    const vertMap = new Map();
    const addVert = (x, y) => {
      const rx = x | 0;
      const ry = y | 0;
      const key = `${rx},${ry}`;
      if (vertMap.has(key)) return vertMap.get(key);
      const id = verts.length;
      verts.push({ x: rx, y: ry });
      vertMap.set(key, id);
      return id;
    };

    // Map boundary corners (indices 0..3)
    const W = this.widthFx;
    const H = this.heightFx;
    const b0 = addVert(0, 0);
    const b1 = addVert(W, 0);
    const b2 = addVert(W, H);
    const b3 = addVert(0, H);

    const constraints = [
      [b0, b1], [b1, b2], [b2, b3], [b3, b0],
    ];

    for (const poly of allPolys) {
      const ids = [];
      for (const pt of poly) {
        ids.push(addVert(clampFx(pt.x, 0, W), clampFx(pt.y, 0, H)));
      }
      for (let i = 0; i < ids.length; i++) {
        const u = ids[i];
        const v = ids[(i + 1) % ids.length];
        if (u !== v) constraints.push([u, v]);
      }
    }

    // 3. Build Delaunay triangulation via Bowyer-Watson
    // Start with 2 triangles covering the map rectangle [0..W] x [0..H]
    // To avoid degenerate collinear vertices on the map border, use a big super-triangle first
    const M = Math.max(W, H) * 4;
    const s0 = verts.length; verts.push({ x: -M, y: -M });
    const s1 = verts.length; verts.push({ x: 2 * M, y: -M });
    const s2 = verts.length; verts.push({ x: -M, y: 2 * M });

    let tris = [{ v: [s0, s1, s2] }]; // Always CCW (orient2D > 0)

    const numRealVerts = s0;
    for (let vi = 0; vi < numRealVerts; vi++) {
      const px = verts[vi].x;
      const py = verts[vi].y;
      const bad = [];
      const good = [];

      for (let ti = 0; ti < tris.length; ti++) {
        const t = tris[ti];
        const a = verts[t.v[0]], b = verts[t.v[1]], c = verts[t.v[2]];
        if (inCircleCCW(a.x, a.y, b.x, b.y, c.x, c.y, px, py)) {
          bad.push(t);
        } else {
          good.push(t);
        }
      }

      // Extract boundary edges of the polygonal hole
      const edgeCount = new Map();
      const edgeList = [];
      for (const t of bad) {
        for (let e = 0; e < 3; e++) {
          const u = t.v[e];
          const v = t.v[(e + 1) % 3];
          const lo = u < v ? u : v;
          const hi = u < v ? v : u;
          const k = `${lo}_${hi}`;
          edgeCount.set(k, (edgeCount.get(k) || 0) + 1);
          edgeList.push([u, v, k]);
        }
      }

      tris = good;
      for (const [u, v, k] of edgeList) {
        if (edgeCount.get(k) === 1) {
          const o = orient2D(verts[u].x, verts[u].y, verts[v].x, verts[v].y, px, py);
          if (o > 0n) {
            tris.push({ v: [u, v, vi] });
          } else if (o < 0n) {
            tris.push({ v: [v, u, vi] });
          }
        }
      }
    }

    // Remove triangles connected to super-triangle vertices
    tris = tris.filter((t) => t.v[0] < numRealVerts && t.v[1] < numRealVerts && t.v[2] < numRealVerts);
    verts.length = numRealVerts;

    // 4. Build adjacency & enforce constrained edges (Sloan edge-flipping)
    const edgeKey = (u, v) => (u < v ? `${u}_${v}` : `${v}_${u}`);
    const buildAdj = () => {
      const map = new Map();
      for (let ti = 0; ti < tris.length; ti++) {
        tris[ti].adj = [-1, -1, -1];
        tris[ti].constrained = [false, false, false];
        for (let e = 0; e < 3; e++) {
          const u = tris[ti].v[e];
          const v = tris[ti].v[(e + 1) % 3];
          const k = edgeKey(u, v);
          if (map.has(k)) {
            const [oti, oe] = map.get(k);
            tris[ti].adj[e] = oti;
            tris[oti].adj[oe] = ti;
          } else {
            map.set(k, [ti, e]);
          }
        }
      }
      return map;
    };

    let edgeMap = buildAdj();

    // Enforce each constraint edge via diagonal flips of intersecting edges
    const constraintSet = new Set();
    for (const [cu, cv] of constraints) {
      constraintSet.add(edgeKey(cu, cv));
      if (edgeMap.has(edgeKey(cu, cv))) continue;

      const ax = verts[cu].x, ay = verts[cu].y;
      const bx = verts[cv].x, by = verts[cv].y;

      let safety = 0;
      while (!edgeMap.has(edgeKey(cu, cv)) && safety++ < 256) {
        let flippedAny = false;
        for (let ti = 0; ti < tris.length; ti++) {
          const t = tris[ti];
          for (let e = 0; e < 3; e++) {
            const oti = t.adj[e];
            if (oti <= ti) continue;
            const u = t.v[e];
            const v = t.v[(e + 1) % 3];
            if (u === cu || u === cv || v === cu || v === cv) continue;
            if (!segmentsIntersectStrict(ax, ay, bx, by, verts[u].x, verts[u].y, verts[v].x, verts[v].y)) {
              continue;
            }
            // Check convexity of quad (p1, u, p2, v)
            const p1 = t.v[(e + 2) % 3];
            const ot = tris[oti];
            const oe = ot.adj.indexOf(ti);
            const p2 = ot.v[(oe + 2) % 3];
            // Must form strictly convex quad to flip
            const o1 = orient2D(verts[p1].x, verts[p1].y, verts[p2].x, verts[p2].y, verts[u].x, verts[u].y);
            const o2 = orient2D(verts[p1].x, verts[p1].y, verts[p2].x, verts[p2].y, verts[v].x, verts[v].y);
            if ((o1 > 0n && o2 < 0n) || (o1 < 0n && o2 > 0n)) {
              // Flip shared edge (u, v) -> (p1, p2) preserving CCW
              if (orient2D(verts[p1].x, verts[p1].y, verts[u].x, verts[u].y, verts[p2].x, verts[p2].y) > 0n) {
                t.v = [p1, u, p2];
                ot.v = [p2, v, p1];
              } else {
                t.v = [p1, p2, u];
                ot.v = [p2, p1, v];
              }
              edgeMap = buildAdj();
              flippedAny = true;
              break;
            }
          }
          if (flippedAny) break;
        }
        if (!flippedAny) break;
      }
    }

    // 5. Mark constrained edges & classify triangle walkability by centroid
    this.wallEdges = [];
    for (let ti = 0; ti < tris.length; ti++) {
      const t = tris[ti];
      const a = verts[t.v[0]], b = verts[t.v[1]], c = verts[t.v[2]];
      const cx = ((a.x + b.x + c.x) / 3) | 0;
      const cy = ((a.y + b.y + c.y) / 3) | 0;
      let blocked = false;
      for (let p = 0; p < allPolys.length; p++) {
        if (pointInPoly(cx, cy, allPolys[p])) {
          blocked = true;
          break;
        }
      }
      t.walkable = !blocked;
      t.region = -1;
      t.cx = cx;
      t.cy = cy;
    }

    for (let ti = 0; ti < tris.length; ti++) {
      const t = tris[ti];
      for (let e = 0; e < 3; e++) {
        const u = t.v[e];
        const v = t.v[(e + 1) % 3];
        const oti = t.adj[e];
        const isWall = !t.walkable || oti < 0 || !tris[oti].walkable || constraintSet.has(edgeKey(u, v));
        t.constrained[e] = isWall;
        if (t.walkable && (oti < 0 || !tris[oti].walkable)) {
          this.wallEdges.push({
            ax: verts[u].x, ay: verts[u].y,
            bx: verts[v].x, by: verts[v].y,
          });
        }
      }
    }

    // 6. Compute connected component region IDs (triToRegion) via BFS
    let nextRegion = 1;
    const queue = [];
    for (let ti = 0; ti < tris.length; ti++) {
      if (!tris[ti].walkable || tris[ti].region !== -1) continue;
      const reg = nextRegion++;
      tris[ti].region = reg;
      queue.length = 0;
      queue.push(ti);
      let head = 0;
      while (head < queue.length) {
        const cur = queue[head++];
        const ct = tris[cur];
        for (let e = 0; e < 3; e++) {
          const nb = ct.adj[e];
          if (nb >= 0 && !ct.constrained[e] && tris[nb].walkable && tris[nb].region === -1) {
            tris[nb].region = reg;
            queue.push(nb);
          }
        }
      }
    }

    this.verts = verts;
    this.tris = tris;

    // 7. Populate 16x16 spatial hint grid (mirrors SC2 CNavMesh 16x16 hint table)
    this.hintGrid.fill(-1);
    const N = this.hintGridSize;
    for (let gy = 0; gy < N; gy++) {
      const py = Math.floor(((gy + 0.5) * H) / N) | 0;
      for (let gx = 0; gx < N; gx++) {
        const px = Math.floor(((gx + 0.5) * W) / N) | 0;
        const ti = this._locateLinear(px, py);
        this.hintGrid[gy * N + gx] = ti;
      }
    }
  }

  _pointInTri(ti, x, y) {
    const t = this.tris[ti];
    const a = this.verts[t.v[0]];
    const b = this.verts[t.v[1]];
    const c = this.verts[t.v[2]];
    return orient2D(a.x, a.y, b.x, b.y, x, y) >= 0n &&
           orient2D(b.x, b.y, c.x, c.y, x, y) >= 0n &&
           orient2D(c.x, c.y, a.x, a.y, x, y) >= 0n;
  }

  _locateLinear(x, y) {
    for (let ti = 0; ti < this.tris.length; ti++) {
      if (this._pointInTri(ti, x, y)) return ti;
    }
    return -1;
  }

  /**
   * Locate triangle containing (x, y) starting from 16x16 hint grid + edge-crossing walk
   * Mirrors SC2 FUN_1407971d0.
   */
  locateTriangle(x, y) {
    const N = this.hintGridSize;
    const gx = clampFx(Math.floor((x * N) / this.widthFx), 0, N - 1);
    const gy = clampFx(Math.floor((y * N) / this.heightFx), 0, N - 1);
    let cur = this.hintGrid[gy * N + gx];
    if (cur < 0) return this._locateLinear(x, y);

    for (let step = 0; step < 64; step++) {
      const t = this.tris[cur];
      let moved = false;
      for (let e = 0; e < 3; e++) {
        const a = this.verts[t.v[e]];
        const b = this.verts[t.v[(e + 1) % 3]];
        if (orient2D(a.x, a.y, b.x, b.y, x, y) < 0n) {
          if (t.adj[e] >= 0) {
            cur = t.adj[e];
            moved = true;
            break;
          }
        }
      }
      if (!moved) {
        if (this._pointInTri(cur, x, y)) return cur;
        break;
      }
    }
    return this._locateLinear(x, y);
  }

  isWalkable(x, y) {
    const ti = this.locateTriangle(x, y);
    return ti >= 0 && this.tris[ti].walkable;
  }

  getRegion(x, y) {
    const ti = this.locateTriangle(x, y);
    return ti >= 0 && this.tris[ti].walkable ? this.tris[ti].region : -1;
  }

  /**
   * Wide-ray Line of Sight check against all NavMesh wall edges
   * Mirrors SC2 FUN_14079cca0 (wide ray) and FUN_1407909b0 (point ray when clearance=0).
   */
  hasLineOfSight(ax, ay, bx, by, clearance = 0) {
    if (!this.isWalkable(bx, by)) return false;
    const c2 = BigInt(clearance) * BigInt(clearance);

    for (let i = 0; i < this.wallEdges.length; i++) {
      const w = this.wallEdges[i];
      if (segmentsIntersectStrict(ax, ay, bx, by, w.ax, w.ay, w.bx, w.by)) {
        return false;
      }
      if (clearance > 0) {
        // Check segment-to-segment minimum distance < clearance
        if (
          pointSegDistSqRaw(w.ax, w.ay, ax, ay, bx, by) < c2 ||
          pointSegDistSqRaw(w.bx, w.by, ax, ay, bx, by) < c2 ||
          pointSegDistSqRaw(ax, ay, w.ax, w.ay, w.bx, w.by) < c2 ||
          pointSegDistSqRaw(bx, by, w.ax, w.ay, w.bx, w.by) < c2
        ) {
          return false;
        }
      }
    }
    return true;
  }

  /**
   * Check if circle (cx, cy, radius) hits any NavMesh wall (FUN_1407947d0 equivalent)
   */
  circleHitsWall(cx, cy, radius) {
    if (!this.isWalkable(cx, cy)) return true;
    const r2 = BigInt(radius) * BigInt(radius);
    for (let i = 0; i < this.wallEdges.length; i++) {
      const w = this.wallEdges[i];
      if (pointSegDistSqRaw(cx, cy, w.ax, w.ay, w.bx, w.by) < r2) {
        return true;
      }
    }
    return false;
  }

  /**
   * Push point (px, py) out from any NavMesh wall edges within innerRadius
   * Mirrors SC2 FUN_140792dc0 (NavMesh_PushOutFromEdges).
   */
  pushOutFromWalls(px, py, innerRadius) {
    let x = px | 0;
    let y = py | 0;
    let pushed = false;
    const rTarget = (innerRadius + FP_EPS) | 0;
    const r2 = BigInt(innerRadius) * BigInt(innerRadius);

    for (let iter = 0; iter < 3; iter++) {
      let any = false;
      for (let i = 0; i < this.wallEdges.length; i++) {
        const w = this.wallEdges[i];
        const c = closestPointOnSegmentFx(x, y, w.ax, w.ay, w.bx, w.by);
        const dx = x - c.x;
        const dy = y - c.y;
        const d2 = distSqRaw(dx, dy);
        if (d2 < r2) {
          const d = vecLenFx(dx, dy);
          if (d > 0) {
            const push = rTarget - d;
            x = (x + Number((BigInt(dx) * BigInt(push)) / BigInt(d))) | 0;
            y = (y + Number((BigInt(dy) * BigInt(push)) / BigInt(d))) | 0;
          } else {
            // Exactly on edge: push along inward normal of walkable triangle
            const ex = w.bx - w.ax;
            const ey = w.by - w.ay;
            const el = vecLenFx(ex, ey);
            if (el > 0) {
              x = (x + Number((BigInt(-ey) * BigInt(rTarget)) / BigInt(el))) | 0;
              y = (y + Number((BigInt(ex) * BigInt(rTarget)) / BigInt(el))) | 0;
            }
          }
          pushed = true;
          any = true;
        }
      }
      if (!any) break;
    }
    return { x, y, pushed };
  }
}
