defmodule WorkflowEngine.MixProject do
  use Mix.Project

  def project do
    [
      app: :workflow_engine,
      version: "3.0.0",
      elixir: "~> 1.17",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      preferred_cli_env: ["test.ci": :test],
      aliases: aliases(),
      cli: cli()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:ok, "~> 2.3"},
      {:jason, "~> 1.4"},
      {:ex_minimatch, github: "box-id/ex_minimatch", ref: "ee65d07"},
      # Our fork of JsonLogic is used at runtime and during tests, but in production it has to be
      # provided by upstream application to avoid version conflicts
      {:json_logic, github: "box-id/json_logic_elixir", tag: "1.2.1", only: [:dev, :test]},
      {:mix_test_watch, "~> 1.0", only: :dev, runtime: false},
      {:mox, "~> 1.2", only: :test},
      {:bypass, "~> 2.1", only: :test},
      {:nimble_csv, "~> 1.3 and >= 1.3.1"},
      {:stream_split, "~> 0.1.7"},
      {:req, req_requirement()}
    ]
  end

  # Supported Req versions: 0.5 to 0.7.
  @req_requirement ">= 0.5.0 and < 0.8.0"

  # CI tests each supported Req version by setting this variable to an exact version.
  defp req_requirement do
    System.get_env("WORKFLOW_ENGINE_REQ_VERSION", @req_requirement)
  end

  def cli do
    [preferred_envs: ["test.including_external": :test]]
  end

  defp aliases do
    [
      "test.including_external": ["test --include external_service"],
      "test.ci": ["test --color --exclude external:true"]
    ]
  end
end
