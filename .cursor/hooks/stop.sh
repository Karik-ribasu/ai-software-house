#!/bin/sh
# On agent stop: nudge quality gate — implementation claims need commits + PR policy.
cat >/dev/null 2>&1 || true
printf '%s\n' '{"followup_message":"Se o ciclo alegou implementação concluída: verifique Git (branch da issue, commits, push), PR aberto com template, issue em Code Review e URL do PR. Quality gate: docs/observability.md + skills quality-gate."}'
