# `dev/` — código do produto Spot3

Layout obrigatório (CURSOR.md):

| Pasta | Conteúdo |
|-------|----------|
| `webapp` | Next.js (frontend) |
| `server-core` | Fastify (backend HTTP + domínio off-chain) |
| `contracts` | Solidity + Hardhat |
| `shared` | Tipos e utilitários compartilhados |
| `terraform` | Infraestrutura como código |

O monorepo usa **npm workspaces** na raiz do repositório.

## Comandos (após `npm ci` na raiz)

```bash
npm run ci
npm run docker:server-core:build
npm run docker:test:up
npm run docker:test:down
npm run build --workspaces
npm run test --workspaces
```

Pacotes individuais: ver `package.json` em cada subpasta.
