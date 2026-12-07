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

The Luna mission Rake is a useful integration reference because it currently performs parts of this loading flow. The goal is to move reusable file loading and reference resolution into the engine, not to copy the Rake's mission-specific behavior or turn the engine into a Luna-only runner.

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
