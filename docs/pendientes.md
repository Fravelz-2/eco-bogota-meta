# Pendientes — EcoBogotá

**Última actualización:** 2026-07-07 (tarde)

El código del producto (web, API, app) está listo para un piloto cerrado. **Lo que falta es infraestructura, datos reales, cuentas externas y el piloto con usuarios.**

**→ Tareas solo humanas:** [para-ti.md](./para-ti.md)  
**→ Guía piloto:** [piloto.md](./piloto.md)

### Hecho por el agente (hoy)

- Scripts `scripts/pre-piloto/` restaurados (se habían borrado del repo meta).
- Smoke test prod (fase 3): CORS OK, web responde 200.
- API health responde, pero **sin DB** → registro y puntos fallan con 500.
- Fixes previos: health Railway, build Android, formato CI web/api.

### Bloqueado hasta que arregles Postgres

Import de puntos, registro en prod, `database: ok` en health, piloto real.

---

## URLs actuales (piloto)

| Servicio | URL |
|----------|-----|
| Web | `https://ecobogota.vercel.app` |
| API | `https://eco-bogota-api-production.up.railway.app/api/v1` |

**Verificar en Vercel:** `NEXT_PUBLIC_API_URL` debe ser exactamente la URL de la API (con `/api/v1`).

---

## Orden recomendado

Haz las cosas en este orden. No saltes pasos.

```text
1. Arreglar Postgres en Railway
2. Importar puntos al mapa
3. Smoke test completo
4. (Opcional) Dominio propio
5. Storage para fotos (si el piloto incluye reportes con imagen)
6. Datos de contenido (recicladores, artículos)
7. Piloto con 20–50 usuarios
```

Detalle del piloto: [piloto.md](./piloto.md)

---

## 1. Infraestructura — URGENTE (P0)

Sin esto no hay piloto.

### 1.1 Postgres en Railway

**Problema:** El servicio Postgres en Railway puede estar con deploy fallido. Sin base de datos no hay migraciones ni datos.

**Qué hacer:**

1. Entra a [Railway](https://railway.app) → proyecto `pacific-warmth`.
2. Revisa el servicio **Postgres** — si dice `Deploy failed`, reinicia o recrea el servicio.
3. Cuando Postgres esté verde, redeploy de la API:
   ```bash
   cd api && npx @railway/cli up
   ```
4. Confirma que el health responde con base de datos OK:
   ```bash
   curl -s https://eco-bogota-api-production.up.railway.app/api/v1/health
   ```
   Debe incluir `"database": "ok"`. Si no, revisa `DATABASE_URL` en las variables de Railway.

### 1.2 Importar puntos de reciclaje

**Qué tienes:** CSV con 47 puntos UAESP en `docs/datos/puntos-uaesp-ecas.csv`.

**Qué falta:** Cargarlos en la base de datos de producción.

```bash
# Opción automatizada (requiere railway ssh configurado)
./scripts/pre-piloto/import-points-railway.sh

# Opción manual dentro del contenedor Railway
cd api && npx @railway/cli ssh -- npx ts-node scripts/import-points.ts docs/datos/puntos-uaesp-ecas.csv
```

**Cómo saber que quedó bien:** Abre el mapa en la web y deben aparecer puntos en Bogotá.

### 1.3 Verificación automática

Ejecuta todos los checks:

```bash
./scripts/pre-piloto/run-all.sh
```

Corrige lo que falle antes de reclutar usuarios.

### 1.4 Checklist infra pendiente

- [ ] Postgres en Railway funcionando
- [ ] Health con `"database": "ok"`
- [ ] `NEXT_PUBLIC_API_URL` en Vercel apunta a Railway
- [ ] Puntos importados y visibles en el mapa
- [ ] `./scripts/pre-piloto/run-all.sh` sin errores críticos
- [ ] Backups de Postgres activados en Railway
- [ ] Cuenta ADMIN en prod (no usar `admin123-dev-only`)

---

## 2. Almacenamiento de fotos (P1)

**Por qué importa:** Los reportes pueden incluir foto, pero en producción las imágenes no se guardan hasta que configures un bucket.

**Qué hacer:**

**Opcional — no default del piloto ni del pitch.** Sin S3 el producto sigue vivo con `IMAGE_STORAGE_DRIVER=local`. Solo activa object storage si el piloto necesita fotos persistentes en prod.

1. Elige un proveedor: **Cloudflare R2** (recomendado, barato) o AWS S3.
2. Crea un bucket.
3. Genera credenciales (access key + secret).
4. Añade estas variables en **Railway** (nunca en el repo):
   - `IMAGE_STORAGE_DRIVER=s3`
   - `S3_BUCKET`, `S3_REGION`, `S3_ENDPOINT` (para R2)
   - `S3_PUBLIC_URL_BASE`
   - `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`
5. Prueba: sube un reporte con foto en prod y verifica que la imagen se ve en el panel.

**Si el piloto no usa fotos:** Puedes posponerlo, pero avisa a los usuarios que las fotos no se guardarán aún.

---

## 3. Email para reset de contraseña (P1)

**Por qué importa:** Sin esto, el reset de contraseña solo escribe el token en los logs del servidor.

**Qué hacer:**

1. Crea cuenta en [Resend](https://resend.com) (u otro proveedor).
2. Verifica tu dominio (SPF, DKIM) — o usa dominio de prueba de Resend para el piloto.
3. En Railway, añade:
   - `RESEND_API_KEY`
   - `PASSWORD_RESET_URL_BASE=https://ecobogota.vercel.app/restablecer-contrasena`
4. Prueba: «Olvidé mi contraseña» desde la web y confirma que llega el correo.

---

## 4. Dominio propio (P1 — opcional para piloto cerrado)

**Por qué importa:** Para marketing, tiendas de apps y URLs estables. **No bloquea** un piloto cerrado con las URLs de Vercel/Railway.

**Qué hacer:**

1. Registrar dominio (ej. `ecobogota.com`) o conseguir subdominio institucional.
2. DNS:
   - Web → Vercel (CNAME o A)
   - API → Railway (CNAME)
3. SSL (automático en Vercel/Railway).
4. Actualizar en todos lados:
   - `CORS_ORIGIN` en Railway
   - `NEXT_PUBLIC_SITE_URL` y `NEXT_PUBLIC_API_URL` en Vercel
   - `PASSWORD_RESET_URL_BASE` en Railway
   - App Flutter: `--dart-define=API_BASE_URL=https://api.tudominio.com/api/v1`
5. Repetir smoke test con las URLs nuevas.

---

## 5. Datos reales de contenido (P1)

### 5.1 Verificar puntos en terreno

- [ ] Visitar o confirmar **5 puntos al azar** del CSV (dirección, horario, que sigan operando).
- [ ] Anotar correcciones si alguno cambió.

### 5.2 Recicladores (mínimo 10)

**Por qué no lo hace el código:** Publicar teléfonos sin consentimiento es riesgo legal.

**Qué necesitas por reciclador:**

| Campo | Ejemplo |
|-------|---------|
| Nombre | María López |
| Zona | Suba, Bogotá |
| Materiales | PET, cartón, metales |
| Contacto | WhatsApp con permiso explícito |
| Consentimiento | «Autorizo publicar mis datos en EcoBogotá» (escrito) |

**Cómo cargarlos:** Panel admin o `api/scripts/import-recyclers.ts`.

### 5.3 Artículos educativos (mínimo 5)

**Por qué importa:** La sección `/aprender` necesita contenido real, no placeholders.

**Por artículo:**

- Título claro
- Resumen (2–3 líneas)
- Contenido completo (500+ palabras)
- Imagen con licencia
- Revisión de exactitud para reciclaje en Bogotá

**Cómo cargarlos:** Panel admin → artículos.

---

## 6. Legal y marca (P1)

### 6.1 Revisión legal

Existen plantillas en `/privacidad`, `/terminos` y `/cookies`. **Un abogado debe revisarlas** antes de publicación formal o tiendas de apps.

- [ ] Abogado revisa textos
- [ ] Datos del responsable del tratamiento correctos (Ley 1581 Colombia)
- [ ] Versión aprobada publicada en web
- [ ] Enlace a política desde la app

### 6.2 Contenido de marca pendiente

- [ ] URLs reales de redes sociales (hoy apuntan a placeholders)
- [ ] Enlaces Play Store / App Store (cuando existan)
- [ ] Email de contacto verificado (`contacto@...`)
- [ ] QR de descarga en landing (imagen real)

---

## 7. Monitoreo y métricas (P2 — recomendado)

No bloquea el piloto, pero sin esto vas «a ciegas».

- [ ] Cuenta **Plausible** o **GA4** → configurar ID en Vercel (`NEXT_PUBLIC_*`)
- [ ] **UptimeRobot** o **Better Stack** vigilando `/api/v1/health` — guía: [ops/alerta-health.md](./ops/alerta-health.md)
- [ ] **Sentry** DSN en Railway (API) + Vercel (web) — wiring listo; ver `api/docs/ops/sentry.md` y `web/docs/ops/sentry.md`
- [ ] Prueba de carga ligera: `./scripts/pre-piloto/phase6-load.sh`

---

## 8. Piloto con usuarios (P1)

Ver guía completa: [piloto.md](./piloto.md)

Resumen:

- [ ] Infraestructura verde (sección 1)
- [ ] Formulario de feedback (Google Form / Typeform)
- [ ] Reclutar 20–50 personas (ciudadanos, 3–5 recicladores, 2–5 docentes)
- [ ] 3–4 semanas de uso + recoger feedback
- [ ] Medir KPIs: registros, sesiones en mapa, reportes, retención, NPS

---

## 9. No hacer aún (post-piloto)

Pospuesto hasta tener feedback de usuarios reales:

| Tema | Por qué esperar |
|------|-----------------|
| Google Vision (clasificador IA) | Costo y complejidad sin validar uso |
| Gamificación / challenges (retos, ecoPoints) | **Congelado en narrativa (ADR 0002)** — código se conserva; fuera del pitch hired y de listas de features hasta DoD mapa → reporte → moderación. Luego: reglas con datos reales |
| Redis / PostGIS | Opcional; **no desplegado por defecto**; no vender en pitch (D6). Solo si hay problemas de escala medidos |
| Publicación en Play Store / App Store | Tras piloto + legal + dominio |
| Modo colegio en app | Requiere colegios aliados |
| Notificaciones push | Requiere Firebase y uso validado |

---

## Referencia técnica rápida

### Variables API en Railway (`api/.env.example`)

| Variable | Obligatoria | Notas |
|----------|-------------|-------|
| `DATABASE_URL` | Sí | Postgres de Railway |
| `JWT_SECRET` | Sí | Mín. 32 caracteres, distinto a dev |
| `JWT_EXPIRES_IN` | Sí | Ej. `7d` |
| `CORS_ORIGIN` | Sí | URL exacta de la web, sin `/` final |
| `PORT` | Sí | `3001` |
| `RESEND_API_KEY` | Para reset | Sin key → token solo en logs |
| `PASSWORD_RESET_URL_BASE` | Para reset | Web + `/restablecer-contrasena` |
| `IMAGE_STORAGE_DRIVER` + `S3_*` | Para fotos | Ver sección 2 |

### Variables Web en Vercel (`web/.env.example`)

| Variable | Valor piloto |
|----------|--------------|
| `NEXT_PUBLIC_SITE_URL` | `https://ecobogota.vercel.app` |
| `NEXT_PUBLIC_API_URL` | `https://eco-bogota-api-production.up.railway.app/api/v1` |

### Desarrollo local

```bash
./dev.sh              # API + web
./dev.sh --postgres   # + Postgres en Docker
```

### Datos

- Puntos UAESP: `docs/datos/puntos-uaesp-ecas.csv`
- Plantilla CSV: `docs/plantilla-puntos.csv`
- Regenerar CSV: `python3 scripts/ecas-to-import-csv.py ...`
