# Runbook — storage de imágenes + cola de moderación (E2-4)

**Alcance:** reportes con foto (`IMAGE_STORAGE_DRIVER`) y cola admin de reportes (`PENDING` → `RESOLVED` / `REJECTED`).  
**Fuera de alcance:** Redis (solo throttle opcional D6), Flutter, challenges.

---

## Síntomas

| Síntoma | Hipótesis |
|---------|-----------|
| Crear reporte → 500 / timeout | Storage falla (disco local o S3/R2) o DB |
| Foto no se ve en admin | URL pública mal formada / CDN / static `/uploads` |
| Mapa sin reportes nuevos | Cola sin moderar o todos `REJECTED` |
| Admin no puede approve/reject | Authz / JWT / rol no ADMIN |
| Cuota diaria | `QUOTA_REPORTS_DAILY` agotada |

---

## 1. Health y API

```bash
curl -sS https://eco-bogota-api-production.up.railway.app/api/v1/health
```

- `"database":"error"` o HTTP **503** → Postgres / `DATABASE_URL` (Railway Variables). No es storage.
- `"status":"ok"` → seguir con storage o cola.

Logs Railway → servicio `eco-bogota-api` → filtrar `report`, `S3`, `ENOENT`, `AccessDenied`.

---

## 2. Storage de imágenes

Default piloto: `IMAGE_STORAGE_DRIVER=local` (disco del contenedor).  
Opcional D6: `s3` (R2/AWS) — **no** pitch; solo si está configurado.

### Local

1. Confirmar variable `IMAGE_STORAGE_DRIVER=local` (o ausente).
2. En prod ephemeral, **local pierde archivos al redeploy** → si el piloto necesita fotos persistentes, migrar a `s3` o volumen.
3. Dev: archivos bajo `api/uploads/`; servidos en `/uploads/...` si no es producción s3.

### S3 / R2

Checklist env (ver `api/.env.example`):

- `IMAGE_STORAGE_DRIVER=s3`
- `S3_BUCKET`, `S3_PUBLIC_URL_BASE`
- `S3_ENDPOINT` / `S3_REGION` si R2
- `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY`

Prueba: subir un reporte de prueba; abrir `imageUrl` en navegador (200 + imagen).

Fallos comunes: bucket privado sin URL pública; `S3_PUBLIC_URL_BASE` con trailing slash inconsistente; credenciales rotadas.

---

## 3. Cola de moderación

Flujo: ciudadano crea → `PENDING` → admin `/admin/reportes` → `RESOLVED` (mapa público) o `REJECTED` + motivo.

1. Login admin (seed: `admin@ecobogota.gov.co` solo si se conoce el password de prod — **no** usar default en prod).
2. Filtrar `PENDING`.
3. Si vacío pero usuarios reportan: mirar API `GET /api/v1/reports?status=PENDING` con token admin; posible bug de filtro UI.
4. Approve: debe aparecer en mapa público (`findPublicMap` solo `RESOLVED`).
5. Reject sin motivo → API 400 (esperado).

Backlog alto: priorizar ILLEGAL_DUMP / HAZARDOUS_WASTE; responder por canal de soporte del piloto.

---

## 4. Mitigación rápida

| Problema | Acción |
|----------|--------|
| Fotos rotas tras deploy (local) | Comunicar a usuarios; planear S3 o no prometer persistencia |
| S3 AccessDenied | Rotar keys; revisar policy PutObject + lectura pública del prefix |
| Cola atascada | Moderación manual 15 min; documentar en checklist piloto |
| API 503 health | Restaurar Postgres; no tocar storage hasta health ok |

---

## 5. Postmortem mínimo (1 página)

Tras incidente: fecha, síntoma, causa, fix, ¿hubo pérdida de fotos?, seguimiento.

Ver también: [alerta-health.md](./alerta-health.md), [pendientes.md](../pendientes.md) §2 storage.
