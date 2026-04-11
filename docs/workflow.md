# Workflow de desenvolvimento

## Visão

O fluxo canônico é disparado **somente** pelo **slash command `/run`** do Cursor (`.cursor/commands/run.md` → agente `.cursor/agents/run.md`), com modos `planning` e `development`, suporte de **`.cursor/skills/`**, **hooks nativos** (`.cursor/hooks.json`: `subagentStop`, `stop`, `loop_limit`) e subagents em **`.cursor/agents/`**. **Não** simular o mesmo loop em chat genérico — isso contorna hooks e tende a abrir terminais bash extras.

O **`/orchestrator`** (`.cursor/commands/orchestrator.md`) cobre coordenação manual sem substituir o loop completo.

## Git: branch por task e commits na branch

1. Cada issue Linear → **uma branch** no padrão `<action>/<ticket-id>/<semantic-title-kebab>` (ver `team-manifest.json`).
2. Commits **somente** nessa branch; mensagem Conventional Commits; corpo com id do ticket (`SPO-XX`).
3. Reports no **Notion** (`Spot3 / 05 Agent Reports / ...`) incluem **branch** e **SHA(s)**.
4. Ao concluir implementação: **push**, **PR** com `docs/templates/pull_request_template.md`, issue em **Code Review**, URL do PR retornada.

## Fases resumidas

| Fase | Responsável | Saída |
|------|-------------|--------|
| Seleção | Orchestrator / `/run` | Issue priorizada, contexto de feature |
| Planning | Subagents + skill planning-loop | Relatório Notion `planning-*`, sem Done indevido |
| QA antecipado | QA | Testes/critérios conforme `CURSOR.md` Módulo 3 |
| Implementação | BE / FE / DevOps / Blockchain | Código na branch da issue |
| Quality gate | QA + skill quality-gate | Relatório + cobertura ≥ 90% onde exigido |
| Closeout | Orchestrator + report-closeout | Consolidado Notion, PR, Code Review |

## Integrações

- **Linear:** estado da issue, milestone, labels por setor.
- **Notion:** toda documentação volátil de execução; hierarquia `Spot3 / ...`.
- **Docs locais:** apenas `docs/features/*` e `docs/project/*` em pares `.json`/`.md`.

## Relação com artefatos

- `team-manifest.json` → `workflow.*`, agentes, cobertura mínima.
- `.cursor/hooks.json` → limites de loop e lembretes de Git/Notion.
- `.github/workflows/*` → CI/CD do repositório (validação em PR, deploy quando configurado).
