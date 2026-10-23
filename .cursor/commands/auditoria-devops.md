# auditoria-devops — eco-bogota (orquestador)

Delegar al checklist del subrepo según scope.

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Delegación

| Scope | Archivo |
|-------|---------|
| web | [web/.cursor/commands/auditoria-devops.md](../web/.cursor/commands/auditoria-devops.md) |
| api | [api/.cursor/commands/auditoria-devops.md](../api/.cursor/commands/auditoria-devops.md) |
| app | Revisar `.github/workflows/ci.yml` en `app/` (CI Flutter; checklist mínimo en DX) |

## Pasos

1. Resolver scope del mensaje del usuario.
2. Para `app`: CI analyze/test/build apk si está en scope.
3. Consolidar informe único en chat (español).

## No hacer

Commits, push, cambios de código sin pedirlo.
