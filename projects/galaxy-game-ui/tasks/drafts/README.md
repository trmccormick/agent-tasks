# GalaxyGame UI — Draft Task Queue

**Updated:** 2027-01-01

This directory contains draft-only UI work. A draft is not approved for dispatch or implementation. The UI owns frontend views, JavaScript renderers, presentation, navigation, interactions, and UI adapters. The main GalaxyGame application owns authoritative game data, domain/simulation behavior, backend/API services, and asset generation. The API boundary is still evolving; current lookup services and read-only development mounts are not a completed production API.

## Coordinated view and integration work

1. **Space Operations workspace architecture reconciliation** — [2027-01-01 research draft](2027-01-01-MEDIUM-RESEARCH-SPACE-OPERATIONS-WORKSPACE-ARCHITECTURE-RECONCILIATION.md). Read-only review of current Space UI, the three EVE Dashboard JavaScript references, established GalaxyGame design intent, multiple-fleet/craft presentation, and the completed backend/UI audit. Its output should guide revisions to the separate Individual Craft Tracking, Fleet Manager, and Route Planner tasks; it does not authorize implementation or replace those tasks.
2. **Planetary data integration** — [2026-11-19 task](2026-11-19-MEDIUM-FEATURE-USE-LOADED-DATA-PLAYER-PLANETARY-VIEW.md). Existing Planetary route/view/renderer are present, but controller and view still contain hardcoded body values and terrain grids. Both owner-supplied fixtures have now been compared: `sol.json` is the intentionally slim 16-body testing fixture, while `sol-complete.json` contains 49 bodies. Their Earth records match for the reviewed Planetary fields; only the complete fixture adds two magnetosphere fields. The current lookup implementation prefers `sol.json`, so the fixture-level static Earth field inspection is no longer blocked; this observed preference is not an approved production source-selection policy. Runtime path/mount verification and the separate terrain source remain open. Note that the lookup implementation prefers the partial test fixture even though the main-app reference labels the complete file canonical; that label means fuller current dataset, not finalized or immutable JSON. The owner expects future data/schema adjustments, and the selection-policy mismatch must not be generalized to production. The old standalone JSON lookup task is not an independent blocker.
2. **Surface manifest renderer consumption** — [2026-12-30 task](2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-RENDERER-CONSUMPTION.md). UI-owned consumption/rendering of the main-app-owned manifest. Blocked by the initial Surface view/renderer port and the main-app source-side manifest/asset contract.
3. **Space live API and spatial-data readiness** — [2026-12-12 review](../hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md). Cross-repository, read-only readiness review. Keep fixture data distinct from authoritative state and coordinate any future API fields with main GalaxyGame.
4. **Craft operations interactions** — [2026-11-19 draft](2026-11-19-MEDIUM-FEATURE-ADAPT-CRAFT-OPERATIONS-INTERACTIONS.md). Later UI interaction work; first choose a concrete Player or Admin workflow and inspect actual source/data.
5. **Reusable Structure Detail workspace** — [2026-11-27 research draft](2026-11-27-MEDIUM-RESEARCH-REUSABLE-STRUCTURE-DETAIL-WORKSPACE.md). UI research only; coordinate its hierarchy with main-app equipment/data work without inventing an API contract.
6. **AI Manager live status/operations feed** — one [consolidated UI consumer draft](2026-12-10-HIGH-INTEGRATION-AI-MANAGER-LIVE-STATUS-AND-OPERATIONS-FEED.md). It includes the public landing summary, Admin operational views, universe/NPC/player data-scope boundaries, and the existing mock-provider boundary. The paired [main-app producer/API draft](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/backlog/drafts/ai-manager/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md) owns event production and API exposure and remains secondary/draft-only until real domain outcomes exist. The UI task is blocked on that verified contract; do not create UI-side event substitutes.

## Existing port records

The November 13 Planetary port record is archived under `tasks/archive/superseded/`: its route/view/renderer and the separate layout refactor already exist, while the remaining mock-data work is tracked by the Planetary data-integration draft. The initial Surface port has been rewritten as the draft `2026-12-31-MEDIUM-FEATURE-PORT-PLAYER-SURFACE-VIEW.md`; it remains a real UI gap and is distinct from the later manifest-consumption task. The older November 13 Space first-slice record is also archived under `tasks/archive/superseded/`; the later revised November 21 individual-craft workspace task remains in `tasks/hold_for_review/`. None of these dispositions authorizes dispatch.

- **Planetary:** original port archived as superseded, not marked completed. Route/view/renderer exist; initial synthesis and completed layout-refactor evidence remain. The controller still supplies hardcoded mock data, tracked by the existing Planetary data-integration draft. Do not repeat the original port.
- **Surface:** initial port is now a scoped draft at `2026-12-31-MEDIUM-FEATURE-PORT-PLAYER-SURFACE-VIEW.md`; no Player Surface route/controller/view/renderer was found in the inspected source snapshot. Keep it distinct from later manifest consumption.
- **Space:** route, controller, view, and JavaScript exist. Current controller mixes shared JSON lookup with fixture universe/catalog/craft/operation data. The November 13 first-slice task and the later individual-craft workspace task are not interchangeable.

## Superseded and completed records

- `2026-11-19-HIGH-PORT-JSON-LOOKUP-SERVICES.md` is already marked superseded and merged into the landing-page/system-overview task. Do not revive it or keep Planetary blocked on that file as an independent task.
- The two October CSS/layout foundation tasks are in `tasks/completed/2026-10/`.
- The November 16 Planetary layout refactor is in `tasks/completed/2026-11/`.

## Review discipline

Before creating or promoting another task, inspect current drafts, review/hold records, completed work, current UI source, and relevant main-app wiki/source. Consolidate overlaps and preserve unresolved evidence. Do not re-review archived/superseded work absent new evidence. Keep this README as the index; keep detailed design intent in the appropriate application wiki.

## Catalog and Blueprint coordination

The current fixture-backed Admin Celestial Body catalog/profile is not the cross-cutting Player Catalog/Blueprint experience in the main GalaxyGame wiki. No dedicated Player Catalog/Blueprint UI task was found in this project queue. Keep the main-app [Catalog identity and representation research](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md) as the prerequisite for source identity, metadata, and asset-selection questions. Draft the UI consumer/presentation task only after those findings establish the contract; do not duplicate the main-app research or treat the Admin Celestial Body catalog as the Player Catalog.
