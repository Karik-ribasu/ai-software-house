#!/bin/sh
# Consumes hook JSON on stdin; reminds orchestrator loop about Git + Notion discipline.
cat >/dev/null 2>&1 || true
printf '%s\n' '{"followup_message":"Spot3 /run: após subagent, confirme branch da issue Linear, commits na branch correta e registro de branch+SHA nos reports do Notion (Spot3 / 05 Agent Reports). Veja docs/workflow.md e team-manifest.json."}'
