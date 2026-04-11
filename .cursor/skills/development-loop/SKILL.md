---
name: development-loop
description: Loop de development — branch por issue, implementação real, quality gate, commits na branch, relatórios com SHA.
---
# Development loop

## Quando usar
Comando **`/run development`** ou segunda fase de **`/run`**.

## Pré-requisitos

- Relatório de **planning** canônico para a issue, **exceto** tasks estritamente de scaffold com escopo explícito na descrição (preferir sempre planning).

## Passos

1. Confirmar task e checkout da **branch da issue**.
2. Implementar em `dev/` (código, contratos, CI, configs) conforme critérios de aceite.
3. Executar lint/testes; corrigir até quality gate aceitável.
4. Commits atômicos Conventional na branch da issue; corpo com id Linear.
5. `docs/reports/execution-<setor>-<ticket-id>.md` e `quality-gate-<ticket-id>.md` com **branch** e **SHA(s)**.
6. Fazer **push** da branch da issue, abrir **PR** com `docs/templates/pull_request_template.md`, mover a task no Linear para **`Code Review`** e devolver a **URL do PR**.

## Scaffold

Issues de plataforma devem produzir artefatos executáveis reais, não apenas documentação.
