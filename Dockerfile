# -----------------------------------------------------------------------------
# Stage 1: Build release
# -----------------------------------------------------------------------------
ARG ELIXIR_IMAGE="elixir:1.18-otp-27-slim"
ARG RUNNER_IMAGE="debian:bookworm-slim"

FROM ${ELIXIR_IMAGE} AS builder

RUN apt-get update -y && \
    apt-get install -y --no-install-recommends build-essential git ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN mix local.hex --force && \
    mix local.rebar --force

ENV MIX_ENV=prod

COPY mix.exs mix.lock ./
RUN mix deps.get --only prod && \
    mix deps.compile

COPY config/config.exs config/prod.exs config/
COPY assets assets
COPY priv priv
COPY lib lib

RUN mix assets.deploy && \
    mix compile

COPY config/runtime.exs config/
COPY rel rel
RUN mix release

# -----------------------------------------------------------------------------
# Stage 2: Minimal hardened runner
# -----------------------------------------------------------------------------
FROM ${RUNNER_IMAGE}

RUN apt-get update -y && \
    apt-get install -y --no-install-recommends \
      libstdc++6 \
      openssl \
      libncurses6 \
      locales \
      ca-certificates && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set the locale to UTF-8
RUN sed -i '/en_US.UTF-8/s/^# //g' /etc/locale.gen && locale-gen

ENV LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8 \
    MIX_ENV=prod \
    PORT=4000 \
    PHX_SERVER=true \
    DATABASE_PATH=/data/ramble.db

WORKDIR /app

RUN mkdir -p /app /data && \
    chown -R nobody:nogroup /app /data

COPY --from=builder --chown=nobody:nogroup /app/_build/prod/rel/ramble ./

USER nobody:nogroup

EXPOSE 4000

CMD ["/app/bin/server"]
