# Documentación — EcoBogotá

Documentación del monorepo **eco-bogota-meta**. El código vive en `app/`, `web/` y `api/`.

**Prioridad piloto:** web + api. Flutter = frozen no-2026 — [ADR 0001](./adr/0001-flutter-frozen-no-2026.md).

**Honestidad stack (D6):** Redis y S3/R2 son opcionales (adapters), **no desplegados por defecto** y **fuera del pitch**. El piloto corre con Postgres + driver de imágenes `local`. Ver [pendientes.md](./pendientes.md) §2 y §9.

**Challenges (ADR 0002):** retos / gamificación **no se venden** en demo hired ni README features hasta DoD mapa → reporte → moderación. Código se conserva.

### Plan 12 — Oleada 1 verify (2026-07-15)

- [x] ADR 0001 Flutter frozen presente; `app/` sin cambios de feature
- [x] D6 Redis/S3: copy meta + web + api README = opcionales, no pitch
- [x] Badge UI «Piloto cerrado» en `PublicHeader`

### Plan 12 — Oleada 2 ops (2026-07-15)

- [x] E2-1 checklist humano piloto ≥ 5 — [ops/piloto-5-checklist.md](./ops/piloto-5-checklist.md) (sin usuarios fake)
- [x] E2-3 alerta downtime / health — [ops/alerta-health.md](./ops/alerta-health.md)
- [x] E2-4 runbook storage/cola — [ops/runbook-storage-cola.md](./ops/runbook-storage-cola.md)
- [x] E2-6 plantilla métricas reports/semana — [ops/metrics-reports-week.md](./ops/metrics-reports-week.md)
- Sentry API+web → ver `api/docs/ops/sentry.md` y `web/docs/ops/sentry.md`

### Plan 12 — Oleada 3 polish (2026-07-15)

- [x] E3-1 Playwright reporte→moderar (`web/e2e/report-moderate.spec.ts`)
- [x] E3-2 Export GeoJSON/CSV — [ops/export-aliado.md](./ops/export-aliado.md)
- [x] E3-3 a11y lista + form + tabla moderación
- [x] E3-4 Guion 10 min en notes `docs/guiones-10min-hired.md` §E

## Documentos

| Documento | Para qué sirve |
|-----------|----------------|
| [**adr/0001-flutter-frozen-no-2026.md**](./adr/0001-flutter-frozen-no-2026.md) | Decisión D5: Flutter fuera del path crítico (no-2026) |
| [**adr/0002-challenges-frozen-until-pilot-dod.md**](./adr/0002-challenges-frozen-until-pilot-dod.md) | Challenges fuera del pitch hasta DoD mapa/reporte/moderación |
| [**ops/piloto-5-checklist.md**](./ops/piloto-5-checklist.md) | E2-1: piloto ≥ 5 usuarios reales (checklist humano) |
| [**ops/alerta-health.md**](./ops/alerta-health.md) | E2-3: monitor + alerta health/downtime |
| [**ops/runbook-storage-cola.md**](./ops/runbook-storage-cola.md) | E2-4: incidente storage imágenes / cola moderación |
| [**ops/metrics-reports-week.md**](./ops/metrics-reports-week.md) | E2-6: reports/semana + % approved (nota honesta) |
| [**ops/export-aliado.md**](./ops/export-aliado.md) | E3-2: export CSV + GeoJSON para aliados |
| [**pendientes.md**](./pendientes.md) | Lista de lo que falta (infra, datos, cuentas) |
| [**para-ti.md**](./para-ti.md) | **Solo tú** — Postgres, cuentas, legal, piloto |
| [**piloto.md**](./piloto.md) | Cómo ejecutar el piloto con 20–50 usuarios |
| [**presupuesto-ycaf-5000.md**](./presupuesto-ycaf-5000.md) | Borrador de justificación presupuestaria (USD 5.000, Youth Climate Action Fund) |
| [**postulacion-ycaf-checklist.md**](./postulacion-ycaf-checklist.md) | Qué necesita EcoBogotá para postularse y venderse bien ante el fondo |
| [plantilla-puntos.csv](./plantilla-puntos.csv) | Formato CSV para importar puntos |
| [datos/puntos-uaesp-ecas.csv](./datos/puntos-uaesp-ecas.csv) | 47 puntos UAESP listos para importar |

## Desarrollo local

```bash
./setup.sh          # clona subrepos
./dev.sh            # API + web
./dev.sh --postgres # + Postgres en Docker
```

## Verificación pre-piloto

```bash
./scripts/pre-piloto/run-all.sh
```
