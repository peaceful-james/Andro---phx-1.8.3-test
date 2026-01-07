defmodule Andro.Repo do
  use Ecto.Repo,
    otp_app: :andro,
    adapter: Ecto.Adapters.Postgres
end
