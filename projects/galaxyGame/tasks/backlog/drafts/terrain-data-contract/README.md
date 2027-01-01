# Geosphere Terrain Layer Contract

**Status:** Draft planning/research workstream — not approved for promotion or dispatch.

This workstream establishes the current shape, provenance, ownership, and consumption of shared geosphere terrain layers. It reconciles StarSim generation, import/seed paths, TerraSim sphere data, hydrosphere-derived display information, and the three player-view data contracts without proposing a replacement terrain system.

## Current authority

- [Sphere Models and Interactions](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/sphere_models_and_interactions.md) — sphere ownership and shared world-data boundaries.
- [Geosphere Materials and Stored Volatile Reservoirs](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/geosphere_materials_and_volatile_reservoirs.md) — geosphere data and material/reservoir state.
- [Game Time and Simulation Loop](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/game_time_and_simulation_loop.md) — coordinated simulation-time context.
- [Player View Architecture](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/02_player_view_architecture.md) — three-view presentation boundaries.

## Draft

- [Geosphere terrain layer contract research](2026-12-31-MEDIUM-RESEARCH-GEOSPHERE-TERRAIN-LAYER-CONTRACT.md) — read-only audit of terrain-map shapes, elevation/biome/resource layers, GeoTIFF and map import sources, hydrosphere integration, persisted examples, and consumers in Planetary, Surface, and Settlement views. Reuse the existing [biome and terrain classification dataflow task](../terrasim/02-biome-terrain-classification-dataflow.md) for the narrower biome-to-renderer trace.

No new terrain schema, generation policy, source hierarchy, or view-specific data model is selected by this draft.
