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

# Research the Geosphere terrain layer contract

**Status:** Draft — read-only source, schema, dataset, wiki, API, and view-consumer reconciliation. Not approved for promotion or dispatch.

## Objective

Establish the current authoritative contract for terrain and related surface layers stored by GalaxyGame, including the actual shape, units, resolution, provenance, and ownership of elevation, biome, resource, water/hydrosphere, geological-feature, and other relevant data.

The owner-confirmed direction is a shared layered world-data foundation consumed by Planetary, Surface, and Settlement views. This investigation must determine what is persisted, what is derived, what is generated, and what each consumer actually reads. It is a reconciliation of existing systems, not a proposal for a new terrain architecture. The existing Terrasim/02 task owns the narrow biome/terrain-classification-to-renderer dataflow; reuse its findings and do not repeat that trace except where needed to establish the shared stored-layer contract.

## Current source evidence

GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b` (read-only; focused source review on 2027-01-01):

- `SystemBuilderService` calls automatic terrain generation after body/sphere creation when the body qualifies and has no existing `terrain_map`. `AutomaticTerrainGenerator#store_generated_terrain` writes the resulting payload to the Geosphere.
- The generic `generate_base_terrain` path assigns `raw_terrain[:biome_counts]` (a Hash summary) to `biomes`. The NASA `load_nasa_terrain` path assigns `generate_hybrid_biomes`, which returns a two-dimensional grid when a Biosphere exists and `nil` otherwise. Both are persisted under the same `terrain_map['biomes']` key.
- `has_populated_terrain_data?` treats any present `biomes` value as populated terrain without checking whether it is a count summary or a per-cell grid.
- `TerrainDataBuilder#extract_biomes` returns only non-empty Arrays. A generic-path Hash summary is not exposed as the Surface payload's `biomes` value. The current builder spec covers preservation of a two-dimensional Array, not the Hash path or producer-specific stored shapes.
- The Admin `validate_biomes` endpoint passes `terrain_map['biomes']` to `BiomeValidator#validate_biome_grid`, which iterates rows. The current specs do not establish safe handling of a Hash-valued field.
- Map Studio's apply path writes `grid`, `width`, `height`, and `biome_counts`; it does not write a per-cell `biomes` grid. `Import::TerrainSeeder#store_decomposed_terrain` is a logging placeholder, and its example Geosphere persistence is commented out. `TerrainDecompositionService` returns a separate `layers`/elevation/water-volume structure. `MapLayerService` builds separate lithosphere/hydrosphere/biosphere layer results; persistence to `Geosphere.terrain_map` was not established.
- The live wiki already documents much of the existing architecture and these source boundaries. The focused 2027-01-01 source findings are recorded in `docs/wiki/technical/geosphere_terrain_and_initial_surface_data.md` on GalaxyGame `develop`.
- The separate `galaxy-game-ui` repository is at `main` commit `38418376ce2085c7c1855a0e18baabf4d80854ad`. Its current routes/views/JavaScript include Player Planetary and Space, but no Player Surface route, controller, view, or renderer. A separate Player Surface port draft exists in `agent-tasks/projects/galaxy-game-ui/tasks/drafts/2026-12-31-MEDIUM-FEATURE-PORT-PLAYER-SURFACE-VIEW.md`. Do not describe that draft as implemented behavior.

These are static source/documentation observations. No generator, importer, Rake task, database operation, local dataset, runtime view, or test was executed. The local-data and full view-consumer checks remain open.

## Required investigation

1. Read `docs/wiki/README.md` first, then the current Geosphere Terrain Data & Initial Surface State, Sphere Models and Interactions, Geosphere Materials and Stored Volatile Reservoirs, Hydrosphere Water Inventories & Cross-Sphere Cycling, StarSim architecture, relevant geological-feature pages, and Player View Architecture. The Geosphere terrain and hydrosphere pages already contain substantial source-backed work; reuse and update only where new evidence warrants it. Separate owner-confirmed intent from proposed, historical, or unverified descriptions.
2. Recheck the exact current GalaxyGame `develop` revision and record its commit. Inspect the Geosphere/Hydrosphere models and schema, `CelestialBody` associations, relevant concerns, and every current reader/writer of `terrain_map`. Recheck the generic, NASA, Map Studio, import, and system-builder paths separately; do not infer that similarly named data structures share one persistence contract.
3. Trace each terrain generation/import path: `StarSim::AutomaticTerrainGenerator`, `Import::TerrainSeeder`, `TerrainAnalysis::TerrainDecompositionService`, map generators, GeoTIFF/ASC readers, and any body-specific generation service. Identify production call sites and distinguish active generation from scripts, legacy imports, or developer-only tools.
4. Establish the actual field contract for each `terrain_map` key. Record data type/shape, grid dimensions, coordinate orientation, units, nodata/null conventions, source/provider, generation epoch, and whether a field is physical/persisted, derived, summarized, or view-only. Pay particular attention to the `biomes` shape difference between the generic and NASA paths.
5. Inspect the actual current local GeoTIFF/ASC, Civ4/FreeCiv, and other relevant source datasets if available. Record exact paths and tracked/ignored/untracked provenance. Do not infer absence from the tracked GitHub tree or from an incomplete clone; if local datasets are unavailable, stop data-specific conclusions and report the limitation.
6. Trace elevation and biome provenance. Determine which sources provide real elevation and biome classifications, when biomes are imported versus generated from elevation/latitude or game-map patterns, and whether geological features are separate from ecological biome cells. Do not treat a biome count summary as a per-cell biome grid.
7. Trace hydrosphere integration. Establish what liquid composition, volume, coverage, and distribution are persisted on Hydrosphere; how water masks/coverage are derived from elevation and liquid state; and how non-water liquids and bodies without surface liquids are represented. Do not copy water into terrain_map unless the current contract requires it.
8. Inventory related layers (resource grids/counts, strategic markers, geological features, temperature/climate, infrastructure/civilization, and units). Classify each as sphere-owned physical state, geosphere-associated data, derived analysis, or view-only overlay. Avoid promoting every visual layer into a persistent terrain schema.
9. Inspect the current `galaxy-game-ui` branch/commit, its routes/controllers/views/JavaScript, API mock/data contract, and any actual Planetary, Surface, or Settlement consumers read-only. Distinguish implemented consumers from planned views and separate Player UI from the main app's Admin Planetary/Surface pages. Do not assume Settlement consumes `terrain_map`; record no current consumer if none exists. Reuse the existing Player Surface port draft and related view-contract research rather than duplicating their UI implementation scope. Record which authoritative fields each actual consumer needs, what transformations are performed, and whether paths duplicate or contradict one another. Do not modify UI code or the mock API.
10. Reconcile the current wiki and source findings. Identify the smallest documentation correction or focused follow-up needed. Do not redesign the geosphere, TerraSim, StarSim, hydrosphere, or three-view architecture.
11. Reuse the existing [biome and terrain classification dataflow](../terrasim/02-biome-terrain-classification-dataflow.md) findings for renderer classification. Inventory existing specs and integration coverage for generation, import, terrain-map shape, hydrosphere/water derivation, and three-view consumption. State precisely what is covered; do not run tests.
12. Recommend a minimal next step only if evidence establishes a concrete gap. Do not implement or create additional task files.

## Scope and exclusions

- Read-only source, schema, local dataset, wiki, API mock, view-consumer, and spec inspection.
- Do not run RSpec, Rake, seeds, importers, generators, migrations, database operations, or map-generation scripts.
- Do not modify code, specs, schema, JSON/data, wiki, API mock, UI, or generated assets.
- Do not assume the current 83 KB terrain generator or older importers are active production paths without caller evidence.
- Do not invent grid resolutions, coordinate systems, elevations, biome classifications, resource deposits, or hydrosphere behavior.
- Do not conflate stored liquid inventory/physical state with a derived visual water mask.
- Do not create a second terrain system or make each player view own a separate authoritative terrain copy.

## Required report

Save a concise evidence-based report under `projects/galaxyGame/summaries/` with:

- exact GalaxyGame and `galaxy-game-ui` branches/commits inspected;
- source/data provenance and generation/import call graph;
- terrain-map field/type/shape/unit/provenance matrix;
- elevation/biome/hydrosphere and resource-layer ownership/derivation map;
- Planetary/Surface/Settlement consumer matrix;
- current spec coverage and gaps;
- VERIFIED / REPORTED / PROPOSED / UNRESOLVED distinctions;
- local-data limitations and the smallest justified follow-up.

## Acceptance criteria

- [ ] All current terrain-map readers/writers and generation/import call paths are identified.
- [ ] The generic versus NASA `biomes` field shapes are verified from producer return values and consumers.
- [ ] Elevation, biome, resource, hydrosphere, and geological-feature ownership is accurately classified.
- [ ] Available local datasets are inspected with provenance, or data-specific conclusions are explicitly withheld.
- [ ] All three player views are mapped to the same authoritative data contract without conflating derived presentation.
- [ ] Existing specs are inventoried without execution.
- [ ] No code, data, schema, wiki, API mock, UI, asset, or runtime changes occur.

## Dependencies

Use the active GalaxyGame wiki as the design authority. Inspect `galaxy-game-ui` only to establish existing API/mock and view-consumer expectations; frontend implementation ownership remains in that repository, while GalaxyGame owns authoritative backend/data/API behavior. The task does not authorize any cross-repository changes.

This draft is planning/review material only. It does not authorize promotion, dispatch, implementation, or changes to either repository.
