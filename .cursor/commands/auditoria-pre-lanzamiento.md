# auditoria-pre-lanzamiento — eco-bogota (orquestador)

Checklist orientado a deploy (grupos). Para las **13 auditorías** y plan global, usar `/auditoria-completa`.

## Scope

`web` | `api` | `app` | `all` (default: `all`)

## Secuencia

Ejecutar en orden (omitir pasos que no apliquen al scope):

1. `/auditoria-grupo-calidad`
2. `/auditoria-grupo-seguridad`
3. `/auditoria-rendimiento`
4. `/auditoria-grupo-producto` — si scope incluye `web` o `app`
5. `/auditoria-grupo-backend` — si scope incluye `api`
6. `/auditoria-grupo-infra`

## Informe final

Tabla consolidada:

| Área | Estado | Bloqueante |
|------|--------|------------|
| Calidad | pass/warn/fail | sí/no |
| Seguridad | pass/warn/fail | sí/no |
| Rendimiento | pass/warn/fail | sí/no |
| Producto | pass/warn/fail | sí/no |
| Backend | pass/warn/fail | sí/no |
| Infra | pass/warn/fail | sí/no |

Listar bloqueantes de producción y quick wins prioritarios.

## No hacer

Commits, push, cambios de código sin pedirlo.
