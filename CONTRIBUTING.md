# Contributing to Spot3

## Fontes canônicas

1. **[PROJECT.md](./PROJECT.md)** — comportamento do produto e regras de negócio  
2. **[CURSOR.md](./CURSOR.md)** — processo, qualidade, Git, Linear  
3. **[docs/workflow.md](./docs/workflow.md)** — fluxo dia a dia e relatórios  

Leia também **[AGENTS.md](./AGENTS.md)** se usar agentes Cursor no repositório.

## Layout

- Código e infra do produto: **`dev/`** apenas- Docs compartilhadas: **`docs/`**  
- Regras e agentes Cursor: **`.cursor/`**

## Git

- Uma **branch por issue** do Linear: `feat|fix|docs|chore|test/<ticket-id>/<slug>`  
- **Conventional Commits**; corpo do commit com id da issue- Sem commit direto em `main` sem processo acordado  
- PR: template em `docs/templates/pull_request_template.md`

## Qualidade

- Cobertura mínima alvo: **90%** (ver `team-manifest.json`)  
- Sem secrets no repositório; use `.env.example` como referência  

## Linear

Issues e milestones são criados no projeto Linear documentado em `team-manifest.json` → `integrations.linear`. Se ainda não configurado, siga `docs/integrations/linear-setup.md`.
