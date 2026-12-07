# StarSim Planetary Generation Stabilization

**Status:** Draft organization; tasks are not dispatched.

This phase separates the StarSim output-contract tests from the independent
procedural-generation quality work. Workstreams 01 (StarSim) and 02 (JSON data)
remain parallel.

## Intent and sequence

**SPEC-04 is the final API/output-contract task. After its human-review gate,
address the open StarSim generator issues.** StarSim work proceeds in parallel
with the independent JSON-data/material workstream. Once the generator
corrections are settled, review and adjust StarSim setup to use the existing
Astronomy provider clients. Their isolated specs exist, but live-provider
compatibility and consumer integration remain unverified; validate the clients
rather than treating them as production-ready or recreating them. That setup review must also check compatibility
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

- **Hydrosphere composition generation audit:** distinguish standard procedural,
  hybrid/seed-completion, and accretion paths; determine whether any remaining
  composition gap matters to current use.
- **Hydrosphere state_distribution contract audit:** verify existing array-to-hash
  compatibility, inventory consumers, and resolve (or escalate) the conflict
  between phase-state percentages and surface-coverage semantics. No fix or wiki
  change is authorized by this investigation.

The [completed hydrosphere composition schema-consistency task](../../completed/2026-08/2026-08-23-MEDIUM-BUG-FIX-HYDROSPHERE-COMPOSITION-SCHEMA-CONSISTENCY.md)
is a related reference for both tasks. The completed
[magnetosphere data-driven generation fix](../../completed/2026-08/2026-08-15-HIGH-FIX-MAGNETOSPHERE-STUB-CALCULATION.md)
is a pattern reference only, not a design mandate.

## Current scope boundary

General terrain-quality improvement, expanded body-class generation, terrain
operations/acquisition infrastructure, and wormhole/network work are identified
future concerns, not current StarSim stabilization tasks. Their inventory and
disposition are recorded separately in
[future-work/README.md](../future-work/README.md). Do not pull them into the
current sequence unless a specific defect is shown to affect the active
five-body path.

This folder is an organization and review area, not a dispatch queue. Every
task remains a draft until reviewed and explicitly promoted. Keep durable
design decisions in the project’s authoritative documentation; keep task
files bounded to their specific work.


## Next review and coordination

Current StarSim implementation/stabilization work is underway. Coordinate against that work and do not dispatch overlapping changes to the same generator paths or shared files. The existing generator drafts remain the planning record; reconcile their scope with the current implementation handoff before any further dispatch.

The existing generator drafts are active, unexecuted work—not stale backlog.
After SPEC-04 passes its final human-review gate:

1. Reassess the hydrosphere composition-generation audit using the completed
   composition-schema findings as reference. Keep the investigation/decision
   boundary; do not assume procedural composition generation is required.
2. Reassess the hydrosphere `state_distribution` contract audit, especially
   reader coverage, canonical meaning/units, and overlap with composition
   handling. The current draft is investigation-only; implementation follows
   only if the evidence and owner decision justify it. Sequence or split work only where shared files or decisions
   actually conflict.
3. Address the existing generator corrections that are needed for the current
   StarSim path. Keep unrelated terrain-quality, coverage, and rendering
   concerns in the future-work area unless evidence ties a defect to the
   current five-body path.
4. After generator corrections, define the bounded StarSim setup/API-client
   integration task. Verify provider query/response compatibility and the
   consumer integration path for the existing astronomy clients. Include a compatibility check against the current material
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
