# ADR-002: Architecture baseline and single-decision governance

**Data**: 2026-04-10  
**Status**: Accepted

## Contexto

O Spot3 combina billing off-chain, locking de saldo, ledger financeiro e liquidação on-chain em lote. Esse domínio exige consistência forte entre backend, frontend, testes, contratos e regras operacionais dos agents.

Sem uma baseline arquitetural explícita, cada ciclo de `/run` ou cada specialist agent pode reinterpretar padrões como `Clean Architecture`, `Hexagonal`, `TDD`, `Atomic Design` ou a estratégia de styling. Isso gera deriva, decisões conflitantes e retrabalho.

## Decisão

Adotar uma **baseline arquitetural única**, definida no bootstrap pelo agent `/initialize` e consumida pelos demais agents a partir de:

- `team-manifest.json`
- `.cursor/rules/architecture-baseline.mdc`
- este ADR

As decisões atuais do repositório são:

- **Arquitetura da aplicação**: `Clean Architecture` como política de separação entre domínio e adaptadores, com `DDD-lite` para os bounded contexts `playback`, `ledger`, `custody` e `settlement`, em um **modular monolith** inicial.
- **Backend**: `Hexagonal / ports-and-adapters`, `Repository pattern` e `application services`, isolando o núcleo de domínio de `Fastify`, `Supabase`, DTOs HTTP e detalhes de infraestrutura.
- **Frontend**: `Atomic Design` para componentes compartilhados e design system leve; composição **feature-first** para páginas, rotas e fluxos de produto.
- **Styling**: `CSS Modules + design tokens` como estratégia default. `styled-components`, `Tailwind` ou outra stack de styling só podem ser adotados por revisão arquitetural formal.
- **Testes**: `QA-first`, com `TDD` obrigatório em regras financeiras, balance locking, settlement e lógica de contratos. UI segue component/integration tests orientados a critérios de aceite.
- **Blockchain**: `checks-effects-interactions`, `pull over push` para batch payouts e separação explícita entre `Hardhat` (dev/testes) e `Base` (produção).
- **Clean code operacional**: módulos pequenos, dependências explícitas, uma responsabilidade principal por unidade e proibição de vazamento de infraestrutura para o domínio.

Governança:

- `/initialize` decide e registra a baseline uma única vez durante o bootstrap.
- `/run`, `orchestrator` e specialists **consomem** a baseline; não podem redefini-la silenciosamente durante feature work.
- Mudanças na baseline só podem ocorrer por:
  - pedido explícito do usuário, ou
  - nova restrição técnica, de segurança ou compliance que invalide a baseline atual.
- Toda mudança exige atualização sincronizada de `team-manifest.json`, deste ADR e das rules/agents impactadas.

## Consequências

**Positivas**:

- Evita que cada task rediscuta arquitetura, estratégia de testes ou styling.
- Mantém coerência entre backend financeiro, contratos e UI compartilhada.
- Torna revisões arquiteturais rastreáveis e explícitas.
- Reduz deriva operacional entre os agents especializados.

**Negativas**:

- Menor flexibilidade para experimentar padrões diferentes durante implementação incremental.
- Mudanças arquiteturais passam a exigir processo formal e atualização de múltiplos artefatos.
- Algumas escolhas, como `Atomic Design` e `CSS Modules`, podem precisar revisão futura caso o frontend evolua além do MVP atual.
