---
status: draft
resume: false
priority: HIGH
type: implementation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

# TASK: Lazy Resource Materialization and RSpec Coverage

**Status:** DRAFT — implementation candidate; not approved for promotion or dispatch.

## Purpose

Validate and, if the audit confirms the gap, implement the lazy materialization of resource-deposit records from pre-existing hidden geological inventory. This is needed before mine construction and operation depend on deposits that have not yet been materialized as game records. Luna's PSR ice mining is an early consumer; this must not be deferred until Phobos/Deimos.

## Design authority

- [Survey, Body Characterization & Resource Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/survey_and_resource_discovery.md)
- [Astronomy and Survey Foundation](README.md)
- Existing ResourceDeposit model and the prior resource-deposit design decisions listed in the group README.

## Required distinction

- Orbital survey characterizes body-level composition and broad candidate resource-bearing regions. It does not establish exact mine-ready deposit locations.
- Local prospecting narrows a candidate site and may trigger deterministic materialization of a deposit/discovery record.
- Materialization creates or retrieves a game record for physical resources already represented in the hidden world model. It must not create, increase, or duplicate physical resource inventory.
- Survey/prospecting records evidence and knowledge. Extraction alone debits authoritative remaining inventory.

## Work

1. Inspect the current ResourceDeposit model, geological inventory representation, generation/initialization paths, survey/prospecting hooks, and all existing callers.
2. Reconcile the older DepositSpawner, plausibility-engine, lazy-spawn, and game-event proposals. Reuse suitable code; do not recreate the ResourceDeposit persistence layer.
3. Identify the canonical deterministic identity/key and source of truth for a materialized deposit. Preserve body/site/geological-parent relationships already supported by the model.
4. Implement only the smallest missing materialization behavior, using existing application conventions. Avoid random resource creation, parallel material catalogs, or speculative schema expansion.
5. Add focused automated RSpec coverage before relying on the behavior in mining workflows.

## Required RSpec coverage

- Same body/site/underlying inventory input produces the same materialized deposit identity and contents.
- Repeated survey/prospecting requests are idempotent and do not create duplicate records or duplicate quantities.
- Materialization does not increase authoritative physical resource totals.
- Distinct sites/inventory portions remain distinct without overlap or double allocation.
- Unknown/uncharacterized resources are not silently treated as zero or as a guaranteed deposit.
- Extraction/depletion updates the authoritative remaining quantity and subsequent materialization does not restore consumed resources.
- Relevant failure, retry, and transaction behavior follows existing project conventions.

Use factories and isolated specs where practical. Keep tests outside the game runtime/demo loop; rake demos are not substitutes for RSpec verification. Do not invent exact resource quantities or geological algorithms where the existing model/design does not establish them—raise unresolved ownership or algorithm choices in NEEDS_REVIEW.md.

## Dependencies and coordination

- Inspect current StarSim work and its handoff before changing any generation/initialization integration. Do not overlap active StarSim paths.
- Coordinate with the survey-foundation audit so the selected materialization contract matches the distinction between orbital characterization and local prospecting.
- This task must be completed and its RSpec coverage passing before Luna PSR ice mine construction/operation relies on lazy materialization. It is also a prerequisite for later Phobos/Deimos mining if their deposits use the same mechanism.

## Scope boundary

This draft authorizes no work until promoted. It does not authorize redesigning StarSim, changing body composition assumptions, or creating physical resources on survey. If source inspection shows the behavior already exists and is tested, document the evidence and close this task as unnecessary rather than reimplementing it.

**Handoff summary:** Inspect before implementing | deterministic lazy record materialization only | RSpec proves idempotency and inventory integrity
