# devcontainer-codex

Language: English | [Português (Brasil)](README.pt-BR.md)

`devcontainer-codex` is a monorepo boilerplate for development with Docker, VS Code Dev Containers, OpenSpec, Codex, and context-aware AI-assisted workflows.

The repository is intentionally small, but it is not just a blank container template. It provides a root development environment for cross-cutting work, runtime-specific environments for humans working on apps, durable conventions for agents and collaborators, and sample Node, PHP, C#, Python, Go, and Rust apps that show the expected layout.

## What This Repository Is For

Use this repository when you want a project skeleton where:

- the whole workspace can be opened in a general-purpose `dev` container;
- each runtime can also have its own focused Dev Container;
- development conventions live in versioned files instead of chat history;
- OpenSpec can be used to plan and apply larger changes;
- Codex can use `context-mode` hooks to preserve useful working context.

This README is the human entrypoint. Agent-facing operating instructions live in [AGENTS.md](AGENTS.md), and detailed project conventions live in [conventions/](conventions/).

## Quick Start

From the repository root, create the environment files:

```sh
make env
```

Then open the repository in VS Code and choose one of the Dev Container entries under [.devcontainer/](.devcontainer/).

Start with the `dev` container when you are setting up the repository, making cross-cutting changes, using Codex, working with OpenSpec, or editing shared Docker/Compose/convention files.

Use the `node`, `php`, `csharp`, `python`, or `go` container when you want a focused human workspace for one app/runtime, including runtime-specific VS Code extensions, linting, formatting, and debugging.

## Adapting This Boilerplate

After cloning this repository for a real project, update the project identity and operating rules:

1. Edit [.env.example](.env.example) and `.env` if the project name or mounted workspace path should change.
2. Edit [openspec/config.yaml](openspec/config.yaml) to describe your real project context, source-of-truth files, and OpenSpec artifact rules.
3. Edit [conventions/language.md](conventions/language.md) to choose the default language for conversations, documentation, OpenSpec artifacts, and agent-facing context.
4. Review [AGENTS.md](AGENTS.md) if your repository entrypoints, conventions, or agent instructions change.
5. Rename, remove, or extend the sample apps under [apps/](apps/) and keep matching service files under [docker/](docker/), [.devcontainer/](.devcontainer/), and [docker-compose.yml](docker-compose.yml).

`README.md` is intentionally written in English as the default consumer-facing entrypoint. That does not have to be the operating language of your project. Choose the language you want in `conventions/language.md`, then keep `openspec/config.yaml` aligned with that decision.

## Repository Map

| Path | Purpose |
| --- | --- |
| [README.md](README.md) | Human entrypoint for understanding and using this repository. |
| [README.pt-BR.md](README.pt-BR.md) | Brazilian Portuguese localized README. |
| [AGENTS.md](AGENTS.md) | Operational entrypoint for agents and collaborators. |
| [apps/](apps/) | Runtime-specific application code. |
| [docker/](docker/) | Dockerfiles, service environment files, and container support scripts. |
| [.devcontainer/](.devcontainer/) | VS Code Dev Container entries for each workspace. |
| [docker-compose.yml](docker-compose.yml) | Shared Compose orchestration for the development services. |
| [Makefile](Makefile) | Repository bootstrap command entrypoint. |
| [bin/](bin/) | Host-side helper scripts used by Make targets. |
| [conventions/](conventions/) | Durable project conventions for language, workflow, Git, artifacts, environments, and context handling. |
| [openspec/](openspec/) | OpenSpec project configuration, specs, and change history. |
| [tmp/](tmp/) | Ignored scratch space for temporary inputs, drafts, and handoffs. |

## Bootstrap Commands

The Makefile exposes the repository bootstrap commands:

```sh
make help
make env
make env-dev
make env-node
make env-php
make env-csharp
make env-python
make env-go
make env-rust
```

`make env` invokes [bin/env](bin/env) for `dev`, `node`, `php`, `csharp`, `python`, `go`, and `rust`.

Each service-specific target invokes the same script for one service:

- `make env-dev` creates the root `.env` and `docker/dev/.env` files when missing.
- `make env-node` creates the root `.env` and `docker/node/.env` files when missing.
- `make env-php` creates the root `.env` and `docker/php/.env` files when missing.
- `make env-csharp` creates the root `.env` and `docker/csharp/.env` files when missing.
- `make env-python` creates the root `.env` and `docker/python/.env` files when missing.
- `make env-go` creates the root `.env` and `docker/go/.env` files when missing.
- `make env-rust` creates the root `.env` and `docker/rust/.env` files when missing.

The bootstrap script creates files that do not exist and leaves existing `.env` files untouched.

## Dev Containers

| Container | Service | Workspace | Use it for |
| --- | --- | --- | --- |
| `dev` | `dev` | Whole repository | Cross-cutting development, Codex, OpenSpec, Docker/Compose work, conventions, and repository-wide changes. |
| `node` | `node` | [apps/node](apps/node) | Human Node.js app development with Node 26, Corepack, and editor tooling. |
| `php` | `php` | [apps/php](apps/php) | Human PHP app development with PHP 8.5 and editor tooling. |
| `csharp` | `csharp` | [apps/csharp](apps/csharp) | Human .NET app development with .NET 10 SDK and C# editor tooling. |
| `python` | `python` | [apps/python](apps/python) | Human Python app development with Python 3.14, Ruff, and the Python debugger. |
| `go` | `go` | [apps/go](apps/go) | Go CLI development with Go 1.27, `gopls`, Staticcheck, and Delve. |
| `rust` | `rust` | [apps/rust](apps/rust) | Rust CLI development with Cargo, rust-analyzer, rustfmt, Clippy, and CodeLLDB. |

The `dev` container uses the Docker-outside-of-Docker feature to interact with the host Docker daemon. The bootstrap sets `DEV_USERNAME=dev` in a new root `.env`. Add this setting to older files if it is missing. Compose uses it for the `dev` image user and the Codex and GitHub CLI mount paths.

The `dev` container is the main environment for AI-assisted development because it mounts the whole repository and includes general tooling such as Git, `jq`, `ripgrep`, Python, Node, OpenSpec, Codex integration, and `context-mode`.

The runtime containers are focused workspaces for humans. They intentionally mount only their matching app directory through Compose:

- `node` mounts `apps/node`.
- `php` mounts `apps/php`.
- `csharp` mounts `apps/csharp`.
- `python` mounts `apps/python`.
- `go` mounts `apps/go`.

## Apps

The current apps are minimal health-check examples:

- [apps/node/src/health.ts](apps/node/src/health.ts) prints `I'm healthy!`.
- [apps/php/src/health.php](apps/php/src/health.php) prints `I'm healthy!`.
- [apps/csharp/src/Health.cs](apps/csharp/src/Health.cs) prints `I'm healthy!`.
- [apps/python/src/health.py](apps/python/src/health.py) prints `I'm healthy!`.
- [apps/go/main.go](apps/go/main.go) prints `i'm healthy!`.
- [apps/rust/src/main.rs](apps/rust/src/main.rs) prints `i'm healthy!`.

Run the Python example from the repository root with `python3 apps/python/src/health.py`. In the Python Dev Container terminal, run it with `python src/health.py`. Use `ruff check .` to lint and `ruff format --check .` to check formatting. In VS Code, select **Debug Health** to debug the script.

From the repository root, run the Go CLI with `go -C apps/go run .` or `docker compose run --rm --build -T go go run .`.
In the Go Dev Container terminal, use `go run .`. Run `staticcheck ./...` to lint, `go fmt ./...` to format, and `gofmt -l .` to list files that need formatting. The Go extension formats on save, and **Debug Health** starts the CLI under Delve.

From the repository root, run the Rust CLI with `cargo run --quiet --locked --manifest-path apps/rust/Cargo.toml` or `docker compose run --rm --build -T rust cargo run --quiet --locked`.
In the Rust Dev Container terminal, use `cargo run --locked`. Run `cargo fmt` to format, `cargo fmt --check` to check formatting, and `cargo clippy --locked --all-targets -- -D warnings` to lint. VS Code formats and runs Clippy on save. Select **Debug Health** to start the CLI under CodeLLDB.

When adding a new service or app, keep the same shape:

```text
apps/<service>/             application code
docker/<service>/           Dockerfile and service environment files
.devcontainer/<service>/    VS Code Dev Container entry
docker-compose.yml          service orchestration
```

Operational services that support the whole workspace, such as `dev`, do not need a matching `apps/<service>/` directory.

## Working With OpenSpec

OpenSpec is available in the `dev` container for planning and tracking larger changes.

The expected lifecycle is:

1. Explore the problem and understand risks.
2. Propose a change with OpenSpec artifacts.
3. Apply the change to versioned files.
4. Archive the completed change.
5. Commit the reviewed result.

See [conventions/workflow.md](conventions/workflow.md) for the repository workflow and [openspec/config.yaml](openspec/config.yaml) for the current OpenSpec project context and artifact rules.

## Codex And Context-Mode

When VS Code attaches to the `dev` container, `postAttachCommand` waits up to 180 seconds for the `openai.chatgpt` extension's Codex executable. The setup script then runs `context-mode setup --yes --agents codex`, which configures the MCP server and registers and trusts its own hooks. Compose stores the Codex configuration and hook trust in the project's `codex` volume mounted at `$HOME/.codex`. [setup-codex-context-mode](docker/dev/bin/setup-codex-context-mode)

The project's `context-mode` volume mounts at `$HOME/.context-mode` and preserves the index across container rebuilds.

If setup times out, check that the Codex extension is installed in the devcontainer and reconnect or rerun setup from the `dev` terminal.

```sh
setup-codex-context-mode --wait-for-codex 180
```

### Verifying The Installation

Start a new Codex session after setup. In the `dev` terminal, check the installed version and run the diagnostic.

```sh
context-mode --version
context-mode doctor --agents codex
codex mcp list
```

Expect version `2.2.4`. Confirm that the diagnostic passes the server, SQLite, MCP configuration and hook checks, and that `codex mcp list` shows `context-mode` as enabled.

Within a conversation with Codex, request diagnostics or statistics by typing:

```text
ctx doctor
ctx stats
```

Codex uses the context-mode MCP tools to answer those requests. If the hooks appear inactive, open the Codex Hooks screen from the `dev` terminal.

```sh
codex -C "$PWD" --no-alt-screen
```

## GitHub CLI

Run `gh auth login` in the `dev` container to sign in. Compose mounts the project's `github-cli` volume at `$HOME/.config/gh` so the configuration and sign-in survive container rebuilds. Use `gh auth status` to verify sign-in.

## Next Steps

- TODO: Define the branch strategy for AI-assisted work, including model-oriented branches such as `codex` and `claude`.
- TODO: Add a messaging broker, evaluating RabbitMQ, SQS, or Kafka.
- TODO: Add more apps and runtimes, such as React.
- TODO: Configure a database MCP integration.
- TODO: Configure a Chrome DevTools MCP integration.
- TODO: Add health checks for each service in [docker-compose.yml](docker-compose.yml).
