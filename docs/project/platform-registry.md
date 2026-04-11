# Platform Registry

## Objetivo

Inventário **público** das plataformas oficiais do Spot3 (Linear, Notion, Supabase, Railway, Render) para localização rápida de recursos — **sem secrets**.

## Recursos por plataforma

| Plataforma | Tipo | Nome | URL | ID / Ref | Ambiente | Status | Observações |
|------------|------|------|-----|----------|----------|--------|---------------|
| Linear | Project | Spot3 MVP | https://linear.app/spot3-app/project/spot3-mvp-6ca0207f2f67 | `8a97b794-a780-473c-845c-d94f7ab003f8` | n/a | active | Team `Spot3` (key `SPO`). Milestones Q0 scaffold + Q1 features. |
| Notion | Root tree | Spot3 (MCP bootstrap) | https://www.notion.so/33fe04b4c7cf81d4ae58ec7eac35081d | `33fe04b4-c7cf-81d4-ae58-ec7eac35081d` | n/a | active | Raiz + `01 Project`…`07 Deploys` + sob `05 Agent Reports`: Planning…Blocked. `notion-get-teams` segue vazio; `notion-create-pages` **sem** `parent` criou a raiz (privada no workspace). Ver `platform-registry.json` para IDs das subpáginas. |
| Supabase | Organization | spot3 | https://supabase.com/dashboard/org/xbebstwwzbdhxbebcljz | `xbebstwwzbdhxbebcljz` | n/a | active | Dois projetos na org; MVP canônico é `spot3-mvp` (us-west-1). |
| Supabase | Project | spot3-mvp | https://supabase.com/dashboard/project/nvynccpoehuomgarojpz | `nvynccpoehuomgarojpz` | us-west-1 | ACTIVE_HEALTHY | API pública: `https://nvynccpoehuomgarojpz.supabase.co`. Criado via MCP após liberação de quota. |
| Supabase | Project | Karik-ribasu's Project | https://supabase.com/dashboard/project/stsjxcdkoiixpvmyfizn | `stsjxcdkoiixpvmyfizn` | us-west-2 | ACTIVE_HEALTHY | Legado na mesma org; pausar se não for usado. |
| Railway | Project/env | staging + production (planejado) | — | — | staging / production | blocked | CLI `railway` indisponível no host do agente; instalar/login e criar projetos. |
| Render | Service | — | — | — | n/a | not-used | Padrão CURSOR.md: não usar salvo fallback documentado. |

## Campos obrigatórios

Cada entrada cobre: ferramenta, escopo de workspace, tipo de recurso, nome, URL de dashboard quando houver, IDs públicos, ambiente, status e notas operacionais.

## Próximos passos operacionais

1. **Notion:** hierarquia base criada via MCP (raiz + 01–07 + subdivisões de Agent Reports). Opcional: mover páginas para um teamspace público se `notion-get-teams` passar a listar o espaço desejado.
2. **Supabase:** `spot3-mvp` ativo — configurar `.env` com `SUPABASE_URL` + keys (só fora do git); aplicar schema/migrations quando o scaffold existir.
3. **Railway:** instalar CLI, autenticar, criar dois ambientes ou projetos distintos para staging e production; registrar IDs/URLs.

Versão estruturada para agents: `platform-registry.json`.
