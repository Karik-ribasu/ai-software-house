# Feature: Playback metering

## Objetivo

Calcular cobrança time-based ($0.00003/s) com threshold mínimo.

## Regras de negócio

- RN-010: seconds_played = end - start; ignorar abaixo do mínimo (ex.: 10s).
- RN-011: amount = seconds_played * rate.

## Critérios de aceite

- [ ] CA-010: Função de cálculo coberta por testes.
- [ ] CA-011: Threshold configurável.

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

Ver projeto Linear **Spot3 MVP** — milestone **[Q1] Playback metering** (nomenclatura Q1-*).

## Status

Backlog
