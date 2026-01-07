defmodule Andro.Dreams do
  @moduledoc """
  The Dreams context.
  """

  import Ecto.Query, warn: false
  alias Andro.Repo

  alias Andro.Dreams.Dream
  alias Andro.Accounts.Scope

  @doc """
  Subscribes to scoped notifications about any dream changes.

  The broadcasted messages match the pattern:

    * {:created, %Dream{}}
    * {:updated, %Dream{}}
    * {:deleted, %Dream{}}

  """
  def subscribe_dreams(%Scope{} = scope) do
    key = scope.user.id

    Phoenix.PubSub.subscribe(Andro.PubSub, "user:#{key}:dreams")
  end

  defp broadcast_dream(%Scope{} = scope, message) do
    key = scope.user.id

    Phoenix.PubSub.broadcast(Andro.PubSub, "user:#{key}:dreams", message)
  end

  @doc """
  Returns the list of dreams.

  ## Examples

      iex> list_dreams(scope)
      [%Dream{}, ...]

  """
  def list_dreams(%Scope{} = scope) do
    Repo.all_by(Dream, user_id: scope.user.id)
  end

  @doc """
  Gets a single dream.

  Raises `Ecto.NoResultsError` if the Dream does not exist.

  ## Examples

      iex> get_dream!(scope, 123)
      %Dream{}

      iex> get_dream!(scope, 456)
      ** (Ecto.NoResultsError)

  """
  def get_dream!(%Scope{} = scope, id) do
    Repo.get_by!(Dream, id: id, user_id: scope.user.id)
  end

  @doc """
  Creates a dream.

  ## Examples

      iex> create_dream(scope, %{field: value})
      {:ok, %Dream{}}

      iex> create_dream(scope, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_dream(%Scope{} = scope, attrs) do
    with {:ok, dream = %Dream{}} <-
           %Dream{}
           |> Dream.changeset(attrs, scope)
           |> Repo.insert() do
      broadcast_dream(scope, {:created, dream})
      {:ok, dream}
    end
  end

  @doc """
  Updates a dream.

  ## Examples

      iex> update_dream(scope, dream, %{field: new_value})
      {:ok, %Dream{}}

      iex> update_dream(scope, dream, %{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def update_dream(%Scope{} = scope, %Dream{} = dream, attrs) do
    true = dream.user_id == scope.user.id

    with {:ok, dream = %Dream{}} <-
           dream
           |> Dream.changeset(attrs, scope)
           |> Repo.update() do
      broadcast_dream(scope, {:updated, dream})
      {:ok, dream}
    end
  end

  @doc """
  Deletes a dream.

  ## Examples

      iex> delete_dream(scope, dream)
      {:ok, %Dream{}}

      iex> delete_dream(scope, dream)
      {:error, %Ecto.Changeset{}}

  """
  def delete_dream(%Scope{} = scope, %Dream{} = dream) do
    true = dream.user_id == scope.user.id

    with {:ok, dream = %Dream{}} <-
           Repo.delete(dream) do
      broadcast_dream(scope, {:deleted, dream})
      {:ok, dream}
    end
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking dream changes.

  ## Examples

      iex> change_dream(scope, dream)
      %Ecto.Changeset{data: %Dream{}}

  """
  def change_dream(%Scope{} = scope, %Dream{} = dream, attrs \\ %{}) do
    true = dream.user_id == scope.user.id

    Dream.changeset(dream, attrs, scope)
  end
end
