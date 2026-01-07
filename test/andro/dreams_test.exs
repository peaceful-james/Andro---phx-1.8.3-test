defmodule Andro.DreamsTest do
  use Andro.DataCase

  alias Andro.Dreams

  describe "dreams" do
    alias Andro.Dreams.Dream

    import Andro.AccountsFixtures, only: [user_scope_fixture: 0]
    import Andro.DreamsFixtures

    @invalid_attrs %{name: nil, description: nil}

    test "list_dreams/1 returns all scoped dreams" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      dream = dream_fixture(scope)
      other_dream = dream_fixture(other_scope)
      assert Dreams.list_dreams(scope) == [dream]
      assert Dreams.list_dreams(other_scope) == [other_dream]
    end

    test "get_dream!/2 returns the dream with given id" do
      scope = user_scope_fixture()
      dream = dream_fixture(scope)
      other_scope = user_scope_fixture()
      assert Dreams.get_dream!(scope, dream.id) == dream
      assert_raise Ecto.NoResultsError, fn -> Dreams.get_dream!(other_scope, dream.id) end
    end

    test "create_dream/2 with valid data creates a dream" do
      valid_attrs = %{name: "some name", description: "some description"}
      scope = user_scope_fixture()

      assert {:ok, %Dream{} = dream} = Dreams.create_dream(scope, valid_attrs)
      assert dream.name == "some name"
      assert dream.description == "some description"
      assert dream.user_id == scope.user.id
    end

    test "create_dream/2 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      assert {:error, %Ecto.Changeset{}} = Dreams.create_dream(scope, @invalid_attrs)
    end

    test "update_dream/3 with valid data updates the dream" do
      scope = user_scope_fixture()
      dream = dream_fixture(scope)
      update_attrs = %{name: "some updated name", description: "some updated description"}

      assert {:ok, %Dream{} = dream} = Dreams.update_dream(scope, dream, update_attrs)
      assert dream.name == "some updated name"
      assert dream.description == "some updated description"
    end

    test "update_dream/3 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      dream = dream_fixture(scope)

      assert_raise MatchError, fn ->
        Dreams.update_dream(other_scope, dream, %{})
      end
    end

    test "update_dream/3 with invalid data returns error changeset" do
      scope = user_scope_fixture()
      dream = dream_fixture(scope)
      assert {:error, %Ecto.Changeset{}} = Dreams.update_dream(scope, dream, @invalid_attrs)
      assert dream == Dreams.get_dream!(scope, dream.id)
    end

    test "delete_dream/2 deletes the dream" do
      scope = user_scope_fixture()
      dream = dream_fixture(scope)
      assert {:ok, %Dream{}} = Dreams.delete_dream(scope, dream)
      assert_raise Ecto.NoResultsError, fn -> Dreams.get_dream!(scope, dream.id) end
    end

    test "delete_dream/2 with invalid scope raises" do
      scope = user_scope_fixture()
      other_scope = user_scope_fixture()
      dream = dream_fixture(scope)
      assert_raise MatchError, fn -> Dreams.delete_dream(other_scope, dream) end
    end

    test "change_dream/2 returns a dream changeset" do
      scope = user_scope_fixture()
      dream = dream_fixture(scope)
      assert %Ecto.Changeset{} = Dreams.change_dream(scope, dream)
    end
  end
end
