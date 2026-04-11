---
name: planning-loop
description: Loop de planning — branch por issue, commits, reports planning-* no Notion com branch e SHA; não mover tasks para Done por planejamento isolado.
---

# Planning loop

## Quando usar

Somente no contexto do **slash command `/run`** (`.cursor/commands/run.md` → `.cursor/agents/run.md`), modo **`planning`** ou fase inicial do `/run` sem argumento. **Não** rode este loop a partir de chat solto.

## Passos

1. Selecionar issue acionável no Linear (projeto `integrations.linear`).
2. Criar/checkout branch `<action>/<ticket-id>/<slug>` conforme `team-manifest.json`.
3. Produzir artefatos de planejamento (docs/Notion) **sem** implementação de produto além do necessário ao planejamento.
4. `git commit` na branch da issue; registrar **branch + SHA** no Notion em `Spot3 / 05 Agent Reports / 01 Planning / ...`.
5. **Não** marcar issue como Done apenas por planning.

## Saída

- Link do report Notion + SHA + branch retornados ao orchestrator/`/run`.
