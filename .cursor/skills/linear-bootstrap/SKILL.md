---
name: linear-bootstrap
description: Criar projeto Linear novo, milestones (Q0 scaffold + Q1 epics) e issues por setor conforme CURSOR.md FASE 5.
---

# Linear bootstrap

## Regras

- **Sempre** `save_project` **sem** `id` para projeto novo.
- Associar team Spot3 via `addTeams` / `setTeams`.
- Milestones: `[Q0] Platform scaffold` antes das epics de negócio.
- Issues: nomenclatura `Q1-<FEATURE>-<SETOR>-###` + labels de setor e feature.

## Pós-condição

- Atualizar `integrations.linear` no `team-manifest.json` e `docs/roadmap/*` com URL do projeto.
