---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Research initial celestial position snapshot and provenance

**Status:** Draft — read-only source, seed/data, schema, wiki, and UI-contract reconciliation. Not approved for promotion or dispatch.

## Objective

Determine how GalaxyGame initializes the first authoritative spatial positions for stars, planets, moons, and other orbiting bodies when a system/universe is created. Reconcile the current StarSim generation/build path with owner-confirmed requirements for game-start epoch, real ephemerides, orbital hierarchy, coordinate frames, explicit validity, and provenance.

Keep the immutable StarSim seed/output separate from active calculated `Location::SpatialLocation` state. This task covers initialization of the first active position snapshot; ongoing position advancement and worker cadence belong to the separate Game Time and Simulation Runtime research draft.

## Current source evidence

GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b` (read-only; focused source/schema review on 2027-01-01):

- `CelestialBodies::CelestialBody` has a `spatial_location` association and an `after_create :ensure_spatial_location` callback that creates a zero-valued `(0,0,0)` record when absent. It does not attach validity or provenance.
- `CelestialBodies::Star` is a separate ActiveRecord model, not a `CelestialBody` subclass; its model and `stars` table have no spatial-location association or Cartesian coordinate columns. `SolarSystem` likewise has no spatial coordinate columns in the inspected schema.
- In the inspected `StarSim::SystemBuilderService` path, `create_star_record` persists star attributes but does not create a spatial location. `create_celestial_body_record` creates body records and parent-body associations; it does not assign Cartesian positions or create an `OrbitalRelationship`. Its attribute exclusion list drops the `orbits` key. `create_star_distances` stores supplied star-distance records or derives a distance from the legacy `semi_major_axis` column; this is not an initial position or a complete orbit.
- `OrbitalMechanics` is included by `CelestialBody`, adds spatial/orbital relationship associations, and calculates some distances from existing locations or relationships. It does not initialize a first Cartesian position. The `orbital_relationships` table has fields including `mean_anomaly_at_epoch` and `epoch_time`, but the inspected SystemBuilder path does not populate that table.
- The model has multiple orbital-value representations requiring seed/consumer reconciliation: `celestial_bodies.semi_major_axis` is used by `create_star_distances` as an AU value converted to meters, while the UI's `orbital_elements.semi_major_axis` adapter treats the JSONB value as meters and converts it to AU. Do not collapse these fields or select a unit convention without inspecting actual data and all consumers.
- The `spatial_locations` schema stores name, X/Y/Z, polymorphic `spatial_context` and `locationable` links, and timestamps. It has no explicit validity, coordinate-frame, units, source, epoch, or precision fields. The `stars` and `solar_systems` tables do not add an alternate Cartesian position store.
- The current `galaxy-game-ui` Player Space controller loads UI universe/galaxy fixtures and enriches systems from its star-system lookup. Its Space renderer treats zero coordinates as unavailable unless explicitly marked valid; when coordinates are unavailable but orbital distances are supplied, it can render stable pseudo-random, display-only starting phases and explicitly labels them as schematic. The fallback uses a stable system/body hash rather than establishing a physical ephemeris. Although the controller's normalizer maps source `orbital_elements.mean_anomaly` into `mean_anomaly_deg`, the renderer's display-only `orbitPhaseFor` derives a hash phase instead of consuming that source phase. The Planetary view controller still supplies mock Earth data. These are presentation/prototype paths, not authoritative backend position initialization.
- `GalaxyGame::Paths::JSON_DATA` defaults to `Rails.root/app/data`; the development Compose file bind-mounts repository-root `./data/json-data` there, and the production Compose file mounts that same host directory read-only. The repository-root `.gitignore` excludes `/data/` and `/data/json-data/star_systems/*.json`. The tracked `galaxy_game/app/data` directory contains only `operational`; the curated/generated system seeds are supplied through the ignored host data directory in the Compose setup. Their exact contents/provenance remain unverified. The separate `galaxy_game/data/json-data` directory contains `missions_v2` and is not the `GalaxyGame::Paths::JSON_DATA` root.
- Focused specs cover `SpatialLocation` associations/coordinate validation/distance, the `CelestialBody` spatial association, `Star` model attributes, and broad `SystemGeneratorService` creation. The inspected spec tree has no direct `SystemBuilderService` spec and does not establish correct initial position assignment, star position creation, validity metadata, orbital epoch/phase persistence, or unit consistency.

These are source-level observations. No local seed files, runtime initialization, ephemeris retrieval, database operation, or test was executed. The current StarSim wiki records the owner-confirmed initial-position policy and the focused implementation findings.

## Required investigation

1. Read `docs/wiki/README.md` first, then the current StarSim Architecture and Protection Classes, System Blueprints and Procedural Generation, Game Time and Simulation Loop, and relevant spatial/API wiki pages. Separate ESTABLISHED intent from DIRECTION and OPEN decisions.
2. Recheck the exact current `develop` revision. Trace every system creation route (predefined seed, real-system lookup, hybrid seed completion, and fully procedural generation) through import/build to persisted stars, bodies, orbital relationships, and spatial locations.
3. Identify every writer and reader of `SpatialLocation` for stars, planets, moons, systems, and other objects. Trace `ensure_spatial_location`, callbacks, factories, seed/import paths, API serializers, and any Admin/manual placement path. Determine whether any current path assigns valid calculated positions rather than zero placeholders.
4. Inspect the actual current Sol and generated-system JSON/seed data available in the local checkout. The tracked `develop` tree currently omits the ignored `data/json-data/star_systems/*.json` files, so do not infer their contents from the wiki or old reports. Record exact local paths and tracked/ignored/untracked provenance. Inventory both legacy top-level `semi_major_axis` and JSONB `orbital_elements` representations, their units, parent relationships, phase/epoch fields, and supplied Cartesian coordinates. If the relevant local seed data is unavailable, stop data-specific conclusions and state the limitation.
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
- orbital hierarchy, source-data field/unit (including separate legacy and JSONB semi-major-axis fields), and coordinate-frame matrix;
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
