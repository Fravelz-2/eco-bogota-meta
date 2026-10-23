# auditoria-clean-code — eco-bogota (orquestador)

Delegar al checklist del subrepo según scope.

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Delegación

| Scope | Archivo |
|-------|---------|
| web | [web/.cursor/commands/auditoria-clean-code.md](../web/.cursor/commands/auditoria-clean-code.md) |
| api | [api/.cursor/commands/auditoria-clean-code.md](../api/.cursor/commands/auditoria-clean-code.md) |
| app | [app/.cursor/commands/auditoria-clean-code.md](../app/.cursor/commands/auditoria-clean-code.md) |

## Pasos

1. Resolver scope del mensaje del usuario.
2. Ejecutar lint/analyze/tests según cada subrepo.
3. Consolidar informe único en chat (español).

## No hacer

Commits, push, cambios de código sin pedirlo.
