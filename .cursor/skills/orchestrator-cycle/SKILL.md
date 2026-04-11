---
name: orchestrator-cycle
description: Ciclo do orchestrator — seleção de task, delegação com contexto rico, consolidação e avanço do backlog.
---
# Orchestrator cycle

## Objetivo
Executar um ciclo de coordenação alinhado a **`/orchestrator`** ou ao orchestrator dentro de **`/run`**.

## Passos

1. Ler `team-manifest.json` e backlog Linear (ou lista documentada).
2. Escolher task por prioridade e dependências; verificar desbloqueio.
3. Montar pacote de contexto: link Linear, `docs/features/*`, rules de feature, ADRs relevantes, SHAs de dependências.
4. Delegar aos subagents corretos (labels/setor).
5. Coletar relatórios em `docs/reports/`; compilar `*-final.md` quando a task principal fechar.
6. Atualizar roadmap/features; criar issues filhas para pendências.

## Retry
Após `max_retry_cycles`, subdividir ou documentar bloqueio e seguir para próxima task desbloqueada.
