---
id: context-mode
title: Convenção de context-mode
when: Sempre que usar context-mode, ferramentas `ctx_*`, hooks do Codex, retomada após compactação ou investigação com saídas potencialmente grandes.
---

# Convenção de context-mode

## Regra geral

Use context-mode para preservar a janela de contexto durante desenvolvimento assistido por IA.

Quando a intenção for analisar, filtrar, contar, comparar, resumir, buscar, transformar ou agregar dados, prefira executar a análise em ferramenta `ctx_*` e retornar apenas o resultado derivado. Evite despejar saídas extensas, HTML bruto, logs longos, dumps ou arquivos grandes diretamente na conversa.

Shell comum continua apropriado para comandos curtos, mutações de estado, validações locais, servidores, instalações, Git e leituras feitas especificamente para editar um trecho de arquivo.

## Relação com o upstream

A imagem `dev` fixa o context-mode em `2.2.4`. Ao atualizar o pacote, compare o guia de instalação e as instruções das ferramentas da versão escolhida e incorpore as regras compatíveis com o repositório. [Guia de instalação para Codex](https://github.com/mksglu/context-mode/blob/v2.2.4/docs/install/codex.md) · [Instruções das ferramentas](https://github.com/mksglu/context-mode/tree/v2.2.4/src/prompt/tools)

## Retomada de contexto

Ao retomar uma sessão, continuar depois de compactação ou precisar lembrar decisões anteriores, pesquise a base do context-mode antes de perguntar novamente ao usuário.

Use `ctx_search` com `sort: "timeline"` para recuperar decisões, planos, bloqueios, erros, abordagens rejeitadas e guias de compactação já capturados.

Depois de `/clear` ou `/compact`, trate a base de conhecimento do context-mode como preservada. Use `ctx purge` apenas quando o usuário pedir explicitamente para limpar a base.

## Coleta e análise

Use `ctx_batch` para agrupar comandos de investigação relacionados. Inclua as consultas no mesmo chamado para receber os trechos relevantes.

Use `ctx_execute` para processar dados e passe `file` quando a entrada for um arquivo local. Imprima somente o resultado necessário.

Use busca textual comum, como `rg`, quando a saída esperada for pequena e diretamente observável. Se a saída crescer ou exigir sumarização, redirecione para context-mode.

## Rede e conteúdo externo

Evite `curl`, `wget` e fetches inline que tragam respostas grandes diretamente para o contexto. Para páginas, APIs ou documentos externos, prefira ferramentas de busca, indexação ou processamento que devolvam apenas trechos relevantes ou sínteses verificáveis.

Quando a resposta depender de fonte externa recente ou instável, verifique a informação com fonte apropriada e registre links usados na resposta.

## Comandos de manutenção

Quando o usuário pedir:

- `ctx stats`: chame a ferramenta de estatísticas do context-mode e mostre a saída;
- `ctx doctor`: chame o diagnóstico do context-mode e apresente o checklist;
- `ctx upgrade`: chame a ferramenta de upgrade, execute o comando retornado e oriente reinício da sessão;
- `ctx purge`: confirme o escopo antes de limpar, porque a ação é destrutiva.

## Configuração operacional

A configuração operacional do context-mode para Codex neste projeto vive no ambiente `dev`.

- A imagem instala a versão fixada do pacote. [Dockerfile](../docker/dev/Dockerfile)
- O `postCreateCommand` ajusta as permissões dos volumes. O `postAttachCommand` espera até 180 segundos pelo Codex da extensão do VS Code e executa o setup oficial a cada conexão. [devcontainer.json](../.devcontainer/dev/devcontainer.json)
- O script chama `context-mode setup --yes --agents codex` assim que o Codex está disponível. O setup oficial cuida do MCP, dos hooks, das skills e da confiança dos próprios hooks. O volume `codex` do Compose mantém a configuração em `$HOME/.codex` entre recriações do container. [Script de setup](../docker/dev/bin/setup-codex-context-mode) · [Compose](../docker-compose.yml)
- O volume `context-mode` do Compose preserva a base de conhecimento em `$HOME/.context-mode` entre recriações do container. [Compose](../docker-compose.yml)
- Abra uma nova sessão do Codex após o setup para carregar a configuração atual. Rode `context-mode doctor --agents codex` para verificar a instalação. [Validação e solução de problemas](../README.pt-BR.md#verificando-a-instalação)

Não duplique essa configuração em `AGENTS.md`. Use `AGENTS.md` como índice operacional e esta convenção como fonte durável para as regras de uso.
