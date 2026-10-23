# auditoria-arquitectura — eco-bogota (orquestador)

Delegar al checklist del subrepo según scope.

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Delegación

| Scope | Archivo |
|-------|---------|
| web | [web/.cursor/commands/auditoria-arquitectura.md](../web/.cursor/commands/auditoria-arquitectura.md) |
| api | [api/.cursor/commands/auditoria-arquitectura.md](../api/.cursor/commands/auditoria-arquitectura.md) |
| app | [app/.cursor/commands/auditoria-arquitectura.md](../app/.cursor/commands/auditoria-arquitectura.md) |

## Pasos

1. Resolver scope del mensaje del usuario.
2. Para cada subrepo en scope: leer su comando y ejecutar checklist.
3. Consolidar informe único en chat (español).

## No hacer

Commits, push, cambios de código sin pedirlo.
