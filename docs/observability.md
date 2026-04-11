# Observabilidade — Spot3 (baseline)

Estratégia inicial para logging, tracing, alertas e métricas DORA. Refinar por ambiente (Railway) em ADRs ou runbooks.

## Logging

- **Formato**: JSON estruturado em produção.
- **Campos mínimos**: `timestamp`, `level`, `service`, `trace_id`, `message`, `context` (objeto chave-valor).
- **Política**: nunca logar secrets, tokens completos ou PII desnecessária; mascarar identificadores quando possível.

## Tracing

- Adotar **OpenTelemetry** quando o scaffold de serviços estabilizar (instrumentação Fastify/Next e export para backend de traces do ambiente).
- Até lá: `trace_id` propagado em headers internos e logs correlacionados.

## Alertas (sugeridos)

| Área | Sinal | Ação |
|------|-------|------|
| Disponibilidade | Healthcheck `/health` falhando | Page/on-call conforme política |
| Erros | Taxa 5xx acima de limiar | Investigar deploy recente |
| Latência | p95 API acima de SLO | Escalar capacidade ou otimizar queries |
| Chain | Falhas repetidas de batch payout | Pausar job, revisar gas/RPC |

## DORA

Rastrear por release/deploy:

- **Deployment frequency**
- **Lead time for changes**
- **Mean time to restore (MTTR)**
- **Change failure rate**

Responsável: agente **devops** / owner de plataforma; atualizar após cada deploy relevante.

## Referências

- `.cursor/rules/devops.mdc`
- `team-manifest.json` → `workflow`
