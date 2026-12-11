# devcontainer-codex

Idioma: [English](README.md) | Português (Brasil)

`devcontainer-codex` é um boilerplate de monorepo para desenvolvimento com Docker, VS Code Dev Containers, OpenSpec, Codex e fluxos de trabalho assistidos por IA com contexto preservado.

O repositório é intencionalmente pequeno, mas não é apenas um template vazio de container. Ele fornece um ambiente raiz para trabalho transversal, ambientes específicos de runtime para pessoas trabalhando em apps, convenções duráveis para agentes e colaboradores, e apps de exemplo em Node, PHP, C#, Python, Go e Rust que mostram a estrutura esperada.

## Para Que Este Repositório Serve

Use este repositório quando você quiser uma base de projeto onde:

- o workspace inteiro possa ser aberto em um container `dev` de uso geral;
- cada runtime também possa ter seu próprio Dev Container focado;
- convenções de desenvolvimento vivam em arquivos versionados em vez de histórico de chat;
- OpenSpec possa ser usado para planejar e aplicar mudanças maiores;
- Codex possa usar hooks de `context-mode` para preservar contexto útil de trabalho.

Este README é a entrada humana. Instruções operacionais para agentes vivem em [AGENTS.md](AGENTS.md), e convenções detalhadas do projeto vivem em [conventions/](conventions/).

## Começo Rápido

A partir da raiz do repositório, crie os arquivos de ambiente:

```sh
make env
```

Depois, abra o repositório no VS Code e escolha uma das entradas de Dev Container em [.devcontainer/](.devcontainer/).

Comece pelo container `dev` quando estiver configurando o repositório, fazendo mudanças transversais, usando Codex, trabalhando com OpenSpec ou editando arquivos compartilhados de Docker, Compose e convenções.

Use os containers `node`, `php`, `csharp`, `python` ou `go` quando quiser um workspace humano focado em um app/runtime, incluindo extensões específicas do VS Code, linting, formatting e debugging.

## Adaptando Este Boilerplate

Depois de clonar este repositório para um projeto real, atualize a identidade do projeto e as regras operacionais:

1. Edite [.env.example](.env.example) e `.env` se o nome do projeto ou o caminho montado do workspace precisar mudar.
2. Edite [openspec/config.yaml](openspec/config.yaml) para descrever o contexto real do seu projeto, os arquivos de fonte de verdade e as regras de artefatos OpenSpec.
3. Edite [conventions/language.md](conventions/language.md) para escolher o idioma padrão de conversas, documentação, artefatos OpenSpec e contexto voltado a agentes.
4. Revise [AGENTS.md](AGENTS.md) se as entradas do repositório, convenções ou instruções para agentes mudarem.
5. Renomeie, remova ou estenda os apps de exemplo em [apps/](apps/) e mantenha os arquivos de serviço correspondentes em [docker/](docker/), [.devcontainer/](.devcontainer/) e [docker-compose.yml](docker-compose.yml).

`README.md` é escrito intencionalmente em inglês como a entrada padrão voltada a consumidores. Isso não precisa ser o idioma operacional do seu projeto. Escolha o idioma desejado em `conventions/language.md` e mantenha `openspec/config.yaml` alinhado com essa decisão.

## Mapa do Repositório

| Caminho | Propósito |
| --- | --- |
| [README.md](README.md) | Entrada humana principal, em inglês, para entender e usar este repositório. |
| [README.pt-BR.md](README.pt-BR.md) | Versão localizada em português brasileiro. |
| [AGENTS.md](AGENTS.md) | Entrada operacional para agentes e colaboradores. |
| [apps/](apps/) | Código de aplicações específicas por runtime. |
| [docker/](docker/) | Dockerfiles, arquivos de ambiente de serviços e scripts de suporte a containers. |
| [.devcontainer/](.devcontainer/) | Entradas de VS Code Dev Container para cada workspace. |
| [docker-compose.yml](docker-compose.yml) | Orquestração Compose compartilhada para os serviços de desenvolvimento. |
| [Makefile](Makefile) | Entrada de comandos de bootstrap do repositório. |
| [bin/](bin/) | Scripts auxiliares executados no host pelos targets do Make. |
| [conventions/](conventions/) | Convenções duráveis do projeto para idioma, workflow, Git, artefatos, ambientes e contexto. |
| [openspec/](openspec/) | Configuração do projeto OpenSpec, specs e histórico de mudanças. |
| [tmp/](tmp/) | Espaço ignorado para insumos temporários, rascunhos e handoffs. |

## Comandos de Bootstrap

O Makefile expõe os comandos de bootstrap do repositório:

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

`make env` invoca [bin/env](bin/env) para `dev`, `node`, `php`, `csharp`, `python`, `go` e `rust`.

Cada target específico invoca o mesmo script para um serviço:

- `make env-dev` cria o `.env` da raiz e `docker/dev/.env` quando ausentes.
- `make env-node` cria o `.env` da raiz e `docker/node/.env` quando ausentes.
- `make env-php` cria o `.env` da raiz e `docker/php/.env` quando ausentes.
- `make env-csharp` cria o `.env` da raiz e `docker/csharp/.env` quando ausentes.
- `make env-python` cria o `.env` da raiz e `docker/python/.env` quando ausentes.
- `make env-go` cria o `.env` da raiz e `docker/go/.env` quando ausentes.
- `make env-rust` cria o `.env` da raiz e `docker/rust/.env` quando ausentes.

O script de bootstrap cria arquivos que ainda não existem e preserva arquivos `.env` existentes.

## Dev Containers

| Container | Serviço | Workspace | Use para |
| --- | --- | --- | --- |
| `dev` | `dev` | Repositório inteiro | Desenvolvimento transversal, Codex, OpenSpec, trabalho em Docker/Compose, convenções e mudanças no repositório inteiro. |
| `node` | `node` | [apps/node](apps/node) | Desenvolvimento humano de app Node.js com Node 26, Corepack e tooling de editor. |
| `php` | `php` | [apps/php](apps/php) | Desenvolvimento humano de app PHP com PHP 8.5 e tooling de editor. |
| `csharp` | `csharp` | [apps/csharp](apps/csharp) | Desenvolvimento humano de app .NET com .NET 10 SDK e tooling de C#. |
| `python` | `python` | [apps/python](apps/python) | Desenvolvimento humano de app Python com Python 3.14, Ruff e depurador Python. |
| `go` | `go` | [apps/go](apps/go) | Desenvolvimento de CLI com Go 1.27, `gopls`, Staticcheck e Delve. |
| `rust` | `rust` | [apps/rust](apps/rust) | Desenvolvimento de CLI Rust com Cargo, rust-analyzer, rustfmt, Clippy e CodeLLDB. |

O container `dev` usa a feature Docker-outside-of-Docker para interagir com o Docker daemon do host. O bootstrap define `DEV_USERNAME=dev` ao criar o `.env` da raiz. Se o arquivo já existia e a variável estiver ausente, adicione-a. O Compose usa esse valor para o usuário da imagem `dev` e para os caminhos de montagem do Codex e do GitHub CLI.

O container `dev` é o ambiente principal para desenvolvimento assistido por IA porque monta o repositório inteiro e inclui ferramentas gerais como Git, `jq`, `ripgrep`, Python, Node, integração com Codex, OpenSpec e `context-mode`.

Os containers de runtime são workspaces focados para humanos. Eles montam intencionalmente apenas o diretório do app correspondente via Compose:

- `node` monta `apps/node`.
- `php` monta `apps/php`.
- `csharp` monta `apps/csharp`.
- `python` monta `apps/python`.
- `go` monta `apps/go`.

## Apps

Os apps atuais são exemplos mínimos de health check:

- [apps/node/src/health.ts](apps/node/src/health.ts) imprime `I'm healthy!`.
- [apps/php/src/health.php](apps/php/src/health.php) imprime `I'm healthy!`.
- [apps/csharp/src/Health.cs](apps/csharp/src/Health.cs) imprime `I'm healthy!`.
- [apps/python/src/health.py](apps/python/src/health.py) imprime `I'm healthy!`.
- [apps/go/main.go](apps/go/main.go) imprime `i'm healthy!`.
- [apps/rust/src/main.rs](apps/rust/src/main.rs) imprime `i'm healthy!`.

Na raiz do repositório, execute o exemplo Python com `python3 apps/python/src/health.py`. No terminal do Dev Container Python, use `python src/health.py`. Rode `ruff check .` para checar o código e `ruff format --check .` para verificar a formatação. No VS Code, selecione **Debug Health** para depurar o script.

Na raiz do repositório, execute a CLI Go com `go -C apps/go run .` ou `docker compose run --rm --build -T go go run .`.
No terminal do Dev Container Go, use `go run .`. Rode `staticcheck ./...` para analisar o código, `go fmt ./...` para formatar e `gofmt -l .` para listar arquivos que precisam de formatação. A extensão Go formata ao salvar, e a configuração **Debug Health** inicia a CLI com Delve.

Na raiz do repositório, execute a CLI Rust com `cargo run --quiet --locked --manifest-path apps/rust/Cargo.toml` ou `docker compose run --rm --build -T rust cargo run --quiet --locked`.
No terminal do Dev Container Rust, use `cargo run --locked`. Rode `cargo fmt` para formatar, `cargo fmt --check` para verificar a formatação e `cargo clippy --locked --all-targets -- -D warnings` para analisar o código. O VS Code formata e roda o Clippy ao salvar. Selecione **Debug Health** para iniciar a CLI com CodeLLDB.

Ao adicionar um novo serviço ou app, mantenha a mesma estrutura:

```text
apps/<service>/             código da aplicação
docker/<service>/           Dockerfile e arquivos de ambiente do serviço
.devcontainer/<service>/    entrada de VS Code Dev Container
docker-compose.yml          orquestração do serviço
```

Serviços operacionais que apoiam o workspace inteiro, como `dev`, não precisam de um diretório `apps/<service>/` correspondente.

## Trabalhando Com OpenSpec

OpenSpec está disponível no container `dev` para planejar e acompanhar mudanças maiores.

O ciclo de vida esperado é:

1. Explorar o problema e entender riscos.
2. Propor uma mudança com artefatos OpenSpec.
3. Aplicar a mudança em arquivos versionados.
4. Arquivar a mudança concluída.
5. Commitar o resultado revisado.

Veja [conventions/workflow.md](conventions/workflow.md) para o workflow do repositório e [openspec/config.yaml](openspec/config.yaml) para o contexto atual do projeto OpenSpec e regras de artefatos.

## Codex E Context-Mode

Quando o VS Code se conecta ao container `dev`, o `postAttachCommand` espera até 180 segundos pelo executável do Codex fornecido pela extensão `openai.chatgpt`. O script executa `context-mode setup --yes --agents codex`, que configura o servidor MCP, registra os próprios hooks e marca esses hooks como confiáveis. O Compose armazena a configuração e a confiança dos hooks no volume `codex` do projeto, montado em `$HOME/.codex`. [setup-codex-context-mode](docker/dev/bin/setup-codex-context-mode)

O volume `context-mode` do projeto é montado em `$HOME/.context-mode` e preserva o índice entre rebuilds.

Se o tempo de espera acabar, verifique se a extensão do Codex está instalada no devcontainer. Reconecte ou execute o setup novamente no terminal do `dev`.

```sh
setup-codex-context-mode --wait-for-codex 180
```

### Verificando A Instalação

Inicie uma nova sessão do Codex após o setup. No terminal do `dev`, confira a versão instalada e rode o diagnóstico.

```sh
context-mode --version
context-mode doctor --agents codex
codex mcp list
```

A versão esperada é `2.2.4`. Confirme que o diagnóstico aprova o servidor, o SQLite, a configuração MCP e os hooks, e que `codex mcp list` mostra `context-mode` como habilitado.

Dentro de uma conversa com o Codex, peça o diagnóstico ou as estatísticas por texto:

```text
ctx doctor
ctx stats
```

O Codex usa as ferramentas MCP do context-mode para responder a esses pedidos. Se os hooks aparecerem inativos, abra a tela de hooks do Codex pelo terminal do `dev`.

```sh
codex -C "$PWD" --no-alt-screen
```

## GitHub CLI

Execute `gh auth login` no container `dev` para entrar na sua conta. O Compose monta o volume `github-cli` do projeto em `$HOME/.config/gh` para preservar a configuração e a autenticação após recriar o container. Use `gh auth status` para verificar a autenticação.

## Próximos Passos

- TODO: Definir a estratégia de branches para trabalho assistido por IA, incluindo branches por modelo como `codex` e `claude`.
- TODO: Adicionar um broker de mensageria, avaliando RabbitMQ, SQS ou Kafka.
- TODO: Adicionar mais apps e runtimes, como React.
- TODO: Configurar uma integração MCP para banco de dados.
- TODO: Configurar uma integração MCP para Chrome DevTools.
- TODO: Adicionar health checks para cada serviço em [docker-compose.yml](docker-compose.yml).
