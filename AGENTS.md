# AGENTS.md — Spot3

## Visão geral

**Spot3** é um MVP de streaming com **billing off-chain** e **liquidação on-chain em lote** (custódia em contrato, espelhamento de saldo no backend, ledger financeiro). Fonte canônica de produto e regras de negócio: **`PROJECT.md`**. Não há `README.md` na raiz como fonte primária; use `PROJECT.md` e este arquivo.

## Stack fixa e complementos

Conforme **`CURSOR.md`** (obrigatório):

| Camada | Tecnologia |
|--------|------------|
| App | TypeScript estrito |
| Backend HTTP | Fastify |
| Dados / BaaS | Supabase (PostgreSQL, Auth, Storage, Realtime conforme adoção) |
| Frontend | Next.js |
| Contratos | Solidity + Hardhat (dev/testes) + **Base** (produção) |
| Deploy | Railway |
| CI/CD | GitHub Actions |
| Containers | Docker |
| IaC | Terraform (`dev/terraform`) |

Código e infra versionados do produto ficam sob **`dev/`** (`webapp`, `server-core`, `contracts`, `shared`, `terraform`).

## Padrões de engenharia

Resumo alinhado a `team-manifest.json` → `project.engineering_patterns`:

- **DDD** para playback, ledger e custódia.
- **Hexagonal / ports-and-adapters** no backend Fastify.
- **TDD** prioritário em regras financeiras e balance locking.
- **Contratos**: checks-effects-interactions; batch payouts; sem secrets no repo.

Critérios: registrar em ADRs apenas decisões realmente adotadas; evitar catálogo genérico sem aderência ao domínio.

## Git: branch por issue e commits

- **Uma branch por issue** do Linear: `<action>/<ticket-id>/<título-kebab>` (ver `team-manifest.json` → `workflow`).
- Commits **somente** na branch da issue; mensagens **Conventional Commits**; corpo com id do ticket (ex.: `SPO-41`).
- Relatórios em `docs/reports/` devem citar **nome da branch** e **SHA(s)** quando o Git estiver em uso.
- Ao concluir implementação: fazer **push** da branch, abrir **PR** com `docs/templates/pull_request_template.md`, mover a issue para **`Code Review`** e informar a **URL do PR**.
- PRs usam `docs/templates/pull_request_template.md` e ligam à task no Linear.

Detalhes: **`docs/workflow.md`**.

## Comandos de entrada

| Comando | Uso |
|---------|-----|
| **`/initialize`** | Bootstrap inicial único: artefatos Cursor, docs, scaffold, Linear (se MCP disponível). |
| **`/run`** | Ciclo operacional pós-bootstrap: `planning`, `development` ou sequência quando honesto; implementação concluída fecha em `Code Review` com branch pushada e PR aberto. |
| **`/run planning`** | Planejamento e relatórios; **não** marcar tasks como Done só por planning. |
| **`/run development`** | Implementação real; exige planning prévio salvo exceções documentadas (ex.: scaffold). |
| **`/orchestrator`** | Coordenação manual: triagem, kickoff, consolidação de relatórios. |

## Mapa de artefatos

| Artefato | Função |
|----------|--------|
| `AGENTS.md` (este arquivo) | Contexto global legível para agentes humanos e IA. |
| `team-manifest.json` | Projeto, stack, agentes, workflow, integrações (ex.: Linear). |
| `.cursor/rules/*.mdc` | Regras persistentes (global, setor, feature). |
| `.cursor/agents/*.md` | Subagents (prompts especializados). |
| `.cursor/skills/*/SKILL.md` | Workflows reutilizáveis (planning, development, quality gate, etc.). |
| `.cursor/hooks.json` + `.cursor/hooks/` | Automação do loop (lembretes Git/report). |
| `.github/workflows/` | **Somente** CI/CD do repositório — não confundir com workflows do Cursor. |

## Referência canônica

1. **`CURSOR.md`** — processo de bootstrap, fases, checklist, política Linear/Git.  
2. **`PROJECT.md`** — produto Spot3, modelo econômico, ledger, locking, payouts.  
3. **`docs/workflow.md`** — fluxo para contribuidores e integração com `/run`.

Próximo passo após bootstrap: **`/run`** (geralmente `development` na primeira issue de scaffold/plataforma).
