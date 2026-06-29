use wasm_bindgen::prelude::*;

// HSL to RGB conversion — hue in [0,360), s and l in [0,1]
fn hsl_to_rgb(h: f64, s: f64, l: f64) -> (u8, u8, u8) {
    let c = (1.0 - (2.0 * l - 1.0).abs()) * s;
    let h_ = h / 60.0;
    let x = c * (1.0 - (h_ % 2.0 - 1.0).abs());
    let (r1, g1, b1) = if h_ < 1.0 {
        (c, x, 0.0)
    } else if h_ < 2.0 {
        (x, c, 0.0)
    } else if h_ < 3.0 {
        (0.0, c, x)
    } else if h_ < 4.0 {
        (0.0, x, c)
    } else if h_ < 5.0 {
        (x, 0.0, c)
    } else {
        (c, 0.0, x)
    };
    let m = l - c / 2.0;
    (
        ((r1 + m) * 255.0) as u8,
        ((g1 + m) * 255.0) as u8,
        ((b1 + m) * 255.0) as u8,
    )
}

// Maps escape iteration count to an RGBA color using smooth HSL palette.
// Points inside the set (iter == max_iter) are rendered black.
#[inline]
fn iter_to_rgba(iter: u32, max_iter: u32) -> (u8, u8, u8, u8) {
    if iter == max_iter {
        return (0, 0, 0, 255);
    }
    // Smooth hue cycling: shift by 240° so the set boundary starts blue
    let t = iter as f64 / max_iter as f64;
    let hue = (240.0 + t * 300.0) % 360.0;
    let lightness = 0.5 * t.sqrt();
    let (r, g, b) = hsl_to_rgb(hue, 1.0, 0.1 + lightness);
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

            let mut zr = 0.0f64;
            let mut zi = 0.0f64;
            let mut iter = 0u32;

            while iter < max_iter {
                let zr2 = zr * zr;
                let zi2 = zi * zi;
                if zr2 + zi2 > 4.0 {
                    break;
                }
                zi = 2.0 * zr * zi + ci;
                zr = zr2 - zi2 + cr;
                iter += 1;
            }

            let idx = ((py * width + px) * 4) as usize;
            let (r, g, b, a) = iter_to_rgba(iter, max_iter);
            buf[idx] = r;
            buf[idx + 1] = g;
            buf[idx + 2] = b;
            buf[idx + 3] = a;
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

            while iter < max_iter {
                let zr2 = zr * zr;
                let zi2 = zi * zi;
                if zr2 + zi2 > 4.0 {
                    break;
                }
                // Burning Ship: absolute values before iterating
                zi = (2.0 * zr.abs() * zi.abs()) + ci;
                zr = zr2 - zi2 + cr;
                iter += 1;
            }

            let idx = ((py * width + px) * 4) as usize;
            let (r, g, b, a) = iter_to_rgba(iter, max_iter);
            buf[idx] = r;
            buf[idx + 1] = g;
            buf[idx + 2] = b;
            buf[idx + 3] = a;
        }
    }

    buf
}
