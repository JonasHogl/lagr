defmodule Lagr.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LagrWeb.Telemetry,
      Lagr.Repo,
      {DNSCluster, query: Application.get_env(:lagr, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Lagr.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: Lagr.Finch},
      # Start a worker by calling: Lagr.Worker.start_link(arg)
      # {Lagr.Worker, arg},
      # Start to serve requests, typically the last entry
      LagrWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Lagr.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    LagrWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
