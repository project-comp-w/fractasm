// ─── Worker pool ──────────────────────────────────────────────────────────────
// Workers are created once at boot and reused across renders.
// Wasm worker: 1 thread (wasm is fast enough; avoids complex shared-memory setup)
// JS workers:  one per logical CPU core → parallel row stripes → N× speedup

const NUM_JS_WORKERS = navigator.hardwareConcurrency || 4;
let wasmWorker    = null;
let jsWorkers     = [];
let wasmAvail     = false;
let wasmResolve   = null; // pending render promise resolver

function initWorkers() {
  try {
    wasmWorker = new Worker('./wasm-worker.js', { type: 'module' });

    // Single persistent handler — routes by message type so it is never overwritten.
    wasmWorker.onmessage = ({ data }) => {
      if (data.type === 'ready') {
        wasmAvail = true;
        document.getElementById('btn-wasm').disabled = false;
      } else if (data.type === 'result' && wasmResolve) {
        const resolve = wasmResolve;
        wasmResolve = null;
        resolve(data);
      }
    };

    wasmWorker.onerror = () => {
      wasmAvail = false;
      document.getElementById('btn-wasm').disabled = true;
    };
  } catch {
    document.getElementById('btn-wasm').disabled = true;
  }

  jsWorkers = Array.from({ length: NUM_JS_WORKERS }, () => new Worker('./js-worker.js'));
}

// ─── Viewport ─────────────────────────────────────────────────────────────────
const DEFAULTS = {
  mandelbrot:   { xMin: -2.5, xMax: 1.0,  yMin: -1.2, yMax: 1.2  },
  burning_ship: { xMin: -2.5, xMax: 1.5,  yMin: -2.0, yMax: 0.5  },
};

let viewport = { ...DEFAULTS.mandelbrot };

function getFractal() { return document.getElementById('fractal-select').value; }

function resetViewport() {
  viewport = { ...DEFAULTS[getFractal()] };
  updateOverlay();
}

function updateOverlay() {
  document.getElementById('viewport-info').textContent =
    `x [${viewport.xMin.toFixed(4)}, ${viewport.xMax.toFixed(4)}]  ` +
    `y [${viewport.yMin.toFixed(4)}, ${viewport.yMax.toFixed(4)}]`;
}

// ─── Benchmark display ────────────────────────────────────────────────────────
const bench = { wasm: null, js: null };
const HINT  = `scroll → zoom  ·  arrastrar → pan  ·  doble clic → zoom 2×`;

function setBenchInfo(mode, ms) {
  bench[mode] = ms;
  const parts = [];
  if (bench.wasm !== null) parts.push(`wasm ${bench.wasm.toFixed(1)} ms`);
  if (bench.js   !== null) parts.push(`js ${bench.js.toFixed(1)} ms (${NUM_JS_WORKERS} workers)`);
  if (bench.wasm !== null && bench.js !== null) {
    const r = bench.js / bench.wasm;
    if      (r > 1.05) parts.push(`${r.toFixed(2)}× más rápido con wasm`);
    else if (r < 0.95) parts.push(`${(1/r).toFixed(2)}× más rápido con js`);
    else               parts.push('rendimiento similar');
  }
  document.getElementById('bench-info').textContent = parts.join('  ·  ');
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
function renderWasm(w, h, fractal, xMin, xMax, yMin, yMax, maxIter) {
  return new Promise((resolve, reject) => {
    wasmResolve = resolve; // picked up by the persistent onmessage handler above
    wasmWorker.postMessage({ fractal, width: w, height: h, xMin, xMax, yMin, yMax, maxIter });
  });
}

function renderJS(w, h, fractal, xMin, xMax, yMin, yMax, maxIter) {
  const rowsEach = Math.ceil(h / NUM_JS_WORKERS);
  const t0 = performance.now();

  const promises = jsWorkers.map((worker, i) => {
    const yStart = i * rowsEach;
    const yEnd   = Math.min(yStart + rowsEach, h);
    if (yStart >= h) return null;
    return new Promise((resolve, reject) => {
      worker.onmessage = ({ data }) => resolve(data);
      worker.onerror   = reject;
      worker.postMessage({ fractal, yStart, yEnd, width: w, height: h, xMin, xMax, yMin, yMax, maxIter });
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
let lastMode   = 'wasm';
let renderBusy = false;
let renderTimer = null;

function setUI(busy) {
  document.getElementById('loading-overlay').classList.toggle('hidden', !busy);
  document.getElementById('btn-wasm').disabled  = busy || !wasmAvail;
  document.getElementById('btn-js').disabled    = busy;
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
  const fractal = getFractal();

  setUI(true);
  await new Promise(r => setTimeout(r, 16));

  const result = mode === 'wasm'
    ? await renderWasm(w, h, fractal, xMin, xMax, yMin, yMax, maxIter)
    : await renderJS  (w, h, fractal, xMin, xMax, yMin, yMax, maxIter);

  putPixels(result.rgba);
  setBenchInfo(mode, result.elapsed);
  updateOverlay();
  setUI(false);
  renderBusy = false;
}

function autoRender() {
  doRender(lastMode === 'wasm' && wasmAvail ? 'wasm' : lastMode);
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
  document.getElementById('btn-wasm').disabled = true;
  document.getElementById('max-iter').addEventListener('input', e => {
    document.getElementById('iter-value').textContent = e.target.value;
  });
  document.getElementById('fractal-select').addEventListener('change', () => { resetViewport(); autoRender(); });
  document.getElementById('btn-wasm').addEventListener('click',  () => doRender('wasm'));
  document.getElementById('btn-js').addEventListener('click',    () => doRender('js'));
  document.getElementById('btn-reset').addEventListener('click', () => {
    clearTimeout(renderTimer); canvas.style.transform = ''; resetViewport();
  });

  fitCanvas();
  resetViewport();
  initWorkers(); // spawns all workers immediately so they're warm by first render
});
