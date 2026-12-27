import Config

config :ramble,
  ecto_repos: [Ramble.Repo],
  generators: [timestamp_type: :utc_datetime]

config :ramble, RambleWeb.Endpoint,
  url: [host: "localhost"],
  adapter: Bandit.PhoenixAdapter,
  pubsub_server: Ramble.PubSub,
  render_errors: [formats: [html: RambleWeb.ErrorHTML, json: RambleWeb.ErrorJSON], layout: false]

config :tailwind,
  version: "4.1.12",
  ramble: [
    args: ~w(--input=assets/css/app.css --output=priv/static/assets/css/app.css),
    cd: Path.expand("..", __DIR__)
  ]

config :logger, :default_formatter,
  format: "$time $metadata[$level] $message\n",
  metadata: [:request_id]

config :phoenix, :json_library, Jason

config :shellless_release,
  require_tls: false,
  epmdless: true,
  extra_entry_points: ["ramble"],
  tasks: [
    migrate: "Ramble.Release.migrate()"
  ]

import_config "#{config_env()}.exs"
