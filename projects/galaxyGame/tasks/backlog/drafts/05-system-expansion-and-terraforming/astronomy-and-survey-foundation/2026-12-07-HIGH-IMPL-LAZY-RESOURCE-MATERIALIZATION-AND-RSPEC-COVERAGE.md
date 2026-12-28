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

Validate and, if the audit confirms the gap, implement the lazy materialization of resource-deposit records from pre-existing hidden geological inventory. This is needed before mine construction and operation depend on deposits that have not yet been materialized as game records. Luna's PSR ice mining and lunar ore mining are both consumers of the shared resource/deposit spawning system; neither workflow can operate correctly while that system is inactive or before its required materialization behavior is available. This must not be deferred until Phobos/Deimos.

## Design authority

- [Survey, Body Characterization & Resource Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/survey_and_resource_discovery.md)
- [Astronomy and Survey Foundation](README.md)
- Existing ResourceDeposit model and the prior resource-deposit design decisions listed in the group README.

## Required distinction

- Orbital survey characterizes body-level composition and broad candidate resource-bearing regions. It does not establish exact mine-ready deposit locations.
- Local prospecting narrows a candidate site and may trigger deterministic materialization of a deposit/discovery record.
- Materialization creates or retrieves a game record for physical resources already represented in the hidden world model. It must not create, increase, or duplicate physical resource inventory.
- Survey/prospecting records evidence and knowledge. Extraction alone debits authoritative remaining inventory.

## Verified starting point (source audit)

At the inspected GalaxyGame main-branch snapshot (`2d057a6c8d31c6f340d3a56730b78991aa708a8e`):

- `ResourceDeposit` exists with location, material, initial/current mass, depletion, and status fields. Its model spec tests validations using an unsaved instance; it does not exercise persistence or spawning.
- The ResourceDeposit factory deliberately raises on persistence with the message that records must be created via `DepositSpawner`.
- The migration enforces exactly one location column, but no unique body/site/material key exists to guarantee idempotency.
- Repository source search found no `DepositSpawner`, `DepositSpawnerService`, `PlausibilityEngine`, or production creation/caller path for `ResourceDeposit`.
- Geosphere `stored_volatiles` already represents compound/location reservoirs, but the inspected code does not connect those reservoirs to spatial deposit records. The Geosphere wiki audit also flags processing paths that read reservoir values without decrementing them.

This is the initial source snapshot for the task, not a substitute for rechecking the implementation branch at dispatch time. The earlier full-suite run may establish whether the existing model spec passes, but aggregate suite counts alone do not prove lazy-spawn behavior.

## Work

1. Recheck the current ResourceDeposit model, migration, factory, model specs, geological inventory representation, generation/initialization paths, survey/prospecting hooks, and all existing callers.
2. Reconcile the older DepositSpawner, plausibility-engine, lazy-spawn, and game-event proposals. Reuse suitable code; do not recreate the ResourceDeposit persistence layer.
3. Identify the canonical deterministic identity/key and source of truth for a materialized deposit. Preserve body/site/geological-parent relationships already supported by the model.
4. Implement only the smallest missing materialization behavior, using existing application conventions. Avoid random resource creation, parallel material catalogs, or speculative schema expansion.
5. Add focused automated RSpec coverage before relying on the behavior in mining workflows. The existing `resource_deposit_spec.rb` is model-validation coverage only; extend or add service/integration specs for the actual materialization contract rather than mistaking the current model spec for lazy-spawn coverage.

## First consumer and scenario boundary

Luna PSR ice mining is the first explicit consumer to validate, not a future follow-up. The materialization contract must be proven before the mine workflow relies on it. Phobos/Deimos are later consumers that should reuse the same capability where appropriate; their composition discussion is what helped expose this shared dependency. Do not scope the implementation only around the later moons.

## Required RSpec coverage

- Same body/site/underlying inventory input produces the same materialized deposit identity and contents; enforce idempotency at the database/service boundary so concurrent requests cannot duplicate the same physical inventory portion.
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
