# ADR 0001 — Flutter outside critical pilot path (no-2026)

**Status:** Accepted  
**Date:** 2026-07-15  
**Decision:** D5 — EcoBogotá critical client = web + api; Flutter = frozen no-2026

## Context

EcoBogotá has three clients: Next.js (`web/`), NestJS (`api/`), and Flutter (`app/`).
The closed pilot (20–50 users) and the 30-day critical path depend on map, report, and
moderation flows delivered through **web + api**. Shipping Flutter features in parallel
would dilute focus, inflate scope, and risk overselling a mobile client that is not on
the hired demo path.

## Decision

- Critical pilot path = **web + api** only.
- Flutter (`app/` / `eco-bogota-app`) is **frozen for 2026** relative to the pilot:
  no new features, no feature work framed as pilot DoD, no “app móvil” as a critical
  deliverable in the next 30 days.
- Keep the Flutter repo/scaffold; do not mass-delete `app/` code.
- Agents and commits: prefer scopes `web`, `api`, `docs`. Do not touch `app/` unless a
  future ADR reopens mobile, or a narrowly scoped meta/docs change requires it.
- Narrative: “Piloto cerrado web+API · Flutter fuera del path crítico”.

## Consequences

- Pilot credibility: one clear client stack (web + API).
- Capacity stays on map / report / moderate DoD instead of mobile parity.
- Flutter remains in the monorepo map for future reopen; it is not the 2026 pilot client.
- Portfolio / README honesty should state web+API first and app = no-2026.

## Reopen criteria (future)

Only after the web+API pilot DoD (map, report, moderate) is green in production-like
conditions, and with an explicit product decision to prioritize mobile — documented in
a new ADR that supersedes this one.
