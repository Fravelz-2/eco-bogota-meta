# Presupuesto YCAF — Piloto comunitario EcoBogotá (USD 5.000)

**Última actualización:** 2026-07-07  
**Fondo de referencia:** [Youth Climate Action Fund](https://www.bloomberg.org/government-innovation/spurring-innovation-in-cities/youth-climate-action-fund/) (Bloomberg Philanthropies), convocatoria distrital Bogotá (anuncio oficial a partir del 15 de agosto de 2026).

**Nota:** Los requisitos finales de postulación los publicará la Alcaldía (Integración Social, Ambiente, Bogotá Internacional). Este documento es un **borrador de justificación** alineado con el piloto descrito en [piloto.md](./piloto.md) y con gastos típicamente elegibles en otras ciudades del mismo programa.

---

## Resumen del proyecto a financiar

| Campo | Valor |
|-------|-------|
| **Nombre** | Piloto comunitario juvenil EcoBogotá: mapa de reciclaje y reportes ambientales en barrios |
| **Duración** | 4 meses |
| **Territorio** | 2–3 localidades de Bogotá (por definir con aliado comunitario) |
| **Público** | Jóvenes 15–24 años y habitantes de los barrios piloto |
| **Problema** | Poca visibilidad de puntos de reciclaje, separación incorrecta de residuos y baja participación en reportes ambientales locales |
| **Solución** | Despliegue guiado de [EcoBogotá](https://ecobogota.vercel.app): mapa con puntos verificados, reportes con foto y talleres presenciales de separación en la fuente |

### Por qué es acción climática (no solo tecnología)

- Reduce residuos enviados a relleno al facilitar reciclaje y separación correcta.
- Fortalece la cadena de recicladores de oficio al conectar ciudadanos con puntos ECAS verificados.
- Genera datos comunitarios de problemas ambientales (basureros, puntos inactivos, contaminación) para priorizar intervención local.
- Promueve liderazgo juvenil en territorio, alineado con prioridades de residuos y participación de la agenda ambiental de Bogotá.

---

## Objetivos e indicadores de impacto

| Objetivo | Indicador | Meta |
|----------|-----------|------|
| Adopción de la herramienta | Usuarios registrados en barrios piloto | 40–50 |
| Uso del mapa | Sesiones en mapa durante el piloto | ≥ 80 |
| Participación ciudadana | Reportes ambientales enviados | ≥ 15 |
| Calidad de datos | Puntos ECAS verificados en terreno | ≥ 15 |
| Educación | Asistentes a talleres de separación | ≥ 60 |
| Satisfacción | NPS (formulario post-piloto) | ≥ 7 |

Estos KPIs coinciden con la guía de [piloto.md](./piloto.md).

---

## Presupuesto detallado — USD 5.000

Tipo de cambio de referencia para cotización interna: **USD 1 ≈ COP 4.200** (ajustar al TRM del día de postulación).

| # | Rubro | USD | % | Justificación |
|---|-------|-----|---|---------------|
| 1 | Infraestructura digital del piloto | 720 | 14,4 % | Hosting API (Railway), base de datos Postgres, almacenamiento de fotos en reportes, dominio propio y monitoreo básico durante 12 meses. Sin esto el piloto en producción no es estable. |
| 2 | Talleres comunitarios de separación (×3) | 1.350 | 27,0 % | Tres sesiones presenciales (20 personas c/u) en barrios piloto: materiales didácticos, señalización, contenedores de demostración, refrigerios modestos para asistentes. Actividad en territorio exigida por fondos similares. |
| 3 | Verificación de puntos ECAS en campo | 900 | 18,0 % | Visita y validación de ≥ 15 puntos del dataset UAESP: transporte local, tiempo de facilitadores, actualización de horarios y estado en el mapa. Impacto tangible y medible. |
| 4 | Jornada de activación juvenil (×2) | 800 | 16,0 % | Dos eventos de 2 h con demostración de la app/web, registro asistido y primeros reportes en sitio. Incluye afiches, volantes y kit básico de punto de información. |
| 5 | Comunicación y diseño local | 450 | 9,0 % | Piezas gráficas para WhatsApp, historias y material impreso del piloto; adaptación visual por localidad. Aumenta alcance sin depender solo de redes personales. |
| 6 | Apoyo a participación juvenil | 380 | 7,6 % | Transporte y refrigerio para 2–3 jóvenes co-líderes en talleres y verificaciones (no salarios). Gasto elegible en programas YCAF cuando es proporcional y no constituye la mayor parte del fondo. |
| 7 | Administración y rendición de cuentas | 400 | 8,0 % | Gastos bancarios, contabilidad básica del microproyecto y elaboración de informes exigidos por el fondo. Por debajo del tope del 15 % que aplican otras ciudades del programa. |
| | **Total** | **5.000** | **100 %** | |

---

## Desglose por rubro

### 1. Infraestructura digital — USD 720

| Concepto | USD | Detalle |
|----------|-----|---------|
| Railway (API + Postgres) | 420 | ~USD 35/mes × 12 meses; cubre periodo del piloto y estabilización posterior |
| Almacenamiento de imágenes (reportes) | 120 | Bucket S3/R2 o equivalente para fotos de reportes ambientales |
| Dominio `ecobogota.co` (o similar) | 60 | Identidad estable para convocatoria y aliados institucionales |
| Vercel (web) | 0 | Plan gratuito suficiente en fase piloto |
| Monitoreo / alertas básicas | 120 | Uptime y logs para soporte durante el piloto |
| **Subtotal** | **720** | |

**Por qué es necesario:** Hoy la API en producción depende de Postgres operativo ([pendientes.md](./pendientes.md) §1.1). El fondo permite cubrir servicios directamente ligados al proyecto.

---

### 2. Talleres comunitarios — USD 1.350

| Concepto | USD | Detalle |
|----------|-----|---------|
| Materiales didácticos (×3 talleres) | 450 | Carteleras, muestras de residuos, guías impresas A4 |
| Kit demostración separación | 300 | Bolsas, etiquetas, contenedores reutilizables |
| Refrigerio participantes (~60 personas) | 360 | ~USD 6/persona total en 3 fechas |
| Permisos / uso de salón comunal | 150 | Cuota simbólica o donación al edificio/junta |
| Imprevistos del taller | 90 | Marcadores, cinta, extensiones |
| **Subtotal** | **1.350** | |

**Por qué es necesario:** Los evaluadores del YCAF priorizan proyectos con **componente presencial** y beneficio visible en la comunidad. La plataforma sola no justifica el tope de USD 5.000; la combinación tecnología + talleres sí.

---

### 3. Verificación de puntos ECAS — USD 900

| Concepto | USD | Detalle |
|----------|-----|---------|
| Transporte (transmilenio / SITP / bicicleta) | 180 | ~15 visitas × USD 12 desplazamiento promedio |
| Tiempo de verificación (2 facilitadores) | 600 | 15 puntos × 2 h × 2 personas × ~USD 10/h (apoyo juvenil, no nómina permanente) |
| Actualización de datos en campo | 120 | Formularios, fotos geo-referenciadas, sincronización al mapa |
| **Subtotal** | **900** | |

**Dataset base:** [puntos-uaesp-ecas.csv](./datos/puntos-uaesp-ecas.csv) (47 puntos). El piloto prioriza los de las localidades elegidas.

---

### 4. Jornadas de activación — USD 800

| Concepto | USD | Detalle |
|----------|-----|---------|
| Afiches y volantes (×2 jornadas) | 280 | 200 volantes + 10 afiches por localidad |
| Punto de información (mesa, carpeta, QR) | 120 | Roll-up o banner económico reutilizable |
| Refrigerio equipo y voluntarios | 200 | 2 jornadas × equipo reducido |
| Conectividad móvil / datos | 80 | Tethering para registro asistido en sitio |
| Registro de asistencia y consentimientos | 120 | Formatos impresos, folder, bolígrafos |
| **Subtotal** | **800** | |

---

### 5. Comunicación y diseño — USD 450

| Concepto | USD | Detalle |
|----------|-----|---------|
| Plantillas redes (pack piloto) | 200 | 8–10 piezas: convocatoria taller, mapa, reporte |
| Adaptación por localidad | 150 | Variante con nombre del barrio / colegio aliado |
| Fotografía documental del proyecto | 100 | Registro visual para informe final al fondo |
| **Subtotal** | **450** | |

---

### 6. Apoyo a participación juvenil — USD 380

| Concepto | USD | Detalle |
|----------|-----|---------|
| Transporte jóvenes co-líderes | 200 | Asistencia a talleres y verificaciones |
| Refrigerio en jornadas largas | 120 | Días de campo > 4 h |
| Certificados / reconocimiento simbólico | 60 | Cartas de participación para co-líderes y asistentes |
| **Subtotal** | **380** | |

**Límite del programa:** En ciudades como Dubuque, los gastos de participación juvenil no pueden ser la mayor parte del microgrant. Aquí representan el **7,6 %** del total.

---

### 7. Administración y rendición — USD 400

| Concepto | USD | Detalle |
|----------|-----|---------|
| Gastos bancarios / transferencias | 80 | Cuenta del patrocinador fiscal |
| Contabilidad básica del proyecto | 200 | Registro de facturas y informe financiero |
| Informe final (tiempo de consolidación) | 120 | Métricas, fotos, lecciones aprendidas |
| **Subtotal** | **400** | |

---

## Cronograma de ejecución y desembolso

| Mes | Actividades principales | Rubros |
|-----|-------------------------|--------|
| **1** | Infra estable, importación de puntos, aliado comunitario, diseño | 1, 5 |
| **2** | Verificación en campo (lote 1), primera jornada de activación | 3, 4, 6 |
| **3** | Talleres 1 y 2, piloto con usuarios (20–50) | 2, 4, 6 |
| **4** | Taller 3, verificación (lote 2), cierre, informe y NPS | 2, 3, 7 |

---

## Lo que NO incluye este presupuesto

Para transparencia ante evaluadores:

- Desarrollo de software nuevo (la plataforma ya existe; el fondo financia **despliegue e impacto**, no meses de programación).
- Salarios permanentes o honorarios superiores al apoyo juvenil modesto descrito.
- Compra de equipos mayores (computadores, servidores físicos).
- Gastos político-partidistas o actividades ajenas a la acción climática local.

---

## Requisitos pendientes de la postulación (checklist)

Marcar antes de enviar el formulario oficial:

- [ ] Convocatoria Bogotá publicada y leída íntegramente
- [ ] 2–3 jóvenes (15–24) identificados como co-líderes del proyecto
- [ ] Patrocinador fiscal definido (ONG, colegio o entidad con cuenta bancaria)
- [ ] 2–3 localidades del piloto acordadas por escrito con aliado comunitario
- [ ] Carta de apoyo del aliado (junta de acción comunal, colegio o reciclador)
- [ ] Alineación explícita con prioridades ambientales distritales (residuos, participación)

---

## Variantes si el monto asignado es menor

| Monto asignado | Ajuste |
|--------------|--------|
| **USD 3.000** | 2 talleres en lugar de 3; verificar 10 puntos; 1 jornada de activación |
| **USD 2.000** | Solo 1 localidad; infra mínima 6 meses; 1 taller + verificación de 5 puntos |
| **USD 1.000** | Micro-piloto: 1 jornada + verificación de 5 puntos + infra 3 meses |

El desglose de USD 5.000 asume ambición de impacto en **varios barrios** con componente educativo fuerte; es la justificación para solicitar el **tope** del rango anunciado (USD 1.000–5.000).

---

## Documentos relacionados

- [piloto.md](./piloto.md) — KPIs y fases del piloto
- [pendientes.md](./pendientes.md) — Infraestructura previa al desembolso
- [para-ti.md](./para-ti.md) — Tareas humanas (Postgres, aliados, legal)
- [puntos-uaesp-ecas.csv](./datos/puntos-uaesp-ecas.csv) — Datos base del mapa
