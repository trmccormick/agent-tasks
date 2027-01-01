---
status: draft
resume: false
priority: MEDIUM
type: feature
system_domain: PLAYER / SURFACE VIEW
mvp_alignment: OTHER
local_worker_safe: true
created: 2026-12-31
last_updated: 2026-12-31
---

# Port the Player Surface view

**DRAFT ONLY — NOT APPROVED FOR DISPATCH OR IMPLEMENTATION.**

## Objective

Port and adapt the existing main-app Surface page and reusable presentation code into the Player UI in `galaxy-game-ui`. This is the initial frontend/view port, not the final terrain, spatial-data, asset, or rendering architecture.

The inspected UI source snapshot contains no Player Surface route, controller, view, or renderer. This remains a real frontend gap.

## Ownership and boundaries

- `galaxy-game-ui` owns the Player route, view, renderer, presentation, navigation, interactions, and UI adapters.
- `galaxyGame` remains authoritative for game data, simulation, backend/API behavior, asset identity, asset generation, and source-side asset delivery.
- The API split is incomplete. Existing JSON mounts and lookup services are transitional development mechanisms, not a production API.
- Do not implement backend/API behavior, simulation, data generation, or authoritative manifest/schema work in this task.
- Keep the later UI task `2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-RENDERER-CONSUMPTION.md` separate. It depends on this initial port and the paired main-app manifest/asset contract.

## First-slice scope

1. Re-check current UI routes, controller/view conventions, navigation, layout, assets, and the main-app Surface source before editing.
2. Identify the exact source page payload and the JavaScript modules/loader it actually initializes. Inspect the existing tile-based renderer and dependencies before copying or adapting.
3. Add a Player Surface destination and port/adapt the existing page and reusable renderer for Earth, using the existing tile-based presentation where it works.
4. Use a clearly labeled mock or imported snapshot matching the inspected payload shape. Do not add a generic data-reader/fixture framework.
5. Reuse only assets already present and permitted for this prototype. Make bounded compatibility fixes only where required to demonstrate the initial UI.
6. Ensure initialization works on initial load and Turbo navigation without double-initialization.
7. Record source paths, reused modules, payload provenance, usable existing assets, adaptations, and unresolved dependencies for later API discovery.

## Explicit exclusions

- No new terrain/biome imagery generation, sourcing, conversion, staging, or committing.
- No new permanent asset directory or convention.
- Do not select Trident as the default or acceptance tileset.
- Do not resume abandoned FreeCiv/third-party tileset exploration.
- Do not repair the 0/12 tileset, blank-map, terrain, or biome pipeline broadly.
- Do not replace the renderer with a new map implementation.
- Do not finalize terrain, spatial-data, or rendering architecture.
- Do not implement the Surface manifest consumer here.
- No main-app edits, backend/API, schema, database migration, or simulation changes.

## Acceptance criteria

- [ ] Surface is reachable in Player navigation and initializes on initial load and Turbo navigation without duplicate initialization.
- [ ] Earth Surface reuses the existing source renderer/presentation where compatible.
- [ ] Existing tile-based rendering is adapted as the provisional first-slice approach where feasible; bounded compatibility changes are documented.
- [ ] No new imagery or replacement tileset is introduced, and Trident is not made the default.
- [ ] Missing imagery/dependencies are reported with exact paths/reasons; the UI does not require a complete/final asset set.
- [ ] The implementation is clearly described as provisional, not a final terrain/rendering architecture decision.
- [ ] No main-app API/backend or live simulation is required.
- [ ] Running-page navigation, browser console/network behavior, focused checks, and visual evidence are recorded.

## Source references to verify at dispatch

- Main app Surface page: `galaxyGame/galaxy_game/app/views/admin/celestial_bodies/surface.html.erb`.
- Main app Surface renderer and supporting modules: inspect current paths for `surface_view.js`, `biome_renderer.js`, `terrain_tile_renderer.js`, and the tileset loaders; do not assume old paths still match.
- UI current routes, Player controller/views, dashboard layout, JavaScript entry points, styles, and existing assets.
- UI wiki: `docs/wiki/README.md`, `docs/wiki/javascript-reuse-and-porting-plan.md`, and `docs/wiki/data-integration-and-migration.md`.
- Main wiki: `docs/wiki/ui/02_player_view_architecture.md` and current Surface/terrain data ownership documentation.

## Stop conditions

Stop and report if required source paths/assets are unavailable; source, wiki, or payload semantics conflict; the initial view requires backend/API or simulation behavior; the renderer requires broad redesign; or any new imagery/asset generation is needed. Do not silently invent a payload, identity contract, asset URL, or game mechanic.

## Verification and handoff

Before implementation, complete project startup guidance and a concise synthesis report in `projects/galaxy-game-ui/summaries/`. Verify exact repository paths and working-tree state. After implementation, run the documented UI container workflow, inspect the running page, test navigation/Turbo re-entry, check console/network behavior, and capture screenshot or equivalent evidence.

Stop for independent review after implementation and verification. Do not commit, push, promote, or dispatch without the applicable reviewer GO and Tracy's separate explicit authorization.