#!/usr/bin/env bash
# Lembrete ao encerrar o agente principal — não bloqueia (fail open).
read -r _in || true
printf '%s\n' '{"followup_message":"Se o ciclo alegou conclusão de implementacao: confirme branch da issue, commits na branch, push da branch, PR aberto, issue em Code Review, URL do PR devolvida e relatorios com SHA antes de qualquer Done no Linear."}'
