---
status: draft
resume: false
priority: MEDIUM
type: feature
system_domain: ai-manager / task-execution
mvp_alignment: Luna demonstration and reusable mission execution
local_worker_safe: true
last_updated: 2026-12-07
---

# Add generic V2 profile and mission-plan loading to TaskExecutionEngineV2

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Tracy must review and approve before dispatch. Begin with a source-backed design/synthesis and stop for review before implementation if the agreed contract or public engine interface is unclear.

## Objective

Make `AIManager::TaskExecutionEngineV2` able to load the intended V2 mission structure through a generic, reusable entry point: mission profile → referenced mission plan → phase definitions → referenced task definitions, with manifest resolution where the established contract requires it.

The Luna mission Rake is the behavioral reference because it currently resolves a profile file directly from `MISSIONS_V2_PROFILES_PATH`, follows `mission_plan_ref` through `MISSIONS_V2_PLANS_PATH`, loads phase files through `MISSIONS_V2_PHASES_PATH`, and resolves task references through `MISSIONS_V2_TASKS_PATH`. The goal is to move this generic file loading and reference resolution into the engine. Do not copy its mission-specific settlement bootstrap, manifest inventory seeding, launch staging, hardcoded Luna phase execution order, fallback path search, or mission-specific outcome verification.

## Required work

1. Read the approved authoring contract and template clarification task before changing code.
2. Trace the current engine initializer, task-library loading, `plan_tasks`, phase/task resolution and manifest handling. Identify exactly what is already supported and avoid replacing working behavior.
3. Define a small generic engine API for loading a profile or a resolved mission definition. Preserve existing callers and supported legacy inputs unless the schema task establishes a safe migration path.
4. Resolve profile, mission-plan, phase, task and manifest references using the correct `MISSIONS_V2_*` path constants and explicit, validated reference rules. Do not rely on fragile string-prefix heuristics or accidentally join V2 paths under legacy `MISSIONS_PATH`.
5. Validate missing files, malformed JSON, missing references, duplicate/ambiguous identifiers and unsupported profile shapes with actionable errors that identify the source file/reference.
6. Preserve the distinction between the reusable `missions/tasks_v2` library and mission-facing `missions_v2/tasks` definitions. Do not merge their loaders or redirect their constants without evidence from the approved contract.
7. Preserve phase/task declaration order where the mission plan contract defines order; do not infer global order from folder names or file naming.
8. Keep execution/effect dispatch behavior separate. This task is for loading, resolution and planning inputs, not for implementing placeholder construction, transfer, manufacturing or verification handlers.
9. Refactor the Luna Rake to call the generic engine loading path where practical. Keep settlement bootstrap, inventory seeding, mission-specific setup, test fixtures and mission-specific verification in the Rake or their proper domain services.
10. Add focused tests for profile loading, plan/phase/task/manifest reference resolution, invalid/missing references, path boundaries, ordering, and backward compatibility. Add a focused integration test proving the Luna demonstration can use the generic loader without depending on Rake-only file-resolution logic.

## Historical engine work to reconcile before implementation

Do not treat this loader task as a blank-slate engine redesign. Review these earlier records and verify their current code/wiki status before adding scope:

- **V2.1 parameter interpolation:** The 2026-07-05 V2 design review explicitly identified `$variable` interpolation as unsupported by the then-current engine and required a resolution pass before execution. The July 6 canonical path-resolution task explicitly left parameter interpolation as a separate future engine task. Inspect current profiles/tasks and determine whether they use runtime parameters or interpolation tokens. If still required, define its inputs, supported fields, precedence and validation; keep it a separately testable concern rather than burying it in file loading.
- **Mission-plan DAG:** The July 6 implementation explicitly excluded DAG execution changes. Current session guidance states DAG dependencies belong in `mission_plans/`, not phase/task files. Verify whether the engine currently consumes the plan's dependency/order declarations or merely loads phase references. Loading a plan and scheduling its DAG are distinct capabilities. Do not implement DAG scheduling in this loader task unless the agreed contract makes it inseparable; otherwise propose a separate bounded follow-up.
- **Asset reservation/locking:** A November 21 V2.1 planning discussion included exclusive asset locking. No corresponding tracked implementation task was located in this search. Check the current wiki, engine, asset/inventory reservation services and tests for an existing equivalent. Record whether this remains a requirement, is already covered, or needs a separate task. Do not invent a lock model as part of profile loading.
- **LegacyPortAdapter:** The June 24 implementation task is recorded completed. It is a compatibility adapter for legacy port schemas; do not reimplement it or mistake it for the completed replacement topology system.
- **Hub bus routing / `register_to_bus`:** The July 1 hub-routing task records completion on July 2, including an engine action, six targeted specs, 19 examples with 0 failures, and a 13/13 Luna Rake result. However, the current source review found apparent differences from that completion report (registration direction is hardcoded to `in`; `register_bus_routing_rules` is not called by the current registration handler; some skipped/missing-prerequisite paths may still return success). A separate read-only reconciliation is now tracked in `2026-12-10-HIGH-ARCHITECTURE-TASK-EXECUTION-ENGINE-V2-READINESS-AUDIT.md` and `NEEDS_REVIEW.md`. Do not assume the old completion claim still describes current behavior, but do not reimplement or migrate this capability inside the profile-loader task. Any correction must be separately scoped from the audit evidence.
- **July 6 V2 canonical implementation:** Its approved scope was path constants and Luna Rake path resolution, explicitly excluding engine changes, interpolation, LegacyPortAdapter, and DAG execution. It did not establish that the engine generically loads a profile → mission plan → phases → task references.

Relevant historical sources:
- `summaries/2026-07-05-V2-DESIGN-REVIEW-FEEDBACK-FOR-GEMINI.md`
- `tasks/completed/2026-07/2026-07-06-HIGH-PROFILES-V2-CANONICAL-IMPLEMENTATION.md`
- `tasks/completed/2026-06/2026-06-24-HIGH-ARCHITECTURE-LEGACY-PORT-ADAPTER-IMPLEMENTATION.md`
- `tasks/completed/2026-07/2026-07-01-HIGH-ARCHITECTURE-HUB-BUS-ROUTING.md`
- `summaries/2026-07-07-HANDOFF-V2-MISSION-SYSTEM-TASK-CLEANUP.md`
- `SESSION_GUIDANCE.md` (especially the locked V2 structure and LegacyPortAdapter/DAG decisions)

Deliver a short disposition table in the loader task's synthesis report: **pull into this task / separate follow-up / already implemented / no longer required / needs owner decision**. Do not automatically absorb every historical proposal into this loader task.

## Design guardrails

- The approved active wiki and schema/template task are the authority for the intended structure; the Rake is evidence of current behavior, not a schema by itself.
- Do not hardcode Luna profile names, phase IDs, phase sequences, task IDs, or mission-specific setup into generic engine methods.
- Do not move the Rake's inventory seeding, deployment requirements, settlement creation, fixed phase list, or mission outcome verification into the generic loader.
- Do not rewrite the executor or add a new mission orchestration framework if the existing engine can be extended cleanly.
- Do not change the business meaning of tasks or their effects.
- Do not bulk-migrate old profile data in this task. The profile-correction task owns data cleanup.
- Preserve existing callers and legacy behavior where verified; report incompatible legacy shapes instead of silently guessing.
- Do not commit raw JSON data files. Follow the local-data workflow and do not overwrite ignored/uncommitted mission data.

## Acceptance criteria

- [ ] The engine exposes a documented generic entry point for loading a V2 mission profile and resolving its referenced plan, phases, tasks and manifest as defined by the approved contract.
- [ ] All V2 references resolve from their correct collection roots; legacy path constants are not used accidentally for V2 files.
- [ ] Loading errors are explicit and actionable for missing/malformed files and unresolved references.
- [ ] Mission plan order and task-reference order are preserved according to the schema.
- [ ] The generic loader has no Luna-specific IDs, phase ordering or mission bootstrap behavior.
- [ ] The Luna Rake delegates generic profile/plan/phase/task resolution to the engine where appropriate while retaining mission-specific setup and verification.
- [ ] Focused RSpec coverage proves normal loading, error paths, path separation and required compatibility behavior.
- [ ] Existing effect dispatch behavior is not broadened or misrepresented as part of this loader work.

## Dependencies

**Blocked by:** [Confirm the V2 mission authoring contract and clarify its templates](2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md).  
**Coordinates with:** [Correct the recently authored V2 mission profiles and supporting files](2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-PROFILE-DATA-CORRECTION.md).

## Progress / Resume

- **Done so far:** Scope drafted from the source comparison: the Rake resolves V2 profile/plan/phase/task references, while the engine currently does not independently load the complete file-based V2 structure.
- **Next step:** Owner review; after the authoring contract is confirmed, trace the exact current engine/Rake interfaces and implement the smallest generic loader extension.
- **Status:** Draft; not approved for dispatch.
