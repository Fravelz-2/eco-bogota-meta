# Guía del piloto — 20 a 50 usuarios

**Duración:** 3–4 semanas  
**Objetivo:** Saber qué usan las personas y qué ignoran. **No añadir features** hasta tener feedback.

**Antes de empezar:** Completa todo lo de [pendientes.md](./pendientes.md) sección 1 (infraestructura).

---

**Piloto mínimo Oleada 2 (≥ 5 usuarios reales):** usa el checklist humano [ops/piloto-5-checklist.md](./ops/piloto-5-checklist.md). No seed de usuarios fake.

## Pre-requisitos

Marca cada ítem antes de reclutar:

- [ ] API online con `"database": "ok"` en `/api/v1/health`
- [ ] Web carga y el mapa muestra puntos reales
- [ ] `./scripts/pre-piloto/run-all.sh` sin errores críticos
- [ ] Flujo probado: registro → mapa → reporte → ver reporte → logout
- [ ] (Recomendado) Reset de contraseña con email funcionando
- [ ] (Si aplica) Fotos en reportes con bucket configurado
- [ ] URL estable documentada para compartir con participantes

---

## A quién reclutar

| Perfil | Cantidad | Qué quieres validar |
|--------|----------|---------------------|
| Ciudadano | 15–30 | Mapa, reportes, registro |
| Reciclador de oficio | 3–5 | Solicitud de verificación, mapa |
| Docente / colegio | 2–5 | Panel colegio, artículos |

### Canales sugeridos

- [ ] Comunidad de vecinos o edificio
- [ ] Un colegio aliado
- [ ] Redes personales (WhatsApp, sin spam)
- [ ] Evento ambiental local

---

## Cómo presentar la app (10 minutos)

1. «EcoBogotá te ayuda a encontrar dónde reciclar en Bogotá.»
2. Registro en web o app (2 min).
3. Abrir mapa → buscar un punto cerca de casa (3 min).
4. Si ven un problema ambiental: reportar con foto (3 min).
5. Ver el reporte en el panel (1 min).
6. Pregunta directa: **«¿Volverías a usarla? ¿Qué falta?»**

---

## Formulario de feedback

**Qué hacer:**

1. Crear un **Google Form** o **Typeform**.
2. Preguntas mínimas:
   - ¿Encontraste un punto útil cerca de ti?
   - ¿Reportaste algo? ¿Por qué sí o no?
   - ¿Qué mejorarías?
   - ¿Recomendarías la app? (0–10)
3. Enviar la URL al agente para enlazarla desde `/contacto` y el panel.
4. Hacer un envío de prueba y confirmar que recibes la respuesta.

- [ ] Formulario creado
- [ ] URL compartida con el equipo
- [ ] Enlace visible en la web

---

## KPIs a medir (semanas 2–4)

| Métrica | Mínimo aceptable | Bueno |
|---------|------------------|-------|
| Usuarios registrados | 20 | 50 |
| Sesiones en el mapa | 30 | 80 |
| Reportes enviados | 5 | 20 |
| Retención semana 2 | 20% | 40% |
| NPS (formulario) | 6 | 8 |

Si tienes Plausible/GA4 configurado, revisa también eventos de signup y login.

---

## Durante el piloto

### Semana 1
- Onboarding de los primeros 10 usuarios
- Resolver bloqueos técnicos rápido (WhatsApp de soporte)
- Revisar logs de Railway por errores

### Semana 2–3
- Ampliar reclutamiento hasta 20–50
- Recordar completar el formulario de feedback
- Anotar patrones: ¿usan más web o app? ¿llegan al reporte?

### Semana 4
- Cerrar reclutamiento
- Recopilar respuestas del formulario
- Reunión de retrospectiva: qué priorizar después

---

## Después del piloto

1. Leer todas las respuestas del formulario.
2. Revisar KPIs vs tabla de arriba.
3. Decidir **3 mejoras máximo** basadas en datos reales.
4. **No** saltar a IA, gamificación o Redis sin evidencia de que los usuarios lo piden.

---

## Soporte durante el piloto

Define antes de empezar:

- [ ] Canal de soporte (WhatsApp, email o formulario)
- [ ] Persona responsable de responder
- [ ] Horario de atención (ej. lun–vie 9–18h)
