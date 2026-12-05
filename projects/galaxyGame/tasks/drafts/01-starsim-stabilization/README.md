# StarSim Planetary Generation Stabilization

**Status:** Draft organization; tasks are not dispatched.

This phase separates the StarSim output-contract tests from the independent
procedural-generation quality work. Workstreams 01 (StarSim) and 02 (JSON data)
remain parallel.

## Intent and sequence

**SPEC-04 is the final API/output-contract task. After its human-review gate,
address the open StarSim generator issues.** StarSim work proceeds in parallel
with the independent JSON-data/material workstream. Once the generator
corrections are settled, review and adjust StarSim setup to use the already-
completed astronomy API clients. That setup review must also check compatibility
with the updated material files and conventions being developed in the JSON
workstream; unrelated generator work does not wait for the JSON workstream.

## Contract lane

- **SPEC-01 — Helper + procedural path:** completed.
- **SPEC-02 — Template path:** completed.
- **SPEC-03 — Hybrid identifiers:** completed.
- **SPEC-04 — Hybrid preservation:** draft, next; human review gate required
  before promotion or dispatch.

SPEC-01..04 are the output-contract/API-facing test series. Keep their scope
separate from the generator-quality tasks. SPEC-04 remains tests-only and its
scope is unchanged.

## Generator lane — drafts, not started

These are separate open tasks that have not yet been executed:

- **Hydrosphere composition generation audit:** investigation and decision
  first; determine whether procedural generation should produce composition.
- **Hydrosphere state_distribution fallback:** reconcile supported legacy
  shapes and liquid-value units, then update the relevant documentation.

The [completed hydrosphere composition schema-consistency task](../../completed/2026-08/2026-08-23-MEDIUM-BUG-FIX-HYDROSPHERE-COMPOSITION-SCHEMA-CONSISTENCY.md)
is a related reference for both tasks. The completed
[magnetosphere data-driven generation fix](../../completed/2026-08/2026-08-15-HIGH-FIX-MAGNETOSPHERE-STUB-CALCULATION.md)
is a pattern reference only, not a design mandate.

## Later / not moved in this pass

- Wormhole StarSim generation rules.
- NASA terrain pipeline.
- StarSim setup/API enrichment wiring, after generator fixes.

This folder is an organization and review area, not a dispatch queue. Every
task remains a draft until reviewed and explicitly promoted. Keep durable
design decisions in the project’s authoritative documentation; keep task
files bounded to their specific work.


## Next review and coordination

The existing generator drafts are active, unexecuted work—not stale backlog.
Review them after SPEC-04's final human-review gate:

1. Reassess the hydrosphere composition-generation audit using the completed
   composition-schema findings as reference. Keep the investigation/decision
   boundary; do not assume procedural composition generation is required.
2. Reassess the hydrosphere `state_distribution` fallback task, especially
   reader coverage, canonical meaning/units, and overlap with composition
   handling. Sequence or split work only where shared files or decisions
   actually conflict.
3. Review the remaining legacy StarSim-related tasks in `tasks/review/`
   (including procedural terrain quality, terrain-data pipelines, NASA/terrain
   acquisition, wormhole generation rules, and other StarSim-adjacent items).
   Classify each as still needed, completed, superseded, duplicated, or useful
   context to harvest. Do not revive old phase numbers or assume old task
   scopes remain valid.
4. After generator corrections, define the bounded StarSim setup/API-client
   integration task. Include a compatibility check against the current material
   data files and the conventions emerging from `02-json-data-review/`.

### Parallel work with JSON data

StarSim stabilization and JSON/material review are independent workstreams and
may proceed concurrently. The JSON workstream owns changes to material files
and their data conventions. StarSim tasks should consume the current agreed
material lookup/data interfaces rather than copy material definitions or
introduce a competing format. The later StarSim setup/API integration task
must verify that StarSim reads the updated material files correctly and identify
any required adapter or data-shape changes. This is a coordination checkpoint,
not a blanket blocker on generator fixes that do not depend on material data.

No legacy task is promoted, moved, or dispatched by this planning note. Keep
legacy source files in review until each disposition is supported by comparison
with current code, completed work, and current draft tasks.


## Legacy StarSim / terrain inventory — 2026-12-05

This is a planning disposition, not authorization to dispatch or to move source
files. The old task descriptions often predate the current StarSim architecture
and must not be treated as implementation specifications.

| Legacy item / cluster | Preliminary disposition | Reason / handling |
|---|---|---|
| `2026-06-12-LOW-FEATURE-PROCEDURAL-MAP-GENERATION-QUALITY` | Harvest into generator review | Directly concerns low-quality/pixelated procedural output and use of NASA-derived patterns. Its old "future tuning" framing is superseded by the current decision to address open generator issues after SPEC-04. Reuse its known symptoms and evidence; do not copy its speculative root causes. |
| `enhance_exoplanet_terrain_realism`, `fix_terrain_quality`, April terrain-quality variants | Consolidate / likely duplicate | These describe overlapping pattern selection, elevation scaling, smoothing, planet-type matching, fallback, and visual-quality concerns. Compare their specific symptoms with the two current hydrosphere/generator drafts and current code before deciding whether any distinct issue remains. Do not create a second broad terrain-quality task. |
| `geosphere_initializer_procedural_architecture` | Separate deferred design concern | Physical derivation of geosphere attributes and confidence/provenance is not the same as the current hybrid system-generator and hydrosphere corrections. Retain as future reference; revisit only when current generation work demonstrates the missing geosphere initialization behavior is needed. |
| `implement_protoplanet_terrain_generation`, `implement_small_body_terrain_generation` | Future capability; not current stabilization | These expand supported body classes and terrain physics. They should not be bundled into fixing current procedural generation for the playable systems. Reassess after current StarSim generation is reliable and a gameplay need is established. |
| `extract_reusable_terrain_patterns` | Historical / verify existing implementation before any revival | The task proposes a GeoTIFF-to-pattern pipeline and replacement of runtime GeoTIFF loading. Later completed work and current pattern files mean this must not be reimplemented from the old task. Keep only any demonstrably missing extraction or provenance requirement. |
| `complete_terrain_data_system`, `create_terrain_data_operations`, NASA acquisition pipeline | Broad future operations, not current generator fixes | These combine coverage expansion, storage, monitoring, downloads, admin tools, and maintenance. No evidence from this task review establishes a present need for an automated acquisition/maintenance platform. Do not turn these into current StarSim prerequisites. |
| `validate_sol_system_terrain_recreation` | Historical resilience/verification idea; check current coverage separately | This is a recovery/reproducibility exercise, not a generator feature. Keep only if current data custody/backup work still lacks a tested reconstruction path. |
| `separate_biome_data_from_geosphere` | Architecture decision required; defer | This is a cross-domain geosphere/biosphere data-model refactor, not a procedural generator bug fix. Do not make it a prerequisite without a current design decision and evidence from consumers. |
| `fix_terrain_grid_rendering_mismatch`, `fix_terrain_pixelation_resolution`, terrain quality investigation | Separate terrain rendering/quality lane; reconcile with completed rendering work | These describe output-grid versus renderer dimensions and pixelation. The Surface View terrain pipeline refactor and quality-assessor migration are completed tasks, but that alone does not prove every rendering issue is closed. Check current code/tests and the newer terrain-quality review before retaining a narrow outstanding bug. |
| `2026-08-07-HIGH-FEATURE-TERRAIN-DATA-BUILDER-EXPORT-GAMEPLAY-FIELDS`, generic terrain improvements, missing biome tile assets | Not StarSim generator scope | These concern gameplay-field export, surface-view infrastructure overlays, or frontend assets. Keep in their existing review/deferred-cleanup lanes; don't mix them into StarSim stabilization. |
| Wormhole spawning, wormhole topology, pathfinding, AI integration, and documentation tasks | Not StarSim terrain/generator cleanup | These are wormhole/network/AI-manager work. The old task to make wormhole generation consume StarSim rules may be relevant to a later dedicated wormhole-generation review, but the other network-planning tasks are not StarSim generator work. Do not pull them into this workstream. |

### Completed work that constrains legacy cleanup

- The May terrain-quality-assessor migration/test task is marked completed.
  The earlier terrain-backlog-alignment investigation records that the old
  generic `TerrainQualityService` proposals duplicated an existing
  `TerrainQualityAssessor`; do not recreate that service.
- The June procedural-generator template-selection task is in completed work.
  Its old failing-test report is historical evidence, not an open task.
- The Surface View terrain pipeline refactor is recorded in completed work.
  Rendering issues should be rechecked against the current implementation,
  not re-opened from stale task assumptions.
- SPEC-01 through SPEC-03 and the astronomy/NASA/exoplanet archive client work
  are completed. SPEC-04 remains the final API/output-contract draft and review
  gate.

### Cleanup rule

Keep the legacy source files where they are while this inventory is being
validated. The next cleanup pass should check remaining candidates against
current StarSim code, current data, completed task reports, and the two open
generator drafts. Only then classify each source as retained reference,
harvested into a current task, completed, superseded, or duplicate. A task
being old is not, by itself, evidence that its underlying issue is resolved.
