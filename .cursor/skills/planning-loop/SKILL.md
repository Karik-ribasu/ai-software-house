---
name: planning-loop
description: Loop de planning — branch por issue, commits na branch, relatórios planning-* com branch e SHA, sem mover tasks para Done por planejamento isolado.
---
# Planning loop

## Quando usar
Comando **`/run planning`** ou primeira fase de **`/run`**.

## Passos

1. Selecionar próxima task acionável no Linear (MCP) ou backlog documentado se Linear ainda não configurado.
2. Se `.git` existe: `fetch`; criar ou fazer checkout da branch `workflow.branch_pattern` do `team-manifest.json`.
3. Ler `docs/features/<slug>.md` e `.cursor/rules/features/<slug>.mdc`.
4. Produzir ou atualizar `docs/reports/planning-<setor>-<ticket-id>.md` com plano, riscos, dependências.
5. **Commit** na branch da issue; registrar **nome da branch** e **SHA** no relatório.
6. **Não** marcar task de implementação como Done só com planning.

## Parada honesta
Falta de escopo, dependência não concluída ou ambiguidade → documentar e escalar orchestrator.
