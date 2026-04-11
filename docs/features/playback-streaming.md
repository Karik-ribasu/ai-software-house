# Feature: Playback & streaming

## Objetivo

Rastrear reprodução em tempo real com sessões de play/pause e calcular uso off-chain para monetização por tempo, sem tocar blockchain durante o playback.

## Regras de negócio

- RN-PB-001: Sessão inicia em play e encerra em pause/end.
- RN-PB-002: Ignorar trechos abaixo do limiar mínimo (ex.: 10s).
- RN-PB-003: Tarifa **$0.00003/s**; valor proporcional ao tempo.
- RN-PB-004: Apenas artistas ouvidos recebem crédito downstream (ledger).
- RN-PB-005: Nenhuma transação on-chain durante streaming.

## Critérios de aceite

- [ ] CA-001: API cria e finaliza sessão com timestamps consistentes.
- [ ] CA-002: Cálculo de `seconds_played` e `amount` conforme fórmula do PROJECT.md.
- [ ] CA-003: Eventos ignorados quando abaixo do threshold configurável.
- [ ] CA-004: Testes cobrem sucesso, edge (zero/negativo corrigido) e concorrência básica.

## Escopo técnico

### Backend

Modelos `PlaybackSession`, serviços de start/end, integração com locking antes do play.

### Frontend

Controles de play/pause; feedback de erro; não bloquear UI em latência de API além de SLA definido.

### Infraestrutura

Escalar filas/cron apenas se introduzidos; MVP pode ser síncrono com DB.

## Agentes responsáveis

- Backend, Frontend, QA; Security para abuso em conjunto com anti-fraud.

## Dependências

- Balance locking (ordem: locking deve existir antes ou em paralelo com playback).

## Tasks relacionadas

_(Linear — após bootstrap MCP.)_

## Status

Backlog
