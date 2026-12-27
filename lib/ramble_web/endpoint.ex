defmodule RambleWeb.Endpoint do
  use Phoenix.Endpoint, otp_app: :ramble

  @session_options [
    store: :cookie,
    key: "_ramble_key",
    signing_salt: "hcWBn8Fa",
    same_site: "Lax"
  ]

  plug Plug.Static,
    at: "/",
    from: :ramble,
    gzip: not code_reloading?,
    only: RambleWeb.static_paths(),
    raise_on_missing_only: code_reloading?

  if code_reloading? do
    socket "/phoenix/live_reload/socket", Phoenix.LiveReloader.Socket
    plug Phoenix.LiveReloader
    plug Phoenix.CodeReloader
  end

  plug Plug.RequestId
  plug Plug.Telemetry, event_prefix: [:phoenix, :endpoint]

  plug Plug.Parsers,
    parsers: [:urlencoded, :multipart, :json],
    pass: ["*/*"],
    json_decoder: Phoenix.json_library()

  plug Plug.MethodOverride
  plug Plug.Head
  plug Plug.Session, @session_options
  plug RambleWeb.Router
end
