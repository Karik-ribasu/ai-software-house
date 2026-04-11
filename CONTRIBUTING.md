# Contribuindo

## Antes de codar

1. Leia `CURSOR.md`, `PROJECT.md` e a doc da feature em `docs/features/<slug>.md` (+ `.json`).
2. Pegue uma issue no **Linear** (projeto Spot3 MVP) e crie/checkout da **branch da issue**.
3. Planejamento explícito vai para o **Notion** (`Spot3 / 05 Agent Reports / ...`), não para `docs/reports/`.

## Commits e PRs

- **Conventional Commits**; título ≤ 72 caracteres.
- Corpo referencia o ticket (`SPO-XX`).
- PR usa `docs/templates/pull_request_template.md` e liga à issue Linear.

## Qualidade

- Cobertura mínima **90%** nas áreas críticas definidas no manifesto.
- Lint sem warnings novos.
- Sem secrets no diff.

## Estrutura de docs

Toda doc de projeto ou feature existe em **par** `.json` + `.md` com o mesmo basename.
