/**
 * SC2-style 6-Step CDT Pathfinding Pipeline
 *
 * Mirrors SC2 Base96242 (02_pathfinding_algorithm_and_radius.md):
 * 1. Hint Triangle Walk (FUN_1407971d0)
 * 2. O(1) Connected-Region Prune (FUN_1407970a0)
 * 3. Direct Wide-Ray LOS Fast Path (FUN_1407909b0 / FUN_14079cca0)
 * 4. On-the-Fly Unit-Radius Clearance CDT A* (FUN_140785660: 2048-node cap, generation stamps, binary min-heap)
 * 5. Simple Stupid Funnel String-Pulling (FUN_140793550)
 * 6. Inward Corner Clearance Offset (pushing funnel vertices by unitRadius away from obstacles)
 */

import { FP_ONE, orient2D, vecLenFx, distSqRaw } from './fixed.js';
import { pointSegDistSqRaw } from './navmesh.js';

const MAX_ASTAR_NODES = 2048;

export class PathFinder {
  constructor(navMesh) {
    this.nav = navMesh;
    this.generation = 1;
    this.visitedGen = new Int32Array(4096);
    this.gScore = new Int32Array(4096);
    this.parentTri = new Int32Array(4096);
    this.entryEdge = new Int32Array(4096);
    this.closedGen = new Int32Array(4096);
  }

  _ensureBuffers() {
    const n = this.nav.tris.length;
    if (this.visitedGen.length < n) {
      const sz = Math.max(n * 2, 4096);
      this.visitedGen = new Int32Array(sz);
      this.gScore = new Int32Array(sz);
      this.parentTri = new Int32Array(sz);
      this.entryEdge = new Int32Array(sz);
      this.closedGen = new Int32Array(sz);
    }
  }

  /**
   * Check whether a unit of radius `unitRadius` can pass across shared edge `e` of triangle `ti`
   * AND squeeze past opposite vertex if adjacent edges are constrained walls (SC2 on-the-fly clearance).
   */
  _portalHasClearance(ti, e, unitRadius) {
    if (unitRadius <= 0) return true;
    const t = this.nav.tris[ti];
    const u = this.nav.verts[t.v[e]];
    const v = this.nav.verts[t.v[(e + 1) % 3]];
    const diam = unitRadius * 2;
    const diam2 = BigInt(diam) * BigInt(diam);

    // 1. Portal edge width must fit diameter (2 * unitRadius)
    if (distSqRaw(v.x - u.x, v.y - u.y) < diam2) return false;

    // 2. If opposite vertex is on a constrained wall, verify clearance from opposite vertex to portal
    const opp = this.nav.verts[t.v[(e + 2) % 3]];
    const wallA = t.constrained[(e + 1) % 3];
    const wallB = t.constrained[(e + 2) % 3];
    if (wallA && wallB) {
      if (pointSegDistSqRaw(opp.x, opp.y, u.x, u.y, v.x, v.y) < diam2) return false;
    }
    return true;
  }

  /**
   * Find path from (sx, sy) to (tx, ty) for a unit of radius `unitRadius`.
   * Returns { waypoints: [{x,y},...], corridor: [triIdx,...], direct: bool, cost: fx }
   */
  findPath(sx, sy, tx, ty, unitRadius = 0) {
    const nav = this.nav;
    const startTri = nav.locateTriangle(sx, sy);
    if (startTri < 0 || !nav.tris[startTri].walkable) {
      return { waypoints: [], corridor: [], direct: false, cost: -1 };
    }

    // Clamp target to walkable if inside obstacle
    let gx = tx | 0;
    let gy = ty | 0;
    let endTri = nav.locateTriangle(gx, gy);
    if (endTri < 0 || !nav.tris[endTri].walkable) {
      const snapped = nav.pushOutFromWalls(gx, gy, Math.max(unitRadius, FP_ONE >> 2));
      gx = snapped.x;
      gy = snapped.y;
      endTri = nav.locateTriangle(gx, gy);
      if (endTri < 0 || !nav.tris[endTri].walkable) {
        return { waypoints: [], corridor: [], direct: false, cost: -1 };
      }
    }

    // Step 2: O(1) Connected-Region Prune (FUN_1407970a0)
    if (nav.tris[startTri].region !== nav.tris[endTri].region) {
      return { waypoints: [], corridor: [], direct: false, cost: -1 };
    }

    // Step 3: Direct Wide-Ray LOS Fast Path
    if (startTri === endTri || nav.hasLineOfSight(sx, sy, gx, gy, unitRadius)) {
      return {
        waypoints: [{ x: gx, y: gy }],
        corridor: [startTri],
        direct: true,
        cost: vecLenFx(gx - sx, gy - sy),
      };
    }

    // Step 4: On-the-Fly Radius Clearance CDT A* (FUN_140785660)
    this._ensureBuffers();
    const gen = ++this.generation;
    const heapTri = [];
    const heapF = [];

    const heapPush = (tri, f) => {
      let i = heapTri.length;
      heapTri.push(tri);
      heapF.push(f);
      while (i > 0) {
        const p = (i - 1) >> 1;
        if (heapF[p] <= f) break;
        heapTri[i] = heapTri[p];
        heapF[i] = heapF[p];
        i = p;
      }
      heapTri[i] = tri;
      heapF[i] = f;
    };

    const heapPop = () => {
      const top = heapTri[0];
      const lastT = heapTri.pop();
      const lastF = heapF.pop();
      if (heapTri.length > 0) {
        let i = 0;
        const len = heapTri.length;
        while (true) {
          let l = (i << 1) + 1;
          let r = l + 1;
          let smallest = i;
          if (l < len && heapF[l] < lastF) smallest = l;
          if (r < len && heapF[r] < (smallest === i ? lastF : heapF[l])) smallest = r;
          if (smallest === i) break;
          heapTri[i] = heapTri[smallest];
          heapF[i] = heapF[smallest];
          i = smallest;
        }
        heapTri[i] = lastT;
        heapF[i] = lastF;
      }
      return top;
    };

    this.visitedGen[startTri] = gen;
    this.gScore[startTri] = 0;
    this.parentTri[startTri] = -1;
    this.entryEdge[startTri] = -1;
    heapPush(startTri, vecLenFx(gx - sx, gy - sy));

    let expanded = 0;
    let found = false;

    while (heapTri.length > 0 && expanded < MAX_ASTAR_NODES) {
      const cur = heapPop();
      if (this.closedGen[cur] === gen) continue;
      this.closedGen[cur] = gen;
      expanded++;

      if (cur === endTri) {
        found = true;
        break;
      }

      const ct = nav.tris[cur];
      const curG = this.gScore[cur];

      for (let e = 0; e < 3; e++) {
        if (ct.constrained[e]) continue;
        const nb = ct.adj[e];
        if (nb < 0 || !nav.tris[nb].walkable || this.closedGen[nb] === gen) continue;
        if (!this._portalHasClearance(cur, e, unitRadius)) continue;

        const u = nav.verts[ct.v[e]];
        const v = nav.verts[ct.v[(e + 1) % 3]];
        const mx = (u.x + v.x) >> 1;
        const my = (u.y + v.y) >> 1;
        const stepCost = vecLenFx(mx - ct.cx, my - ct.cy) + vecLenFx(nav.tris[nb].cx - mx, nav.tris[nb].cy - my);
        const ng = (curG + stepCost) | 0;

        if (this.visitedGen[nb] !== gen || ng < this.gScore[nb]) {
          this.visitedGen[nb] = gen;
          this.gScore[nb] = ng;
          this.parentTri[nb] = cur;
          this.entryEdge[nb] = e;
          const h = vecLenFx(gx - nav.tris[nb].cx, gy - nav.tris[nb].cy);
          heapPush(nb, (ng + h) | 0);
        }
      }
    }

    if (!found) {
      return { waypoints: [], corridor: [], direct: false, cost: -1 };
    }

    // Reconstruct triangle corridor
    const corridor = [];
    const portals = [];
    let c = endTri;
    while (c !== -1) {
      corridor.push(c);
      c = this.parentTri[c];
    }
    corridor.reverse();

    // Build oriented portal list (left, right) for Simple Stupid Funnel
    // For CCW triangle `cur` crossing edge `e` (v[e] -> v[e+1]):
    // Looking from inside `cur` outward across edge `e`: v[e] is RIGHT, v[e+1] is LEFT.
    portals.push({ lx: sx, ly: sy, rx: sx, ry: sy });
    for (let i = 0; i < corridor.length - 1; i++) {
      const curT = nav.tris[corridor[i]];
      const nextTi = corridor[i + 1];
      let e = -1;
      for (let k = 0; k < 3; k++) {
        if (curT.adj[k] === nextTi) { e = k; break; }
      }
      if (e < 0) continue;
      const vr = nav.verts[curT.v[e]];
      const vl = nav.verts[curT.v[(e + 1) % 3]];
      // Apply inward portal shrinking by unitRadius so funnel bends with exact clearance
      if (unitRadius > 0) {
        const dx = vr.x - vl.x;
        const dy = vr.y - vl.y;
        const len = vecLenFx(dx, dy);
        const shrink = Math.min(unitRadius, (len >> 1) - 16);
        if (len > 0 && shrink > 0) {
          const sxOff = Number((BigInt(dx) * BigInt(shrink)) / BigInt(len)) | 0;
          const syOff = Number((BigInt(dy) * BigInt(shrink)) / BigInt(len)) | 0;
          portals.push({
            lx: vl.x + sxOff, ly: vl.y + syOff,
            rx: vr.x - sxOff, ry: vr.y - syOff,
          });
          continue;
        }
      }
      portals.push({ lx: vl.x, ly: vl.y, rx: vr.x, ry: vr.y });
    }
    portals.push({ lx: gx, ly: gy, rx: gx, ry: gy });

    // Step 5: Simple Stupid Funnel String-Pulling (FUN_140793550)
    const waypoints = this._runFunnel(portals);
    if (waypoints.length === 0 || waypoints[waypoints.length - 1].x !== gx || waypoints[waypoints.length - 1].y !== gy) {
      waypoints.push({ x: gx, y: gy });
    }

    // Step 6: Ensure final corner clearance away from walls
    if (unitRadius > 0) {
      for (let i = 0; i < waypoints.length - 1; i++) {
        const p = nav.pushOutFromWalls(waypoints[i].x, waypoints[i].y, unitRadius);
        waypoints[i].x = p.x;
        waypoints[i].y = p.y;
      }
    }

    let cost = 0;
    let px = sx, py = sy;
    for (const wp of waypoints) {
      cost += vecLenFx(wp.x - px, wp.y - py);
      px = wp.x; py = wp.y;
    }

    return { waypoints, corridor, direct: false, cost };
  }

  /**
   * Standard Simple Stupid Funnel with exact BigInt orient2D predicates
   */
  _runFunnel(portals) {
    const out = [];
    let apexX = portals[0].lx, apexY = portals[0].ly;
    let leftX = apexX, leftY = apexY;
    let rightX = apexX, rightY = apexY;
    let apexIdx = 0, leftIdx = 0, rightIdx = 0;

    for (let i = 1; i < portals.length; i++) {
      const pLeftX = portals[i].lx, pLeftY = portals[i].ly;
      const pRightX = portals[i].rx, pRightY = portals[i].ry;

      // Update right vertex (orient2D(apex, right, pRight) >= 0 means pRight is to the LEFT/inward of right ray in Y-down?
      // Wait: our CCW orient2D(a,b,c) = (bx-ax)*(cy-ay) - (by-ay)*(cx-ax).
      // For standard math Y-up: >0 is LEFT, <0 is RIGHT.
      // Because v[e+1] is LEFT of edge and v[e] is RIGHT of edge in standard CCW,
      // orient2D(apex, right, left) > 0 holds when funnel is open!
      if (orient2D(apexX, apexY, rightX, rightY, pRightX, pRightY) >= 0n) {
        if ((apexX === rightX && apexY === rightY) ||
            orient2D(apexX, apexY, leftX, leftY, pRightX, pRightY) < 0n) {
          rightX = pRightX; rightY = pRightY;
          rightIdx = i;
        } else {
          // Right crossed over left -> commit left as corner
          out.push({ x: leftX, y: leftY });
          apexX = leftX; apexY = leftY;
          apexIdx = leftIdx;
          leftX = apexX; leftY = apexY;
          rightX = apexX; rightY = apexY;
          leftIdx = apexIdx; rightIdx = apexIdx;
          i = apexIdx;
          continue;
        }
      }

      // Update left vertex
      if (orient2D(apexX, apexY, leftX, leftY, pLeftX, pLeftY) <= 0n) {
        if ((apexX === leftX && apexY === leftY) ||
            orient2D(apexX, apexY, rightX, rightY, pLeftX, pLeftY) > 0n) {
          leftX = pLeftX; leftY = pLeftY;
          leftIdx = i;
        } else {
          // Left crossed over right -> commit right as corner
          out.push({ x: rightX, y: rightY });
          apexX = rightX; apexY = rightY;
          apexIdx = rightIdx;
          leftX = apexX; leftY = apexY;
          rightX = apexX; rightY = apexY;
          leftIdx = apexIdx; rightIdx = apexIdx;
          i = apexIdx;
          continue;
        }
      }
    }

    return out;
  }
}
