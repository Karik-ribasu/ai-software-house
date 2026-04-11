#!/usr/bin/env bash
# Lê stdin (payload do hook) e sugere follow-up para disciplina Git/report.
read -r _in || true
printf '%s\n' '{"followup_message":"Checklist: trabalho na branch da issue? Commits com ticket no corpo? Se a task terminou com implementacao: push da branch, PR aberto, issue em Code Review e URL do PR devolvida? Registrar branch e SHA em docs/reports/."}'
