# ADR-001: Stack fixa Spot3

**Data:** 2026-04-11  
**Status:** Accepted

## Contexto

O Spot3 precisa de baixa latência off-chain, custódia on-chain seletiva e pipelines reprodutíveis. A stack foi congelada em `CURSOR.md` para evitar deriva por preferência.

## Decisão

Adotar **obrigatoriamente**:

- TypeScript strict (backend e frontend)
- **Fastify** (HTTP)
- **Supabase** (PostgreSQL + BaaS conforme MVP)
- **Next.js** (web)
- **Solidity + Hardhat** (dev/test) e **Base** (produção L2)
- **Railway** (deploy)
- **GitHub Actions + Docker + Terraform** (CI/CD e IaC)

## Consequências

**Positivas:** contratos claros para hiring/agents; tooling alinhado; deploy homogêneo.  
**Negativas:** trocar peça central exige novo ADR e migração explícita.
