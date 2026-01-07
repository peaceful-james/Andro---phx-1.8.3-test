defmodule AndroWeb.PageController do
  use AndroWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
