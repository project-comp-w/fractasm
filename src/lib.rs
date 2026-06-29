use wasm_bindgen::prelude::*;

// Inigo Quilez cosine palette — any two t values close together produce
// visually similar colors, so rapidly-varying escape times (e.g. Burning Ship
// near its boundary) produce coherent texture rather than random-pixel noise.
//
// Palette cycles every 32 smooth-iterations:
//   t=0.00 → red · t=0.25 → indigo · t=0.50 → cyan · t=0.75 → lime
#[inline]
fn smooth_color(iter: u32, max_iter: u32, zr: f64, zi: f64) -> (u8, u8, u8, u8) {
    if iter == max_iter {
        return (0, 0, 0, 255);
    }
    let log_zn = (zr * zr + zi * zi).ln() * 0.5;
    let nu     = (log_zn / std::f64::consts::LN_2).ln() / std::f64::consts::LN_2;
    let t      = ((iter as f64 + 1.0 - nu) % 32.0) / 32.0;
    let tau    = 2.0 * std::f64::consts::PI;
    let r = ((0.5 + 0.5 * (tau * (t + 0.000)).cos()) * 255.0) as u8;
    let g = ((0.5 + 0.5 * (tau * (t + 0.333)).cos()) * 255.0) as u8;
    let b = ((0.5 + 0.5 * (tau * (t + 0.667)).cos()) * 255.0) as u8;
    (r, g, b, 255)
}

/// Render the Mandelbrot set into a flat RGBA buffer (4 bytes per pixel).
///
/// Parameters define the complex-plane viewport [x_min, x_max] × [y_min, y_max].
#[wasm_bindgen]
pub fn render_mandelbrot(
    width: u32,
    height: u32,
    x_min: f64,
    x_max: f64,
    y_min: f64,
    y_max: f64,
    max_iter: u32,
) -> Vec<u8> {
    let mut buf = vec![0u8; (width * height * 4) as usize];

    let dx = (x_max - x_min) / width as f64;
    let dy = (y_max - y_min) / height as f64;

    for py in 0..height {
        let ci = y_min + py as f64 * dy;
        for px in 0..width {
            let cr = x_min + px as f64 * dx;
            let idx = ((py * width + px) * 4) as usize;

            // Skip main cardioid — accounts for ~40% of pixels in the default view.
            let q = (cr - 0.25) * (cr - 0.25) + ci * ci;
            if q * (q + (cr - 0.25)) <= 0.25 * ci * ci {
                buf[idx + 3] = 255;
                continue;
            }
            // Skip period-2 bulb.
            if (cr + 1.0) * (cr + 1.0) + ci * ci <= 0.0625 {
                buf[idx + 3] = 255;
                continue;
            }

            let mut zr = 0.0f64;
            let mut zi = 0.0f64;
            let mut iter = 0u32;
            // Periodicity check: if the orbit revisits a stored point it has entered
            // a cycle and will never escape — mark as inside the set immediately.
            let mut zr_ref = 0.0f64;
            let mut zi_ref = 0.0f64;
            let mut period_ctr = 0u32;

            while iter < max_iter {
                let zr2 = zr * zr;
                let zi2 = zi * zi;
                if zr2 + zi2 > 4.0 { break; }
                zi = 2.0 * zr * zi + ci;
                zr = zr2 - zi2 + cr;
                iter += 1;

                period_ctr += 1;
                if period_ctr == 20 {
                    if (zr - zr_ref).abs() < 1e-10 && (zi - zi_ref).abs() < 1e-10 {
                        iter = max_iter;
                        break;
                    }
                    zr_ref = zr;
                    zi_ref = zi;
                    period_ctr = 0;
                }
            }

            let (r, g, b, a) = smooth_color(iter, max_iter, zr, zi);
            buf[idx] = r; buf[idx + 1] = g; buf[idx + 2] = b; buf[idx + 3] = a;
        }
    }

    buf
}

/// Render the Burning Ship fractal into a flat RGBA buffer (4 bytes per pixel).
///
/// Same viewport convention as `render_mandelbrot`. The key difference is that
/// the real and imaginary parts are taken as absolute values before squaring,
/// which produces the characteristic "ship" shape.
#[wasm_bindgen]
pub fn render_burning_ship(
    width: u32,
    height: u32,
    x_min: f64,
    x_max: f64,
    y_min: f64,
    y_max: f64,
    max_iter: u32,
) -> Vec<u8> {
    let mut buf = vec![0u8; (width * height * 4) as usize];

    let dx = (x_max - x_min) / width as f64;
    let dy = (y_max - y_min) / height as f64;

    for py in 0..height {
        let ci = y_min + py as f64 * dy;
        for px in 0..width {
            let cr = x_min + px as f64 * dx;

            let mut zr = 0.0f64;
            let mut zi = 0.0f64;
            let mut iter = 0u32;

            let mut zr_ref = 0.0f64;
            let mut zi_ref = 0.0f64;
            let mut period_ctr = 0u32;

            while iter < max_iter {
                let zr2 = zr * zr;
                let zi2 = zi * zi;
                if zr2 + zi2 > 4.0 { break; }
                zi = 2.0 * zr.abs() * zi.abs() + ci;
                zr = zr2 - zi2 + cr;
                iter += 1;

                period_ctr += 1;
                if period_ctr == 20 {
                    if (zr - zr_ref).abs() < 1e-10 && (zi - zi_ref).abs() < 1e-10 {
                        iter = max_iter;
                        break;
                    }
                    zr_ref = zr;
                    zi_ref = zi;
                    period_ctr = 0;
                }
            }

            let idx = ((py * width + px) * 4) as usize;
            let (r, g, b, a) = smooth_color(iter, max_iter, zr, zi);
            buf[idx] = r;
            buf[idx + 1] = g;
            buf[idx + 2] = b;
            buf[idx + 3] = a;
        }
    }

    buf
}
