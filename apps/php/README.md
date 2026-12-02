# Aplicacao PHP

Aplicacao minima do boilerplate, com PHP 8.5 e Composer. O exemplo atual imprime
`I'm healthy!` ao executar [src/health.php](src/health.php).

O [composer.json](composer.json) exige PHP `^8.5.13`; a imagem de desenvolvimento
fixa PHP `8.5.13` no [Dockerfile](../../docker/php/Dockerfile). O
[composer.lock](composer.lock) registra as versoes resolvidas das dependencias e
deve ser versionado.

## Ambiente de desenvolvimento

Consulte o [README do monorepo](../../README.pt-BR.md) para preparar Docker,
arquivos de ambiente e devcontainers. A configuracao especifica deste ambiente
esta em [.devcontainer/php](../../.devcontainer/php/devcontainer.json).

Execute os comandos abaixo na raiz desta aplicacao, `apps/php`, ou no diretorio
de trabalho do container PHP (que ja monta esta aplicacao como raiz):

```bash
composer install
php src/health.php
```

Pela raiz do monorepo, com o servico PHP em execucao, o equivalente e:

```bash
docker compose exec php composer install
docker compose exec php php src/health.php
```

O autoload PSR-4 associa `App\` a `src/`. O ambiente inclui PDO MySQL e Xdebug;
os ajustes locais ficam em [docker/php](../../docker/php/). Nao ha framework web
ou servidor HTTP configurado para este exemplo.

## Estrutura

| Caminho | Responsabilidade |
| --- | --- |
| `src/` | Codigo da aplicacao |
| `tests/` | Testes |
| `vendor/` | Dependencias instaladas pelo Composer, ignoradas pelo Git |
| `tmp/`, `logs/` | Saidas locais e arquivos temporarios, ignorados pelo Git |

## Qualidade de código

Execute `composer install` na raiz do app para instalar as ferramentas de desenvolvimento.

| Ferramenta | Responsabilidade | Configuração | Comandos |
| --- | --- | --- | --- |
| PHP QA Scope | Verificar e sincronizar o escopo das ferramentas | [php-qa-scope.yml](php-qa-scope.yml) | `composer qa-scope check`, `composer qa-scope sync` |
| PHPCS / PHPCBF | Verificar e corrigir padrões de código com PSR-12 e regras adicionais, incluindo Slevomat | [phpcs.xml](phpcs.xml) | `composer sniffer-check`, `composer sniffer-fix` |
| PHP-CS-Fixer | Verificar e aplicar formatação | [php-cs-fixer.dist.php](php-cs-fixer.dist.php) | `composer fixer-check`, `composer fixer-fix` |
| PHPStan | Análise estática no nível 6 | [phpstan.neon](phpstan.neon) | `composer stan-check` |
| PHPMD | Detectar problemas de desenho e complexidade | [phpmd.xml](phpmd.xml) | `vendor/bin/phpmd src text phpmd.xml` |

PHPCS, PHPStan e PHP-CS-Fixer verificam `src/` e `tests/`. Para mudar esse escopo,
edite `php-qa-scope.yml`, rode `composer qa-scope sync` e revise os blocos
gerados. Defina as regras de cada ferramenta fora dos blocos `php-qa-scope`.

O PHPCS verifica a declaração `strict_types`. O PHP-CS-Fixer armazena o cache
em `tmp/cs-fixer/` e mantém as regras *risky* desativadas.

### Verificação em CI

Use `composer qa-scope check` para verificar os blocos versionados antes dos
demais comandos de QA.

```bash
composer install --no-interaction --prefer-dist
composer qa-scope check
composer fixer-check
composer sniffer-check
composer stan-check
```
