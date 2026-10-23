# auditoria-rendimiento — eco-bogota (orquestador)

Delegar al checklist del subrepo según scope.

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Delegación

| Scope | Archivo |
|-------|---------|
| web | [web/.cursor/commands/auditoria-rendimiento.md](../web/.cursor/commands/auditoria-rendimiento.md) |
| api | [api/.cursor/commands/auditoria-rendimiento.md](../api/.cursor/commands/auditoria-rendimiento.md) |
| app | [app/.cursor/commands/auditoria-rendimiento.md](../app/.cursor/commands/auditoria-rendimiento.md) |

## Pasos

1. Resolver scope del mensaje del usuario.
2. Ejecutar build/analyze según stack.
3. Consolidar informe único en chat (español).

## No hacer

Commits, push, cambios de código sin pedirlo.
