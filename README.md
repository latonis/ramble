# Ramble

A minimal server-rendered Phoenix app using HTML templates, Tailwind CSS, and SQLite.

## Run locally

```sh
mix setup
mix phx.server
```

Open [http://localhost:4000](http://localhost:4000).

`mix setup` fetches dependencies, creates and migrates the SQLite database, installs Tailwind, and builds the stylesheet. In development, Tailwind watches `assets/css/app.css` and the templates under `lib/ramble_web`.

## Useful commands

- `mix test` — run tests
- `mix ecto.migrate` — apply database migrations
- `mix assets.build` — build the Tailwind stylesheet
- `mix assets.deploy` — build and digest production assets
