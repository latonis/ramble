defmodule Ramble.Application do
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      Ramble.Repo,
      {Ecto.Migrator,
       repos: Application.fetch_env!(:ramble, :ecto_repos), skip: skip_migrations?()},
      {Phoenix.PubSub, name: Ramble.PubSub},
      RambleWeb.Endpoint
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: Ramble.Supervisor)
  end

  @impl true
  def config_change(changed, _new, removed) do
    RambleWeb.Endpoint.config_change(changed, removed)
    :ok
  end

  defp skip_migrations? do
    System.get_env("RELEASE_NAME") == nil
  end
end
