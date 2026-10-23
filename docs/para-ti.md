# Solo tú — tareas humanas

Lo que el agente **no puede** hacer (cuentas, dinero, terreno, legal, Railway dashboard crítico).

**Bloqueador actual:** Postgres en Railway está en `Deploy failed · 0/1 running`. Hasta arreglarlo, no hay registro, puntos ni reportes en prod.

---

## 1. Arreglar Postgres en Railway — URGENTE (~15–30 min)

1. Entra a [railway.app](https://railway.app) → proyecto **pacific-warmth**.
2. Clic en el servicio **Postgres** (no la API).
3. Pestaña **Deployments** → abre el deploy fallido y lee el log.
   - Error visto antes: `collation-refresh: Permission denied` → luego `Stopping Container`.
4. Prueba en este orden:
   - **Redeploy** del servicio Postgres.
   - Si sigue fallando: **Settings** → revisar que el volumen `postgres-volume` esté montado.
   - Si sigue fallando: crear **nuevo** servicio Postgres, copiar `DATABASE_URL` al servicio **eco-bogota-api** (Variables → referencia al nuevo Postgres), y redeploy API.
5. Cuando Postgres muestre **1/1 running**, redeploy **eco-bogota-api**.
6. Verifica:
   ```bash
   curl -s https://eco-bogota-api-production.up.railway.app/api/v1/health
   ```
   Objetivo: `"database": "ok"`.

**Cuando esté verde**, avisa al agente o ejecuta tú:
```bash
./scripts/pre-piloto/import-points-railway.sh
```

---

## 2. Cuentas y credenciales (~1–2 h total)

| Tarea | Qué hacer | Variables |
|-------|-----------|-----------|
| **Resend** (email reset) | [resend.com](https://resend.com) → API key | `RESEND_API_KEY`, `PASSWORD_RESET_URL_BASE` en Railway |
| **Cloudflare R2** (fotos) | Bucket + access key | `IMAGE_STORAGE_DRIVER=s3`, `S3_*`, `AWS_*` en Railway |
| **Plausible o GA4** (métricas) | Crear propiedad | `NEXT_PUBLIC_ANALYTICS_ID` en Vercel |
| **UptimeRobot** (opcional) | Monitor en `/api/v1/health` | — |

Sin Resend: el reset de contraseña no envía correos (solo logs).  
Sin R2: las fotos de reportes no se guardan en prod.

---

## 3. Dominio propio — opcional para piloto (~30 min)

Solo si quieres URL bonita antes del piloto abierto. Con `ecobogota.vercel.app` + Railway URL basta para piloto cerrado.

- Registrar `ecobogota.com` (o subdominio institucional).
- DNS web → Vercel, API → Railway.
- Actualizar `CORS_ORIGIN`, `NEXT_PUBLIC_*`, build app con `API_BASE_URL`.

---

## 4. Datos reales (~varios días)

### Puntos en terreno
- Visitar o confirmar **5 puntos** del CSV `docs/datos/puntos-uaesp-ecas.csv`.
- Anotar si alguno cambió de dirección/horario.

### Recicladores (mínimo 10)
Necesitas consentimiento escrito para publicar teléfono/WhatsApp.  
Cargar en panel admin o con `api/scripts/import-recyclers.ts`.

### Artículos educativos (mínimo 5)
Borrador de títulos en `docs/datos/articulos-borrador.md` (puedes copiar al admin).  
Revisa exactitud para Bogotá antes de publicar.

---

## 5. Legal y marca (~1–2 h + abogado)

- [ ] Abogado revisa `/privacidad`, `/terminos`, `/cookies`.
- [ ] URLs reales de redes sociales (hoy son placeholders).
- [ ] Email de contacto real verificado.
- [ ] QR de descarga en landing (imagen real).

---

## 6. Piloto con usuarios (~3–4 semanas)

### Formulario de feedback (Google Form)

Crea un formulario con estas preguntas:

1. ¿Encontraste un punto de reciclaje útil cerca de ti? (Sí / No / No busqué)
2. ¿Reportaste algún problema ambiental? (Sí / No)
3. Si no reportaste, ¿por qué?
4. ¿Qué mejorarías de la app o la web?
5. Del 0 al 10, ¿recomendarías EcoBogotá? (NPS)
6. ¿Usaste más la web o la app móvil?

Envía la URL al agente para enlazarla en `/contacto`.

### Reclutamiento
- 15–30 ciudadanos, 3–5 recicladores, 2–5 docentes.
- Canales: vecinos, un colegio, WhatsApp personal, evento ambiental.

Guía completa: [piloto.md](./piloto.md)

---

## 7. Backups Postgres (5 min)

Railway → Postgres → **Backups** → activar backups automáticos.

---

## Checklist rápido

```
[ ] Postgres 1/1 running
[ ] health con database: ok
[ ] Puntos importados (agente o tú tras Postgres)
[ ] Resend configurado (si quieres reset por email)
[ ] R2 configurado (si piloto con fotos)
[ ] 5 puntos verificados en terreno
[ ] Formulario feedback creado
[ ] Reclutar primeros 10 usuarios
```
