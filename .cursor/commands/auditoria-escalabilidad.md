# auditoria-escalabilidad — eco-bogota (orquestador)

Preparación para alta carga — API y CDN web.

## Scope

`web` | `api` | `all` (default: `all`)

**Nota:** No aplica a `app` de forma significativa.

## Delegación

| Scope | Archivo |
|-------|---------|
| api | [api/.cursor/commands/auditoria-escalabilidad.md](../api/.cursor/commands/auditoria-escalabilidad.md) |
| web | Complemento: CDN Vercel, caché estática, `next build` output, edge si aplica — revisar junto con [web/.cursor/commands/auditoria-rendimiento.md](../web/.cursor/commands/auditoria-rendimiento.md) y [web/.cursor/commands/auditoria-devops.md](../web/.cursor/commands/auditoria-devops.md) |

## Pasos

1. Resolver scope.
2. API: Redis, rate limit, pooling, paginación.
3. Web: CDN, caché, assets estáticos.
4. Consolidar informe (español).

## No hacer

Commits, push, cambios de código sin pedirlo.
