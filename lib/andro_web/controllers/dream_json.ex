defmodule AndroWeb.DreamJSON do
  alias Andro.Dreams.Dream

  @doc """
  Renders a list of dreams.
  """
  def index(%{dreams: dreams}) do
    %{data: for(dream <- dreams, do: data(dream))}
  end

  @doc """
  Renders a single dream.
  """
  def show(%{dream: dream}) do
    %{data: data(dream)}
  end

  defp data(%Dream{} = dream) do
    %{
      id: dream.id,
      name: dream.name,
      description: dream.description
    }
  end
end
