# -----------------------------------------------------------------------------
# Stage 1: Build the hardened, shell-free release
# -----------------------------------------------------------------------------
ARG ELIXIR_IMAGE="elixir:1.18-otp-27-slim"
ARG DISTROLESS_IMAGE="gcr.io/distroless/cc-debian12:nonroot"

FROM ${ELIXIR_IMAGE} AS builder

# Install build dependencies required for C NIFs (SQLite/exqlite) and the
# shellless_release native C launcher.
RUN apt-get update -y && \
    apt-get install -y --no-install-recommends build-essential git ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install Hex and Rebar
RUN mix local.hex --force && \
    mix local.rebar --force

ENV MIX_ENV=prod

# Cache dependencies layer
COPY mix.exs mix.lock ./
RUN mix deps.get --only prod && \
    sed -i 's/char buf\[2048\];/char buf[PATH_MAX];/' deps/shellless_release/priv/launcher/start.c && \
    mix deps.compile

# Copy application configuration and sources
COPY config/config.exs config/prod.exs config/
COPY assets assets
COPY priv priv
COPY lib lib

# Build frontend assets and compile app
RUN mix assets.deploy && \
    mix compile

# Assemble the release with ShelllessRelease.harden/1
COPY config/runtime.exs config/
RUN mix release

# Pre-create data directory for SQLite owned by nonroot (UID:GID 65532:65532)
RUN mkdir -p /app/data && chown -R 65532:65532 /app/data

# -----------------------------------------------------------------------------
# Stage 2: Minimal distroless runtime (no /bin/sh, no package manager)
# -----------------------------------------------------------------------------
FROM ${DISTROLESS_IMAGE}

WORKDIR /app

# Copy runtime shared libraries required by the BEAM and :crypto from builder
# (matching Debian 12 bookworm glibc/openssl/ncurses)
COPY --from=builder /lib/x86_64-linux-gnu/libtinfo.so.6* /lib/x86_64-linux-gnu/
COPY --from=builder /lib/x86_64-linux-gnu/libcrypto.so.3* /lib/x86_64-linux-gnu/

# Copy the release and pre-permissioned data directory
COPY --from=builder --chown=nonroot:nonroot /app/_build/prod/rel/ramble ./
COPY --from=builder --chown=nonroot:nonroot /app/data /data

ENV MIX_ENV=prod \
    PORT=4000 \
    PHX_SERVER=true \
    DATABASE_PATH=/data/ramble.db

EXPOSE 4000

# /app/bin/server is the native C launcher compiled by shellless_release
ENTRYPOINT ["/app/bin/server"]
