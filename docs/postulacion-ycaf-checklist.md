# Postulación YCAF — qué necesita EcoBogotá para postularse y venderse bien

**Última actualización:** 2026-07-07

Guía práctica para que la web y el proyecto encajen ante el [Youth Climate Action Fund](https://www.bloomberg.org/government-innovation/spurring-innovation-in-cities/youth-climate-action-fund/) (convocatoria distrital Bogotá, anuncio oficial a partir del 15 de agosto de 2026).

**Documentos relacionados:**

- [presupuesto-ycaf-5000.md](./presupuesto-ycaf-5000.md) — justificación del presupuesto
- [piloto.md](./piloto.md) — ejecución del piloto con usuarios
- [pendientes.md](./pendientes.md) — infra y tareas técnicas
- [para-ti.md](./para-ti.md) — tareas solo humanas

---

Los jurados no compran una app: compran **impacto climático juvenil en territorio** con una herramienta que lo haga posible.

---

## 1. Lo que te descalifica si falla (credibilidad mínima)

Si alguien abre `ecobogota.vercel.app` y la web no funciona, el resto no importa.

| Prioridad | Qué | Por qué |
|-----------|-----|---------|
| P0 | Postgres operativo + mapa con puntos reales | Sin esto: registro falla, mapa vacío, cero confianza |
| P0 | Flujo completo: registro → mapa → reporte → ver reporte | Es la demo de 2 minutos que harás en la postulación |
| P1 | Fotos en reportes (R2/storage) | «Reportar problemas ambientales» suena hueco sin evidencia visual |
| P1 | Email de contacto real, no placeholder | Evaluadores y aliados necesitan hablar contigo |
| P2 | Dominio propio (`ecobogota.co`) | No obligatorio, pero suma seriedad frente a `.vercel.app` |

**Bloqueador actual:** Postgres en Railway. Hasta resolverlo, la web no se puede «vender». Ver [pendientes.md](./pendientes.md) §1.1 y [para-ti.md](./para-ti.md) §1.

---

## 2. Cómo reposicionar la web para este fondo

**Error típico:** presentar *«hice una plataforma de reciclaje»*.

**Lo que vende:** *«piloto juvenil en barrios X que usa EcoBogotá para…»*.

La web debería contar esta historia en 10 segundos:

> **Problema:** en Bogotá no sabemos dónde reciclar ni reportamos basureros a tiempo.
> **Acción:** jóvenes lideran talleres + verificación de puntos + ciudadanía usando el mapa.
> **Impacto:** X puntos verificados, X reportes, X personas educadas.

### Páginas o secciones que ayudan

No hace falta rediseñar todo; sí tener contenido que un evaluador entienda sin que le expliques:

1. **Landing clara** — una frase + 3 bullets (mapa, reportar, aprender), sin jerga técnica.
2. **«El proyecto» / «Piloto 2026»** — qué barrios, cuántos meses, quién lidera, qué se mide.
3. **Impacto esperado** — tabla con KPIs (ver [presupuesto-ycaf-5000.md](./presupuesto-ycaf-5000.md)).
4. **Aliados** — logo o nombre del colegio, reciclador, junta de acción comunal (aunque sea uno).
5. **Contacto serio** — email, formulario, WhatsApp de proyecto (no personal si puedes evitarlo).
6. **/aprender con artículos reales** — 5 textos sobre separación en Bogotá ([articulos-borrador.md](./datos/articulos-borrador.md)).
7. **Testimonio o foto de campo** — aunque sea de una visita a un punto ECAS; prueba de que no es solo pantalla.

---

## 3. Lo institucional (sin esto la postulación formal suele trabarse)

| Pieza | Qué hacer |
|-------|-----------|
| 2–3 jóvenes co-líderes (15–24) | Buscar 1 docente + 1 estudiante, o 1 reciclador joven |
| Patrocinador fiscal | Colegio, ONG ambiental o fundación pequeña con cuenta bancaria |
| Carta de apoyo | Pedir a junta de acción comunal o colegio aliado |
| Alineación con agenda de Bogotá | Mencionar residuos, ECAS, participación ciudadana, UAESP |

La web puede mostrar **«Proyecto en alianza con [X]»** — eso vende más que «proyecto individual».

---

## 4. Lo que hace que te elijan para USD 5.000 y no USD 1.000

Los evaluadores del YCAF (basado en ciudades del mismo programa) suelen puntuar:

| Criterio | Cómo lo demuestra EcoBogotá |
|----------|----------------------------|
| Problema local claro | «En [barrio] no hay info actualizada de dónde llevar reciclables» |
| Solución nueva en ese territorio | Piloto en 2–3 localidades, no «lanzar la app en general» |
| Liderazgo juvenil real | Nombres y roles de 2–3 jóvenes en la web y el formulario |
| Impacto medible | KPIs: usuarios, reportes, puntos verificados, asistentes a talleres |
| Componente en territorio | Talleres + verificación en campo (27 %+ del presupuesto) |
| Viabilidad | Producto ya construido + cronograma de 4 meses creíble |
| Justicia ambiental | Barrios con menos acceso a info de reciclaje o más contaminación |
| Sostenibilidad post-fondo | La plataforma sigue viva después del piloto |

**Venderse bien** = mostrar que el dinero se convierte en **hechos concretos**, no en «seguir programando».

---

## 5. Evidencia que conviene acumular ya

Aunque el fondo abra en agosto, esto diferencia la postulación:

- [ ] **5–15 puntos verificados en terreno** con foto y fecha
- [ ] **Screenshots** del mapa funcionando con datos reales
- [ ] **1 mini-piloto** con 5–10 personas (vecinos, familia, un salón de clase)
- [ ] **1–2 reportes ambientales reales** publicados en la plataforma
- [ ] **Formulario NPS** enlazado desde `/contacto`
- [ ] **Carpeta de fotos** del proyecto (taller, visita a ECAS, mapa en celular)

En la postulación, un PDF de 2 páginas con fotos pesa más que 50 pantallazos de código.

---

## 6. Narrativa en una frase (para web y formulario)

Plantilla:

> *«EcoBogotá es una herramienta ciudadana para encontrar dónde reciclar y reportar problemas ambientales. Con el Youth Climate Action Fund, jóvenes de [localidades] liderarán un piloto de 4 meses: verificación de puntos ECAS, talleres de separación en la fuente y activación comunitaria del mapa, con meta de 50 usuarios y 15 reportes ambientales.»*

Corta, concreta, con números y territorio.

---

## 7. Qué NO necesitas para postular bien

Para no perder tiempo:

- No necesitas miles de usuarios ni app en Play Store con reviews.
- No necesitas IA, gamificación ni features nuevas.
- No necesitas ser ONG constituida tú solo (puede ser el aliado).
- No necesitas cubrir toda Bogotá; **2 barrios bien elegidos** venden mejor que «toda la ciudad».

---

## Checklist resumido: listo para postular y vender

### Técnico

- [ ] Web carga, mapa con puntos, registro y reportes OK en prod
- [ ] Al menos 5 puntos verificados en campo
- [ ] 5 artículos en `/aprender`
- [ ] Contacto y redes reales (no placeholders)

### Narrativa

- [ ] Landing que explica problema → solución → impacto en 30 s
- [ ] Página o sección «Piloto / Proyecto» con KPIs y cronograma
- [ ] Presupuesto USD 5.000 justificado ([presupuesto-ycaf-5000.md](./presupuesto-ycaf-5000.md))

### Institucional

- [ ] 2–3 jóvenes co-líderes identificados
- [ ] 1 aliado con carta de apoyo
- [ ] Patrocinador fiscal acordado

### Tracción

- [ ] Mini-piloto con 5–10 usuarios y 1–2 reportes reales
- [ ] Fotos y métricas documentadas
- [ ] Formulario de feedback / NPS activo

---

## Orden recomendado (próximas semanas)

1. **Arreglar Postgres** → demo funcional.
2. **Importar puntos + verificar 5 en terreno** → mapa creíble.
3. **Contacto, legal básico, artículos** → web se ve seria.
4. **Conseguir 1 aliado** (colegio o junta de acción comunal).
5. **Mini-piloto de 10 personas** → historias para contar.
6. **Ajustar landing** con narrativa de piloto juvenil, no de startup.
7. **Agosto:** leer convocatoria oficial y adaptar el borrador de presupuesto.

---

## Próximo paso en producto (opcional)

Crear una página `/proyecto` o sección en la landing con la narrativa del piloto y los KPIs, lista para cuando un evaluador entre a la web.
