# Feature: Anti-fraud guards

## Objetivo

Mitigar abuso de playback e skips no MVP.

## Regras de negócio

- RN-070: Duração mínima; ignorar skips rápidos.
- RN-071: Limitar concorrência de sessões por usuário.
- RN-072: Mitigar loop da mesma track.

## Critérios de aceite

- [ ] CA-070: Regras cobertas por testes.
- [ ] CA-071: UX clara quando bloqueado.

## Escopo técnico

### Backend

APIs, repositórios e serviços alinhados a `PROJECT.md` e a esta feature.

### Frontend

Fluxos de UI necessários ao MVP.

### Infra

Supabase migrations/RLS; sem secrets no repositório.

## Agentes responsáveis

- Backend, Frontend, QA; Blockchain/DevOps quando indicado no Linear.

## Dependências

Ver outras features em `docs/features/` (locking + metering + ledger).

## Tasks relacionadas

Ver projeto Linear **Spot3 MVP** — milestone **[Q1] Anti-fraud guards** (nomenclatura Q1-*).

## Status

Backlog
