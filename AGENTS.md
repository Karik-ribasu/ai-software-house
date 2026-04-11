# AGENTS — Spot3

## Visão geral

Spot3 monetiza streaming com **contabilidade off-chain** (baixa latência) e **liquidação on-chain** em lote (custódia em contrato, payouts em Base). O banco (Supabase/PostgreSQL) é a **fonte de verdade** para estado operacional e financeiro off-chain.

## Fonte canônica

1. `CURSOR.md` — fases, stack fixa, política de plataformas e Git por issue.
2. `PROJECT.md` — domínio, modelo econômico, regras de negócio.
3. `team-manifest.json` — agentes, padrões de engenharia, workflow, integração Linear.

**Nota:** antes do bootstrap não havia `README.md` na raiz; `PROJECT.md` foi usado como fonte canônica de produto (registrado no relatório de bootstrap no Notion em `Spot3 / 05 Agent Reports / ...`).

## Stack fixa e complementos

| Camada | Tecnologia |
|--------|------------|
| App | TypeScript strict |
| Backend | Fastify |
| Dados | Supabase (Postgres + Auth/Storage/Realtime conforme MVP) |
| Frontend | Next.js |
| Contratos | Solidity, Hardhat (dev/test), Base (prod) |
| Deploy | Railway (staging + production) |
| CI/CD | GitHub Actions, Docker, Terraform |

Complementos (ORM/camada de dados, filas, cache) são decididos em ADRs e alinhados ao manifesto — sem trocar a stack fixa.

## Padrões (resumo)

- **Clean Architecture + DDD-lite** no monólito modular.
- **Hexagonal** no backend (domínio isolado de Fastify/Supabase).
- **Atomic Design + CSS Modules + tokens** no frontend.
- **QA-first**; **TDD** obrigatório em fluxos financeiros, locking, settlement e contratos.

Detalhes: `team-manifest.json` → `project.engineering_patterns` e `docs/adr/002-architecture-baseline.md`.

## Git — branch por issue

- Padrão: `<action>/<ticket-id>/<semantic-title-kebab>` (ver `team-manifest.json`).
- Uma branch por issue Linear; commits **somente** nessa branch; corpo do commit cita o ticket (ex.: `SPO-91`).
- Relatórios no **Notion** registram **branch** e **SHA(s)**.
- Ao concluir implementação: **push**, **PR** (template em `docs/templates/pull_request_template.md`), issue em **Code Review** (ou estado equivalente do team), URL do PR devolvida.

## Comandos

### `/run` (obrigatório: slash command do Cursor)

**Como disparar:** no input do Agent/Composer, use o menu **`/`** e escolha **`run`** (arquivo `.cursor/commands/run.md`). No mesmo envio, indique o modo, ex.: `planning`, `development` ou vazio para sequência. **Não** trate conversa solta no chat como substituto do `/run` — isso fragmenta o fluxo e costuma abrir **terminais bash** desnecessários.

Entrada **única** do ciclo operacional completo.

- `/run planning` — planejamento, branch da issue, relatórios `planning-*` no Notion; **não** mover tasks para Done por planejamento isolado.
- `/run development` — implementação real a partir de planning (quando exigido), quality gate, push, PR, Code Review.
- `/run` — `planning` seguido de `development` quando for honesto e possível.

Carrega `team-manifest.json`, `docs/workflow.*`, task no Linear e regras `.cursor/rules/`.

**Continuidade:** `.cursor/hooks.json` (`subagentStop`, `stop`, `loop_limit`) é o mecanismo **nativo** do Cursor para lembretes/follow-up após subagents ou fim de turno — não reimplementar isso com scripts bash auxiliares.

### `/orchestrator`

Coordenação manual: triagem, kickoff, replanejamento, consolidação. **Não** substitui o loop completo do `/run` para entrega rotineira.

## Artefatos Cursor

| Artefato | Função |
|----------|--------|
| `AGENTS.md` | Este guia global humano |
| `.cursor/rules/` | Regras persistentes (`.mdc`) |
| `.cursor/agents/` | Subagents (`/run`, setores) |
| `.cursor/skills/` | Loops reutilizáveis (planning, development, quality gate, …) |
| `.cursor/commands/` | Slash commands **`/run`**, **`/orchestrator`** (entrada oficial no Cursor) |
| `.cursor/hooks.json` + `.cursor/hooks/` | Automação e limites do loop (eventos nativos `stop` / `subagentStop`) |
| `.github/workflows/` | CI/CD do repositório (não confundir com Cursor) |

## Próximo passo

No Cursor: **`/`** → **`run`** → enviar com `development` (ou `planning` primeiro) na primeira issue acionável de scaffold (Linear **Spot3 MVP**, milestone **[Q0] Platform scaffold**).
