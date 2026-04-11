# Planning — SPO-93 Q0 scaffold backend (Fastify + TypeScript shell)

## Escopo Linear

Issue: **SPO-93** — `Q0-SCAFFOLD-BE-001 — [BE] Shell Fastify + TypeScript` (Spot3 MVP, milestone **[Q0] Platform scaffold**).

Objetivo: primeiro serviço HTTP do monorepo com **Fastify** e **TypeScript strict**, pronto para evoluir em casos de uso Spot3 (Supabase, domínio off-chain) **sem** implementar fluxos de produto nesta fase.

## Contexto do repositório

- Monorepo npm com `workspaces: ["packages/*"]` (pós-**SPO-91**); smoke em `@spot3/workspace-smoke`.
- **Próximo passo natural** (SPO-91): “adicionar `apps/backend` ou equivalente ao workspace”. Para **menor atrito** com o layout atual, este planejamento recomenda **`packages/api`** com nome **`@spot3/api`**; se a equipe padronizar `apps/`, a issue de **development** pode estender `workspaces` para `apps/*` e mover o alvo (decisão única, registrar no PR).

## Alinhamento a `.cursor/rules/backend.mdc`

1. **Hexagonal:** módulos de domínio e aplicação **sem** importar Fastify nem cliente Supabase; adaptadores em camadas separadas (`http/`, `persistence/`).
2. **HTTP:** Fastify com validação por **schema** (ex.: **Zod** + `@fastify/type-provider-zod` ou equivalente alinhado ao manifesto).
3. **Erros e observabilidade:** handler de erro global; respostas de erro **sem stack** em produção; logging **estruturado** (níveis + `reqId`).
4. **Supabase (preparação apenas):** nenhuma credencial no repositório; variáveis documentadas em `.env.example` na fase de **development**; service role **somente** server-side quando houver integração real.

## Estrutura proposta (outline — implementação na fase development)

```text
packages/api/
  package.json          # @spot3/api, fastify, typescript, vitest, scripts dev/build/test
  tsconfig.json         # strict, composite se necessário para o monorepo
  src/
    server.ts           # bootstrap: env, listen, graceful shutdown
    app.ts              # composição Fastify (plugins, routes)
    routes/
      health.ts         # GET /health (liveness)
    plugins/            # opcional: sensible, cors, rate-limit stub
    config/             # leitura tipada de env (Zod)
  test/
    health.test.ts      # smoke HTTP (lightweight mock/inject Fastify)
```

## Scripts e CI (planejado)

- `dev`: servidor com reload (ex.: `tsx watch` ou build + node — decisão na implementação).
- `build`: emitir `dist/` para deploy containerizado alinhado a Railway.
- `test` / `test:coverage`: Vitest; meta **≥ 90%** no pacote conforme `team-manifest.json` (shell pequeno, cobertura alta é factível).

Integração com CI raiz: reaproveitar jobs existentes (`lint`, `test:coverage`) adicionando o workspace `@spot3/api` quando o pacote existir (**development**, não obrigatório neste commit de planning).

## Fora de escopo (explícito)

- Rotas de negócio (playback, ledger, auth de produto).
- Migrations Supabase e RLS.
- Blockchain e qualquer chamada on-chain no caminho de API.

## Critérios de aceite (rastreio para development)

- [ ] Pacote `@spot3/api` referenciado pelos workspaces da raiz.
- [ ] Fastify sobe localmente com rota **GET /health** retornando 200.
- [ ] TypeScript strict sem erros; lint do monorepo verde para o pacote.
- [ ] Testes com cobertura mínima do repositório no escopo do pacote api.
- [ ] Estrutura de pastas compatível com ports/adapters antes de adicionar domínio.

## Referências

- `team-manifest.json` → stack backend, padrões hexagonais.
- `docs/SPO-91/planning-monorepo-ci.md` — baseline monorepo e smoke.
- `PROJECT.md` / `CURSOR.md` — produto e fases (fonte canônica).
