# auditoria-grupo-producto — eco-bogota (orquestador)

Auditoría de experiencia de usuario, accesibilidad y SEO.

## Scope

`web` | `app` | `all` (default: `all`)

**Nota:** SEO solo aplica a `web`. Con scope `app`, ejecutar ux + accesibilidad.

## Secuencia

| Scope | Auditorías |
|-------|------------|
| web | ux → accesibilidad → seo |
| app | ux → accesibilidad |
| all | web (ux + a11y + seo) + app (ux + a11y) |

## Pasos

1. Resolver scope.
2. Delegar a `web/.cursor/commands/` y/o `app/.cursor/commands/`.
3. Informe unificado con recomendaciones visuales y de accesibilidad.

## No hacer

Commits, push, cambios de código sin pedirlo.
