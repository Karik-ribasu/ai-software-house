# Feature: Playback streaming

## Objetivo

Registrar sessões de playback (início em play, fim em pause/end) sem blockchain.

## Regras de negócio

- RN-001: Uma sessão ativa por política de concorrência do MVP (ver anti-fraude).
- RN-002: Timestamps confiáveis server-side.

## Critérios de aceite

- [ ] CA-001: API cria e encerra sessão idempotentemente.
- [ ] CA-002: Nenhuma chamada on-chain no fluxo.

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

Ver projeto Linear **Spot3 MVP** — milestone **[Q1] Playback streaming** (nomenclatura Q1-*).

## Status

Backlog
