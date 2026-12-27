defmodule RambleWeb.PageControllerTest do
  use RambleWeb.ConnCase

  test "GET / renders the homepage", %{conn: conn} do
    conn = get(conn, ~p"/")

    response = html_response(conn, 200)

    assert response =~ "hello"
    assert response =~ "security research"
    assert response =~ "developer tooling"
    assert response =~ "programming language theory"
  end

  test "GET /about renders the about page", %{conn: conn} do
    conn = get(conn, ~p"/about")

    response = html_response(conn, 200)

    assert response =~ "about"
  end
end
