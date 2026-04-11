# ADR-001: Stack baseline Spot3

**Data**: 2026-04-10  
**Status**: Accepted

## Contexto

O Spot3 (PROJECT.md) exige separação entre execução off-chain em tempo real e liquidação on-chain em lote, com custódia em contrato e espelhamento no backend. O repositório adota a **STACK FIXA** definida em CURSOR.md para evitar deriva tecnológica.

## Decisão

Adotar como baseline:

- **Linguagem**: TypeScript estrito (backend e frontend).
- **Backend HTTP**: Fastify (`dev/server-core`).
- **Dados / BaaS**: Supabase (PostgreSQL gerenciado; Auth, Storage, Realtime conforme adoção no MVP).
- **Frontend**: Next.js (`dev/webapp`).
- **Contratos**: Solidity; **Hardhat** para desenvolvimento local e testes (unitários + integração); **Base** como L2 de produção.
- **Hospedagem**: Railway.
- **CI/CD**: GitHub Actions; **Docker** para empacotamento; **Terraform** em `dev/terraform` para IaC.

Complementos (ORM/camada de dados sobre Supabase, filas, cache) **não** substituem esta baseline; devem ser registrados em ADRs futuros quando adotados.

## Consequências

**Positivas**:

- Stack coerente com equipe full-stack TypeScript e deploy containerizado.
- Supabase acelera auth e dados; Hardhat/Base alinham dev local e produção L2.

**Negativas**:

- Acoplamento a ecossistema Supabase e Base exige disciplina de secrets e RLS.
- Manter dois ambientes chain (Hardhat vs Base) adiciona overhead de configuração e verificação.
