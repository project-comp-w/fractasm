// ─── Wasm init ───────────────────────────────────────────────────────────────
// wasm-pack generates pkg/fractal_wasm.js (ES module) alongside the .wasm file.
let wasmRenderMandelbrot = null;
let wasmRenderBurningShip = null;

async function loadWasm() {
  try {
    const mod = await import('./pkg/fractal_wasm.js');
    await mod.default(); // initialises the wasm binary
    wasmRenderMandelbrot  = mod.render_mandelbrot;
    wasmRenderBurningShip = mod.render_burning_ship;
    document.getElementById('btn-wasm').disabled = false;
    console.log('[wasm] module loaded');
  } catch (e) {
    console.warn('[wasm] could not load module — Wasm button disabled', e);
    document.getElementById('btn-wasm').disabled = true;
    document.getElementById('btn-wasm').title =
      'Compile the project first: wasm-pack build --target web --out-dir web/pkg';
  }
}

// ─── Viewport state ──────────────────────────────────────────────────────────
const DEFAULTS = {
  mandelbrot:   { xMin: -2.5, xMax: 1.0,  yMin: -1.2, yMax: 1.2  },
  burning_ship: { xMin: -2.5, xMax: 1.5,  yMin: -2.0, yMax: 0.5  },
};

let viewport = { ...DEFAULTS.mandelbrot };

function resetViewport() {
  const fractal = document.getElementById('fractal-select').value;
  viewport = { ...DEFAULTS[fractal] };
  updateViewportInfo();
}

function updateViewportInfo() {
  document.getElementById('info-xmin').textContent = viewport.xMin.toFixed(6);
  document.getElementById('info-xmax').textContent = viewport.xMax.toFixed(6);
  document.getElementById('info-ymin').textContent = viewport.yMin.toFixed(6);
  document.getElementById('info-ymax').textContent = viewport.yMax.toFixed(6);
}

// ─── Canvas helpers ───────────────────────────────────────────────────────────
function getCanvas() { return document.getElementById('fractal-canvas'); }

function resizeCanvas() {
  const canvas = getCanvas();
  canvas.width  = parseInt(document.getElementById('width-input').value,  10);
  canvas.height = parseInt(document.getElementById('height-input').value, 10);
}

function putPixels(rgba) {
  const canvas = getCanvas();
  const ctx    = canvas.getContext('2d');
  const img    = new ImageData(new Uint8ClampedArray(rgba), canvas.width, canvas.height);
  ctx.putImageData(img, 0, 0);
}

// ─── Pure-JS fractal implementations ─────────────────────────────────────────

// HSL → RGB (h in [0,360), s and l in [0,1])
function hslToRgb(h, s, l) {
  const c  = (1 - Math.abs(2 * l - 1)) * s;
  const h_ = h / 60;
  const x  = c * (1 - Math.abs((h_ % 2) - 1));
  let r1 = 0, g1 = 0, b1 = 0;
  if      (h_ < 1) { r1 = c; g1 = x; }
  else if (h_ < 2) { r1 = x; g1 = c; }
  else if (h_ < 3) {          g1 = c; b1 = x; }
  else if (h_ < 4) {          g1 = x; b1 = c; }
  else if (h_ < 5) { r1 = x;          b1 = c; }
  else              { r1 = c;          b1 = x; }
  const m = l - c / 2;
  return [
    Math.round((r1 + m) * 255),
    Math.round((g1 + m) * 255),
    Math.round((b1 + m) * 255),
  ];
}

function iterToRgba(iter, maxIter) {
  if (iter === maxIter) return [0, 0, 0, 255];
  const t  = iter / maxIter;
  const hue = (240 + t * 300) % 360;
  const l   = 0.1 + 0.5 * Math.sqrt(t);
  const [r, g, b] = hslToRgb(hue, 1.0, l);
  return [r, g, b, 255];
}

function jsMandelbrot(width, height, xMin, xMax, yMin, yMax, maxIter) {
  const buf = new Uint8ClampedArray(width * height * 4);
  const dx = (xMax - xMin) / width;
  const dy = (yMax - yMin) / height;

  for (let py = 0; py < height; py++) {
    const ci = yMin + py * dy;
    for (let px = 0; px < width; px++) {
      const cr = xMin + px * dx;
      let zr = 0, zi = 0, iter = 0;
      while (iter < maxIter) {
        const zr2 = zr * zr, zi2 = zi * zi;
        if (zr2 + zi2 > 4) break;
        zi = 2 * zr * zi + ci;
        zr = zr2 - zi2 + cr;
        iter++;
      }
      const idx = (py * width + px) * 4;
      const [r, g, b, a] = iterToRgba(iter, maxIter);
      buf[idx] = r; buf[idx+1] = g; buf[idx+2] = b; buf[idx+3] = a;
    }
  }
  return buf;
}

function jsBurningShip(width, height, xMin, xMax, yMin, yMax, maxIter) {
  const buf = new Uint8ClampedArray(width * height * 4);
  const dx = (xMax - xMin) / width;
  const dy = (yMax - yMin) / height;

  for (let py = 0; py < height; py++) {
    const ci = yMin + py * dy;
    for (let px = 0; px < width; px++) {
      const cr = xMin + px * dx;
      let zr = 0, zi = 0, iter = 0;
      while (iter < maxIter) {
        const zr2 = zr * zr, zi2 = zi * zi;
        if (zr2 + zi2 > 4) break;
        zi = 2 * Math.abs(zr) * Math.abs(zi) + ci;
        zr = zr2 - zi2 + cr;
        iter++;
      }
      const idx = (py * width + px) * 4;
      const [r, g, b, a] = iterToRgba(iter, maxIter);
      buf[idx] = r; buf[idx+1] = g; buf[idx+2] = b; buf[idx+3] = a;
    }
  }
  return buf;
}

// ─── Render pipeline ──────────────────────────────────────────────────────────
function showLoading(show) {
  document.getElementById('loading-overlay').classList.toggle('hidden', !show);
}

function setButtonsDisabled(disabled) {
  document.getElementById('btn-wasm').disabled = disabled || !wasmRenderMandelbrot;
  document.getElementById('btn-js').disabled   = disabled;
  document.getElementById('btn-reset').disabled = disabled;
}

function updateBenchmark(wasmMs, jsMs) {
  const wasmEl    = document.getElementById('wasm-time');
  const jsEl      = document.getElementById('js-time');
  const speedupEl = document.getElementById('speedup-text');

  if (wasmMs !== null) wasmEl.textContent = wasmMs.toFixed(1);
  if (jsMs   !== null) jsEl.textContent   = jsMs.toFixed(1);

  const w = parseFloat(wasmEl.textContent);
  const j = parseFloat(jsEl.textContent);
  if (!isNaN(w) && !isNaN(j) && w > 0 && j > 0) {
    const ratio = j / w;
    if (ratio > 1.05) {
      speedupEl.textContent = `Wasm fue ${ratio.toFixed(2)}× más rápido que JS.`;
    } else if (ratio < 0.95) {
      speedupEl.textContent = `JS fue ${(w / j).toFixed(2)}× más rápido que Wasm.`;
    } else {
      speedupEl.textContent = 'Wasm y JS tuvieron un rendimiento similar.';
    }
  }
}

async function doRender(mode) {
  resizeCanvas();
  const canvas  = getCanvas();
  const fractal = document.getElementById('fractal-select').value;
  const maxIter = parseInt(document.getElementById('max-iter').value, 10);
  const { xMin, xMax, yMin, yMax } = viewport;
  const w = canvas.width, h = canvas.height;

  showLoading(true);
  setButtonsDisabled(true);

  // Yield to browser so the overlay renders before heavy computation starts
  await new Promise(r => setTimeout(r, 16));

  let rgba, elapsed;

  if (mode === 'wasm') {
    const fn = fractal === 'mandelbrot' ? wasmRenderMandelbrot : wasmRenderBurningShip;
    const t0 = performance.now();
    rgba    = fn(w, h, xMin, xMax, yMin, yMax, maxIter);
    elapsed = performance.now() - t0;
    updateBenchmark(elapsed, null);
  } else {
    const fn = fractal === 'mandelbrot' ? jsMandelbrot : jsBurningShip;
    const t0 = performance.now();
    rgba    = fn(w, h, xMin, xMax, yMin, yMax, maxIter);
    elapsed = performance.now() - t0;
    updateBenchmark(null, elapsed);
  }

  putPixels(rgba);
  showLoading(false);
  setButtonsDisabled(false);
  updateViewportInfo();
}

// ─── Zoom on click ────────────────────────────────────────────────────────────
function handleCanvasClick(e) {
  const canvas = getCanvas();
  const rect   = canvas.getBoundingClientRect();

  // Scale from CSS pixels to canvas pixels
  const scaleX = canvas.width  / rect.width;
  const scaleY = canvas.height / rect.height;
  const cx = (e.clientX - rect.left) * scaleX;
  const cy = (e.clientY - rect.top)  * scaleY;

  // Map canvas pixel → complex plane
  const { xMin, xMax, yMin, yMax } = viewport;
  const realCenter = xMin + (cx / canvas.width)  * (xMax - xMin);
  const imagCenter = yMin + (cy / canvas.height) * (yMax - yMin);

  // Zoom 2×: halve the span around the clicked point
  const halfW = (xMax - xMin) / 4;
  const halfH = (yMax - yMin) / 4;

  viewport = {
    xMin: realCenter - halfW,
    xMax: realCenter + halfW,
    yMin: imagCenter - halfH,
    yMax: imagCenter + halfH,
  };

  updateViewportInfo();
}

// ─── Boot ─────────────────────────────────────────────────────────────────────
document.addEventListener('DOMContentLoaded', () => {
  // Disable wasm button until module loads
  document.getElementById('btn-wasm').disabled = true;

  // Sync iter slider label
  const iterSlider = document.getElementById('max-iter');
  const iterLabel  = document.getElementById('iter-value');
  iterSlider.addEventListener('input', () => { iterLabel.textContent = iterSlider.value; });

  // Reset viewport when fractal type changes
  document.getElementById('fractal-select').addEventListener('change', () => {
    resetViewport();
  });

  document.getElementById('btn-wasm').addEventListener('click',  () => doRender('wasm'));
  document.getElementById('btn-js').addEventListener('click',    () => doRender('js'));
  document.getElementById('btn-reset').addEventListener('click', () => {
    resetViewport();
  });

  getCanvas().addEventListener('click', handleCanvasClick);

  resetViewport();
  loadWasm();
});
