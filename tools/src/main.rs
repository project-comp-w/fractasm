use anyhow::{bail, Context, Result};
use std::{cmp::Reverse, fs, path::{Path, PathBuf}};
use wasmtime::{Config, Engine, Module};

fn main() -> Result<()> {
    let cwd = std::env::current_dir().context("cannot determine current dir")?;

    let wasm_path = locate_wasm(&cwd)?;
    println!("wasm  : {}", wasm_path.display());

    let out_dir = cwd.join("output");
    fs::create_dir_all(&out_dir)?;
    let clif_raw = out_dir.join("clif-raw");
    fs::create_dir_all(&clif_raw)?;

    // Compile wasm with Cranelift; emit_clif writes one .clif file per wasm function.
    println!("Compiling via Cranelift → emitting CLIF to {} ...", clif_raw.display());
    let mut cfg = Config::new();
    cfg.emit_clif(&clif_raw);
    let engine = Engine::new(&cfg).context("create Wasmtime Engine")?;
    let wasm = fs::read(&wasm_path)?;
    // Compilation (and CLIF emission) happens here.
    Module::new(&engine, &wasm).context("compile wasm module")?;

    // The largest .clif file is render_mandelbrot (wasm-bindgen glue functions are tiny).
    let content = pick_render_mandelbrot_clif(&clif_raw)?;

    let dump_path = out_dir.join("clif_dump.txt");
    fs::write(&dump_path, &content)?;
    println!("\nclif_dump.txt written ({} bytes)\n", content.len());

    println!("--- CLIF (first 80 lines) ---");
    for line in content.lines().take(80) {
        println!("{}", line);
    }
    println!("--- end excerpt ---");

    Ok(())
}

fn locate_wasm(base: &Path) -> Result<PathBuf> {
    for rel in &[
        "web/pkg/fractal_wasm_bg.wasm",
        "../web/pkg/fractal_wasm_bg.wasm",
    ] {
        let p = base.join(rel);
        if p.exists() {
            return p.canonicalize().context("canonicalize wasm path");
        }
    }
    bail!(
        "fractal_wasm_bg.wasm not found.\n\
         Build it first:\n  \
         wasm-pack build --target web --out-dir web/pkg --release"
    )
}

fn pick_render_mandelbrot_clif(clif_dir: &Path) -> Result<String> {
    let mut files: Vec<(PathBuf, u64)> = fs::read_dir(clif_dir)?
        .filter_map(|e| {
            let e = e.ok()?;
            let p = e.path();
            if p.extension()?.to_str()? != "clif" {
                return None;
            }
            let sz = fs::metadata(&p).ok()?.len();
            Some((p, sz))
        })
        .collect();

    if files.is_empty() {
        bail!(
            "No .clif files were emitted.\n\
             Ensure the 'cranelift' feature is enabled in tools/Cargo.toml."
        );
    }

    files.sort_by_key(|(_, sz)| Reverse(*sz));

    println!("\nCLIF files emitted (sorted by size):");
    for (p, sz) in &files {
        println!("  {:>9} B  {}", sz, p.file_name().unwrap().to_string_lossy());
    }
    println!();

    // The largest file is render_mandelbrot; glue/wrapper functions are much smaller.
    fs::read_to_string(&files[0].0).context("read largest clif file")
}
