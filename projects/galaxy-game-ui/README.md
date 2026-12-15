# Galaxy Game UI — Prototype (Fresh Start)

**Project**: Visual prototype for a Galaxy Game dashboard overview.  
**Base application**: WVU Moonshot app (fresh copy).  
**Phase**: Planning — initialization in progress. No tasks approved or dispatched.

## Intended Direction (Confirmed by Human — No Implementation Yet)

- Preserve the existing login functionality.
- Replace the WVU donor-check-in landing experience with a Galaxy Game dashboard overview.
- Use an EVE Dashboard-inspired layout and visual style.
- Use Galaxy Game concepts and placeholder data only.
- Focus on appearance — no live game integration or backend functionality.
- Keep changes small and deliberate.

## Current Status

Initialization is in progress. No implementation tasks have been created or approved.


## Future live Space Operations integration direction (owner-confirmed 2026-12-12)

The current UI prototype remains a visual/mock-data workspace; this direction does not authorize backend or UI implementation by itself. The HLT Prototype in the main GalaxyGame application is intended to become the first live integration scenario. GalaxyGame remains authoritative for simulation state, orbital and surface positions, communications/report lifecycle, robot operations, and AI Manager decisions. The UI should progressively replace fixtures through an adapter boundary after the actual source data and API contract are understood.

The intended Space Operations experience includes an orbital view showing the GCC satellite in its actual Luna orbit, a surface view showing the settlement and deployed assets at their actual locations, and event scrollers showing verified deployment, communications, report, robot, and AI Manager events. The UI must not invent orbital geometry, surface coordinates, report delivery, or operational activity. See the draft [Space Operations live API and spatial data readiness review](tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md).
