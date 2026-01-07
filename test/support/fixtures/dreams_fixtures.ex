defmodule Andro.DreamsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `Andro.Dreams` context.
  """

  @doc """
  Generate a dream.
  """
  def dream_fixture(scope, attrs \\ %{}) do
    attrs =
      Enum.into(attrs, %{
        description: "some description",
        name: "some name"
      })

    {:ok, dream} = Andro.Dreams.create_dream(scope, attrs)
    dream
  end
end
