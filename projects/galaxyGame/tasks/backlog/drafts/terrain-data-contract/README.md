# Geosphere Terrain Layer Contract

**Status:** Draft planning/research workstream — not approved for promotion or dispatch.

This workstream establishes the current shape, provenance, ownership, and consumption of shared geosphere terrain layers. It reconciles StarSim generation, import/seed paths, TerraSim sphere data, hydrosphere-derived display information, and the three player-view data contracts without proposing a replacement terrain system.

## Current authority

- [Sphere Models and Interactions](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/sphere_models_and_interactions.md) — sphere ownership and shared world-data boundaries.
- [Geosphere Terrain Data and Initial Surface State](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/geosphere_terrain_and_initial_surface_data.md) — terrain generation, persistence, Map Studio apply path, and Surface data assembly; includes the 2027-01-01 focused biome-shape finding.
- [Geosphere Materials and Stored Volatile Reservoirs](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/geosphere_materials_and_volatile_reservoirs.md) — geosphere data and material/reservoir state.
- [Hydrosphere Water Inventories and Cross-Sphere Cycling](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/hydrosphere_water_inventories_and_cycle.md) — persisted liquid inventories, water-body state, and distinction from terrain-derived coverage/masks.
- [Player View Architecture](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/02_player_view_architecture.md) — three-view presentation boundaries and current design intent.
- [Biome and terrain classification dataflow](../terrasim/02-biome-terrain-classification-dataflow.md) — narrower existing task for the biome-to-renderer trace; reuse rather than duplicate it.
- [Player Surface view port draft](../../../../galaxy-game-ui/tasks/drafts/2026-12-31-MEDIUM-FEATURE-PORT-PLAYER-SURFACE-VIEW.md) — separate UI-repository port proposal; it is not evidence of a current Player Surface implementation.

## Draft

- [Geosphere terrain layer contract research](2026-12-31-MEDIUM-RESEARCH-GEOSPHERE-TERRAIN-LAYER-CONTRACT.md) — read-only audit of terrain-map shapes, elevation/biome/resource layers, GeoTIFF and map import sources, hydrosphere integration, persisted examples, and consumers in Planetary, Surface, and Settlement views. Reuse the existing [biome and terrain classification dataflow task](../terrasim/02-biome-terrain-classification-dataflow.md) for the narrower biome-to-renderer trace.

No new terrain schema, generation policy, source hierarchy, or view-specific data model is selected by this draft.
