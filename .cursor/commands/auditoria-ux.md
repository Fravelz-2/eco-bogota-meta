# auditoria-ux — eco-bogota (orquestador)

Delegar al checklist del subrepo según scope.

## Scope

`web` | `app` | `all` (default: `all`)

**Nota:** UX no aplica a `api`. Si scope es `api`, avisar y omitir.

## Delegación

| Scope | Archivo |
|-------|---------|
| web | [web/.cursor/commands/auditoria-ux.md](../web/.cursor/commands/auditoria-ux.md) |
| app | [app/.cursor/commands/auditoria-ux.md](../app/.cursor/commands/auditoria-ux.md) |

## Pasos

1. Resolver scope del mensaje del usuario.
2. Ejecutar checklist de cada frontend en scope.
3. Consolidar informe único en chat (español).

## No hacer

Commits, push, cambios de código sin pedirlo.
