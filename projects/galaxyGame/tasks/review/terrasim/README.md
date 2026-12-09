# TerraSim Review Archive

This folder indexes TerraSim-related task material reviewed during consolidation. The active workstream is in `tasks/drafts/terrasim/`; all drafts remain unapproved.

## Rewritten into drafts

- `review/deferred-cleanup/2026-07-28-HIGH-RESEARCH-TERRASIM-UI-BIOME-DATAFLOW.md` — replaced by `drafts/terrasim/02-biome-terrain-classification-dataflow.md`. The original had stale `projects/galaxy_game` paths, forced backlog-to-active movement, a pre-work synthesis gate, and an outdated claim about TerraSim being the sole authority for all terrain/biome classification. The question is retained, but the current wiki responsibility boundaries govern the investigation.
- `review/oldest-tasks-to-check/backlog_april_2026/terrasim_biome_placement_refinements.md` — its broad cost-based terraforming strategy, AI decision-making, atmospheric engineering, artificial biome, and Digital Twin scope is not a TerraSim task. Relevant responsibilities are separated across the TerraSim, AI Manager, Worldhouse, and Digital Twin wiki pages. It is superseded as a task proposal; retain only as historical review evidence.
- `review/oldest-tasks-to-check/backlog_april_2026/planetbiome_bridge_terrasim_prerequisites.md` — the claimed Phase 4 prerequisite and static-display/dynamic-simulation split are stale assumptions. Its dataflow question is absorbed into draft 02; no bridge implementation is approved.

## Kept separate / not moved into TerraSim

- `review/oldest-tasks-to-check/digital_twin_service.md` and `backlog_april_2026/2026-03-30-HIGH-FEATURE-DIGITAL-TWIN-SCHEMA.md` — Digital Twin is a separate Admin/developer scenario workspace that uses TerraSim, not part of the TerraSim engine. Keep its backlog separate.
- The atmospheric-transfer/skimmer tasks and handoffs — these concern resource extraction/transport and operational cargo behavior. They may call TerraSim transfer services, but they are not general environmental-simulation work.
- The old Phase 6 terraforming calculation infrastructure and April atmospheric evaluator proposals — preserve as historical material; current transfer and sphere services plus the active wiki supersede their old assumptions. Reassess only if a concrete current gap is identified.
- `manual_terrasim_test_execution.md` — stale commands, expected thresholds, and test-suite failure targets. Do not run or reuse those acceptance expectations without a fresh test plan.
- `create_missing_service_documentation.md` — StarSim/AI Manager documentation proposal, not TerraSim-specific.

## Current draft sequence

1. Runtime entry points and elapsed-time contract.
2. Biome/terrain classification dataflow.
3. Deferred reference-world calibration/process evaluation.

No task has been dispatched or promoted.


## Atmospheric escape and planetary-history reconciliation — 2026-12-09

- `completed/2026-08/2026-08-02-HIGH-FEATURE-ATMOSPHERIC-LOSS-SOLAR-WIND-EROSION.md` — retain as the historical implementation record. Its original premise that no runtime loss existed is stale: the current TerraSim atmosphere service already removes per-gas mass. The file's frontmatter says `active` while it resides under `completed`, and its body still says `BACKLOG`; treat that as stale task metadata, not as an instruction to reopen or dispatch it. The active implementation and design status are recorded in [Atmospheric Escape, Retention & Recovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/atmospheric_escape_and_recovery.md) and [Atmosphere Gas Inventories & Evolution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/atmosphere_gas_inventories_and_evolution.md).
- `completed/2026-08/2026-08-15-HIGH-FIX-MAGNETOSPHERE-STUB-CALCULATION.md` and `completed/2026-08/2026-08-07-RESEARCH-PARENT-MAGNETOSPHERE-INFLUENCE-GAMEPLAY-VALUE.md` — retain as completed generation-time work and its gameplay-value assessment. They do not establish a runtime, time-varying parent-field model or justify treating a magnetic field as a universal atmospheric-loss switch.
- `completed/2026-07/2026-07-14-HIGH-ARCHITECTURE-BIOSPHERE-DEVELOPMENT-MODELING.md` — retain as historical design exploration, not as an approved schema or scoring specification. Its durable question is the separation of past environmental opportunity, present habitability, actual/extinct life, and what players know. Its fixed age thresholds, scoring weights, and simplified Mars/Venus conclusions should not be reused as implementation rules. See the active StarSim and TerraSim wiki for current boundaries and uncertainty treatment.

The remaining atmospheric questions are already captured in `projects/galaxyGame/NEEDS_REVIEW.md` and the active wiki: establish the production simulation cadence and elapsed-time contract, confirm mass/composition/pressure refresh behavior, and determine whether gameplay warrants refining the existing aggregate heuristic. No replacement implementation task is created by this review.
