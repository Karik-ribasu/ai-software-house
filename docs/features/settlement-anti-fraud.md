# Feature: Settlement anti-fraud

## Objetivo

Gates mínimos antes de promover liquidação e payouts.

## Regras de negócio

- RN-080: Cruzar métricas de playback com ledger antes de processing.
- RN-081: Batch suspeito pode ser retido para revisão (política configurável).

## Critérios de aceite

- [ ] CA-080: Testes de gate com dados simulados.
- [ ] CA-081: Documentar decisão em Notion quando retenção ocorrer.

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

Ver projeto Linear **Spot3 MVP** — milestone **[Q1] Settlement anti-fraud** (nomenclatura Q1-*).

## Status

Backlog
