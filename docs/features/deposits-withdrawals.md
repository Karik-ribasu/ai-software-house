# Feature: Deposits & withdrawals

## Objetivo

Permitir depósitos de usuários na custódia on-chain com espelhamento off-chain e saques validados pelo backend.

## Regras de negócio

- RN-DW-001 a RN-DW-004 conforme PROJECT.md.

## Critérios de aceite

- [ ] CA-001: Eventos de depósito refletem `balance_total` de forma consistente.
- [ ] CA-002: Saque só após validação server-side; opcional delay configurável.
- [ ] CA-003: Nenhum segredo de deploy no repositório.
- [ ] CA-004: Testes de contrato cobrem depósito e saque feliz + falha.

## Escopo técnico

### Backend

Webhooks/indexação de eventos ou polling conforme desenho; API de solicitação de saque.

### Frontend

Fluxos de depósito/saque; estados de confirmação.

### Infraestrutura

Variáveis RPC; política de key management.

## Agentes responsáveis

- Backend, Blockchain, QA, Security.

## Dependências

- Contrato de custódia inicial.

## Tasks relacionadas

_(Linear)_

## Status

Backlog
