# auditoria-seguridad — eco-bogota (orquestador)

Delegar al checklist del subrepo según scope.

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Delegación

| Scope | Archivo |
|-------|---------|
| web | [web/.cursor/commands/auditoria-seguridad.md](../web/.cursor/commands/auditoria-seguridad.md) |
| api | [api/.cursor/commands/auditoria-seguridad.md](../api/.cursor/commands/auditoria-seguridad.md) |
| app | [app/.cursor/commands/auditoria-seguridad.md](../app/.cursor/commands/auditoria-seguridad.md) |

## Pasos

1. Resolver scope del mensaje del usuario.
2. Priorizar API (JWT, CORS) si scope incluye `api`.
3. Consolidar informe único en chat (español).

## No hacer

Commits, push, cambios de código sin pedirlo.
