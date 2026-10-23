# auditoria — eco-bogota (índice)

Punto de entrada para revisiones del monorepo. **Solo lectura** — no commits ni push.

## Sintaxis de scope

Como `/auto-commit`: añade `web`, `api`, `app` o `all` (default `all`).

```text
/auditoria-completa
/auditoria-seguridad api
/auditoria-grupo-backend api
/auditoria-pre-lanzamiento web
```

## Auditoría total (recomendado para plan global)

| Comando | Para qué sirve |
|---------|----------------|
| `/auditoria-completa` | **Las 13 auditorías en secuencia** → plan global priorizado en el chat |
| `/auditoria-pre-lanzamiento` | Subconjunto pre-deploy (grupos, más rápido) |

## Auditorías individuales (orquestadores raíz)

| Comando | Scopes | Delegación |
|---------|--------|------------|
| `/auditoria-arquitectura` | web, api, app, all | Capas y separación de responsabilidades |
| `/auditoria-clean-code` | web, api, app, all | Lint, nombres, DRY, complejidad |
| `/auditoria-seguridad` | web, api, app, all | JWT, XSS, secrets, CORS, validación |
| `/auditoria-rendimiento` | web, api, app, all | Bundle, queries, rebuilds |
| `/auditoria-ux` | web, app | UI, consistencia, navegación |
| `/auditoria-accesibilidad` | web, app | Contraste, teclado, ARIA/Semantics |
| `/auditoria-seo` | web | Metadata, sitemap, robots, OG |
| `/auditoria-api` | api | REST, HTTP codes, paginación |
| `/auditoria-base-datos` | api | Prisma, índices, migraciones |
| `/auditoria-devops` | web, api, app, all | CI, Docker, Railway, Vercel |
| `/auditoria-escalabilidad` | web, api, all | Caché, rate limit, 100k usuarios |
| `/auditoria-mantenibilidad` | web, api, app, all | README, estructura, nombres |
| `/auditoria-dx` | web, api, app, all | ESLint, Prettier, scripts, aliases |

Cada orquestador lee el checklist en `{subrepo}/.cursor/commands/auditoria-<nombre>.md`.

## Grupos

| Comando | Incluye |
|---------|---------|
| `/auditoria-grupo-calidad` | clean-code + mantenibilidad + dx |
| `/auditoria-grupo-seguridad` | seguridad + escalabilidad |
| `/auditoria-grupo-producto` | ux + accesibilidad + seo (web) / ux + a11y (app) |
| `/auditoria-grupo-backend` | api REST + base de datos + rendimiento (api) |
| `/auditoria-grupo-infra` | devops + escalabilidad |

## Pre-lanzamiento

`/auditoria-pre-lanzamiento` — ejecuta los grupos en secuencia e informe consolidado pass/warn/fail.

## Formato del informe

Chat en **español**. Severidad: `crítico` | `alto` | `medio` | `bajo` | `info`.
