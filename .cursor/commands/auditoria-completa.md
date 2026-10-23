# auditoria-completa — eco-bogota (orquestador)

**Auditoría total del monorepo.** Ejecuta las 13 auditorías en secuencia y genera un **plan global** priorizado en el chat.

Usar cuando quieras la visión más amplia posible del proyecto (no solo pre-deploy).

## Scope

`web` | `api` | `app` | `all` (default: `all`)

```text
/auditoria-completa
/auditoria-completa web
/auditoria-completa api
```

## Secuencia (las 13 auditorías)

Ejecutar **en orden**. Omitir pasos que no apliquen al scope (ej. `seo` solo en `web`, `api`/`base-datos` solo en `api`).

| # | Comando | Aplica a |
|---|---------|----------|
| 1 | `/auditoria-arquitectura` | web, api, app |
| 2 | `/auditoria-clean-code` | web, api, app |
| 3 | `/auditoria-seguridad` | web, api, app |
| 4 | `/auditoria-rendimiento` | web, api, app |
| 5 | `/auditoria-ux` | web, app |
| 6 | `/auditoria-accesibilidad` | web, app |
| 7 | `/auditoria-seo` | web |
| 8 | `/auditoria-api` | api |
| 9 | `/auditoria-base-datos` | api |
| 10 | `/auditoria-devops` | web, api, app |
| 11 | `/auditoria-escalabilidad` | web, api |
| 12 | `/auditoria-mantenibilidad` | web, api, app |
| 13 | `/auditoria-dx` | web, api, app |

## Pasos del agente

1. Resolver scope del mensaje del usuario.
2. Para cada fila de la tabla: leer el orquestador raíz y delegar al checklist del subrepo (`{web,api,app}/.cursor/commands/auditoria-*.md`).
3. Ejecutar comandos reales cuando aplique (`pnpm lint`, `flutter analyze`, `prisma validate`, etc.).
4. **No detenerse** ante hallazgos menores; registrar todo y seguir.
5. Al final, consolidar un único informe.

## Informe final (plan global)

Entregar en **español**, estructurado así:

### 1. Resumen ejecutivo
3–5 líneas: estado general del monorepo.

### 2. Tabla por área

| Área | Scope | Estado | Bloqueante | Hallazgos clave |
|------|-------|--------|------------|-----------------|
| Arquitectura | … | pass/warn/fail | sí/no | … |
| … (las 13 filas) | | | | |

### 3. Hallazgos por severidad
- **Crítico** / **Alto** / **Medio** / **Bajo** / **Info**

### 4. Plan de acción priorizado
- **Inmediato** (bloqueantes producción)
- **Corto plazo** (1–2 semanas)
- **Medio plazo** (1–3 meses)

### 5. Quick wins
Máximo 5 cambios de alto impacto y bajo esfuerzo.

## Relación con otros comandos

| Comando | Cuándo usarlo |
|---------|----------------|
| `/auditoria-completa` | Plan global — las 13 auditorías |
| `/auditoria-pre-lanzamiento` | Subconjunto orientado a deploy (grupos, sin arquitectura explícita) |
| `/auditoria-<nombre>` | Profundizar en un solo ámbito |

## No hacer

Commits, push, cambios de código sin pedirlo.
