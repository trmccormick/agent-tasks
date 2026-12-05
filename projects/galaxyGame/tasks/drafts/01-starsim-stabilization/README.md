# StarSim Planetary Generation Stabilization

**Status:** Draft organization; tasks are not dispatched.

This phase separates the StarSim output-contract tests from the independent
procedural-generation quality work. Workstreams 01 (StarSim) and 02 (JSON data)
remain parallel.

## Intent and sequence

**Fix the procedural generator first, then adjust StarSim setup to use the new
astronomy API.** The shared astronomy API clients are already complete; API
wiring into StarSim setup follows the generator corrections, not the reverse.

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
