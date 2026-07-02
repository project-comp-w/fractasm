# Fractal Explorer — WebAssembly vs JavaScript

Experimento de rendimiento para el curso **CS3402 Compiladores (UTEC)**.

Renderiza los fractales **Mandelbrot** y **Burning Ship** en el navegador usando
dos motores en paralelo:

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
render_burning_ship(width, height, x_min, x_max, y_min, y_max, max_iter) → Vec<u8>
```

Ambas retornan un buffer RGBA plano (4 bytes por píxel) listo para pasar a
`ImageData` del Canvas 2D.

---

## Inspeccionar el .wasm generado

```bash
# Instalar wabt (WebAssembly Binary Toolkit)
# https://github.com/WebAssembly/wabt

# Convertir binario → texto WAT para inspección
wasm2wat web/pkg/fractal_wasm_bg.wasm -o fractal.wat
```

---

## Notas para el reporte

- El `.wasm` compilado pesa ~23 KB (release con `opt-level = 3`).
- La diferencia de velocidad es visible especialmente con resoluciones altas
  (≥ 800×600) y muchas iteraciones (≥ 500).
- La paleta de colores usa HSL con escape time suavizado para evitar bandas
  bruscas de color.
