// ES-module worker: loads the Wasm binary once, then handles render requests.
import init, { render_mandelbrot, render_burning_ship } from './pkg/fractal_wasm.js';

// Initialise immediately and notify main thread when ready.
const ready = init().then(() => self.postMessage({ type: 'ready' }));

self.onmessage = async ({ data }) => {
  await ready; // no-op after first resolve
  const { fractal, width, height, xMin, xMax, yMin, yMax, maxIter } = data;
  const fn = fractal === 'mandelbrot' ? render_mandelbrot : render_burning_ship;
  const t0 = performance.now();
  const rgba = fn(width, height, xMin, xMax, yMin, yMax, maxIter);
  const elapsed = performance.now() - t0;
  self.postMessage({ type: 'result', rgba: rgba.buffer, elapsed }, [rgba.buffer]);
};
