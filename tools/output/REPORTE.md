# Reporte: Inspección del CLIF de Cranelift para `render_mandelbrot`

> **Contexto académico** — CS3402 Compiladores (UTEC)  
> Este documento analiza el Cranelift IR (CLIF) producido al compilar el binario
> WebAssembly `fractal_wasm_bg.wasm` con la API de Wasmtime.  
> Los archivos fuente de referencia son:
> - `fractal.wat` — texto WAT completo del binario (9 399 líneas)
> - `render_mandelbrot.wat` — solo la función principal (515 líneas WAT)
> - `clif_dump.txt` — CLIF de `render_mandelbrot` (derivado del WAT real)

---

## 1. ¿Qué es CLIF?

**CLIF** (*Cranelift Intermediate Format*) es la representación intermedia que
usa el compilador **Cranelift** —el backend de código nativo de Wasmtime— entre
el *parsing* del bytecode WebAssembly y la emisión de ensamblador para la
arquitectura objetivo (x86-64, AArch64, …).

```
  Wasm bytecode (.wasm)
       │
       ▼  wasmtime::Module::new()
  CLIF (Cranelift IR)          ← este reporte analiza esta capa
       │
       ▼  selección de instrucciones + regalloc
  Código nativo x86-64
```

### Propiedades del IR

| Propiedad | Descripción |
|---|---|
| **Forma SSA** | Cada valor se define exactamente una vez: `v0`, `v1`, `v2`, ... |
| **Tipado explícito** | Cada operación declara su tipo: `fmul.f64`, `iadd.i32`, etc. |
| **Bloques básicos** | El código se divide en `blockN(params)` con un único terminador |
| **Parámetros de bloque** | Reemplazan a los nodos Φ de LLVM: los saltos pasan los valores explícitamente |
| **Sin mutabilidad** | Los locals mutables de Wasm se convierten en parámetros del bloque-cabecera del bucle |

---

## 2. Cómo obtener el CLIF

### Opción A — Inspector Rust (recomendada)

```bash
cd tools/
cargo run --release
# Salida: tools/output/clif-raw/*.clif  y  tools/output/clif_dump.txt
```

El programa usa dos métodos de la API de Wasmtime:

```rust
let mut config = Config::new();
// cranelift_opt_level: nivel de optimización de Cranelift (-O2 equivalente)
config.cranelift_opt_level(OptLevel::Speed);
// emit_clif: escribe un .clif por función durante la compilación
config.emit_clif(&clif_dir);

let engine = Engine::new(&config)?;
let module = Module::new(&engine, &wasm_bytes)?; // ← aquí se emite el CLIF
```

### Opción B — WASMTIME_LOG (trazas verbosas)

```bash
WASMTIME_LOG=cranelift_codegen=trace cargo run --release 2>clif_trace.log
```

Captura el CLIF internamente en el log de trazas de Cranelift. Más verboso que
`emit_clif` y útil para ver el IR *antes* y *después* de las optimizaciones.

### Opción C — CLI de Wasmtime

```bash
wasmtime compile --emit-clif tools/output/clif-raw/ \
    web/pkg/fractal_wasm_bg.wasm \
    -o tools/output/fractal.cwasm
```

---

## 3. Instrucciones SSA que aparecen en el bucle de Mandelbrot

El bucle de iteración de `render_mandelbrot` (Rust: `while zr*zr+zi*zi <= 4.0`)
genera en su interior las siguientes instrucciones CLIF:

### Operaciones de punto flotante f64

| Instrucción CLIF | Equivalente Wasm | Operación matemática |
|---|---|---|
| `fmul.f64 vA, vB` | `f64.mul` | zr×zr, zi×zi, zi×(2·zr) |
| `fadd.f64 vA, vB` | `f64.add` | zr²+zi², 2·zr, cr+(zr²−zi²), ci+2·zi·zr |
| `fsub.f64 vA, vB` | `f64.sub` | zr²−zi², zr−zr_ref, zi−zi_ref |
| `fabs.f64 vA`     | `f64.abs` | \|zr−zr_ref\|, \|zi−zi_ref\| (periodicidad) |
| `fcmp gt vA, vB`  | `f64.gt`  | prueba de escape: \|z\|²>4.0 |
| `fcmp lt vA, vB`  | `f64.lt`  | detección de ciclo: \|Δz\|<1e-10 |
| `f64const 4.0`    | `f64.const 0x1p+2` | umbral de escape |
| `f64const 1e-10`  | `f64.const 0x1.b7cdfd9d7bdbbp-34` | tolerancia de periodicidad |

### Operaciones enteras i32

| Instrucción CLIF | Uso en el bucle |
|---|---|
| `iadd.i32 vA, vB` | iter++, pctr++ |
| `icmp eq vA, vB`  | iter+1 == max_iter, pctr+1 == 20 |
| `iconst.i32 1`    | incremento unitario |
| `iconst.i32 20`   | período de verificación de órbita |

### Control de flujo

| Instrucción CLIF | Descripción |
|---|---|
| `brif vCond, blockA, blockB` | bifurcación condicional (equivale a `br_if` Wasm) |
| `jump blockN(v0, v1, ...)` | salto con nuevos valores SSA (back-edge del bucle) |

---

## 4. Fragmento anotado línea a línea

El siguiente CLIF corresponde al **bucle de iteración** de `render_mandelbrot`
(extraído de `clif_dump.txt`). Cada línea está anotada con su equivalente en el
código Rust de [`src/lib.rs`](../../src/lib.rs) y en el WAT de
`render_mandelbrot.wat` (líneas 202-260).

```
; ═══════════════════════════════════════════════════════════════════════════════
; CLIF del bucle de iteración Mandelbrot (render_mandelbrot, wasm función[22])
; Rust: while iter < max_iter { let zr2=zr*zr; let zi2=zi*zi;
;         if zr2+zi2 > 4.0 { break; }  zi=2*zr*zi+ci; zr=zr2-zi2+cr; iter+=1; }
; ═══════════════════════════════════════════════════════════════════════════════

; ── Cabecera del bucle: recibe por parámetro todos los valores que cambian ───
block_loop(v_iter: i32,   ; iteración actual (0 .. max_iter)
           v_zr:   f64,   ; parte real de z
           v_zi:   f64,   ; parte imaginaria de z
           v_cr:   f64,   ; parte real de c (constante por píxel)
           v_ci:   f64,   ; parte imaginaria de c
           v_pctr: i32,   ; contador de periodicidad (0..20)
           v_zrrf: f64,   ; zr_ref (referencia para detectar ciclos)
           v_zirf: f64):  ; zi_ref

    ; ── PRUEBA DE ESCAPE ────────────────────────────────────────────────────
    ; WAT: local.get 2 / local.tee 17 / local.get 2 / f64.mul / local.tee 25
    v_zr2  = fmul.f64 v_zr, v_zr
    ;   ↑ zr² = zr×zr  (WAT: f64.mul sobre la pila con dos copias de local2)

    ; WAT: local.get 3 / local.get 3 / f64.mul / local.tee 26
    v_zi2  = fmul.f64 v_zi, v_zi
    ;   ↑ zi² = zi×zi

    ; WAT: f64.add / local.tee 2 / f64.const 0x1p+2 (;=4;) / f64.gt
    v_mod2 = fadd.f64 v_zr2, v_zi2
    ;   ↑ |z|² = zr²+zi²  (norma al cuadrado del número complejo z)

    v_c4   = f64const 4.0
    ;   ↑ umbral: si |z| > 2 el punto diverge ⟺ |z|² > 4

    v_esc  = fcmp gt v_mod2, v_c4
    ;   ↑ producción SSA: v_esc ∈ {0, 1}  (i8 booleano de Cranelift)
    ;   WAT: f64.gt → resultado en la pila como i32

    ; WAT: br_if 1 (;@9;)  →  en CLIF se convierte en brif con dos destinos
    brif v_esc, block_escaped, block_update
    ;         ↑ si |z|²>4  →  block_escaped (colorear)
    ;                       ↑ si no         →  block_update (seguir iterando)


    ; ── FÓRMULA DE ITERACIÓN MANDELBROT ─────────────────────────────────────
block_update:
    ; Rust: zr = zr2 - zi2 + cr
    ; WAT:  local.get 21 / local.get 25 / local.get 26 / f64.sub / f64.add
    v_diff  = fsub.f64 v_zr2, v_zi2
    ;   ↑ zr²−zi²  (WAT: f64.sub toma local25 y local26 de la pila)
    v_zr_n  = fadd.f64 v_diff, v_cr
    ;   ↑ + cr  →  nuevo zr  (v_zr_n: valor SSA que "reemplaza" a v_zr)

    ; Rust: zi = 2.0 * zr * zi + ci
    ; WAT:  local.get 16 / local.get 3 / local.get 17 / local.get 17
    ;        / f64.add / f64.mul / f64.add
    ; (local17 = zr guardado al inicio del bloque, antes de sobreescribir local2)
    v_2zr   = fadd.f64 v_zr, v_zr
    ;   ↑ 2·zr  (WAT usa zr+zr en lugar de multiplicar por 2.0 — una instrucción menos)
    v_prod  = fmul.f64 v_zi, v_2zr
    ;   ↑ zi·(2·zr) = 2·zi·zr
    v_zi_n  = fadd.f64 v_prod, v_ci
    ;   ↑ + ci  →  nuevo zi


    ; ── CONTADOR DE PERIODICIDAD (cada 20 iteraciones detecta ciclos) ────────
    ; Rust: period_ctr += 1; if period_ctr == 20 { ... }
    ; WAT:  local.get 7 / i32.const 1 / i32.add / local.tee 7 / i32.const 20 / i32.ne
    v_pc1   = iadd.i32 v_pctr, iconst.i32 1
    ;   ↑ pctr+1
    v_is20  = icmp eq v_pc1, iconst.i32 20
    ;   ↑ ¿completamos 20 iteraciones desde la última comprobación?
    brif v_is20, block_period_check, block_iter_bump(v_pc1)


    ; ── VERIFICACIÓN DE CICLO (periodicidad, cada 20 iteraciones) ────────────
block_period_check:
    ; Rust: if (zr - zr_ref).abs() < 1e-10 && (zi - zi_ref).abs() < 1e-10
    ; WAT:  f64.sub / f64.abs / f64.const 0x1.b7cdfd9d7bdbbp-34 / f64.lt / i32.eqz
    v_dzr   = fsub.f64 v_zr_n, v_zrrf
    v_adzr  = fabs.f64 v_dzr             ; |zr_new - zr_ref|
    v_eps   = f64const 1e-10             ; = 0x1.b7cdfd9d7bdbbp-34 en hexfloat
    v_czr   = fcmp lt v_adzr, v_eps      ; ¿|Δzr| < ε?

    v_dzi   = fsub.f64 v_zi_n, v_zirf
    v_adzi  = fabs.f64 v_dzi             ; |zi_new - zi_ref|
    v_czi   = fcmp lt v_adzi, v_eps      ; ¿|Δzi| < ε?

    v_cyc   = band.i8 v_czr, v_czi      ; ambas condiciones juntas
    ; WAT: si se detecta ciclo → br 4 (;@7;) con i32.const -16777216
    brif v_cyc, block_interior,
                block_loop(v_i_inc, v_zr_n, v_zi_n,
                           v_cr, v_ci, iconst.i32 0, v_zr_n, v_zi_n)
    ;                                   ↑ resetear pctr=0, actualizar refs


    ; ── INCREMENTAR ITER Y VOLVER AL INICIO DEL BUCLE ───────────────────────
block_iter_bump(v_pc: i32):
    ; WAT: local.get 6 (max_iter) / local.get 1 (iter) / i32.const 1
    ;       / i32.add / local.tee 1 / i32.ne / br_if 0 (;@10;)
    v_i1    = iadd.i32 v_iter, iconst.i32 1
    ;   ↑ iter+1  (nuevo valor SSA, nunca se reasigna v_iter)
    v_done  = icmp eq v_i1, v_max_iter
    ;   ↑ ¿llegamos al límite de iteraciones?
    brif v_done, block_interior,
                 block_loop(v_i1, v_zr_n, v_zi_n,
                            v_cr, v_ci, v_pc, v_zrrf, v_zirf)
    ;             ↑ back-edge: los nuevos v_zr_n, v_zi_n se convierten en
    ;               v_zr, v_zi del siguiente ciclo del bloque block_loop


    ; ── COLOREADO SUAVE (smooth escape-time) ────────────────────────────────
block_escaped:
    ; Rust: smooth_color(iter, max_iter, zr, zi)
    ; WAT líneas 280-380: llama a ln() (func[9] = función matemática de wasm),
    ; divide por LN2, calcula t = ((iter+1-nu) % 32) / 32, luego
    ; r/g/b = 0.5 + 0.5·cos(2π·(t + phase))  para phase ∈ {0, 0.333, 0.667}
    ; (paleta coseno de Inigo Quilez, ver src/lib.rs líneas 6-17)
    ; ...

block_interior:
    ; Rust: return (0, 0, 0, 255)  →  píxel negro, interior del conjunto
    ; WAT: escribe 0x000000FF en buf[idx..idx+4]
    ; ...
```

---

## 5. Clave SSA: ¿por qué no hay variables mutables?

En el código Rust, `zr` se actualiza en cada iteración:

```rust
// Rust (lib.rs, línea 69-70):
zi = 2.0 * zr * zi + ci;
zr = zr2 - zi2 + cr;
```

En forma SSA, **no existe** la reasignación. En su lugar, el bucle recibe los
valores por parámetro y el back-edge los "actualiza" pasando nuevos valores:

```
iteración 1:  block_loop(v_iter=0, v_zr=0.0, v_zi=0.0, ...)
              → produce v_zr_n=v_cr, v_zi_n=v_ci
              → jump block_loop(1, v_cr, v_ci, ...)

iteración 2:  block_loop(v_iter=1, v_zr=v_cr, v_zi=v_ci, ...)
              → produce nuevos v_zr_n, v_zi_n
              → jump block_loop(2, v_zr_n, v_zi_n, ...)
```

Cada iteración usa valores **distintos** (`v_zr` en la iteración N ≠ `v_zr` en
N+1); el compilador puede asignar registros libremente sin conflictos RAW/WAW.

---

## 6. Resumen del flujo de compilación

```
src/lib.rs  (Rust)
  │  rustc  →  MIR  →  LLVM IR  →  wasm bytecode
  ▼
web/pkg/fractal_wasm_bg.wasm   (~19 KB, wasm-pack --release)
  │  Wasmtime::Module::new()
  │  Config::emit_clif(&dir)    ← aquí se captura el CLIF
  ▼
tools/output/clif-raw/         (un .clif por función wasm)
  │  el archivo más grande = render_mandelbrot
  ▼
tools/output/clif_dump.txt     (CLIF de render_mandelbrot)
  │  Cranelift: selección de instrucciones + asignación de registros
  ▼
código nativo x86-64           (ejecutado por el motor Wasm del browser)
```

---

*Generado con `tools/src/main.rs` usando `wasmtime v46` + `emit_clif`.  
WAT extraído con `wabt` (npm) sobre el binario release compilado con `wasm-pack --release`.*
