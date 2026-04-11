# Spot3

Streaming + custody MVP: **billing off-chain** and **batch on-chain payouts** on Base. Canonical product rules live in [`PROJECT.md`](./PROJECT.md). Agent workflow, stack, and commands are in [`AGENTS.md`](./AGENTS.md) and [`CURSOR.md`](./CURSOR.md).

## Documentation (versioned)

- **Project**: [`docs/project/`](./docs/project/), [`docs/roadmap/`](./docs/roadmap/), [`docs/workflow.md`](./docs/workflow.md), [`docs/observability.md`](./docs/observability.md)
- **Features**: paired `.json` + `.md` under [`docs/features/`](./docs/features/)
- **ADRs**: [`docs/adr/`](./docs/adr/)
- **Platform inventory**: [`docs/project/platform-registry.md`](./docs/project/platform-registry.md)

Agent reports (`planning`, `execution`, `quality-gate`, `closeout`, `blocked`) belong in **Notion** under `Spot3 / 05 Agent Reports / ...`, not in `docs/reports/`.

## Stack (fixed)

TypeScript (strict), Fastify, Supabase, Next.js, Solidity, Hardhat (local), Base (production), Railway, GitHub Actions, Docker, Terraform. See ADR-001 and `CURSOR.md`.

## Commands

- **`/run`** — main development loop (`planning`, `development`, or both). See `AGENTS.md`.
- **`/orchestrator`** — manual coordination and triage.
