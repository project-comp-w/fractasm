# ── Stage 1: Build Rust → WebAssembly ─────────────────────────────────────────
FROM rust:slim AS builder

# Install system deps needed by some crates (ring, openssl, etc.)
RUN apt-get update && apt-get install -y --no-install-recommends \
        curl \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Add the wasm compilation target
RUN rustup target add wasm32-unknown-unknown

# Download pre-built wasm-pack binary (~10 s) instead of compiling from source (~2 min)
RUN curl -sSf https://rustwasm.github.io/wasm-pack/installer/init.sh | sh

WORKDIR /app

# Pre-compile dependencies before copying source so this layer is cached.
# Using ; (not &&) so rm runs even if cargo build fails on the dummy source.
COPY Cargo.toml ./
RUN mkdir src && echo 'pub fn _dummy() {}' > src/lib.rs ; \
    cargo build --target wasm32-unknown-unknown --release ; \
    rm -rf src

# Now copy the real source and build
COPY src/ ./src/
RUN wasm-pack build --target web --out-dir /app/web/pkg

# ── Stage 2: Serve with nginx ──────────────────────────────────────────────────
FROM nginx:alpine AS runtime

# Static frontend files
COPY web/ /usr/share/nginx/html/

# Generated pkg/ from the builder (overwrites any stale pkg/ that might be in web/)
COPY --from=builder /app/web/pkg /usr/share/nginx/html/pkg/

# Custom nginx config (sets correct MIME types, disables pkg/ caching)
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
