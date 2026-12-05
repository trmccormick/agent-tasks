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
