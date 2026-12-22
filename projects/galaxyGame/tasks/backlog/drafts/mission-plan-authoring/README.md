# Shared Mission-Plan Authoring and Administration

**Status:** Draft workstream — future UI work only; not approved for promotion or dispatch.

## Purpose

Track the later Admin and Player interfaces for the shared GalaxyGame mission-plan system. NPC mission plans are the initial practical use cases while reusable tasks, parameters, prerequisites, and execution are being established. This workstream must reuse that same system rather than create separate NPC, Player, or Admin mission engines.

## Design authority

- [Mission Profiles, Templates, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [Admin Dashboard and AI Manager](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/03_admin_and_ai_manager.md)
- [Interstellar Communications](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/interstellar_communications.md)
- [V2 mission profile loading and authoring cleanup](../missions-v2-profile-loading/README.md)

The wiki is the durable design authority. These task files should remain thin and identify only the UI work and its dependencies.

## Shared architecture contract

- NPC AI creates/selects/manages plans for NPC-controlled assets.
- Players later compose, save, and assign plans for their own assets through a simple UI.
- Admin pages provide authorized access to NPC plans, custom-mission installation/selection, operational inspection, and behavior adjustment.
- All three use the same mission-plan representation, reusable task definitions, parameter contract, prerequisite evaluation, and execution system. The difference is plan author, asset scope, and authority.
- Admin editing of an individual mission plan is distinct from changing an NPC's standing behavior policy.
- Reusable definitions and saved profiles are not active mission runs. Runtime state and outcomes remain authoritative simulation state.
- A craft may execute an already-loaded plan autonomously within its onboard capabilities and authority. Remote commands and acknowledgments are subject to communications delay.
- Inventory visibility is not cargo teleportation. Physical cargo transfers require logistics capacity and time. Exact pacing and balance remain open for later gameplay tuning.
- Inventory inspection and cargo-transfer controls are adjacent logistics UI, not part of the mission-plan builder task. Mission plans may invoke supported logistics tasks, but this package does not build the inventory UI or logistics simulation.

## Work sequence and gates

1. **Prerequisite — shared task and mission execution foundation.** The missions-v2-profile-loading package and its evidence-based follow-ups must establish the supported plan/task loading, parameter passing, prerequisite, and execution contracts. Do not duplicate or bypass that work.
2. **Admin NPC mission-plan management.** Refine the existing Admin AI Manager / mission workspaces to inspect NPC-authored plans and runs, install/select custom missions, and adjust authorized plan or behavior settings. Reuse existing prototype pages and shared services.
3. **Player mission-plan builder.** Once the task library, plan contract, and assignment APIs are ready, provide a simple Player UI to assemble plans from available tasks/templates, configure supported values and conditions, save profiles, and assign them to owned assets.
4. **Integration and permission verification.** Verify that NPC, Player, and Admin interfaces act on the same definitions and execution records with the correct ownership and authority boundaries.

The Admin task may be planned while the shared engine work proceeds, but it must not invent or simulate unsupported backend capabilities. The Player builder is explicitly downstream of a usable task catalog and execution contract.

## Review-folder reconciliation (2026-12-22)

| Existing review item | Disposition |
|---|---|
| `tasks/review/oldest-tasks-to-check/player_automation_systems.md` | Superseded as a broad/separate Player automation framework. Its useful Player plan-builder intent is carried forward in the thin Player UI draft in this package. The historical file is marked superseded. |
| `tasks/review/old-drafts/2026-11-05-MEDIUM-ARCHITECTURE-PLAYER-PLANS-UI-STATE-SIMULATION-STATE-REVIEW.md` | Retained in the review archive. The mission-profile versus active-run distinction is already covered by the current wiki; the remaining remembered-UI-state question is separate and not a prerequisite for this workstream. |
| `tasks/review/phase08-shipyards/2026-04-17-ADVANCED-CLAUDE-OPTIMIZE-MISSION-PLANS-AI-TRAINING.md` | Not pulled forward. It targets old mission-template/AI-training metadata and legacy data paths, not the shared authoring interfaces. Reassess separately against current AI learning design if still wanted. |
| `tasks/review/phase08-shipyards/2026-04-17-ADVANCED-CLAUDE-REFINE-MISSION-AI-MANAGER-ALIGNMENT.md` | Not pulled forward. Its bootstrap-to-operational transition and escalation scope is distinct from reusable mission-plan authoring and needs its own current-state review. |
| `tasks/review/phase16-eden-expansion/2026-05-29-HIGH-ARCHITECTURE-MISSION-PROFILE-RECOMMENDATION-ENGINE-V2.md` | Not pulled forward. Strategic mission recommendation/scoring is distinct from authoring and executing a selected mission plan; its assumptions and code references need a separate re-audit. |
| `tasks/review/phase07-depot-building/2026-08-08-HIGH-FEATURE-L1-DEPOT-PROFILE-PHASES.md` | Not pulled into this UI workstream. It is mission-specific L1 profile/phase data work with stale proposed values and unresolved placeholders; retain for a separate review against the current V2 authoring contract and current mission data before any reuse. |
| `tasks/review/deferred-cleanup/2026-07-05-LOW-ARCHITECTURE-EMERGENCY-MISSION-SYSTEM-DESIGN.md` and `2026-07-15-HIGH-FEATURE-FULL-PRECURSOR-MISSION-VALIDATION.md` | Left in their existing work areas. Emergency response and precursor integration validation are separate operational concerns, not plan-authoring UI tasks. |
| `tasks/backlog/drafts/missions-v2-profile-loading/` | Existing current draft package retained as the prerequisite for authoring/loading/execution contracts. Its parameter-binding investigation is updated; do not duplicate its loader or data-correction work here. |
| `tasks/backlog/drafts/l1-large-craft-construction/` | Existing future construction package retained separately. Its reusable mission-task pattern is a useful example of parameterized generic tasks, but craft construction is not part of this UI workstream. |

| `tasks/review/phase08-shipyards/2026-05-27-HIGH-ARCHITECTURE-VERIFY-TASK-EXECUTION-ENGINE-TASKS-V2.md` | Superseded by the newer read-only [TaskExecutionEngineV2/Rake readiness audit](../missions-v2-profile-loading/2026-12-10-HIGH-ARCHITECTURE-TASK-EXECUTION-ENGINE-V2-READINESS-AUDIT.md). The old task targets the legacy TaskExecutionEngine and obsolete `app/data` paths; do not dispatch it. |
| `tasks/review/oldest-tasks-to-check/backlog_april_2026/review_ai_mission_json_configuration.md` | Not pulled forward. It proposes broad legacy mission types, validators, and adaptive AI behavior without the current V2 profile/plan/task separation. Reassess only against current AI Manager strategy and the shared V2 contract. |
| `tasks/review/phase05-luna-calibration/2026-06-17-LUNA-SIMULATION-LOOP.md` | Not pulled forward as written. It is an older NPC expansion-decision proposal, assumes an L1 settlement exists, and emits a generic task artifact. Reconcile it separately against current NPC plan generation, current world state, and the V2 plan/task contract before reuse. |
| `tasks/review/phase16-eden-expansion/2026-07-15-HIGH-FEATURE-MISSION-PLANNER-TIER3-SOURCING.md` | Not pulled forward. This is a resource-sourcing/connectivity behavior task, not mission-plan authoring; keep it separate and revalidate against current sourcing design. |

Only the Player automation task's reusable UI intent was pulled forward from the review folder. The other items were not silently promoted or merged because they represent different systems or stale proposals.

## Boundaries

- No new mission engine, NPC-only task runner, Player-only task runner, or duplicate task definitions.
- No hardcoded task-specific equipment variants where a manifest parameter can identify the requested unit.
- No application code, API, schema, mission JSON, blueprint, operational-data, logistics simulation, or communications implementation is authorized by creating this draft package.
- Do not make inventory globally shared or instantly transferable.
- Do not prescribe exact communications or logistics delay formulas; tune after integrated gameplay exists.
- Do not move any task to backlog/current or dispatch it without the prescribed independent review and human approval workflow.
