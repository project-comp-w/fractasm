# Fractal Explorer — WebAssembly vs JavaScript

Experimento de rendimiento para el curso **CS3402 Compiladores (UTEC)**.

Renderiza el fractal **Mandelbrot** en el navegador usando dos motores en paralelo:

| Motor | Descripción |
|-------|-------------|
| **WebAssembly** | Lógica escrita en Rust, compilada a `.wasm` |
| **JavaScript puro** | Misma lógica re-implementada en JS para comparar |

El benchmark muestra el tiempo de cada render en milisegundos para evidenciar
la ventaja de Wasm en cómputo intensivo.

---

## Requisitos previos

| Herramienta | Instalación |
|-------------|-------------|
| **Rust + Cargo** | https://rustup.rs |
| **wasm-pack** | `cargo install wasm-pack` (ver paso 2) |
| **Servidor estático** | `npx serve`, Python, Docker, etc. |

---

## Opción A — Ejecución local

### 1. Clonar / descargar el proyecto

```bash
git clone <url-del-repo>
cd fractasm
```

### 2. Instalar herramientas Wasm (solo la primera vez)

```bash
# Agregar el target de compilación wasm32
rustup target add wasm32-unknown-unknown

# Instalar wasm-pack
cargo install wasm-pack
```

### 3. Compilar Rust → WebAssembly

```bash
# En Windows (PowerShell)
wasm-pack build --target web --out-dir web/pkg

# En Linux / macOS / Git Bash
wasm-pack build --target web --out-dir web/pkg
```

Esto genera la carpeta `web/pkg/` con:

```
web/pkg/
├── fractal_wasm.js          # Glue JS generado por wasm-bindgen
├── fractal_wasm_bg.wasm     # Binario WebAssembly (~19 KB)
└── fractal_wasm.d.ts        # Tipos TypeScript (bonus)
```

### 4. Servir el frontend

```bash
# Con npx (Node instalado)
npx serve web/

# Con Python 3
python3 -m http.server 8080 --directory web/

# Con Python 2
python -m SimpleHTTPServer 8080
```

Abrir en el navegador: **http://localhost:3000** (o el puerto que muestre el servidor)

> **Nota:** El archivo `index.html` **no puede abrirse directo** desde el
> sistema de archivos (`file://`) porque el navegador bloquea la carga de
> módulos ES y archivos `.wasm` por razones de seguridad (CORS). Siempre
> usar un servidor HTTP.

---

## Opción B — Docker (recomendado para reproducibilidad)

No necesita tener Rust instalado en la máquina. El Dockerfile hace el build
completo en un contenedor y sirve el resultado con **nginx**.

### Requisitos

- [Docker Desktop](https://www.docker.com/products/docker-desktop/)

### Construir y levantar

```bash
# Primera vez (o después de cambiar src/lib.rs)
docker compose up --build

# Siguiente vez (sin cambios en Rust)
docker compose up
```

Abrir en el navegador: **http://localhost:8080**

### Detener

```bash
docker compose down
```

### Solo construir la imagen (sin levantar)

```bash
docker build -t fractal-explorer .
docker run -p 8080:80 fractal-explorer
```

---

## Estructura del proyecto

```
fractasm/
├── src/
│   └── lib.rs              # Lógica de fractales en Rust (exportada a Wasm)
├── web/
│   ├── index.html          # Frontend (HTML vanilla)
│   ├── style.css           # Estilos
│   ├── main.js             # Carga el .wasm + implementación JS para benchmark
│   └── pkg/                # Generado por wasm-pack (NO editar a mano)
├── Cargo.toml              # Manifiesto Rust
├── Dockerfile              # Build multi-stage: Rust builder + nginx runtime
├── docker-compose.yml      # Atajo para docker build + run
├── nginx.conf              # Config de nginx con MIME type correcto para .wasm
└── .gitignore
```

---

## Flujo completo

```
src/lib.rs  (Rust)
    │
    ▼  wasm-pack build --target web --out-dir web/pkg
    │
    ├── web/pkg/fractal_wasm_bg.wasm   ← bytecode WebAssembly
    └── web/pkg/fractal_wasm.js        ← glue JS (wasm-bindgen)
              │
              ▼  import() en main.js
              │
         Canvas HTML5  ←  ImageData (buffer RGBA)
```

---

## Funciones exportadas a Wasm

Definidas en [src/lib.rs](src/lib.rs):

```
render_mandelbrot(width, height, x_min, x_max, y_min, y_max, max_iter) → Vec<u8>
```

Retorna un buffer RGBA plano (4 bytes por píxel) listo para pasar a
`ImageData` del Canvas 2D.

---

## Inspeccionar el .wasm generado

```bash
# Con wasm-tools (recomendado)
wasm-tools print web/pkg/fractal_wasm_bg.wasm -o tools/output/fractal.wat

# Con wabt (alternativa)
wasm2wat web/pkg/fractal_wasm_bg.wasm

# Con Node.js (npm install wabt, sin herramientas nativas)
node -e "
const wabt = require('wabt'); const fs = require('fs');
wabt().then(w => {
  const m = w.readWasm(fs.readFileSync('web/pkg/fractal_wasm_bg.wasm'), {readDebugNames:true});
  fs.writeFileSync('tools/output/fractal.wat', m.toText({foldExprs:false}));
  console.log('ok');
});"
```

---

## Inspección de CLIF (Cranelift IR)

### ¿Qué es CLIF?

**CLIF** (*Cranelift Intermediate Format*) es la representación intermedia en
forma de texto que usa **Cranelift**, el compilador nativo de Wasmtime, antes de
emitir código ensamblador para la arquitectura objetivo (x86-64, aarch64, etc.).

Cranelift usa forma **SSA** (*Static Single Assignment*): cada valor se asigna
exactamente una vez y recibe un nombre `v0`, `v1`, `v2`, ... El IR se organiza
en **bloques básicos** (`blockN`) con terminadores explícitos (`brif`, `jump`,
`return`). En lugar de nodos Φ (como en LLVM), los bloques reciben **parámetros**
—el equivalente funcional que hace el SSA explícito en los saltos.

```
  valor SSA → cada operación produce un vN nuevo, nunca se reasigna
  bloque     → secuencia de instrucciones con un único terminador al final
  brif       → bifurcación condicional (= br_if de Wasm, elevado a CLIF)
```

CLIF es relevante para un curso de compiladores porque evidencia cómo
el frontend Wasm (basado en pila) se transforma en un IR funcional SSA antes
de la selección de instrucciones nativas.

### Estructura de archivos

```
tools/
├── Cargo.toml           # workspace independiente (no modifica el Cargo.toml raíz)
├── src/main.rs          # inspector Rust: usa wasmtime::Config::emit_clif()
├── inspect_clif.sh      # script bash que orquesta CLIF + WAT
└── output/
    ├── fractal.wat          # texto WAT del binario completo
    ├── render_mandelbrot.wat# sólo la función render_mandelbrot (515 líneas)
    ├── clif_dump.txt        # CLIF de render_mandelbrot (derivado del WAT real)
    └── clif-raw/            # archivos .clif por función (generados por el inspector Rust)
```

### Cómo obtener el CLIF

**Prerrequisito:** compilar el wasm en modo release:

```bash
wasm-pack build --target web --out-dir web/pkg --release
```

**Opción A — Inspector Rust (produce CLIF exacto vía Cranelift):**

```bash
cd tools/
cargo run --release
# → escribe tools/output/clif-raw/*.clif  y  tools/output/clif_dump.txt
```

El inspector usa `wasmtime::Config::emit_clif(&dir)` para compilar el `.wasm`
con Cranelift en modo debug y volcar un archivo `.clif` por función en `dir`.
El archivo más grande corresponde a `render_mandelbrot`.

**Opción B — Script completo (CLIF + WAT, con fallback a Node.js para WAT):**

```bash
./tools/inspect_clif.sh
```

El script comprueba si `wasm-tools` está en PATH; si no, usa `node` + el paquete
npm `wabt` como alternativa para generar el `.wat`.

### Cómo interpretar los valores SSA

| Notación CLIF | Significado |
|---|---|
| `v48 = fmul.f64 v43, v43` | multiplica dos f64; resultado único en `v48` |
| `v52 = fcmp gt v50, v51` | compara (>) dos f64; produce i8 (0 ó 1) |
| `brif v52, block_escaped, block_update` | bifurca según el valor booleano |
| `block_loop(v42: i32, v43: f64, ...)` | bloque con parámetros (≡ nodos Φ de LLVM) |
| `jump block_loop(v59, v54, v57, ...)` | salto con los nuevos valores para esos parámetros |

Los valores `vN` son inmutables: si `zr` cambia en cada iteración,
cada iteración produce un **nuevo** valor SSA (`v43` → `v54` → ...).

### Ejemplo anotado: el bucle de escape (prueba `|z|² > 4`)

El fragmento siguiente corresponde a la instrucción
`if zr2 + zi2 > 4.0 { break; }` en [`src/lib.rs`](src/lib.rs) (línea 68),
tal como Cranelift la traduce en CLIF:

```
; ── Cuerpo del bucle de iteración ────────────────────────────────────────
block_loop(v42: i32, v43: f64, v44: f64, ...):
    ; v42 = iter,  v43 = zr,  v44 = zi

    v48 = fmul.f64 v43, v43     ; zr2 = zr * zr
    v49 = fmul.f64 v44, v44     ; zi2 = zi * zi

    v50 = fadd.f64 v48, v49     ; |z|² = zr2 + zi2
    v51 = f64const 4.0          ; constante literal
    v52 = fcmp gt v50, v51      ; ¿|z|² > 4.0?  →  i8 {0,1}
    brif v52, block_escaped, block_update
    ;          ↑ salió          ↑ sigue iterando

block_update:
    v53 = fsub.f64 v48, v49     ; zr² − zi²
    v54 = fadd.f64 v53, v26     ; + cr  →  zr_new

    v55 = fadd.f64 v43, v43     ; 2·zr
    v56 = fmul.f64 v44, v55     ; zi · 2·zr  =  2·zi·zr
    v57 = fadd.f64 v56, v22     ; + ci  →  zi_new

    v58 = iconst.i32 1
    v59 = iadd.i32 v42, v58     ; iter + 1
    ...
    jump block_loop(v59, v54, v57, ...)
```

> **Clave SSA:** `v43` (zr en la iteración N) y `v54` (zr en la iteración N+1)
> son valores *distintos*; el IR no tiene "variable mutable" — sólo nuevos
> valores pasados como parámetros al bloque en cada vuelta del bucle.

El CLIF completo de `render_mandelbrot` (515 líneas WAT → ~220 instrucciones
CLIF) está en [`tools/output/clif_dump.txt`](tools/output/clif_dump.txt).

---

## Notas para el reporte

- El `.wasm` compilado pesa ~19 KB (release con `opt-level = 3`).
- La diferencia de velocidad es visible especialmente con resoluciones altas
  (≥ 800×600) y muchas iteraciones (≥ 500).
- La paleta de colores usa la fórmula coseno de Inigo Quilez con escape time
  suavizado (`smooth = iter + 1 − log₂(log₂(|z|))`) para transiciones de color
  continuas.
