# Feature: Balance locking

## Objetivo

Reservar saldo em play e liquidar em pause.

## Regras de negócio

- RN-020: No play: estimar custo, mover available→locked.
- RN-021: No pause: debitar consumo, liberar locked não usado.
- RN-022: Sem saldo → bloquear playback.

## Critérios de aceite

- [ ] CA-020: Transições atômicas no DB.
- [ ] CA-021: Testes de concorrência básicos.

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

Ver projeto Linear **Spot3 MVP** — milestone **[Q1] Balance locking** (nomenclatura Q1-*).

## Status

Backlog
