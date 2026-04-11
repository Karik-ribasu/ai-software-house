# Feature: Batch on-chain payouts

## Objetivo

Liquidar microcréditos agregados por artista com uma transação on-chain periódica ou por threshold, reduzindo custo de gas.

## Regras de negócio

- RN-PO-001 a RN-PO-004 conforme PROJECT.md e `.cursor/rules/features/batch-onchain-payouts.mdc`.

## Critérios de aceite

- [ ] CA-001: Contrato expõe operação de batch compatível com agregação do ledger.
- [ ] CA-002: Job off-chain monta listas `artists[]` / `amounts[]` consistentes com ledger.
- [ ] CA-003: Atualização de status para `paid` somente após confirmação da tx.
- [ ] CA-004: Testes Hardhat: unitários + integração (fluxo multi-beneficiário).

## Escopo técnico

### Backend

Worker/cron, idempotência de execução, tratamento de falhas chain.

### Frontend

Opcional: status de payout para artista (fora do MVP mínimo se não priorizado).

### Infraestrutura

Secrets RPC; monitoração de falhas de tx.

## Agentes responsáveis

- Blockchain, Backend, QA, DevOps.

## Dependências

- Financial ledger; contrato de custódia com saldo de sistema.

## Tasks relacionadas

_(Linear)_

## Status

Backlog
