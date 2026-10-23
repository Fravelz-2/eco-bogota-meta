# auditoria-grupo-calidad — eco-bogota (orquestador)

Auditoría de calidad de código y experiencia del desarrollador.

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Secuencia

Ejecutar en orden, consolidando un informe único:

1. `/auditoria-clean-code` (mismo scope)
2. `/auditoria-mantenibilidad` (mismo scope)
3. `/auditoria-dx` (mismo scope)

## Pasos

1. Resolver scope del mensaje del usuario.
2. Para cada auditoría: leer orquestador raíz y delegar a subrepos.
3. Resumen ejecutivo + hallazgos por severidad + quick wins.

## No hacer

Commits, push, cambios de código sin pedirlo.
