# Relatório: `execution-devops-SPO-42`

**Agente**: `run`  
**Task**: `SPO-42` — `Q2-PLATFORM-DEVOPS-001 | [DEVOPS] Consolidate monorepo scripts, CI, Docker, and env baseline`  
**Data**: `2026-04-10`  
**Duração**: `1 ciclo /run`  
**Branch**: `chore/SPO-42/monorepo-ci-docker-env-baseline`  
**SHA**: `69f5077`

## O que foi feito

Consolidei o baseline executavel do monorepo com npm workspaces na raiz, `package-lock.json`, pin de Node em `.nvmrc`, scripts raiz reutilizaveis para CI e Docker, workflow de CI em estagios (`lint`, `test`, `build`, `docker-smoke`) e um `Dockerfile` do `server-core` compativel com contexto de monorepo. O compose de teste passou a usar o `Dockerfile` raiz-aware e a baseline de env em `.env.example`.

## Arquivos modificados

- `package.json`: scripts raiz `ci` e `docker:*`, alem do baseline de engines para Node/NPM.
- `package-lock.json`: lockfile canonico do monorepo para viabilizar `npm ci`.
- `.nvmrc`: baseline local/CI em `20.19.0`.
- `.github/workflows/ci.yml`: pipeline em estagios com smoke build do Docker.
- `.github/workflows/deploy-staging.yml`: alinhado ao `.nvmrc` e aos scripts raiz.
- `.github/workflows/deploy-prod.yml`: alinhado ao `.nvmrc` e aos scripts raiz.
- `dev/server-core/Dockerfile`: build multi-stage monorepo-aware e healthcheck.
- `docker-compose.test.yml`: contexto raiz, `env_file` e healthcheck por `node`.
- `dev/webapp/package.json`: troca de `next lint` depreciado por ESLint CLI.
- `README.md` e `dev/README.md`: comandos locais para o baseline consolidado.
- `dev/server-core/*`, `dev/webapp/*`, `dev/shared/*`, `dev/contracts/*`, `dev/terraform/README.md`, `.env.example` e `.gitignore`: shells e configuracoes minimas do scaffold executavel.

## Decisões técnicas

- Reaproveitar npm workspaces na raiz como contrato unico para local e CI, evitando installs isolados por pacote.
- Fixar Node `20.19.0` no baseline para reduzir deriva entre CI e runtime suportado pelo Hardhat.
- Validar Docker no proprio workflow de CI com um job `docker-smoke`, ja que o escopo da issue inclui containerizacao.
- Manter o escopo minimo de scaffold: shells executaveis e smoke tests, sem expandir para deploy real ou suites completas fora do necessario.

## Testes

- Unitarios: `2` suites smoke executadas localmente (`server-core` health + `contracts` Lock); cobertura `nao aferida` para este scaffold.
- Integracao: `passou` via `docker-compose.test.yml` com `server-core`, `postgres` e `wiremock`, incluindo `/health` com status `200`.

## Problemas encontrados

- O workflow original dependia de `npm ci`, mas o repositorio ainda nao tinha `package-lock.json`.
- O ambiente local estava em Node `23.9.0`, o que gera warning do Hardhat; a mitigacao foi registrar `.nvmrc` e pinar o CI em `20.19.0`.

## Pendências

- Substituir placeholders de lint/test de `shared`, `server-core`, `webapp` e `contracts` por suites e coverage mais robustos nas proximas issues de setor.
