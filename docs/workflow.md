# Workflow de desenvolvimento — Spot3

Este documento descreve o fluxo humano e de agentes após o **bootstrap** (`/initialize`). Comandos canônicos: **`CURSOR.md`** e **`AGENTS.md`**.

## Papéis

- **Orchestrator**: prioriza backlog (Linear), delega contexto, consolida relatórios; não implementa código de produto.
- **Agentes especializados**: `backend`, `frontend`, `qa`, `devops`, `blockchain`, `security` — ver `.cursor/agents/*.md` e `team-manifest.json`.

## Git: branch por task e commits

1. Cada **issue do Linear** tem **uma branch** própria: `<action>/<ticket-id>/<título-kebab>`.
2. Todo commit relacionado à issue ocorre **nessa branch**; mensagens **Conventional Commits** com id da issue no corpo.
3. Relatórios em `docs/reports/` registram **branch** e **SHA(s)**.
4. Ao mudar de issue no `/run`, **mudar de branch** antes de novas edições.
5. Ao concluir uma task com implementação: fazer **push** da branch, abrir **PR**, mover a issue para **`Code Review`** e informar a **URL do PR**.

## Comandos de entrada

| Comando | Função |
|---------|--------|
| `/initialize` | Bootstrap inicial (artefatos, docs, scaffold, Linear se MCP disponível). Não reconcilia repo já bootstrapado. |
| `/run planning` | Planejamento, relatórios `planning-*`; não concluir implementação só com isso. |
| `/run development` | Implementação real; quality gate; commits na branch da issue; fechamento em `Code Review` com `push` + PR + URL. |
| `/run` | `planning → development` quando desbloqueado e honesto, finalizando em `Code Review` quando houver implementação. |
| `/orchestrator` | Triagem manual, kickoff, diagnóstico, consolidação pontual. |

## Governança arquitetural

1. `/initialize` é o momento oficial de definição da baseline arquitetural do repositório.
2. A baseline fica registrada em:
   - `team-manifest.json`
   - `docs/adr/002-architecture-baseline.md`
   - `.cursor/rules/architecture-baseline.mdc`
3. Depois do bootstrap, `/run`, `orchestrator` e os specialists apenas **consomem** a baseline.
4. Em fluxo normal, ninguém redecide:
   - `Clean Architecture`
   - `Hexagonal`
   - `Atomic Design`
   - `CSS Modules` como styling default
   - política de `TDD`
   - padrões on-chain de custódia e payout
5. Se uma task exigir mudança de baseline:
   - parar o fluxo normal
   - escalar ao `orchestrator` e ao usuário
   - atualizar manifesto, ADR e rules afetadas antes de continuar

## Skills e hooks

- Skills: `.cursor/skills/*/SKILL.md` — ex.: `planning-loop`, `development-loop`, `quality-gate`, `linear-bootstrap`, `report-closeout`.
- Hooks: `.cursor/hooks.json` — lembretes de branch/SHA ao encerrar subagents ou o agente principal.

## Quality gate (resumo)

1. **Git**: commits na branch correta (se `.git` presente).
2. **Testes**: unitários; meta de cobertura em `team-manifest.json` (90%).
3. **Aceite**: cada critério da issue verificado ou com teste associado.
4. **Integração**: quando `docker-compose.test.yml` existir e for usado pelo projeto, subir stack isolada e derrubar ao fim.

## CI/CD

Pipelines em `.github/workflows/` — exclusivos para build/test/deploy do repositório, não para o “workflow” interno do Cursor.

## Documentação de feature

- Especificação: `docs/features/<slug>.md`
- Regras de agente: `.cursor/rules/features/<slug>.mdc`
- ADRs: `docs/adr/`

## Novos contribuidores

1. Ler `PROJECT.md`, `AGENTS.md`, `docs/adr/002-architecture-baseline.md`, `CONTRIBUTING.md`.
2. Configurar ambiente usando `.env.example` (sem valores secretos).
3. Seguir branch por issue e template de PR em `docs/templates/pull_request_template.md`.
