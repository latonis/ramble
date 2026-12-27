# Ramble

A minimal server-rendered Phoenix app using HTML templates, Tailwind CSS, and SQLite.

## Run locally

```sh
mix setup
mix phx.server
```

Open [http://localhost:4000](http://localhost:4000).

`mix setup` fetches dependencies, creates and migrates the SQLite database, installs Tailwind, and builds the stylesheet. In development, Tailwind watches `assets/css/app.css` and the templates under `lib/ramble_web`.

## Docker (Distroless with shellless_release)

The container image uses `gcr.io/distroless/cc-debian12:nonroot` and `shellless_release`, providing a minimal, shell-free runtime environment with no `/bin/sh` or package manager.

```sh
# Build image
docker build -t ramble .

# Run container (mount /data for persistent SQLite)
docker run -d \
  --name ramble \
  -p 4000:4000 \
  -e SECRET_KEY_BASE="$(mix phx.gen.secret)" \
  -v ramble-data:/data \
  ramble
```
