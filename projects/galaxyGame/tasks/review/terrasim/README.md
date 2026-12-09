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
