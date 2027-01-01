---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-31
---

# Research initial celestial position snapshot and provenance

**Status:** Draft — read-only source, seed/data, schema, wiki, and UI-contract reconciliation. Not approved for promotion or dispatch.

## Objective

Determine how GalaxyGame initializes the first authoritative spatial positions for stars, planets, moons, and other orbiting bodies when a system/universe is created. Reconcile the current StarSim generation/build path with owner-confirmed requirements for game-start epoch, real ephemerides, orbital hierarchy, coordinate frames, explicit validity, and provenance.

Keep the immutable StarSim seed/output separate from active calculated `Location::SpatialLocation` state. This task covers initialization of the first active position snapshot; ongoing position advancement and worker cadence belong to the separate Game Time and Simulation Runtime research draft.

## Current source evidence

GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` (read-only):

- `CelestialBodies::CelestialBody` has an `after_create :ensure_spatial_location` callback. The current method creates `(0.0, 0.0, 0.0)` whenever no spatial location exists; it does not mark the values as placeholders.
- `Location::SpatialLocation` stores X/Y/Z and polymorphic `spatial_context` / `locationable` associations. The inspected model has no explicit position-validity, source, epoch, coordinate-frame, or units fields.
- `CelestialBodies::Star` has no corresponding spatial-location association/callback in the inspected model.
- `OrbitalMechanics` can derive distance and related quantities from existing spatial locations/orbital relationships, but the inspected concern does not establish an initial Cartesian position from orbital elements.
- `StarSim::SystemBuilderService` creates stars, celestial bodies, and orbital relationships, and invokes automatic terrain generation. The complete position assignment path and any additional initializer/caller have not yet been established.
- The active StarSim wiki explicitly distinguishes original generation seed from evolving spatial state and states that zero-coordinate placeholders are not proof of valid positions. It specifies known → derived → generated → unavailable handling and recorded provenance.

These are source-level observations. No runtime initialization, ephemeris retrieval, or database operation was performed.

## Required investigation

1. Read `docs/wiki/README.md` first, then the current StarSim Architecture and Protection Classes, System Blueprints and Procedural Generation, Game Time and Simulation Loop, and relevant spatial/API wiki pages. Separate ESTABLISHED intent from DIRECTION and OPEN decisions.
2. Recheck the exact current `develop` revision. Trace every system creation route (predefined seed, real-system lookup, hybrid seed completion, and fully procedural generation) through import/build to persisted stars, bodies, orbital relationships, and spatial locations.
3. Identify every writer and reader of `SpatialLocation` for stars, planets, moons, systems, and other objects. Trace `ensure_spatial_location`, callbacks, factories, seed/import paths, API serializers, and any Admin/manual placement path. Determine whether any current path assigns valid calculated positions rather than zero placeholders.
4. Inspect the actual current Sol and generated-system JSON/seed data available in the local checkout. Record exact paths and tracked/ignored/untracked provenance. Inventory orbital fields, units, parent relationships, phase/epoch fields, and any supplied Cartesian coordinates. If the relevant local seed data is unavailable, stop data-specific conclusions.
5. Establish the supported orbital hierarchy and coordinate conventions. Distinguish star/system reference frames, barycenters, planet-relative moon orbits, and wider Galaxy View map positions. Do not assume all systems are heliocentric or that wormhole connectivity is a physical coordinate.
6. Reconcile the known → derived → generated → unavailable policy. For Sol, identify where authoritative date-appropriate ephemerides are available; for known orbital elements, establish what is sufficient to calculate a game-start position; where phase is unknown, verify the owner-intended reproducible mean-anomaly fallback; where inputs are insufficient, preserve unavailable state rather than fabricating coordinates.
7. Trace the game-creation timestamp/epoch source and whether it is persisted with the universe/system. Determine how source epochs, retrieval/validity dates, coordinate frames, units, precision, transformations, and generated seeds are preserved separately from active positions.
8. Inspect `galaxy-game-ui` read-only to identify the temporary/display-only position fallback and API fields the views currently consume. Confirm that browser-derived positions are not being treated as authoritative backend state. Do not modify UI or API mocks.
9. Inspect current specs and fixtures for system building, orbital relationships, spatial location initialization, and position validity. State exactly what is covered and what is not; do not run tests.
10. Recommend the smallest data/API/source follow-up only after the current path and local seed data are established. Do not implement or create additional tasks.

## Scope and exclusions

- Read-only source, seed/data, schema, wiki, API, UI, and spec inspection.
- Do not run RSpec, Rake, system generation, ephemeris import, seeds, migrations, or database operations.
- Do not modify code, specs, schema, JSON/seed files, wiki, API, UI, or generated assets.
- Do not implement an orbital integrator, general astronomy engine, or galaxy-wide coordinate transformation framework.
- Do not overwrite immutable StarSim seed/output with later observed or calculated values.
- Do not fabricate positions for missing/inadequate orbital inputs.
- Do not treat a finite `(0,0,0)` placeholder as a valid position without explicit provenance/validity.
- Do not duplicate ongoing StarSim movement cadence or simulation-loop scheduling; those are covered by the separate simulation-runtime draft.

## Required report

Save a concise evidence-based report under `projects/galaxyGame/summaries/` with:

- exact branch and commit inspected;
- system-build/seed/import call graph;
- position writer/reader matrix by object type;
- orbital hierarchy, source-data field/unit, and coordinate-frame matrix;
- initial position validity and provenance assessment;
- current UI display fallback/API contract;
- existing spec coverage and gaps;
- local-data limitations and VERIFIED / REPORTED / PROPOSED / UNRESOLVED distinctions;
- smallest justified follow-up and owner decisions that remain open.

## Acceptance criteria

- [ ] Every system initialization route and position writer is identified.
- [ ] Stars, planets, moons, and multi-star hierarchy are evaluated using actual associations and seed data.
- [ ] The zero-coordinate placeholder is distinguished from a valid calculated origin.
- [ ] Available real ephemeris/orbital inputs and their provenance are accurately inventoried.
- [ ] The UI's display-only fallback is distinguished from authoritative backend state.
- [ ] Existing specs are inventoried without execution.
- [ ] No code, data, schema, wiki, API, UI, asset, or runtime changes occur.

## Dependencies

Use the active StarSim and System Blueprints wiki pages as the design authority. Coordinate with the Game Time and Simulation Runtime draft only for the boundary between initial snapshot creation and ongoing position advancement. Frontend presentation ownership remains in `galaxy-game-ui`; this task only inspects its current contract.

This draft is planning/review material only. It does not authorize promotion, dispatch, implementation, or changes to either repository.
