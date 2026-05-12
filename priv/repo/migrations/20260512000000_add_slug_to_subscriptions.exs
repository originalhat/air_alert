defmodule AirAlert.Repo.Migrations.AddSlugToSubscriptions do
  use Ecto.Migration

  def change do
    alter table(:subscriptions) do
      add :slug, :string
    end

    create unique_index(:subscriptions, [:slug])
  end
end
