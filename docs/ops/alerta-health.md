# Alerta API downtime / healthcheck fail (E2-3)

**Endpoint:** `GET https://eco-bogota-api-production.up.railway.app/api/v1/health`

**Respuesta sana (HTTP 200):**

```json
{ "status": "ok", "service": "eco-bogota-api", "database": "ok" }
```

**Respuesta degradada (HTTP 503):** proceso vivo pero DB no responde → `"status":"degraded"`, `"database":"error"`.

**Downtime:** timeout / connection refused / 5xx distinto de health → mismo tratamiento de alerta.

---

## Monitor recomendado (uno basta)

### Opción A — UptimeRobot (gratis)

1. New Monitor → **HTTPS**.
2. URL: `https://eco-bogota-api-production.up.railway.app/api/v1/health`
3. Interval: **5 min**.
4. Keyword (opcional): `"database":"ok"` **o** esperar HTTP 200 (el endpoint ya responde 503 si la DB falla).
5. Alert contacts: email / Telegram del operador.

### Opción B — Better Stack / Checkly / Railway HTTP check

Misma URL; alertar si status ≠ 200 o latency > 10s durante 2 checks consecutivos.

---

## Criterio de alerta

| Condición | Severidad | Acción inicial |
|-----------|-----------|----------------|
| 2 fallos seguidos o 503 | P1 | Ver [runbook-storage-cola.md](./runbook-storage-cola.md) §API + Railway logs |
| Solo latency alta | P2 | Revisar cold start / Postgres Railway |
| Keyword sin `"database":"ok"` | P1 | Postgres down o `DATABASE_URL` rota |

---

## Verificación (una vez)

1. Crear el monitor.
2. Forzar fallo simulado (pausa Postgres en staging **o** temporalmente keyword incorrecta) y confirmar que llega el aviso.
3. Anotar fecha + tool usado abajo.

| Campo | Valor |
|-------|--------|
| Tool | _TBD (UptimeRobot / Better Stack / …)_ |
| Monitor ID / URL | _TBD_ |
| Primera alerta de prueba | _TBD_ |
| Operador | _TBD_ |

**Estado docs:** listo 2026-07-15. **Monitor real en la cuenta del operador:** pendiente hasta configurar DSN/cuenta (humano).
