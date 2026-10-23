# ADR 0002 — Challenges / gamification out of hired narrative until pilot DoD

**Status:** Accepted  
**Date:** 2026-07-15  
**Decision:** Challenges (retos, ecoPoints, gamificación) stay in code but are **not** sold in the hired demo pitch or README feature lists until the web+API pilot DoD is green.

## Context

The API and clients already contain challenge models, endpoints, and UI hooks
(`Challenge`, `UserChallenge`, ecoPoints, “retos”). Promoting them in the hired
demo or as current product features distracts from the critical path:
**map → report → moderate**.

## Decision

- **Keep** challenge code (schema, modules, screens). Do **not** mass-delete.
- **De-emphasize** challenges in narrative until pilot DoD
  (`map` + `report` + `moderate`) is demonstrable in production-like conditions:
  - Not in the hired demo script (10–15 min).
  - Not listed as a current README / pitch feature.
  - Roadmap / post-piloto only (see `docs/pendientes.md` §9).
- Pilot pitch focuses on: mapa de puntos, reporte ciudadano, cola de moderación.

## Consequences

- Honesty: we do not claim gamification as a 2026 pilot deliverable.
- Capacity stays on map / report / moderate.
- Existing challenge code remains available for a later reopen without rewrite.

## Reopen criteria (future)

Only after map-report-moderate DoD is green, and with an explicit product decision
to prioritize gamification — documented in a new ADR or an update to this one.
