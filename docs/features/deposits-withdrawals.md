# Feature: Deposits & withdrawals

## Objetivo

Depósitos e saques via contrato com validação backend.

## Regras de negócio

- RN-040: Saques exigem validação backend antes de on-chain.
- RN-041: Sem chaves de deploy no repositório.

## Critérios de aceite

- [ ] CA-040: Fluxo feliz e erros cobertos por testes.
- [ ] CA-041: Hardhat + testes integração smoke.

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

Ver projeto Linear **Spot3 MVP** — milestone **[Q1] Deposits & withdrawals** (nomenclatura Q1-*).

## Status

Backlog
