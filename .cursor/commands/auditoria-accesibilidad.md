# auditoria-accesibilidad — eco-bogota (orquestador)

Delegar al checklist del subrepo según scope.

## Scope

`web` | `app` | `all` (default: `all`)

**Nota:** No aplica a `api`.

## Delegación

| Scope | Archivo |
|-------|---------|
| web | [web/.cursor/commands/auditoria-accesibilidad.md](../web/.cursor/commands/auditoria-accesibilidad.md) |
| app | [app/.cursor/commands/auditoria-accesibilidad.md](../app/.cursor/commands/auditoria-accesibilidad.md) |

## Pasos

1. Resolver scope del mensaje del usuario.
2. Ejecutar checklist a11y por frontend.
3. Consolidar informe único en chat (español).

## No hacer

Commits, push, cambios de código sin pedirlo.
