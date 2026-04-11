---
name: quality-gate
description: Quality gate — testes, cobertura ≥90% nas áreas críticas, critérios de aceite, evidência Git (branch/SHA), integração com docker-compose.test quando aplicável.
---

# Quality gate

## Checklist

1. Git: trabalho commitado na **branch correta** da issue.
2. Unitários + cobertura; falha se abaixo do mínimo do manifesto para o escopo.
3. Critérios de aceite da issue verificados (teste ou evidência manual registrada).
4. Integração: subir `docker-compose.test.yml`, rodar suíte, derrubar volumes (`down -v`).
5. Nota no Notion `03 Quality Gate` com resultados e SHAs.

## Integração CI

- Garantir que `.github/workflows/ci.yml` reflete comandos reais após scaffold.
