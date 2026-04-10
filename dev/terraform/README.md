# Terraform — Spot3

IaC para recursos de nuvem (Railway complementar, DNS, secrets wrappers, etc.) conforme evolução do projeto.

## Estado

Bootstrap: pasta reservada; módulos a adicionar por tasks DevOps.

## Práticas

- Backends remotos para estado (S3 + DynamoDB, Terraform Cloud, etc.) — **a definir**.
- Nenhuma credencial versionada; usar variáveis de ambiente e OIDC quando possível.

Ver `.cursor/rules/devops.mdc` e `docs/observability.md`.
