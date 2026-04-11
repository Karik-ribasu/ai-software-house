# Feature: Anti-fraud guards

## Objetivo

Reduzir abuso de streaming e saques no MVP com controles mínimos: duração mínima, skips, concorrência e opcional delay de saque.

## Regras de negócio

- RN-AF-001 a RN-AF-004 conforme PROJECT.md.

## Critérios de aceite

- [ ] CA-001: Limiar mínimo de segundos aplicado server-side.
- [ ] CA-002: Limite de sessões concorrentes por usuário aplicado.
- [ ] CA-003: Heurística de skip/loop documentada e testada ao nível acordado.
- [ ] CA-004: Withdrawal delay respeitado quando habilitado.

## Escopo técnico

### Backend

Regras centrais; métricas de detecção.

### Frontend

UX que não incentiva bypass óbvio (ex.: spam de play).

### Infraestrutura

Rate limit / WAF opcional.

## Agentes responsáveis

- Backend, Frontend, QA, Security.

## Dependências

- Playback, locking, deposits/withdrawals conforme superfície de abuso.

## Tasks relacionadas

_(Linear)_

## Status

Backlog
