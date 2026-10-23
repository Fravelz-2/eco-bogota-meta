# Métrica reports/semana + % approved — plantilla honesta (E2-6)

**Propósito:** evidenciar consecuencia real del piloto sin inventar números.

**Definiciones**

| Término | Definición en EcoBogotá |
|---------|-------------------------|
| Report creado | fila `Report` con `createdAt` en la ventana |
| Approved | `status = RESOLVED` (aparece en mapa público) |
| Rejected | `status = REJECTED` |
| Pending / in review | `PENDING` o `IN_REVIEW` |
| % approved | `approved / created` en la **misma** ventana (no acumulado histórico mezclado) |

Si `created = 0` → escribir **«sin datos — piloto no iniciado»**, no `0%` ni “N/A maquillado”.

---

## Plantilla semanal (copiar una fila por semana)

| Semana (UTC) | Desde | Hasta | Creados | Approved | Rejected | Pending | % approved | Fuente | Notas |
|--------------|-------|-------|---------|----------|----------|---------|------------|--------|-------|
| W__ | YYYY-MM-DD | YYYY-MM-DD | | | | | | SQL / admin | |
| W__ | | | | | | | | | |

**% approved** = `round(100 * approved / created, 1)` solo si `created > 0`.

---

## Cómo obtener los números (SQL Postgres)

Ventana ejemplo: últimos 7 días.

```sql
SELECT
  COUNT(*) FILTER (WHERE TRUE) AS created,
  COUNT(*) FILTER (WHERE status = 'RESOLVED') AS approved,
  COUNT(*) FILTER (WHERE status = 'REJECTED') AS rejected,
  COUNT(*) FILTER (WHERE status IN ('PENDING', 'IN_REVIEW')) AS pending
FROM "Report"
WHERE "createdAt" >= NOW() - INTERVAL '7 days';
```

O filtrar por rango fijo:

```sql
WHERE "createdAt" >= TIMESTAMPTZ '2026-07-14'
  AND "createdAt" <  TIMESTAMPTZ '2026-07-21';
```

Alternativa UI: admin reportes + conteo manual si el volumen del piloto es &lt; 20 (válido y documentable).

---

## Nota de honestidad (pegar en scorecard / guía)

> Hasta que el piloto humano E2-1 tenga ≥ 5 usuarios y moderación real, la métrica reports/semana es **plantilla vacía**. No se inventan series temporales ni se usan seeds de reportes como “uso”.

Estado al crear este doc (2026-07-15): **sin serie publicada** — pendiente primera semana de piloto real.
