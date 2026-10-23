# auditoria-grupo-infra — eco-bogota (orquestador)

Auditoría de DevOps y escalabilidad.

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Secuencia

1. `/auditoria-devops` (mismo scope)
2. `/auditoria-escalabilidad` (web + api; app solo CI básico)

## Pasos

1. Resolver scope.
2. Revisar CI (`.github/workflows/ci.yml`), Docker/Railway (api), Vercel (web).
3. Evaluar escenario 100k usuarios: caché, CDN, Redis, rate limiting.

## No hacer

Commits, push, cambios de código sin pedirlo.
