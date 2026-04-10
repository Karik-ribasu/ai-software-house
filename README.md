# Spot3 — Streaming + Custody MVP

Off-chain billing with batch on-chain payouts. Visão de produto, arquitetura e regras de negócio: **[PROJECT.md](./PROJECT.md)**.

## Repositório

- **Governança de agentes e processo:** [AGENTS.md](./AGENTS.md), [CURSOR.md](./CURSOR.md), [team-manifest.json](./team-manifest.json)
- **Documentação:** [docs/](./docs/) — roadmap, features, ADRs, workflow, observabilidade, templates
- **Código do produto:** [dev/](./dev/) — `webapp` (Next.js), `server-core` (Fastify), `contracts` (Solidity/Hardhat), `shared`, `terraform`
- **Contribuição:** [CONTRIBUTING.md](./CONTRIBUTING.md)

## Comandos Cursor (equipe)

- `/initialize` — bootstrap inicial (já aplicável quando o repositório estiver materializado)
- `/run` — ciclo planning/development
- `/orchestrator` — coordenação manual

## Stack

TypeScript, Fastify, Supabase, Next.js, Solidity, Hardhat (dev), Base (prod), Railway, GitHub Actions, Docker, Terraform — detalhes em `CURSOR.md` e `docs/adr/001-stack-selection.md`.

## Baseline local

1. Use Node `20.19.0` via `.nvmrc`.
2. Instale dependências na raiz com `npm install`.
3. Rode o baseline de verificação com `npm run ci`.
4. Valide a imagem do backend com `npm run docker:server-core:build`.
5. Suba a stack de teste com `npm run docker:test:up` e derrube com `npm run docker:test:down`.
6. Copie `.env.example` para `.env` apenas localmente, sem versionar secrets.
