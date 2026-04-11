# Linear — configuração e bootstrap

`CURSOR.md` **FASE 5** exige criação de um **projeto Linear novo** (via MCP), milestones de scaffold e epics/tasks por feature.

## O que foi feito neste repositório

- Estrutura local preparada: roadmap, feature docs, skills (`/.cursor/skills/linear-bootstrap/SKILL.md`).
- `team-manifest.json` → `integrations.linear.status` = **`not_configured`** até o MCP ser ligado.

## O que você precisa

1. **Conta Linear** com workspace e time.
2. **API key** pessoal Linear (Settings → API).
3. **MCP do Linear** habilitado no Cursor com a key (seguir documentação atual do Cursor para servidores MCP).
4. Time ID(s) se o servidor MCP exigir `teamId` ao criar projeto.

## Passos recomendados após configurar MCP

1. Executar o fluxo descrito em `.cursor/skills/linear-bootstrap/SKILL.md`.
2. Atualizar `team-manifest.json`:

```json
"integrations": {
  "linear": {
    "status": "configured",
    "project_id": "<uuid>",
    "project_url": "https://linear.app/<org>/project/<slug>",
    "notes": ""
  }
}
```

3. Copiar IDs de milestones/issues relevantes para `docs/roadmap/Q2-2026.md`.

## Tasks esperadas na primeira leva (resumo)

- Milestone **Platform scaffold**: monorepo `dev/*`, CI, Docker, `.env.example`, shells BE/FE, Hardhat baseline.
- Milestones **[Q2] &lt;Feature&gt;** por arquivo em `docs/features/`, cada um com tasks [BE], [FE], [QA], [DEVOPS], [BLOCKCHAIN] quando aplicável.

## Nomenclatura

Seguir `CURSOR.md` §5.2: `Q2-<FEATURE>-<SETOR>-<SEQ>` (ajustar quarter conforme roadmap vigente).
