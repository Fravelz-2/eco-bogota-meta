# auditoria-dx — eco-bogota (orquestador)

Delegar al checklist del subrepo según scope.

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Delegación

| Scope | Archivo |
|-------|---------|
| web | [web/.cursor/commands/auditoria-dx.md](../web/.cursor/commands/auditoria-dx.md) |
| api | [api/.cursor/commands/auditoria-dx.md](../api/.cursor/commands/auditoria-dx.md) |
| app | [app/.cursor/commands/auditoria-dx.md](../app/.cursor/commands/auditoria-dx.md) |

## Pasos

1. Resolver scope del mensaje del usuario.
2. Ejecutar lint/format/analyze por stack.
3. Consolidar informe único en chat (español).

## No hacer

Commits, push, cambios de código sin pedirlo.
