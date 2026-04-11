# ADR-002: Baseline arquitetural Spot3

**Data:** 2026-04-11  
**Status:** Accepted

## Contexto

Domínio financeiro + streaming exige fronteiras claras entre tempo real, persistência e on-chain, com testabilidade alta.

## Decisão

- **Aplicação:** Clean Architecture + DDD-lite em monólito modular.
- **Backend:** Hexagonal; repositórios; serviços de aplicação; Fastify/Supabase como adapters.
- **Frontend:** Atomic Design para UI compartilhada; composição feature-first em páginas.
- **Estilo:** CSS Modules + design tokens.
- **Testes:** QA-first; **TDD** obrigatório em domínio financeiro, locking, settlement e contratos.
- **Blockchain:** checks-effects-interactions; pull over push; Hardhat local separado de Base.

## Consequências

**Positivas:** domínio testável; substituição de adapters sem reescrever núcleo.  
**Negativas:** mais boilerplate inicial que um CRUD anêmico.

## Alinhamento

Este ADR deve permanecer coerente com `team-manifest.json` → `project.engineering_patterns` e `.cursor/rules/architecture-baseline.mdc`.
