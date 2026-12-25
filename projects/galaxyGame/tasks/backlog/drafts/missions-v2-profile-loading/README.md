# V2 mission profile loading and authoring cleanup

**Status:** Draft package — planning only; not approved for backlog promotion or dispatch.

## Purpose

Recent V2 mission work exposed a mismatch between the intended file-based mission structure, the profile/template guidance, and what TaskExecutionEngineV2 currently loads. The Luna mission Rake contains a working example of some V2 profile/plan/phase resolution, but also contains mission-specific setup and hardcoded behavior that must not become generic engine behavior.

This workstream establishes the reusable mission-definition contract and loading boundary needed by the AI Manager. It does not implement Manager strategy/runtime wiring or turn the Luna Rake into a permanent operating model.

## Intended structure to confirm

The expected separation is a working hypothesis, not an approved schema. Verify it against current local templates, Luna fixtures, code, tests, validators, and the active wiki before treating it as canonical:

- **Profile:** mission identity, objective, target/context, constraints, and supported references to plan/manifest.
- **Mission plan:** phase sequence/organization and references to phase definitions.
- **Phase:** bounded stage, reusable task references, and phase-level conditions/dependencies.
- **Manifest:** supported hardware/resources/capabilities and other execution inputs under the established contract.
- **Task:** reusable operation definition; mission-specific choices/configuration should be supplied through supported inputs rather than near-duplicate task definitions.

The intended profile layout is one JSON file directly under missions_v2/profiles/. The current Rake resolves a named profile directly from MISSIONS_V2_PROFILES_PATH rather than recursively discovering subfolders. Confirm this against the producing checkout and current code. Classify older inline phases as legacy compatibility, an alternative, or unsupported using code and tests. Do not commit raw JSON data or overwrite ignored/uncommitted local files.

## Work sequence and dependencies

1. **Authoring contract/template** — Confirm the source-backed profile/plan/phase/manifest/task contract and clarify the active template/wiki. This remains the prerequisite for generic profile loading and mission-data correction.
2. **Generic profile/mission-plan loader** — After the contract is confirmed, add only generic profile → plan → phase → task/manifest loading and reference resolution to TaskExecutionEngineV2. Preserve verified legacy callers. Keep DAG scheduling, runtime parameter interpolation, effect dispatch, and Luna-specific setup separate unless the approved contract proves otherwise.
3. **Mission profile/data correction** — Coordinate with the confirmed contract and loader. Inspect the actual local/ignored data, preserve unrelated work, and make no mission-data edits without explicit owner approval.
4. **Bus-routing reconciliation** — The focused read-only task 2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md investigates the distinct historical LegacyPortAdapter / register_to_bus discrepancy. It is independent evidence work and does not block profile loading or authoring unless an owner decision establishes a direct dependency.

The former broad TaskExecutionEngineV2 readiness audit is retained as a non-dispatchable parent/scope map at 2026-12-10-HIGH-ARCHITECTURE-TASK-EXECUTION-ENGINE-V2-READINESS-AUDIT.md. Do not dispatch it. Its loading, phase, parameter, unknown-effect, and demonstrator-run topics are already represented by newer focused drafts/evidence tasks; its bus-routing question has its own focused task. Full Luna/HLT Rake comparison and broad AI Manager dependency mapping are not automatically recreated.

## Coordination with current EngineV2 and demonstrator work

- The December 24 EngineV2 drafts separately cover ordered phase loading, phase task references, generic task parameters, unknown-effect failure, aggregate task results, and public settle integration. Avoid duplicating those objectives in this package.
- The December 24 HLT demonstrator baseline has its own provenance, mission-sequence, port-capacity, three prerequisite, inventory-shortage, and synthesis evidence tasks. Use those reports for the actual producing run; do not substitute a remote/default-branch snapshot.
- A focused task may identify a dependency or evidence gap, but must not silently expand into another task's scope or create implementation work without owner review.

## Boundaries

- This is a draft planning package, not authorization to edit local mission JSON or application code.
- Do not bulk-rewrite historical files under missions_v2; begin with the current active profiles/plans/phases/manifests and relevant examples.
- Do not confuse the reusable missions/tasks_v2 library with the mission-facing missions_v2/tasks collection. Establish their relationship from the active wiki and actual consumers.
- Do not copy Luna Rake inventory seeding, settlement bootstrap, fixed phase ordering, special path fallbacks, outcome verification, or mission-specific setup into the generic engine.
- Do not broaden this into placeholder effect-handler implementation or all end-to-end AI Manager operations.
- Do not lock blueprint-dependent quantities, masses, costs, crew/equipment counts, schedules, or other mission values while blueprint work remains in progress.
- Keep task files thin and point to the active wiki for durable design decisions.
- Do not commit raw JSON data files; follow the current local-data workflow and preserve ignored/uncommitted files.
- All tasks remain drafts until independently reviewed and approved. Dispatch one task at a time; tasks/active/ must contain no more than one task.

## Design authority and starting points

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)
- galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb
- galaxy_game/config/initializers/game_data_paths.rb
- galaxy_game/lib/tasks/luna_mission.rake
- Current local data/json-data/missions_v2/ templates, profiles, mission plans, manifests, phases and tasks; these may be gitignored and must be inspected in the actual checkout.

## Completion

The package is ready for owner review when the authoring-contract, loader, and profile-data drafts remain clearly sequenced, the bus-routing reconciliation is separately scoped, and the superseded broad audit cannot be mistaken for a dispatchable task. Nothing is promoted or dispatched by creating or revising this package.