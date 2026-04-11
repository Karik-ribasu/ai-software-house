---
name: orchestrator-cycle
description: Ciclo do orchestrator — seleção de task, delegação com contexto rico, consolidação e avanço do backlog.
---

# Orchestrator cycle

## Passos

1. Ler Linear projeto Spot3 MVP e milestones Q0/Q1.
2. Ordenar por dependências e política QA-first.
3. Montar pacote de contexto: feature `.json`, rules `.mdc`, ADRs, estado de plataforma (`platform-registry.json`).
4. Delegar a subagent apropriado; monitorar até report ou bloqueio.
5. Atualizar Notion closeout quando ciclo da issue terminar.

## Saídas

- Próxima issue sugerida ou lista de bloqueios com owners.
