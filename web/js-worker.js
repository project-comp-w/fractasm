// Classic worker: renders a horizontal stripe of the fractal using pure JS.
// One instance runs per CPU core; stripes are assembled in main.js.

// Inigo Quilez cosine palette — smooth across all t values so rapidly-varying
// escape times (Burning Ship boundary) produce coherent texture, not noise.
// Cycles every 32 smooth-iterations: red → indigo → cyan → lime → red.
const TAU = 2 * Math.PI;
function smoothColor(iter, maxIter, zr, zi, buf, i) {
  if (iter === maxIter) {
    buf[i] = buf[i+1] = buf[i+2] = 0; buf[i+3] = 255;
    return;
  }
  const logZn = Math.log(zr*zr + zi*zi) * 0.5;
  const nu    = Math.log(logZn / Math.LN2) / Math.LN2;
  const t     = ((iter + 1 - nu) % 32) / 32;
  buf[i]   = (0.5 + 0.5 * Math.cos(TAU * (t + 0.000))) * 255 | 0;
  buf[i+1] = (0.5 + 0.5 * Math.cos(TAU * (t + 0.333))) * 255 | 0;
  buf[i+2] = (0.5 + 0.5 * Math.cos(TAU * (t + 0.667))) * 255 | 0;
  buf[i+3] = 255;
}

self.onmessage = ({ data }) => {
  const { fractal, yStart, yEnd, width, height, xMin, xMax, yMin, yMax, maxIter } = data;
  const rows = yEnd - yStart;
  const buf  = new Uint8ClampedArray(rows * width * 4);
  const dx = (xMax - xMin) / width;
  const dy = (yMax - yMin) / height;

  for (let py = yStart; py < yEnd; py++) {
    const ci     = yMin + py * dy;
    const rowOff = (py - yStart) * width;

    for (let px = 0; px < width; px++) {
      const cr = xMin + px * dx;
      const i  = (rowOff + px) * 4;

      if (fractal === 'mandelbrot') {
        // Skip main cardioid
        const q = (cr - 0.25) * (cr - 0.25) + ci * ci;
        if (q * (q + (cr - 0.25)) <= 0.25 * ci * ci ||
            (cr + 1) * (cr + 1) + ci * ci <= 0.0625) {
          buf[i] = buf[i+1] = buf[i+2] = 0; buf[i+3] = 255;
          continue;
        }

        let zr = 0, zi = 0, iter = 0;
        let zrRef = 0, ziRef = 0, pctr = 0;
        while (iter < maxIter) {
          const zr2 = zr*zr, zi2 = zi*zi;
          if (zr2 + zi2 > 4) break;
          zi = 2*zr*zi + ci; zr = zr2 - zi2 + cr; iter++;
          if (++pctr === 20) {
            if (Math.abs(zr-zrRef) < 1e-10 && Math.abs(zi-ziRef) < 1e-10) { iter = maxIter; break; }
            zrRef = zr; ziRef = zi; pctr = 0;
          }
        }
        smoothColor(iter, maxIter, zr, zi, buf, i);

      } else {
        let zr = 0, zi = 0, iter = 0;
        let zrRef = 0, ziRef = 0, pctr = 0;
        while (iter < maxIter) {
          const zr2 = zr*zr, zi2 = zi*zi;
          if (zr2 + zi2 > 4) break;
          zi = 2*Math.abs(zr)*Math.abs(zi) + ci; zr = zr2 - zi2 + cr; iter++;
          if (++pctr === 20) {
            if (Math.abs(zr-zrRef) < 1e-10 && Math.abs(zi-ziRef) < 1e-10) { iter = maxIter; break; }
            zrRef = zr; ziRef = zi; pctr = 0;
          }
        }
        smoothColor(iter, maxIter, zr, zi, buf, i);
      }
    }
  }

  // Transfer the stripe buffer — no copy.
  self.postMessage({ buf: buf.buffer, yStart, yEnd }, [buf.buffer]);
};
