# Observabilidade — Spot3

## Logging

- Formato **JSON estruturado** em serviços Node (Fastify): `timestamp`, `level`, `service`, `trace_id`, `message`, `context` (objeto chave-valor).
- Níveis: `error` para falhas de negócio e sistema; `warn` para degradations; `info` para marcos; `debug` apenas em dev.
- **Proibido** logar secrets, tokens, PII desnecessária ou payloads completos de cartão/carteira.

## Tracing

- Correlacionar requests HTTP com `trace_id` (header propagado ou gerado por request).
- Evolução: **OpenTelemetry** exportando OTLP quando o stack estiver estável no Railway (registrar ADR ao ligar).

## Alertas (baseline)

| Alerta | Condição | Canal |
|--------|-----------|--------|
| Uptime | healthcheck `/health` falha N vezes consecutivas | Pager/email (configurar no provedor) |
| Error rate | taxa 5xx > limiar por janela | Slack/email |
| Latência | p95 API acima do SLO do MVP | Slack |

Valores numéricos finos são definidos após baseline de carga.

## DORA (tracking manual inicial)

- **Deployment frequency** — registrar data de cada deploy staging/production.
- **Lead time for changes** — do merge na default branch ao deploy.
- **MTTR** — tempo entre incidente detectado e rollback/mitigação.
- **Change failure rate** — deploys seguidos de hotfix ou rollback / total de deploys.

Responsável: DevOps agent atualiza após cada deploy (Notion `Spot3 / 06 Observability` + este doc quando relevante).
