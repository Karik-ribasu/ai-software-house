---
description: Loop operacional Spot3 — única entrada para planning / development (use no menu / em vez de simular o fluxo no chat solto)
---

# /run — Spot3

Você foi acionado pelo **comando slash `/run`** deste repositório. Isso é a **única entrada** do loop operacional completo (seleção de issue, planning, development, Git por task, Notion, PR).

## Obrigatório

1. Leia e execute **`.cursor/agents/run.md`** (fachada `/run`).
2. Carregue **`team-manifest.json`**, **`docs/workflow.md`** (e o `.json` pareado), próxima issue no **Linear** (`integrations.linear`).
3. Respeite o modo que o usuário pediu no prompt após invocar o comando:
   - **`planning`** — só planejamento; reports `planning-*` no Notion; não mover issue para Done por planejamento isolado.
   - **`development`** — implementação real na branch da issue; quality gate; push, PR, Code Review quando concluir.
   - **sem modo** — `planning` seguido de `development` apenas quando for honesto e possível.

## Hooks nativos do Cursor (continuidade do loop)

O projeto define **`.cursor/hooks.json`** com eventos **`subagentStop`** e **`stop`** e **`loop_limit`**. Esses hooks são o mecanismo **nativo** de lembrete / continuidade após subagents ou fim de turno (JSON em stdout com `followup_message`).

- **Não** implemente o “loop” com scripts bash extras, nem abra **sessões de terminal** só para orquestrar passos do `/run`.
- Ao usar a ferramenta **Task** (subagents), conte com **`subagentStop`** para o follow-up automático dentro do limite configurado.
- Use **Shell** apenas para comandos **reais** de desenvolvimento (ex.: `git`, `pnpm`/`npm`, testes, build) — não como driver do workflow.

## Delegação

Delegue implementação técnica aos subagents de setor (`backend`, `frontend`, etc.) quando o escopo exigir; o `/run` coordena e consolida conforme `run.md` e `CURSOR.md`.
