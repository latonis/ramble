defmodule RambleWeb.PageController do
  use RambleWeb, :controller

  def home(conn, _params) do
    render(conn, :home, page_title: "ramble")
  end

  def about(conn, _params) do
    render(conn, :about, page_title: "about")
  end
end
