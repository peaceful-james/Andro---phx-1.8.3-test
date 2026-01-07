defmodule Andro.Repo.Migrations.CreateDreams do
  use Ecto.Migration

  def change do
    create table(:dreams, primary_key: false) do
      add :id, :binary_id, primary_key: true
      add :name, :string
      add :description, :text
      add :user_id, references(:users, type: :binary_id, on_delete: :delete_all)

      timestamps(type: :utc_datetime)
    end

    create index(:dreams, [:user_id])
  end
end
