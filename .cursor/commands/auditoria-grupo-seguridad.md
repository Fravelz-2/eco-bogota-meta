# auditoria-grupo-seguridad — eco-bogota (orquestador)

Auditoría de seguridad y preparación para escala (secrets, rate limiting, CORS).

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Secuencia

1. `/auditoria-seguridad` (mismo scope)
2. `/auditoria-escalabilidad` (web + api según scope; omitir app si no aplica)

## Pasos

1. Resolver scope.
2. Ejecutar checklists de cada subrepo afectado.
3. Priorizar hallazgos `crítico` y `alto` (JWT, secrets, CORS, validación).

## No hacer

Commits, push, cambios de código sin pedirlo.
