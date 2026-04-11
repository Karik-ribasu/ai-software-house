---
name: development-loop
description: Loop de development — branch por issue, implementação real, quality gate, push, PR, Code Review, URL do PR.
---

# Development loop

## Quando usar

Somente no contexto do **slash command `/run`** (`.cursor/commands/run.md` → `.cursor/agents/run.md`), modo **`development`**, após pré-requisitos de planning (quando exigidos). **Não** rode este loop a partir de chat solto.

## Passos

1. Confirmar issue e branch; trocar de branch se a issue mudou.
2. Implementar código/config/contratos/CI conforme escopo (**scaffold conta como implementação**).
3. Executar lint/testes/cobertura conforme quality gate.
4. Commits na branch da issue (Conventional + id Linear no corpo).
5. Push; abrir PR com `docs/templates/pull_request_template.md`; mover issue para **Code Review**; devolver **URL do PR**.
6. Reports de execução/quality no Notion com branch e SHAs.

## Falhas

- Se quality gate falhar após `max_retry_cycles`, escalar orchestrator com diagnóstico.
