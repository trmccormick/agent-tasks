---
status: draft
priority: MEDIUM
type: feature
system_domain: AI_MANAGER | TASK_EXECUTION | STRUCTURES
mvp_alignment: LUNA_LAVA_TUBE_CONSTRUCTION
local_worker_safe: true
created: 2026-06-26
updated: 2026-12-21
---

# TASK: Implement the Structure Construction Effect for TaskExecutionEngineV2

**Task filename:** `2026-06-26-MEDIUM-FEATURE-IMPLEMENT-CONSTRUCT_STRUCTURE_EFFECT.md`

**Status:** Consolidated final task specification in the AccessPoint and lava-tube construction workstream. It is not awaiting another independent draft-review round. Implementation remains subject to Tracy's dispatch authorization.

## Objective

Replace the current `construct_structure_from_effect` stub in TaskExecutionEngineV2 with a real, validated structure-construction operation that creates the appropriate structure instance at a settlement and links it to its blueprint and construction context.

This handler supports the reusable Worldhouse construction pipeline. It must use the approved structure and feature architecture; it must not recreate the legacy `Structures::AccessPoint` model or use its `conversion_status` lifecycle.

## Prerequisites

- Complete the architecture/migration task `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md`.
- Confirm the current structure model, blueprint loading/validation, settlement ownership, construction-job conventions, and operational-data patterns from the actual `upgrade/rails-8.2` checkout.
- Confirm whether the effect is used by active mission/task_v2 definitions before changing its behavior. Existing active phases that do not use the effect must continue to work.

## Implementation

1. Inspect the current `construct_structure_from_effect` handler and its callers, effect schema, TaskExecutionEngineV2 error handling, and all structure creation services.
2. Identify the authoritative structure creation path. Prefer an existing service/job if one owns construction semantics; do not place a second independent creation pathway in the engine.
3. Define and validate the effect inputs needed to identify the settlement, blueprint, placement/context, and any required construction job. Do not assume the old proposed fields or a particular model name until verified.
4. Create the structure through the authoritative path and persist the appropriate blueprint association and settlement/context relationship.
5. Return success only after the operation has actually succeeded. Invalid/missing blueprint, settlement, placement, or incompatible structure inputs must raise the established domain error or a clearly typed equivalent; do not log and return true.
6. Make the operation safe against accidental duplicate execution according to the engine's existing idempotency/retry conventions.
7. Keep natural geological AccessPoints separate from constructed structures. If a structure represents an airlock, hangar, seal, connector, support, or other hardware attached to an opening, link it to the feature through the approved association rather than treating the hardware itself as the natural opening.
8. Add focused unit/service/engine specs and update only the necessary effect fixtures/task_v2 examples.

## Acceptance criteria

- [ ] The handler no longer reports success without creating or locating the intended structure.
- [ ] Structure creation goes through the authoritative service/job/model path.
- [ ] Blueprint and settlement/context validation are explicit and covered by specs.
- [ ] Failures use the established domain error pattern and cannot silently return success.
- [ ] Retry/idempotency behavior is verified and does not create duplicate structures.
- [ ] Natural geological AccessPoint records remain feature records; engineered hardware is represented as structures.
- [ ] No reference to legacy `Structures::AccessPoint` or `conversion_status` is introduced.
- [ ] Existing active TaskExecutionEngineV2 flows remain compatible.
- [ ] Focused specs and the relevant Docker Compose RSpec/Rake verification pass.

## Boundaries

- Do not implement a generic manufacturing effect here; that remains a separate capability only if later evidence justifies it.
- Do not broaden this task into a redesign of TaskExecutionEngineV2, AI Manager, settlement deployment, or the entire Worldhouse pipeline.
- Do not invent `Units::Structure` or any other model/service if an authoritative construction path already exists.
- Do not edit mission JSON unrelated to this effect.
- Do not add persisted-data migration/backfill work. This is a development-stage code/architecture change; reconcile only actual development fixtures, seeds, examples, or JSON references found during the implementation.
- No commit or push without separate explicit authorization.

## Dependencies

**Blocked by:** `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md`.

**Parent pipeline:** `2026-06-20-HIGH-FEATURE-MEGA-STRUCTURE-CONSTRUCTION-PIPELINE.md`.

## Closeout

Record the effect contract, authoritative creation path, validation/error behavior, idempotency handling, changed files, and focused Docker-based test results.
