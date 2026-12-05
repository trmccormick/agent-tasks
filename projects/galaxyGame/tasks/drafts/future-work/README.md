# GalaxyGame Future Work Inventory

**Status:** Identified future work; not current priorities and not dispatch-ready.

This folder holds concerns that have been identified during planning but are
not needed for the current development focus. It keeps the active draft
workstreams small and prevents known future work from being mistaken for
current commitments.

The entries below are inventory and disposition notes, not approved task
specifications. Original legacy task files remain in their existing review or
archive locations. Do not move, delete, promote, or dispatch those source files
solely because they are listed here.

## StarSim and terrain

### Terrain quality — unresolved, deferred

Terrain quality in the current system is still poor. Completed quality-assessor
migration and historical rendering work do not mean the quality problem is
solved. However, general terrain-quality improvement is not a current priority:
the active StarSim focus is Earth, Luna, Mars, Venus, and Titan, and real
GeoTIFF terrain data is available and loads for those bodies.

The legacy task
`2026-06-12-LOW-FEATURE-PROCEDURAL-MAP-GENERATION-QUALITY` and related
`enhance_exoplanet_terrain_realism`, `fix_terrain_quality`, and April
terrain-quality investigations belong here as a distinct future workstream.
Do not fold them into SPEC-04, the current hydrosphere drafts, or immediate
generator corrections unless a specific defect is demonstrated on the active
five-body path.

When reactivated, first separate four concerns:

1. GeoTIFF source loading and data integrity;
2. procedural terrain generation for bodies or regions without source data;
3. terrain quality assessment/scoring;
4. frontend rendering, resolution, and presentation.

The old quality tasks overlap in pattern selection, elevation scaling,
smoothing, planet-type matching, fallback, and visual-quality concerns. Do not
create multiple broad replacement tasks. Reassess and consolidate only when
there is an active requirement and current code/data evidence.

### Other deferred terrain and StarSim concerns

| Legacy item / cluster | Disposition | Reason / future handling |
|---|---|---|
| `geosphere_initializer_procedural_architecture` | Deferred design concern | Physical derivation of geosphere attributes and confidence/provenance is distinct from current hybrid-system and hydrosphere corrections. Revisit when a concrete generation requirement needs it. |
| `implement_protoplanet_terrain_generation`, `implement_small_body_terrain_generation` | Future capability | Expands supported body classes and terrain physics; not required for current playable systems. Reassess after current StarSim generation is reliable and gameplay need is established. |
| `extract_reusable_terrain_patterns` | Historical; verify before revival | Proposes a GeoTIFF-to-pattern pipeline. Later completed work and current pattern files mean it must not be reimplemented from the old task. Retain only a demonstrably missing extraction/provenance requirement. |
| `complete_terrain_data_system`, `create_terrain_data_operations`, NASA acquisition pipeline | Broad future operations | Combines coverage, storage, monitoring, downloads, admin tools, and maintenance. No current evidence establishes a need for an automated acquisition/maintenance platform. |
| `validate_sol_system_terrain_recreation` | Historical resilience/verification idea | Check whether current data custody or backup work still lacks a tested reconstruction path before reviving. |
| `separate_biome_data_from_geosphere` | Deferred architecture decision | Cross-domain geosphere/biosphere data-model refactor; not a procedural generator bug fix. Requires a current design decision and evidence from consumers. |
| `fix_terrain_grid_rendering_mismatch`, `fix_terrain_pixelation_resolution` | Separate rendering/quality lane | Historical grid/rendering and pixelation concerns. Reconcile with current code and completed Surface View pipeline work before creating any narrow bug task. |
| `2026-08-07-HIGH-FEATURE-TERRAIN-DATA-BUILDER-EXPORT-GAMEPLAY-FIELDS`, generic terrain improvements, missing biome tile assets | Not StarSim generator scope | Gameplay-field export, surface-view overlays, or frontend assets. Keep in their existing gameplay/UI/deferred-cleanup lanes. |

### Completed work that constrains future terrain work

- The May terrain-quality-assessor migration/test task is completed. The
  earlier terrain-backlog-alignment investigation records that generic
  `TerrainQualityService` proposals duplicated an existing
  `TerrainQualityAssessor`; do not recreate that service.
- The June procedural-generator template-selection task is completed. Its old
  failing-test report is historical evidence, not an open task.
- The Surface View terrain pipeline refactor is completed. Recheck any rendering
  issue against current implementation rather than reviving stale assumptions.
- SPEC-01 through SPEC-03 and astronomy/NASA/exoplanet archive client work are
  completed; SPEC-04 and the current generator drafts remain in the active
  StarSim workstream, not here.

## Other StarSim-adjacent future work

### Wormhole generation and network systems

Wormhole spawning, topology, pathfinding, AI integration, and documentation
tasks are separate wormhole/network/AI Manager work, not terrain or current
StarSim generator cleanup.

The legacy task to make wormhole generation consume StarSim rules may merit a
later dedicated wormhole-generation review. Keep topology, pathfinding, AI
integration, and documentation work separate; do not pull them into current
StarSim stabilization.

### NASA terrain acquisition and data operations

Older tasks such as `develop_nasa_data_acquisition_pipeline`,
`complete_terrain_data_system`, and `create_terrain_data_operations` assume
a broad automated discovery/download/maintenance platform. Completed
astronomy/NASA/exoplanet archive client work changes that context. Do not
reimplement old acquisition assumptions without verifying a concrete current
gap.

## Revisit criteria

Promote an item from this inventory into an active draft only when:

- a current gameplay, simulation, or data requirement makes it necessary;
- current code, data, tests, and completed work have been checked;
- the scope is separated from adjacent concerns (for example, source loading
  versus procedural generation versus rendering);
- the wiki or other authoritative project documentation is updated with any
  durable design decision; and
- a bounded task can state its target, dependencies, and acceptance criteria.

Until then, this README is a parking place for identified future work, not a
backlog to execute in order.
