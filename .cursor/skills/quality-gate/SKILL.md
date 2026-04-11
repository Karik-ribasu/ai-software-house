---
name: quality-gate
description: Quality gate — Git na branch correta, testes, cobertura, critérios de aceite, integração quando aplicável.
---
# Quality gate

## Etapa Git

Com `.git`: confirmar commits na **branch da issue**; registrar branch e SHA no relatório do gate.

## Testes
- Unitários completos; cobertura ≥ `team-manifest.json` → `workflow.min_coverage` (90%).
- Cada critério de aceite deve ter cobertura de teste ou verificação explícita.

## Integração
Quando o repo tiver `docker-compose.test.yml`: subir stack de teste, rodar integração, derrubar volumes ao fim.

## Falhas
Documentar teste falho, esperado vs obtido, owner; repetir até `max_retry_cycles` ou escalar orchestrator.

## Saída
Arquivo `docs/reports/quality-gate-<ticket-id>.md` usando o template de agente quando couber.
