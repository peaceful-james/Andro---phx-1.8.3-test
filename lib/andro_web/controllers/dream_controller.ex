defmodule AndroWeb.DreamController do
  use AndroWeb, :controller

  alias Andro.Dreams
  alias Andro.Dreams.Dream

  action_fallback AndroWeb.FallbackController

  def index(conn, _params) do
    dreams = Dreams.list_dreams(conn.assigns.current_scope)
    render(conn, :index, dreams: dreams)
  end

  def create(conn, %{"dream" => dream_params}) do
    with {:ok, %Dream{} = dream} <- Dreams.create_dream(conn.assigns.current_scope, dream_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", ~p"/api/dreams/#{dream}")
      |> render(:show, dream: dream)
    end
  end

  def show(conn, %{"id" => id}) do
    dream = Dreams.get_dream!(conn.assigns.current_scope, id)
    render(conn, :show, dream: dream)
  end

  def update(conn, %{"id" => id, "dream" => dream_params}) do
    dream = Dreams.get_dream!(conn.assigns.current_scope, id)

    with {:ok, %Dream{} = dream} <-
           Dreams.update_dream(conn.assigns.current_scope, dream, dream_params) do
      render(conn, :show, dream: dream)
    end
  end

  def delete(conn, %{"id" => id}) do
    dream = Dreams.get_dream!(conn.assigns.current_scope, id)

    with {:ok, %Dream{}} <- Dreams.delete_dream(conn.assigns.current_scope, dream) do
      send_resp(conn, :no_content, "")
    end
  end
end
