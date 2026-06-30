//! inspect-clif — Compila fractal_wasm_bg.wasm con Cranelift y captura el IR.
//!
//! Uso:
//!   cd tools/
//!   cargo run --release
//!
//! Para CLIF verboso adicional por trazas de Cranelift:
//!   WASMTIME_LOG=cranelift_codegen=trace cargo run --release 2>clif_trace.log
//!
//! Salidas en tools/output/:
//!   clif-raw/    → un archivo .clif por función wasm (Cranelift los escribe)
//!   clif_dump.txt → el CLIF de render_mandelbrot (la función más grande)

use anyhow::{bail, Context, Result};
use std::{cmp::Reverse, fs, path::{Path, PathBuf}};
use wasmtime::{Config, Engine, ExternType, Module, OptLevel};

fn main() -> Result<()> {
    let cwd = std::env::current_dir().context("cannot determine current dir")?;

    let wasm_path = locate_wasm(&cwd)?;
    let wasm_size = fs::metadata(&wasm_path)?.len();
    println!("wasm  : {}", wasm_path.display());
    println!("size  : {} bytes", wasm_size);

    let out_dir = cwd.join("output");
    fs::create_dir_all(&out_dir)?;
    let clif_dir = out_dir.join("clif-raw");
    fs::create_dir_all(&clif_dir)?;

    // ── Configurar Wasmtime + Cranelift ──────────────────────────────────────
    let mut config = Config::new();

    // cranelift_opt_level: controla la pipeline de optimización de Cranelift.
    // OptLevel::Speed equivale a -O2; es el nivel que usan los navegadores.
    config.cranelift_opt_level(OptLevel::Speed);

    // emit_clif: escribe un archivo .clif por función wasm en clif_dir.
    // Equivalente al flag de CLI: wasmtime compile --emit-clif <dir>
    config.emit_clif(&clif_dir);

    let engine = Engine::new(&config).context("create Wasmtime Engine")?;
    let wasm_bytes = fs::read(&wasm_path)?;

    // Module::new() dispara la compilación Wasm → CLIF → código nativo.
    // Los archivos .clif se escriben durante este paso.
    println!("\nCompilando con Cranelift (emit_clif → {}) …", clif_dir.display());
    let module = Module::new(&engine, &wasm_bytes).context("compile wasm module")?;

    // ── Funciones exportadas ─────────────────────────────────────────────────
    let mut fn_count = 0usize;
    println!("\nFunciones exportadas:");
    for export in module.exports() {
        if let ExternType::Func(ft) = export.ty() {
            println!(
                "  [{:>2}] {:<35} ({} param(s), {} result(s))",
                fn_count,
                export.name(),
                ft.params().len(),
                ft.results().len(),
            );
            fn_count += 1;
        }
    }
    println!("       Total: {} función(es) exportada(s)\n", fn_count);

    // ── Recopilar archivos .clif emitidos ────────────────────────────────────
    let mut clif_files: Vec<(PathBuf, u64)> = fs::read_dir(&clif_dir)?
        .filter_map(|e| {
            let e = e.ok()?;
            let p = e.path();
            (p.extension()?.to_str()? == "clif").then(|| {
                let sz = fs::metadata(&p).ok()?.len();
                Some((p, sz))
            })?
        })
        .collect();

    if clif_files.is_empty() {
        bail!(
            "No se emitieron archivos .clif.\n\
             Verifica que el feature 'cranelift' esté habilitado en tools/Cargo.toml."
        );
    }

    // Ordenar por tamaño descendente: render_mandelbrot es el archivo más grande;
    // las funciones de glue de wasm-bindgen son mucho más pequeñas.
    clif_files.sort_by_key(|(_, sz)| Reverse(*sz));

    println!("Archivos CLIF emitidos ({} en total):", clif_files.len());
    for (p, sz) in &clif_files {
        println!("  {:>9} B  {}", sz, p.file_name().unwrap().to_string_lossy());
    }

    // ── Guardar el CLIF de render_mandelbrot ─────────────────────────────────
    let (largest, _) = &clif_files[0];
    let clif_content = fs::read_to_string(largest)
        .context("leer el archivo .clif más grande")?;

    let dump_path = out_dir.join("clif_dump.txt");
    fs::write(&dump_path, &clif_content)?;
    println!(
        "\nclif_dump.txt guardado: {} ({} bytes)",
        dump_path.display(),
        clif_content.len()
    );

    // Mostrar extracto en consola
    let total_lines = clif_content.lines().count();
    println!("\n── CLIF (primeras 80 líneas de {} totales) ──", total_lines);
    for line in clif_content.lines().take(80) {
        println!("{}", line);
    }
    println!("── fin del extracto ─────────────────────────────────────────");

    Ok(())
}

/// Busca el .wasm compilado en las rutas habituales del proyecto.
fn locate_wasm(base: &Path) -> Result<PathBuf> {
    let candidates = [
        "web/pkg/fractal_wasm_bg.wasm",   // desde la raíz del proyecto
        "../web/pkg/fractal_wasm_bg.wasm", // desde tools/
        "pkg/fractal_wasm_bg.wasm",        // layout alternativo
        "../pkg/fractal_wasm_bg.wasm",
    ];
    for rel in &candidates {
        let p = base.join(rel);
        if p.exists() {
            return p.canonicalize().context("canonicalize wasm path");
        }
    }
    bail!(
        "No se encontró fractal_wasm_bg.wasm.\n\
         Compílalo primero:\n  \
         wasm-pack build --target web --out-dir web/pkg --release"
    )
}
