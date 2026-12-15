---
status: draft
priority: medium
type: research
system_domain: TERRA_SIM
---

# Biome and terrain classification dataflow

## Purpose

Determine where biome and terrain classification is authoritative and what the surface renderer actually receives. The older July 28 task raised this question but contains stale paths, lifecycle instructions, and assumptions. This draft replaces it with a bounded read-only trace.

## Read first

- `docs/wiki/technical/terrasim.md`
- `docs/wiki/technical/sphere_models_and_interactions.md`
- Current surface/geosphere/biome wiki pages and the relevant map/surface-view implementation.

## Review

1. Trace the actual map/tile data path from the controller or endpoint through serializers/views to the client.
2. Record the fields actually sent for terrain, elevation, latitude, precipitation, biome, and any derived classification. Do not infer the payload from model fields or service names.
3. Trace the current JavaScript classification/rendering functions and identify whether they consume a server-provided classification or derive one from raw tile data.
4. Inspect Ruby-side biome, biosphere, TerraSim, terrain-generation, and validation code. Establish which code creates, stores, validates, or updates each relevant value and whether its output reaches the client.
5. Compare the current behavior with the established responsibility boundary: Map Studio prepares initial terrain; TerraSim calculates environmental state/evolution; the renderer displays supplied state. If the code differs, document the difference without treating the intended boundary as already implemented.
6. Reconcile the findings with the older PlanetBiome bridge and biome-placement tasks. Determine whether they describe a current data-model gap, an obsolete assumption, or a separate concern.

## Deliverable

A concise source-backed dataflow summary in the active wiki, including what is implemented, what is design intent, and any unresolved ownership decision. If a code change appears warranted, identify it as a separate candidate draft task; do not implement it here.

## Out of scope

- Adding elevation/lapse-rate logic before the ownership/dataflow question is answered.
- Creating PlanetBiome records or changing terrain generation.
- Moving biome classification into Ruby or JavaScript.
- Introducing new biome, cryosphere, or terrain services/models.
- Replacing FreeCiv/Civ4 map patterns or inventing new ecological data.
