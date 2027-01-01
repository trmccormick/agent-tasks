# GalaxyGame UI — Current Status

**Last updated:** 2026-12-31  
**Source review:** `galaxy-game-ui` main and `agent-tasks` main, read-only repository inspection. No local working-tree or browser/runtime verification was performed.

## Current application state

- **Framework:** Rails 8.1, verified from `galaxy-game-ui/Gemfile.lock`.
- **Planetary:** `player/planetary` route, `PlayerController#planetary`, view, and `player/planetary.js` exist. The controller still supplies hardcoded mock Earth and terrain values. The existing renderer is reused from the main app; this is not a live data/API integration.
- **Space:** `player/space` route, controller, view, and `player/space.js` exist. The controller uses `Lookup::StarSystemLookupService` for source star-system JSON, but universe/catalog/craft/operation data still includes fixtures. This is a mixed prototype data path, not a production API.
- **Surface:** no Player Surface route, controller, view, or renderer was found in the inspected source tree. The initial Surface port remains necessary.
- **Catalog distinction:** the UI has a fixture-backed Admin Celestial Body catalog/profile. This is not the cross-cutting Player Catalog/Blueprint experience defined by the main wiki. No dedicated Player Catalog/Blueprint UI task was found; the main-app identity/representation research is the source-contract prerequisite before drafting that UI work.
- **API/data boundary:** not fully split or finalized. The development read-only JSON mount and current lookup services are transitional mechanisms, not a completed production API.
- **Runtime evidence:** no browser/runtime verification was performed during this reconciliation.

## Current task disposition

| Work item | Current record | Reconciliation |
|---|---|---|
| Planetary initial port | `tasks/archive/superseded/2026-11-13-MEDIUM-FEATURE-PORT-PLAYER-PLANETARY-VIEW.md` | Archived as superseded, not completed: route/view/renderer and the separate layout refactor exist; remaining mock-data/source mapping is covered by the existing Planetary data-integration draft. No fresh browser/runtime verification was performed. |
| Planetary layout | `tasks/completed/2026-11/2026-11-16-MEDIUM-REFACTOR-PLAYER-PLANETARY-LAYOUT.md` | Retained as completed historical work. |
| Planetary data integration | `tasks/drafts/2026-11-19-MEDIUM-FEATURE-USE-LOADED-DATA-PLAYER-PLANETARY-VIEW.md` | Compared both owner-supplied fixtures: `sol.json` is the intentional 16-body testing subset and `sol-complete.json` has 49 bodies. Their Earth records match for the reviewed Planetary fields; the complete fixture adds only two magnetosphere fields. The current lookup implementation prefers `sol.json`, so fixture-level static-field inspection is clear; this is observed behavior, not an approved production source-selection policy. Runtime path/mount verification and terrain sourcing remain open. The lookup code prefers the partial test fixture, while a main-app reference labels the complete file canonical. That means fuller current dataset, not finalized or immutable JSON; future changes are expected. This remains a source-selection policy mismatch for later reconciliation, not a reason to alter code in this UI task. Draft updated; no implementation authorized. |
| Surface initial port | November 13 task in `tasks/review/` (duplicate in `hold_for_review/`) | No Player Surface implementation found. Keep as the initial UI port; manifest consumer is a separate later task. |
| Surface manifest consumer | `tasks/drafts/2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-RENDERER-CONSUMPTION.md` | New UI-owned draft; blocked by initial Surface port and main-app source contract. |
| Space first slice | `tasks/archive/superseded/2026-11-13-MEDIUM-FEATURE-PORT-PLAYER-SPACE-WORKSPACE.md` | Superseded by the later November 21 individual-craft workspace task and current Space architecture; do not re-review or dispatch. |
| Space live data readiness | `tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md` | Cross-repository read-only review; keep distinct from frontend implementation. |
| Craft operations interactions | `tasks/drafts/2026-11-19-MEDIUM-FEATURE-ADAPT-CRAFT-OPERATIONS-INTERACTIONS.md` | Later UI interaction work; select one concrete workflow and reconcile dependencies first. |
| Structure detail | `tasks/drafts/2026-11-27-MEDIUM-RESEARCH-REUSABLE-STRUCTURE-DETAIL-WORKSPACE.md` | UI research draft; coordinate with main-app equipment/data work. |
| AI Manager status/feed | One consolidated UI consumer draft under `tasks/drafts/`; paired main-app producer task under `projects/galaxyGame/tasks/backlog/drafts/ai-manager/` | UI consumer is blocked on real main-app event producers, verified API contract, and authorization. The main producer task remains secondary/draft-only until real domain outcomes exist. |

## Existing completed work

- October 2026 CSS foundation and layout shell tasks are under `tasks/completed/2026-10/`.
- November 16 Player Planetary layout refactor is under `tasks/completed/2026-11/`.

## Queue integrity issues

- Planetary and Surface November 13 port tasks had byte-identical copies in both `tasks/review/` and `tasks/hold_for_review/`. The duplicate `hold_for_review/` copies were removed after confirming identical blob SHAs; the `tasks/review/` copies remain canonical. No unique content was lost.
- Space's November 13 first-slice task was moved to `tasks/archive/superseded/` after comparison with the later November 21 individual-craft workspace task and current Space source. The later revised task remains in `tasks/hold_for_review/` for review; it is not dispatchable.
- The old project README and draft README were stale and have now been replaced with current indexes.
- Historical local status notes about eight untracked AI Manager files are not reverified against the current local checkout. Preserve and inspect local working-tree state before any implementation; do not infer their current status from this file.

## Next review sequence

1. Reconcile the Planetary data-integration draft against current source fields and its controller/provider boundary; the original port task is already archived as superseded.
2. Keep the new Surface initial-port draft separate from manifest consumption; coordinate the latter with the main-app manifest source contract.
3. Reconcile the Space first-slice task against the later individual-craft workspace task and current source. Keep the December 12 live-data review as a separate cross-repository prerequisite.
4. Reconcile the two AI Manager feed drafts against each other and the main-app event/API work.

## Authorization boundary

This status update is task/documentation housekeeping only. No application code, fixtures, JSON, assets, API, tests, or runtime behavior were changed. No task was dispatched or promoted. Do not infer implementation, commit, or push authorization from a task's historical GO disposition.
