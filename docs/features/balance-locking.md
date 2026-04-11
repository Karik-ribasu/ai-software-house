# Feature: Balance locking

## Objetivo

Garantir que usuários não ouçam além do saldo disponível, reservando fundos durante sessões ativas via `balance_available` / `balance_locked`.

## Regras de negócio

- RN-BL-001 a RN-BL-005 conforme [PROJECT.md](../../PROJECT.md) e `.cursor/rules/features/balance-locking.mdc`.

## Critérios de aceite

- [ ] CA-001: Lock no play e unlock/debit no pause com consistência transacional.
- [ ] CA-002: Playback bloqueado quando estimativa excede `balance_available`.
- [ ] CA-003: Estados espelham `balance_total` proveniente da custódia on-chain.
- [ ] CA-004: Testes de corrida / retry documentados ou cobertos.

## Escopo técnico

### Backend

Serviço de locking, política de estimativa de custo máximo por sessão.

### Frontend

Mensagens claras de saldo insuficiente; estados de loading.

### Infraestrutura

N/A além de DB e métricas opcionais.

## Agentes responsáveis

- Backend, QA, Security.

## Dependências

- Modelo de saldo e depósitos; integração com ledger ao fechar sessão.

## Tasks relacionadas

_(Linear)_

## Status

Backlog
