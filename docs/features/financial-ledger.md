# Feature: Financial ledger

## Objetivo

Registrar toda atividade financeira off-chain com trilha auditável e estados até liquidação on-chain em batch.

## Regras de negócio

- RN-LG-001 a RN-LG-003 conforme PROJECT.md (campos, status pending → processing → paid).

## Critérios de aceite

- [ ] CA-001: Inserção idempotente onde aplicável (ex.: chave de sessão/fechamento).
- [ ] CA-002: Consultas de agregação por artista para pipeline de payout.
- [ ] CA-003: Transições de status válidas apenas na ordem definida.
- [ ] CA-004: Relatório de reconciliação exportável ou query documentada.

## Escopo técnico

### Backend

Tabelas ledger, serviços de append, integração com fechamento de sessão e job de payout.

### Frontend

Visualização mínima opcional no MVP (admin); senão API-only.

### Infraestrutura

Backups Supabase; RLS conforme papéis.

## Agentes responsáveis

- Backend, QA; DevOps para política de backup.

## Dependências

- Playback + locking para gerar lançamentos.

## Tasks relacionadas

_(Linear)_

## Status

Backlog
