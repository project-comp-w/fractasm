// ─── Worker pool ──────────────────────────────────────────────────────────────
// Workers are created once at boot and reused across renders.
// Wasm workers: pool of N (same count as JS) — each handles a row stripe
// JS workers:   same pool size — pure-JS reference for comparison

const NUM_JS_WORKERS = navigator.hardwareConcurrency || 4;
let wasmWorkers  = [];
let jsWorkers    = [];
let wasmAvail    = false;
let wasmReadyCnt = 0;

function initWorkers() {
  try {
    wasmWorkers = Array.from({ length: NUM_JS_WORKERS }, () => {
      const w = new Worker('./wasm-worker.js', { type: 'module' });
      // Permanent ready-signal handler — does not interfere with per-render onmessage.
      w.addEventListener('message', ({ data }) => {
        if (data.type !== 'ready') return;
        wasmReadyCnt++;
        if (wasmReadyCnt === 1) {
          wasmAvail = true;
          document.getElementById('btn-wasm1').disabled = false;
          document.getElementById('btn-wasmN').disabled = false;
        }
      });
      w.addEventListener('error', () => {
        if (wasmReadyCnt === 0) {
          document.getElementById('btn-wasm1').disabled = true;
          document.getElementById('btn-wasmN').disabled = true;
        }
      });
      return w;
    });
  } catch {
    document.getElementById('btn-wasm1').disabled = true;
    document.getElementById('btn-wasmN').disabled = true;
  }

  jsWorkers = Array.from({ length: NUM_JS_WORKERS }, () => new Worker('./js-worker.js'));
}

// ─── Viewport ─────────────────────────────────────────────────────────────────
const DEFAULT_VIEWPORT = { xMin: -2.5, xMax: 1.0, yMin: -1.2, yMax: 1.2 };

let viewport = { ...DEFAULT_VIEWPORT };

function resetViewport() {
  viewport = { ...DEFAULT_VIEWPORT };
  updateOverlay();
}

function updateOverlay() {
  document.getElementById('viewport-info').textContent =
    `x [${viewport.xMin.toFixed(4)}, ${viewport.xMax.toFixed(4)}]  ` +
    `y [${viewport.yMin.toFixed(4)}, ${viewport.yMax.toFixed(4)}]`;
}

// ─── Benchmark display ────────────────────────────────────────────────────────
const bench = { wasm1: null, wasmN: null, js: null, js1: null };
const HINT  = `scroll → zoom  ·  arrastrar → pan  ·  doble clic → zoom 2×`;

const MODE_META = {
  wasm1: { row: 'brow-wasm1', bar: 'bbar-wasm1', val: 'bval-wasm1' },
  wasmN: { row: 'brow-wasmN', bar: 'bbar-wasmN', val: 'bval-wasmN' },
  js1:   { row: 'brow-js1',   bar: 'bbar-js1',   val: 'bval-js1'   },
  js:    { row: 'brow-jsN',   bar: 'bbar-jsN',   val: 'bval-jsN'   },
};

function setBenchInfo(mode, ms) {
  bench[mode] = ms;

  // Show panel and reveal this mode's row
  document.getElementById('bench-panel').classList.remove('hidden');
  const { row, val } = MODE_META[mode];
  document.getElementById(row).classList.remove('hidden');
  document.getElementById(val).textContent = ms.toFixed(1) + ' ms';

  // Proportional bars: fastest mode fills 100%, others scale relative to it
  const active = Object.entries(bench).filter(([, v]) => v !== null);
  const maxMs  = Math.max(...active.map(([, v]) => v));
  for (const [m, t] of active) {
    document.getElementById(MODE_META[m].bar).style.width = (t / maxMs * 100) + '%';
  }

  // Verdicts: N-thread comparison and 1-thread comparison independently
  const lines = [];
  if (bench.wasmN !== null && bench.js !== null) {
    const r = bench.js / bench.wasmN;
    if      (r > 1.05) lines.push(`wasm(${NUM_JS_WORKERS}) es ${r.toFixed(2)}× más rápido`);
    else if (r < 0.95) lines.push(`js(${NUM_JS_WORKERS}) es ${(1/r).toFixed(2)}× más rápido`);
    else               lines.push(`wasm(N) ≈ js(N)`);
  }
  if (bench.wasm1 !== null && bench.js1 !== null) {
    const r = bench.js1 / bench.wasm1;
    if      (r > 1.05) lines.push(`wasm(1) es ${r.toFixed(2)}× más rápido`);
    else if (r < 0.95) lines.push(`js(1) es ${(1/r).toFixed(2)}× más rápido`);
    else               lines.push(`wasm(1) ≈ js(1)`);
  }
  if (lines.length > 0) {
    document.getElementById('bp-divider').classList.remove('hidden');
    const verdict = document.getElementById('bp-verdict');
    verdict.classList.remove('hidden');
    verdict.innerHTML = lines.join('<br>');
  }
}

// ─── Canvas ───────────────────────────────────────────────────────────────────
const canvas = document.getElementById('fractal-canvas');
let hasRendered = false;

function fitCanvas() {
  const wrap = canvas.parentElement;
  const w = wrap.clientWidth, h = wrap.clientHeight;
  if (canvas.width !== w || canvas.height !== h) {
    canvas.width = w; canvas.height = h;
  }
}

function putPixels(rgba) {
  const ctx = canvas.getContext('2d');
  ctx.putImageData(new ImageData(new Uint8ClampedArray(rgba), canvas.width, canvas.height), 0, 0);
  hasRendered = true;
}

function zoomPreview(focusPx, focusPy, factor) {
  if (!hasRendered) return;
  const w = canvas.width, h = canvas.height;
  const snap = new OffscreenCanvas(w, h);
  snap.getContext('2d').drawImage(canvas, 0, 0);
  const ctx = canvas.getContext('2d');
  ctx.fillStyle = '#111'; ctx.fillRect(0, 0, w, h);
  ctx.save();
  ctx.translate(focusPx, focusPy);
  ctx.scale(factor, factor);
  ctx.translate(-focusPx, -focusPy);
  ctx.drawImage(snap, 0, 0);
  ctx.restore();
}

// ─── Render via workers ───────────────────────────────────────────────────────
function renderWasm(w, h, xMin, xMax, yMin, yMax, maxIter, numWorkers = 1) {
  const n        = Math.min(numWorkers, wasmWorkers.length);
  const rowsEach = Math.ceil(h / n);
  const t0       = performance.now();

  const promises = wasmWorkers.slice(0, n).map((worker, i) => {
    const yStart = i * rowsEach;
    const yEnd   = Math.min(yStart + rowsEach, h);
    if (yStart >= h) return null;
    return new Promise((resolve, reject) => {
      function handler({ data }) {
        if (data.type !== 'result') return;
        worker.removeEventListener('message', handler);
        resolve(data);
      }
      worker.addEventListener('message', handler);
      worker.onerror = reject;
      worker.postMessage({ yStart, yEnd, width: w, height: h, xMin, xMax, yMin, yMax, maxIter });
    });
  }).filter(Boolean);

  return Promise.all(promises).then(stripes => {
    const elapsed = performance.now() - t0;
    const full = new Uint8ClampedArray(w * h * 4);
    for (const { buf, yStart, yEnd } of stripes) {
      full.set(new Uint8ClampedArray(buf).subarray(0, (yEnd - yStart) * w * 4), yStart * w * 4);
    }
    return { rgba: full.buffer, elapsed };
  });
}

function renderJS(w, h, xMin, xMax, yMin, yMax, maxIter, numWorkers = NUM_JS_WORKERS) {
  const n = Math.min(numWorkers, jsWorkers.length);
  const rowsEach = Math.ceil(h / n);
  const t0 = performance.now();

  const promises = jsWorkers.slice(0, n).map((worker, i) => {
    const yStart = i * rowsEach;
    const yEnd   = Math.min(yStart + rowsEach, h);
    if (yStart >= h) return null;
    return new Promise((resolve, reject) => {
      worker.onmessage = ({ data }) => resolve(data);
      worker.onerror   = reject;
      worker.postMessage({ yStart, yEnd, width: w, height: h, xMin, xMax, yMin, yMax, maxIter });
    });
  }).filter(Boolean);

  return Promise.all(promises).then(stripes => {
    const elapsed = performance.now() - t0;
    const full = new Uint8ClampedArray(w * h * 4);
    for (const { buf, yStart, yEnd } of stripes) {
      full.set(new Uint8ClampedArray(buf).subarray(0, (yEnd - yStart) * w * 4), yStart * w * 4);
    }
    return { rgba: full.buffer, elapsed };
  });
}

// ─── Render orchestration ─────────────────────────────────────────────────────
let lastMode   = 'wasm1';
let renderBusy = false;
let renderTimer = null;

function setUI(busy) {
  document.getElementById('loading-overlay').classList.toggle('hidden', !busy);
  document.getElementById('btn-wasm1').disabled = busy || !wasmAvail;
  document.getElementById('btn-wasmN').disabled = busy || !wasmAvail;
  document.getElementById('btn-js').disabled    = busy;
  document.getElementById('btn-js1').disabled   = busy;
  document.getElementById('btn-reset').disabled = busy;
}

async function doRender(mode) {
  if (renderBusy) return;
  renderBusy = true;
  lastMode   = mode;
  fitCanvas();
  canvas.style.transform = '';

  const maxIter = parseInt(document.getElementById('max-iter').value, 10);
  const { xMin, xMax, yMin, yMax } = viewport;
  const w = canvas.width, h = canvas.height;

  setUI(true);
  await new Promise(r => setTimeout(r, 16));

  const result = mode === 'wasm1'
    ? await renderWasm(w, h, xMin, xMax, yMin, yMax, maxIter, 1)
    : mode === 'wasmN'
    ? await renderWasm(w, h, xMin, xMax, yMin, yMax, maxIter, NUM_JS_WORKERS)
    : mode === 'js1'
    ? await renderJS(w, h, xMin, xMax, yMin, yMax, maxIter, 1)
    : await renderJS(w, h, xMin, xMax, yMin, yMax, maxIter);

  putPixels(result.rgba);
  setBenchInfo(mode, result.elapsed);
  updateOverlay();
  setUI(false);
  renderBusy = false;
}

function autoRender() {
  const isWasm = lastMode === 'wasm1' || lastMode === 'wasmN';
  doRender(isWasm && !wasmAvail ? 'js' : lastMode);
}

function scheduleRender(delay = 350) {
  clearTimeout(renderTimer);
  renderTimer = setTimeout(autoRender, delay);
}

// ─── Scroll to zoom ───────────────────────────────────────────────────────────
canvas.addEventListener('wheel', e => {
  e.preventDefault();

  let lines = e.deltaY;
  if      (e.deltaMode === 0) lines /= 100;
  else if (e.deltaMode === 2) lines *= 3;
  lines = Math.max(-2, Math.min(2, lines));
  if (Math.abs(lines) < 0.001) return;

  const factor = Math.pow(1.5, -lines);
  const rect = canvas.getBoundingClientRect();
  const px = e.clientX - rect.left;
  const py = e.clientY - rect.top;

  const fx = px / canvas.width, fy = py / canvas.height;
  const { xMin, xMax, yMin, yMax } = viewport;
  const rC = xMin + fx * (xMax - xMin);
  const iC = yMin + fy * (yMax - yMin);
  const nw = (xMax - xMin) / factor;
  const nh = (yMax - yMin) / factor;
  viewport = { xMin: rC - fx*nw, xMax: rC + (1-fx)*nw, yMin: iC - fy*nh, yMax: iC + (1-fy)*nh };

  zoomPreview(px, py, factor);
  updateOverlay();
  scheduleRender(350);
}, { passive: false });

// ─── Drag to pan ──────────────────────────────────────────────────────────────
let pan = { active: false, x0: 0, y0: 0, dx: 0, dy: 0 };

canvas.addEventListener('mousedown', e => {
  pan = { active: true, x0: e.clientX, y0: e.clientY, dx: 0, dy: 0 };
  canvas.classList.add('panning');
});

window.addEventListener('mousemove', e => {
  if (!pan.active) return;
  pan.dx = e.clientX - pan.x0;
  pan.dy = e.clientY - pan.y0;
  canvas.style.transform = `translate(${pan.dx}px, ${pan.dy}px)`;
});

window.addEventListener('mouseup', () => {
  if (!pan.active) return;
  pan.active = false;
  canvas.classList.remove('panning');
  if (Math.abs(pan.dx) > 3 || Math.abs(pan.dy) > 3) {
    const rect = canvas.getBoundingClientRect();
    const { xMin, xMax, yMin, yMax } = viewport;
    const cx = pan.dx * (xMax - xMin) / rect.width;
    const cy = pan.dy * (yMax - yMin) / rect.height;
    viewport.xMin -= cx; viewport.xMax -= cx;
    viewport.yMin -= cy; viewport.yMax -= cy;
    autoRender();
  } else {
    canvas.style.transform = '';
  }
});

// ─── Double-click zoom ────────────────────────────────────────────────────────
canvas.addEventListener('dblclick', e => {
  const rect = canvas.getBoundingClientRect();
  const px = e.clientX - rect.left, py = e.clientY - rect.top;
  const fx = px / canvas.width,    fy = py / canvas.height;
  const { xMin, xMax, yMin, yMax } = viewport;
  const rC = xMin + fx * (xMax - xMin);
  const iC = yMin + fy * (yMax - yMin);
  const nw = (xMax - xMin) / 2, nh = (yMax - yMin) / 2;
  viewport = { xMin: rC - fx*nw, xMax: rC + (1-fx)*nw, yMin: iC - fy*nh, yMax: iC + (1-fy)*nh };
  zoomPreview(px, py, 2);
  updateOverlay();
  scheduleRender(80);
});

canvas.addEventListener('selectstart', e => e.preventDefault());

// ─── Window resize ────────────────────────────────────────────────────────────
let resizeTimer = null;
window.addEventListener('resize', () => {
  fitCanvas();
  if (hasRendered) { clearTimeout(resizeTimer); resizeTimer = setTimeout(autoRender, 400); }
});

// ─── Boot ─────────────────────────────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', () => {
  document.getElementById('btn-wasm1').disabled = true;
  document.getElementById('btn-wasmN').disabled = true;
  document.getElementById('max-iter').addEventListener('input', e => {
    document.getElementById('iter-value').textContent = e.target.value;
  });
  document.getElementById('btn-js').textContent     = `js (${NUM_JS_WORKERS})`;
  document.getElementById('blbl-jsN').textContent   = `js (${NUM_JS_WORKERS})`;
  document.getElementById('btn-wasmN').textContent  = `wasm (${NUM_JS_WORKERS})`;
  document.getElementById('blbl-wasmN').textContent = `wasm (${NUM_JS_WORKERS})`;
  document.getElementById('btn-wasm1').addEventListener('click', () => doRender('wasm1'));
  document.getElementById('btn-wasmN').addEventListener('click', () => doRender('wasmN'));
  document.getElementById('btn-js').addEventListener('click',    () => doRender('js'));
  document.getElementById('btn-js1').addEventListener('click',   () => doRender('js1'));
  document.getElementById('btn-reset').addEventListener('click', () => {
    clearTimeout(renderTimer); canvas.style.transform = ''; resetViewport();
  });

  fitCanvas();
  resetViewport();
  initWorkers(); // spawns all workers immediately so they're warm by first render
});
