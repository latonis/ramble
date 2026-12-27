defmodule RambleWeb.Router do
  use RambleWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_flash
    plug :put_root_layout, html: {RambleWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  scope "/", RambleWeb do
    pipe_through :browser

    get "/", PageController, :home
    get "/about", PageController, :about
  end
end
