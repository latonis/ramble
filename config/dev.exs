import Config

config :ramble, Ramble.Repo,
  database: Path.expand("../ramble_dev.db", __DIR__),
  pool_size: 5,
  stacktrace: true,
  show_sensitive_data_on_connection_error: true

config :ramble, RambleWeb.Endpoint,
  http: [ip: {127, 0, 0, 1}],
  code_reloader: true,
  debug_errors: true,
  secret_key_base: "qWA0ME01B6wwk49pkpTZfyr2o0N+HWmU4XoLir3azgeB+sg9gFlTQsUBwPNMsbFE",
  watchers: [tailwind: {Tailwind, :install_and_run, [:ramble, ~w(--watch)]}],
  live_reload: [
    patterns: [
      ~r"priv/static/(?!uploads/).*(css|png|jpeg|jpg|gif|svg)$",
      ~r"lib/ramble_web/(controllers|components)/.*\.(ex|heex)$"
    ]
  ]

config :phoenix, :stacktrace_depth, 20
config :phoenix, :plug_init_mode, :runtime

config :logger, :default_formatter, format: "[$level] $message\n"
