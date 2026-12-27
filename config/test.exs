import Config

config :ramble, Ramble.Repo,
  database: Path.expand("../ramble_test.db", __DIR__),
  pool_size: 5,
  pool: Ecto.Adapters.SQL.Sandbox

config :ramble, RambleWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}, port: 4002],
  secret_key_base: "wkPf0m3SxkOAypTbVf12zCJXMNqpp0XoppOq1tOqWhl4lt1ZG2zoDeU6+7b3nVSj",
  server: false

config :logger, level: :warning
config :phoenix, :plug_init_mode, :runtime
config :phoenix, sort_verified_routes_query_params: true
