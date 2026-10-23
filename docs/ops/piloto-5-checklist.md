# Piloto cerrado ≥ 5 usuarios — checklist humano (E2-1)

**Ticket:** E2-1  
**Regla:** usuarios **reales**. Prohibido inventar cuentas, seed de “ciudadanos piloto” o reportes fake para cerrar el ticket.

Este archivo es el **instrumento** del piloto mínimo. El agente de código **no** marca casillas de usuarios; solo deja el proceso listo.

---

## Preflight (técnico — ya debe estar verde)

- [ ] API prod: `GET /api/v1/health` → `"status":"ok"` y `"database":"ok"`
- [ ] Web: mapa carga puntos; flujo reporte + foto funciona
- [ ] Admin: cola de moderación approve / reject con motivo
- [ ] Canal de soporte definido (WhatsApp / email)
- [ ] Formulario de feedback creado (ver [piloto.md](../piloto.md))

---

## Reclutamiento (humano)

Objetivo: **≥ 5 personas distintas** que:

1. Se registran en la web.
2. Abren el mapa al menos una vez.
3. Idealmente envían **≥ 1 reporte** (foto + ubicación) o dejan feedback escrito de por qué no reportaron.

| # | Nombre / alias | Canal | Fecha registro | ¿Reporte? | ¿Moderado? | Notas |
|---|----------------|-------|----------------|-----------|------------|-------|
| 1 | | | | | | |
| 2 | | | | | | |
| 3 | | | | | | |
| 4 | | | | | | |
| 5 | | | | | | |

*Opcional filas 6+ si el piloto crece.*

---

## Moderación real

Para cada reporte del piloto:

- [ ] Aparece en `/admin/reportes` como `PENDING`
- [ ] Se **aprueba** (`RESOLVED`) o **rechaza** (`REJECTED` + motivo)
- [ ] Si aprobado: visible en mapa público
- [ ] Si rechazado: **no** aparece en mapa público

Registrar IDs o capturas en la carpeta de evidencias del piloto (fuera del repo o path privado). **No** subir PII (fotos de caras, direcciones exactas de domicilio) al git público.

---

## Evidencia mínima para cerrar E2-1

| Evidencia | Dónde |
|-----------|--------|
| Tabla de 5 usuarios llenada | este archivo (local / nota privada OK) |
| ≥ 1 ciclo moderación documentado | nota + ID reporte o screenshot admin |
| Feedback (form o WhatsApp) | link o resumen sin PII |

**No cuenta como cierre:** seed de usuarios, scripts de carga, o “5 cuentas de prueba del founder”.

---

## Estado

| Campo | Valor |
|-------|--------|
| Checklist docs | listo (2026-07-15) |
| Piloto humano ≥ 5 | **pendiente** — ejecutar fuera del agente |
| Fecha cierre real | _TBD_ |
