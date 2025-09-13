defmodule Lagr.Repo do
  use Ecto.Repo,
    otp_app: :lagr,
    adapter: Ecto.Adapters.Postgres
end
