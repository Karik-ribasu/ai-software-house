---
name: report-closeout
description: Fechamento — consolidar relatórios, atualizar Linear, roadmap e feature docs; remover relatórios individuais após compilação final.
---
# Report closeout

## Quando usar
Após todos os agentes concluírem uma task composta, ou no fechamento de milestone.

## Passos

1. Ler relatórios individuais em `docs/reports/` para o mesmo `<ticket-id>` ou feature.
2. Compilar `docs/reports/<quarter>-<feature>-<ticket-id>-final.md` com: resumo executivo, branch/SHAs, decisões, cobertura, pendências, arquivos alterados.
3. Opcional (política CURSOR): remover relatórios individuais após compilação.
4. Linear: mover issue para Done quando critérios atendidos; criar issues para pendências.
5. Atualizar `docs/features/<slug>.md` (status, link do relatório final) e `docs/roadmap/*.md` se feature concluída.
