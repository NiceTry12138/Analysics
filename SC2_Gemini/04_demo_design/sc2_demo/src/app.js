/**
 * Interactive 2D Canvas Renderer & RTS Control Harness for SC2 Pathfinding Demo
 */

import { fromFixed, toFixed, ANGLE_FULL, FP_ONE } from './fixed.js';
import { Simulation, TICK_HZ, STATE_HOLD, STATE_IDLE } from './simulation.js';

const TILE_PX = 34;
const sim = new Simulation(32, 22);
sim.loadPreset('arrival_ball');

const canvas = document.getElementById('canvas');
canvas.width = sim.widthTiles * TILE_PX;
canvas.height = sim.heightTiles * TILE_PX;
const ctx = canvas.getContext('2d');

const ui = {
  dbgCdt: document.getElementById('dbgCdt'),
  dbgRegion: document.getElementById('dbgRegion'),
  dbgPaths: document.getElementById('dbgPaths'),
  dbgArrival: document.getElementById('dbgArrival'),
  dbgAvoid: document.getElementById('dbgAvoid'),
  statTick: document.getElementById('statTick'),
  statUnits: document.getElementById('statUnits'),
  statHash: document.getElementById('statHash'),
  statMode: document.getElementById('statMode'),
};

let paused = false;
let mode = 'select'; // 'select' | 'build' | 'demolish' | 'spawn_marine' | 'spawn_ultralisk' | 'spawn_mutalisk'
let dragBox = null;
let mouseWorld = { x: 0, y: 0 };

// Wire preset & mode buttons
document.querySelectorAll('[data-preset]').forEach((btn) => {
  btn.addEventListener('click', () => {
    sim.loadPreset(btn.dataset.preset);
    setMode('select');
  });
});

document.querySelectorAll('[data-mode]').forEach((btn) => {
  btn.addEventListener('click', () => setMode(btn.dataset.mode));
});

document.getElementById('btnPause').addEventListener('click', (e) => {
  paused = !paused;
  e.target.textContent = paused ? '继续 (Space)' : '暂停 (Space)';
});

document.getElementById('btnStep').addEventListener('click', () => {
  paused = true;
  document.getElementById('btnPause').textContent = '继续 (Space)';
  sim.tick();
});

function setMode(m) {
  mode = m;
  ui.statMode.textContent = m;
  document.querySelectorAll('[data-mode]').forEach((b) => {
    b.classList.toggle('active', b.dataset.mode === m);
  });
}

function getMousePos(ev) {
  const r = canvas.getBoundingClientRect();
  return {
    x: (ev.clientX - r.left) / TILE_PX,
    y: (ev.clientY - r.top) / TILE_PX,
  };
}

canvas.addEventListener('contextmenu', (e) => e.preventDefault());

canvas.addEventListener('mousemove', (e) => {
  mouseWorld = getMousePos(e);
  if (dragBox) {
    dragBox.x1 = mouseWorld.x;
    dragBox.y1 = mouseWorld.y;
  }
});

canvas.addEventListener('mousedown', (e) => {
  const p = getMousePos(e);
  if (e.button === 2) {
    // Right-click: cancel build mode or Move selected units
    if (mode !== 'select') {
      setMode('select');
      return;
    }
    const tx = toFixed(p.x);
    const ty = toFixed(p.y);
    for (const u of sim.units) {
      if (u.selected) sim.issueMove(u, tx, ty);
    }
    return;
  }

  if (e.button === 0) {
    if (mode === 'build') {
      sim.placeBuildingWithSpiral(Math.floor(p.x) - 1, Math.floor(p.y) - 1, 3, 3, 1);
      return;
    }
    if (mode === 'demolish') {
      const b = sim.nav.buildings.find((b) =>
        p.x >= b.gx && p.x <= b.gx + b.w && p.y >= b.gy && p.y <= b.gy + b.h);
      if (b) sim.nav.removeBuilding(b.id);
      return;
    }
    if (mode === 'spawn_from_bldg') {
      const b = sim.nav.buildings.find((b) =>
        p.x >= b.gx && p.x <= b.gx + b.w && p.y >= b.gy && p.y <= b.gy + b.h);
      if (b) sim.spawnFromBuilding(b, 'marine', 1);
      return;
    }
    if (mode.startsWith('spawn_')) {
      sim.spawnUnit(mode.replace('spawn_', ''), p.x, p.y, 1);
      return;
    }
    dragBox = { x0: p.x, y0: p.y, x1: p.x, y1: p.y };
  }
});

window.addEventListener('mouseup', () => {
  if (!dragBox) return;
  const minX = Math.min(dragBox.x0, dragBox.x1);
  const maxX = Math.max(dragBox.x0, dragBox.x1);
  const minY = Math.min(dragBox.y0, dragBox.y1);
  const maxY = Math.max(dragBox.y0, dragBox.y1);
  const click = (maxX - minX < 0.25 && maxY - minY < 0.25);

  for (const u of sim.units) {
    const ux = fromFixed(u.x);
    const uy = fromFixed(u.y);
    const ur = fromFixed(u.radius);
    if (click) {
      const dx = ux - minX, dy = uy - minY;
      u.selected = (dx * dx + dy * dy <= (ur + 0.3) * (ur + 0.3));
    } else {
      u.selected = (ux >= minX && ux <= maxX && uy >= minY && uy <= maxY);
    }
  }
  dragBox = null;
});

window.addEventListener('keydown', (e) => {
  if (e.code === 'Space') {
    e.preventDefault();
    paused = !paused;
    document.getElementById('btnPause').textContent = paused ? '继续 (Space)' : '暂停 (Space)';
  } else if (e.key === 'h' || e.key === 'H') {
    for (const u of sim.units) if (u.selected) sim.issueHold(u);
  } else if (e.key === 's' || e.key === 'S') {
    for (const u of sim.units) if (u.selected) sim.issueStop(u);
  } else if (e.key === 'b' || e.key === 'B') {
    setMode(mode === 'build' ? 'select' : 'build');
  } else if (e.key === 'x' || e.key === 'X') {
    setMode(mode === 'demolish' ? 'select' : 'demolish');
  } else if (e.key === 'a' || e.key === 'A') {
    for (const u of sim.units) u.selected = true;
  } else if (e.key === 'Escape') {
    setMode('select');
  }
});

// Fixed 16 Hz logic accumulator + smooth 60 FPS visual interpolation
let lastTime = performance.now();
let accum = 0;
const TICK_MS = 1000 / TICK_HZ;

function loop(now) {
  const dt = Math.min(100, now - lastTime);
  lastTime = now;

  if (!paused) {
    accum += dt;
    while (accum >= TICK_MS) {
      sim.tick();
      accum -= TICK_MS;
    }
  }

  const alpha = paused ? 1.0 : Math.min(1.0, accum / TICK_MS);
  render(alpha);
  requestAnimationFrame(loop);
}

const REGION_PALETTE = [
  'rgba(56, 189, 248, 0.08)',
  'rgba(74, 222, 128, 0.12)',
  'rgba(251, 146, 60, 0.14)',
  'rgba(192, 132, 252, 0.14)',
];

function render(alpha) {
  ctx.fillStyle = '#0f172a';
  ctx.fillRect(0, 0, canvas.width, canvas.height);

  // Subtle 1-tile grid
  ctx.strokeStyle = 'rgba(148, 163, 184, 0.09)';
  ctx.lineWidth = 1;
  ctx.beginPath();
  for (let x = 0; x <= sim.widthTiles; x++) {
    ctx.moveTo(x * TILE_PX, 0);
    ctx.lineTo(x * TILE_PX, canvas.height);
  }
  for (let y = 0; y <= sim.heightTiles; y++) {
    ctx.moveTo(0, y * TILE_PX);
    ctx.lineTo(canvas.width, y * TILE_PX);
  }
  ctx.stroke();

  // CDT NavMesh Triangles & Region Coloring
  if (ui.dbgCdt.checked || ui.dbgRegion.checked) {
    for (const t of sim.nav.tris) {
      const a = sim.nav.verts[t.v[0]];
      const b = sim.nav.verts[t.v[1]];
      const c = sim.nav.verts[t.v[2]];
      ctx.beginPath();
      ctx.moveTo(fromFixed(a.x) * TILE_PX, fromFixed(a.y) * TILE_PX);
      ctx.lineTo(fromFixed(b.x) * TILE_PX, fromFixed(b.y) * TILE_PX);
      ctx.lineTo(fromFixed(c.x) * TILE_PX, fromFixed(c.y) * TILE_PX);
      ctx.closePath();

      if (ui.dbgRegion.checked && t.walkable && t.region > 0) {
        ctx.fillStyle = REGION_PALETTE[(t.region - 1) % REGION_PALETTE.length];
        ctx.fill();
      }
      if (ui.dbgCdt.checked && t.walkable) {
        ctx.strokeStyle = 'rgba(100, 116, 139, 0.28)';
        ctx.lineWidth = 1;
        ctx.stroke();
      }
    }
  }

  // Static Obstacles
  ctx.fillStyle = '#1e293b';
  ctx.strokeStyle = '#64748b';
  ctx.lineWidth = 2;
  for (const poly of sim.nav.staticPolys) {
    drawPoly(poly);
    ctx.fill();
    ctx.stroke();
  }

  // Dynamic Buildings
  for (const b of sim.nav.buildings) {
    ctx.fillStyle = '#334155';
    ctx.strokeStyle = '#38bdf8';
    ctx.lineWidth = 2;
    drawPoly(b.poly);
    ctx.fill();
    ctx.stroke();
    ctx.fillStyle = '#94a3b8';
    ctx.font = '11px monospace';
    ctx.fillText(`B#${b.id}`, (b.gx + 0.9) * TILE_PX, (b.gy + 1.6) * TILE_PX);
  }

  // Building placement preview with live spiral snap
  if (mode === 'build') {
    const gx = Math.floor(mouseWorld.x) - 1;
    const gy = Math.floor(mouseWorld.y) - 1;
    const direct = sim.canPlaceBuildingAt(gx, gy, 3, 3, true, 1);
    const spiral = direct.ok ? { found: true, gx, gy } : sim.findBuildingPlacementSpiral(gx, gy, 3, 3, 64, 1);

    ctx.strokeStyle = direct.ok ? '#4ade80' : '#f87171';
    ctx.fillStyle = direct.ok ? 'rgba(74, 222, 128, 0.2)' : 'rgba(248, 113, 113, 0.2)';
    ctx.fillRect(gx * TILE_PX, gy * TILE_PX, 3 * TILE_PX, 3 * TILE_PX);
    ctx.strokeRect(gx * TILE_PX, gy * TILE_PX, 3 * TILE_PX, 3 * TILE_PX);

    if (!direct.ok && spiral.found) {
      ctx.strokeStyle = '#facc15';
      ctx.setLineDash([4, 4]);
      ctx.strokeRect(spiral.gx * TILE_PX, spiral.gy * TILE_PX, 3 * TILE_PX, 3 * TILE_PX);
      ctx.setLineDash([]);
    }
  }

  // Funnel Paths & Arrival Packing Rings
  for (const u of sim.units) {
    const ux = (fromFixed(u.prevX) + (fromFixed(u.x) - fromFixed(u.prevX)) * alpha) * TILE_PX;
    const uy = (fromFixed(u.prevY) + (fromFixed(u.y) - fromFixed(u.prevY)) * alpha) * TILE_PX;

    if (ui.dbgPaths.checked && u.waypoints.length > 0 && u.state !== STATE_IDLE) {
      ctx.strokeStyle = u.selected ? 'rgba(56, 189, 248, 0.75)' : 'rgba(148, 163, 184, 0.35)';
      ctx.lineWidth = u.selected ? 2 : 1;
      ctx.beginPath();
      ctx.moveTo(ux, uy);
      for (let i = u.wpIdx; i < u.waypoints.length; i++) {
        ctx.lineTo(fromFixed(u.waypoints[i].x) * TILE_PX, fromFixed(u.waypoints[i].y) * TILE_PX);
      }
      ctx.stroke();
    }

    if (ui.dbgArrival.checked && u.arrivalBonus > 0 && u.state !== STATE_IDLE) {
      ctx.strokeStyle = 'rgba(250, 204, 21, 0.4)';
      ctx.lineWidth = 1;
      ctx.beginPath();
      ctx.arc(
        fromFixed(u.destX) * TILE_PX,
        fromFixed(u.destY) * TILE_PX,
        fromFixed(u.arrivalBase + u.arrivalBonus) * TILE_PX,
        0, Math.PI * 2,
      );
      ctx.stroke();
    }

    if (ui.dbgAvoid.checked && (u.lastAvoidVec.x !== 0 || u.lastAvoidVec.y !== 0)) {
      ctx.strokeStyle = '#f43f5e';
      ctx.lineWidth = 2;
      ctx.beginPath();
      ctx.moveTo(ux, uy);
      ctx.lineTo(ux + fromFixed(u.lastAvoidVec.x) * TILE_PX * 10, uy + fromFixed(u.lastAvoidVec.y) * TILE_PX * 10);
      ctx.stroke();
    }
  }

  // Units (ground first, air on top)
  const sortedUnits = [...sim.units].sort((a, b) => (a.type.isAir ? 1 : 0) - (b.type.isAir ? 1 : 0));
  for (const u of sortedUnits) {
    const ux = (fromFixed(u.prevX) + (fromFixed(u.x) - fromFixed(u.prevX)) * alpha) * TILE_PX;
    const uy = (fromFixed(u.prevY) + (fromFixed(u.y) - fromFixed(u.prevY)) * alpha) * TILE_PX;
    const rPx = fromFixed(u.radius) * TILE_PX;

    // Selection ring
    if (u.selected) {
      ctx.strokeStyle = '#4ade80';
      ctx.lineWidth = 2;
      ctx.beginPath();
      ctx.arc(ux, uy, rPx + 4, 0, Math.PI * 2);
      ctx.stroke();
    }

    // Air shadow
    if (u.type.isAir) {
      ctx.fillStyle = 'rgba(0, 0, 0, 0.35)';
      ctx.beginPath();
      ctx.arc(ux + 5, uy + 8, rPx * 0.8, 0, Math.PI * 2);
      ctx.fill();
    }

    // Body circle
    ctx.fillStyle = u.type.color;
    ctx.strokeStyle = u.state === STATE_HOLD ? '#ef4444' : '#0f172a';
    ctx.lineWidth = u.state === STATE_HOLD ? 2.5 : 1.5;
    ctx.beginPath();
    ctx.arc(ux, uy, rPx, 0, Math.PI * 2);
    ctx.fill();
    ctx.stroke();

    // Facing indicator
    const rad = (u.facing / ANGLE_FULL) * Math.PI * 2;
    ctx.strokeStyle = '#0f172a';
    ctx.lineWidth = 2;
    ctx.beginPath();
    ctx.moveTo(ux, uy);
    ctx.lineTo(ux + Math.cos(rad) * rPx, uy + Math.sin(rad) * rPx);
    ctx.stroke();
  }

  // Selection box
  if (dragBox) {
    const x = Math.min(dragBox.x0, dragBox.x1) * TILE_PX;
    const y = Math.min(dragBox.y0, dragBox.y1) * TILE_PX;
    const w = Math.abs(dragBox.x1 - dragBox.x0) * TILE_PX;
    const h = Math.abs(dragBox.y1 - dragBox.y0) * TILE_PX;
    ctx.fillStyle = 'rgba(74, 222, 128, 0.14)';
    ctx.strokeStyle = '#4ade80';
    ctx.lineWidth = 1.5;
    ctx.fillRect(x, y, w, h);
    ctx.strokeRect(x, y, w, h);
  }

  // HUD Stats
  ui.statTick.textContent = `${sim.tickCount} (16 Hz)`;
  ui.statUnits.textContent = `${sim.units.length} (nav v${sim.nav.version}, ${sim.nav.tris.length} tris)`;
  ui.statHash.textContent = `0x${sim.computeStateHash()}`;
}

function drawPoly(poly) {
  ctx.beginPath();
  for (let i = 0; i < poly.length; i++) {
    const x = fromFixed(poly[i].x) * TILE_PX;
    const y = fromFixed(poly[i].y) * TILE_PX;
    if (i === 0) ctx.moveTo(x, y);
    else ctx.lineTo(x, y);
  }
  ctx.closePath();
}

requestAnimationFrame(loop);
