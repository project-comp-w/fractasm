// Stripe-based Wasm worker — handles one horizontal band of the canvas.
// Receives: { yStart, yEnd, width, height, xMin, xMax, yMin, yMax, maxIter }
// Returns:  { type: 'result', buf: ArrayBuffer, yStart, yEnd }
//
// The y coordinate range is adjusted so that stripe rows [yStart, yEnd) map
// to the same complex-plane values as they would in the full-height render.
import init, { render_mandelbrot } from './pkg/fractal_wasm.js';

init().then(() => self.postMessage({ type: 'ready' }));

self.onmessage = ({ data }) => {
  const { yStart, yEnd, width, height, xMin, xMax, yMin, yMax, maxIter } = data;
  const stripeH = yEnd - yStart;
  const dy      = (yMax - yMin) / height;   // pixel height in math units (full canvas)
  const yMinS   = yMin + yStart * dy;        // math y at first row of this stripe
  const yMaxS   = yMin + yEnd   * dy;        // math y past last row
  const rgba = render_mandelbrot(width, stripeH, xMin, xMax, yMinS, yMaxS, maxIter);
  self.postMessage({ type: 'result', buf: rgba.buffer, yStart, yEnd }, [rgba.buffer]);
};
