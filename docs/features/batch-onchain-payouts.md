# Feature: Batch on-chain payouts

## Objetivo

Agregar somas por artista e executar batchPayout.

## Regras de negócio

- RN-060: Agregar apenas lançamentos elegíveis pending.
- RN-061: Após tx bem-sucedida, marcar paid de forma idempotente.

## Critérios de aceite

- [ ] CA-060: batchPayout testado em Hardhat.
- [ ] CA-061: Falha on-chain não corrompe ledger.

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

Ver projeto Linear **Spot3 MVP** — milestone **[Q1] Batch on-chain payouts** (nomenclatura Q1-*).

## Status

Backlog
