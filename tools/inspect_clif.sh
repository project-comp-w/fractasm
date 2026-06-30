#!/usr/bin/env bash
# inspect_clif.sh — dump Cranelift IR (CLIF) and optionally WAT for the
# compiled Mandelbrot wasm.
#
# Usage (from the project root):
#   ./tools/inspect_clif.sh
#
# Prerequisites:
#   - Rust toolchain (cargo)
#   - Release wasm already built:
#       wasm-pack build --target web --out-dir web/pkg --release
#   - (optional) wasm-tools for WAT output:
#       cargo install wasm-tools --locked

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
WASM="$PROJECT_DIR/web/pkg/fractal_wasm_bg.wasm"
OUT="$SCRIPT_DIR/output"

echo "=== fractal CLIF inspector ==="
echo ""

# ── Verify the release wasm exists ───────────────────────────────────────────
if [ ! -f "$WASM" ]; then
    echo "ERROR: wasm not found at:"
    echo "  $WASM"
    echo ""
    echo "Build it with:"
    echo "  cd \"$PROJECT_DIR\""
    echo "  wasm-pack build --target web --out-dir web/pkg --release"
    exit 1
fi
echo "[ok] wasm : $WASM"
echo "     size : $(du -sh "$WASM" | cut -f1)"

mkdir -p "$OUT"

# ── Step 1: Rust CLIF inspector ───────────────────────────────────────────────
echo ""
echo "[1/2] Running Rust CLIF inspector (first run compiles Cranelift — may take several minutes)..."
cd "$SCRIPT_DIR"
cargo run --release
echo ""
echo "[ok] CLIF dump → $OUT/clif_dump.txt"

# ── Step 2: WAT generation (wasm-tools → Node.js/wabt fallback) ──────────────
echo ""
if command -v wasm-tools &>/dev/null; then
    echo "[2/2] Generating WAT with wasm-tools..."
    wasm-tools print "$WASM" -o "$OUT/fractal.wat"
    echo "[ok] WAT  → $OUT/fractal.wat"
elif command -v node &>/dev/null && node -e "require('wabt')" 2>/dev/null; then
    echo "[2/2] Generating WAT with Node.js + wabt npm package..."
    node - "$WASM" "$OUT/fractal.wat" <<'NODEJS_SCRIPT'
const wabt    = require('wabt');
const fs      = require('fs');
const [,, src, dst] = process.argv;
wabt().then(w => {
    const mod = w.readWasm(fs.readFileSync(src), { readDebugNames: true });
    fs.writeFileSync(dst, mod.toText({ foldExprs: false, inlineExport: false }));
    console.log('[ok] WAT  →', dst);
});
NODEJS_SCRIPT
else
    echo "[2/2] No WAT tool available (wasm-tools or Node.js+wabt)."
    echo "      Install wasm-tools:  cargo install wasm-tools --locked"
    echo "      Or add wabt via npm: npm install wabt"
    if [ ! -f "$OUT/fractal.wat" ]; then
        echo "; WAT not generated — run: wasm-tools print web/pkg/fractal_wasm_bg.wasm" \
            > "$OUT/fractal.wat"
    fi
fi

echo ""
echo "=== Done ==="
echo ""
echo "Outputs:"
ls -lh "$OUT/"
