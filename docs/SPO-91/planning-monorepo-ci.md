# Planning — SPO-91 Q0 scaffold DevOps (monorepo, CI, Docker, `.env.example`)

## Escopo Linear

Issue: [SPO-91](https://linear.app/spot3-app/issue/SPO-91/q0-scaffold-devops-001-devops-monorepo-ci-docker-e-envexample) — monorepo com workspaces, scripts build/test, GitHub Actions (lint + testes), `docker-compose.test.yml` referenciado, `.env.example` sem secrets.

## Decisões técnicas

1. **Workspaces npm** em `packages/*`, começando por `@spot3/workspace-smoke` para validar a árvore sem depender de SPO-93/94 (Fastify/Next ainda virão em issues seguintes).
2. **TypeScript estrito** alinhado ao manifesto; **Vitest + coverage v8** com thresholds ≥ 90% no pacote smoke (área não financeira, mas cumpre o quality gate do repositório).
3. **ESLint 9 (flat)** com `typescript-eslint` em modo recomendado (sem type-checked) para manter CI rápido nesta baseline.
4. **CI**: manter job `scaffold-check`; adicionar `node-ci` com `npm ci`, `lint`, `test:coverage`. `docker-compose.test.yml` e `.env.example` já existem — apenas garantir que o workflow os valida onde fizer sentido (`test -f` no scaffold-check).

## Próximos passos pós-merge

- SPO-93: adicionar `apps/backend` ou equivalente ao workspace.
- SPO-94: adicionar app Next.js ao workspace.
- SPO-92: pacote `contracts` Hardhat.

## Critérios de aceite (rastreio)

- [ ] `package.json` na raiz com workspaces
- [ ] CI executa lint + testes com cobertura
- [ ] `docker-compose.test.yml` presente e citado no CI ou comentário de uso
- [ ] `.env.example` sem valores secretos
