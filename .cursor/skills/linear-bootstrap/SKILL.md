---
name: linear-bootstrap
description: Criar projeto Linear novo, milestone de scaffold/plataforma, epics por feature e tasks por setor (CURSOR.md FASE 5).
---
# Linear bootstrap

## Pré-requisitos

- MCP do **Linear** habilitado no Cursor com API key válida.
- Time(s) do workspace Linear identificados para `addTeams` / `setTeams`.

## Ordem (obrigatória)

1. **`save_project`** sem `id` — projeto **novo**; nome = `team-manifest.json` → `project.name` (ex.: Spot3).
2. Registrar `project_id` e URL em `team-manifest.json` → `integrations.linear` e em `docs/roadmap/Q2-2026.md` (ou quarter vigente).
3. Criar milestone **`[Q2] Platform scaffold`** (ou equivalente) no mesmo projeto:
   - [DEVOPS] Monorepo, `dev/*`, CI mínimo, Docker, `.env.example`
   - [BLOCKCHAIN] Hardhat compilando + testes unitários e integração baseline
   - [BE] shell Fastify mínimo
   - [FE] shell Next.js mínimo
4. Para cada `docs/features/*.md`: milestone Epic `[Q2] <Nome>` com labels `epic`, `q2-2026`.
5. Por feature, criar tasks: [BE], [FE], [QA], [DEVOPS] se aplicável, [BLOCKCHAIN] se superfície on-chain — título `Q2-<FEATURE>-<SETOR>-<seq>`.

## Campos por issue
Descrição, critérios (checkboxes), labels de setor e feature, milestone pai, status Backlog. Assignee quando política do time exigir.

## Se MCP indisponível
Documentar em `docs/integrations/linear-setup.md` e manter `integrations.linear.status = not_configured`.
