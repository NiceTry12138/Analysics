/**
 * Deterministic 2D Spatial Quadtree (Q20.12 Fixed-Point)
 *
 * Mirrors SC2's Quadtree range query interface (FUN_1405934a0..FUN_140594db0):
 * - Supports radius query padded by maxUnitRadius
 * - Supports self exclusion and target unit exclusion
 * - Sorts query results by unit.id for guaranteed bit-exact determinism
 */

export class Quadtree {
  constructor(minX, minY, maxX, maxY, maxItems = 12, maxDepth = 6) {
    this.minX = minX | 0;
    this.minY = minY | 0;
    this.maxX = maxX | 0;
    this.maxY = maxY | 0;
    this.maxItems = maxItems;
    this.maxDepth = maxDepth;
    this.maxUnitRadius = 0;
    this.root = this._makeNode(this.minX, this.minY, this.maxX, this.maxY, 0);
  }

  _makeNode(x0, y0, x1, y1, depth) {
    return { x0, y0, x1, y1, depth, items: [], children: null };
  }

  clear() {
    this.maxUnitRadius = 0;
    this.root = this._makeNode(this.minX, this.minY, this.maxX, this.maxY, 0);
  }

  insert(unit) {
    if (unit.radius > this.maxUnitRadius) {
      this.maxUnitRadius = unit.radius;
    }
    this._insertNode(this.root, unit);
  }

  _insertNode(node, unit) {
    if (node.children) {
      const idx = this._childIndex(node, unit.x, unit.y);
      this._insertNode(node.children[idx], unit);
      return;
    }
    node.items.push(unit);
    if (node.items.length > this.maxItems && node.depth < this.maxDepth) {
      this._subdivide(node);
    }
  }

  _subdivide(node) {
    const mx = (node.x0 + node.x1) >> 1;
    const my = (node.y0 + node.y1) >> 1;
    const d = node.depth + 1;
    node.children = [
      this._makeNode(node.x0, node.y0, mx, my, d),
      this._makeNode(mx, node.y0, node.x1, my, d),
      this._makeNode(node.x0, my, mx, node.y1, d),
      this._makeNode(mx, my, node.x1, node.y1, d),
    ];
    for (let i = 0; i < node.items.length; i++) {
      const u = node.items[i];
      const idx = this._childIndex(node, u.x, u.y);
      node.children[idx].items.push(u);
    }
    node.items = [];
  }

  _childIndex(node, x, y) {
    const mx = (node.x0 + node.x1) >> 1;
    const my = (node.y0 + node.y1) >> 1;
    return (x >= mx ? 1 : 0) | (y >= my ? 2 : 0);
  }

  /**
   * Query all units whose centers are within (radius + maxUnitRadius + pad)
   * matching SC2 FUN_1405934a0's conservative AABB expansion.
   */
  queryCircle(cx, cy, radius, excludeA = null, excludeB = null) {
    const rPad = (radius + this.maxUnitRadius + 0x2d5) | 0; // +0.177 tile SC2 pad
    const qx0 = cx - rPad;
    const qy0 = cy - rPad;
    const qx1 = cx + rPad;
    const qy1 = cy + rPad;
    const out = [];
    this._queryNode(this.root, qx0, qy0, qx1, qy1, excludeA, excludeB, out);
    // Deterministic ordering by unit ID
    out.sort((a, b) => a.id - b.id);
    return out;
  }

  _queryNode(node, qx0, qy0, qx1, qy1, excludeA, excludeB, out) {
    if (node.x1 < qx0 || node.x0 > qx1 || node.y1 < qy0 || node.y0 > qy1) return;
    if (node.children) {
      for (let i = 0; i < 4; i++) {
        this._queryNode(node.children[i], qx0, qy0, qx1, qy1, excludeA, excludeB, out);
      }
      return;
    }
    for (let i = 0; i < node.items.length; i++) {
      const u = node.items[i];
      if (u === excludeA || u === excludeB) continue;
      if (u.x >= qx0 && u.x <= qx1 && u.y >= qy0 && u.y <= qy1) {
        out.push(u);
      }
    }
  }
}
