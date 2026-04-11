# Feature: Custody balances

## Objetivo

Espelhar saldos on-chain no banco com invariantes claros.

## Regras de negócio

- RN-030: balance_total alinhado a depósitos on-chain menos saques autorizados.
- RN-031: Custódia no contrato; backend valida saques.

## Critérios de aceite

- [ ] CA-030: Invariantes documentados e testados.
- [ ] CA-031: Divergência gera alerta ou fila de reconciliação.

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

Ver projeto Linear **Spot3 MVP** — milestone **[Q1] Custody balances** (nomenclatura Q1-*).

## Status

Backlog
