# Feature: Financial ledger

## Objetivo

Lançamentos por reprodução com estados pending→processing→paid.

## Regras de negócio

- RN-050: Cada lançamento com user, artist, track, seconds, amount, status.
- RN-051: Transições explícitas; sem skip de estado.

## Critérios de aceite

- [ ] CA-050: Máquina de estados testada.
- [ ] CA-051: Auditoria mínima (append-only ou histórico).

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

Ver projeto Linear **Spot3 MVP** — milestone **[Q1] Financial ledger** (nomenclatura Q1-*).

## Status

Backlog
