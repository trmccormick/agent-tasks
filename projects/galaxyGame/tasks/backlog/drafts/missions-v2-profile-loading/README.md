# V2 mission profile loading and authoring cleanup

**Status:** Draft package — planning only; not approved for backlog promotion or dispatch.

## Purpose

Recent V2 mission work exposed a mismatch between the intended file-based mission structure, the profile/template guidance, and what TaskExecutionEngineV2 currently loads. The prepared Luna mission Rake demonstrates parts of the file-resolution flow, but also contains mission-specific setup and hardcoded behavior that must not become generic engine behavior.

This workstream establishes the mission-definition contract and loading boundary for the prepared mission set and its execution callers. It does not implement Manager strategy/runtime wiring, task-effect handlers, or turn the Luna Rake into a permanent operating model. The shared `missions/tasks_v2` definitions are intended for both player-initiated and AI Manager-initiated operations; this package concerns how prepared missions reference/load their definitions, not a Manager-only task library.

## Intended structure to confirm

The expected separation below is a working hypothesis, not an approved schema. Verify it against current local templates, fixtures, code, tests, validators, and the active wiki:

- **Profile:** mission identity, objective, target/context, constraints, and supported references to plan/manifest.
- **Mission plan:** phase organization/order and references to phase definitions.
- **Phase:** bounded stage, reusable task references, and phase-level conditions/dependencies.
- **Manifest:** supported hardware/resources/capabilities and other execution inputs under the established contract.
- **Task:** reusable operation definition; mission-specific choices/configuration should be supplied through supported inputs rather than near-duplicate task definitions.

The expected profile layout is one JSON file directly under `missions_v2/profiles/`; confirm this against the producing checkout and current code. Classify older inline phases as legacy compatibility, an alternative, or unsupported using code and tests. Do not commit raw JSON or overwrite ignored/uncommitted local files.

## Work sequence and dependencies

1. **Schema evidence** — `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`. Read-only inventory of actual file shapes, source consumers, validators, tests, reference conventions, and legacy behavior. It does not edit documentation or choose policy.
2. **Owner contract decision and documentation alignment** — The former `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md` is now a non-dispatchable parent map. Review the schema report, settle unresolved owner decisions, then create a separate documentation/template-only task if changes are needed. Do not combine schema research with template/wiki edits.
3. **Profile → mission-plan loader** — `2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md`. One narrow upstream EngineV2 boundary: load a selected profile and resolve its mission-plan reference. It does not load phases/tasks or execute.
4. **Ordered phase loader** — `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md`. Resolves phase documents in the mission plan's declared order.
5. **Phase task-reference loader** — `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md`. Resolves task definitions referenced by one already-loaded phase; depends on ordered phase loading.
6. **Task parameter substitution** — `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md`. Separate runtime concern; applicability must be grounded in actual mission data and the approved task-input contract.
7. **Profile data inventory** — `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-PROFILE-DATA-INVENTORY.md`. Read-only local inventory and reference-chain audit after the schema and owner decisions are approved. Produces a file-level correction proposal; makes no edits.
8. **Profile-specific corrections** — The former `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-PROFILE-DATA-CORRECTION.md` is now a non-dispatchable parent map. Create small correction tasks only after the inventory report and explicit owner approval of exact files/keys. Runtime validation depends on the loader chain being available.
9. **Public settle integration** — `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md`. Later composition step, blocked by the unresolved Manager-to-deployment ownership decision and reviewed prerequisite interfaces.

The original broad authoring-contract task is retained as a non-dispatchable parent map at `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md`. The original broad loader task is retained as a non-dispatchable parent/scope map at `2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md`. The original profile-data correction task is retained as a non-dispatchable parent map at `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-PROFILE-DATA-CORRECTION.md`. Do not dispatch it. Its profile-to-plan entry point is now a focused draft; phase loading, task references, parameter substitution, and public execution are already separately scoped. Luna Rake delegation is not bundled into these tasks and requires a separate owner decision after the public engine boundary is settled.

## Coordination with current EngineV2 and demonstrator work

- The December 24 EngineV2 drafts separately cover ordered phase loading, phase task references, generic task parameters, unknown-effect failure, aggregate task results, and public settle integration. Avoid duplicating those objectives here.
- The December 24 HLT demonstrator baseline has its own provenance, mission-sequence, port-capacity, three prerequisite, inventory-shortage, and synthesis evidence tasks. Use those reports for the actual producing run; do not substitute a remote/default-branch snapshot.
- The bus-routing discrepancy is separate evidence work tracked by `2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md`; it does not block profile loading unless a later owner decision establishes a direct dependency.
- A focused task may identify a dependency or evidence gap, but must not silently expand into another task's scope or create implementation work without owner review.

## Boundaries

- This is a draft planning package, not authorization to edit local mission JSON or application code.
- Do not bulk-rewrite historical files under `missions_v2`; begin with current active profiles/plans/phases/manifests and relevant examples.
- Do not confuse reusable `missions/tasks_v2` with mission-facing `missions_v2/tasks`. Establish their relationship from the active wiki and actual consumers.
- Do not copy Luna Rake inventory seeding, settlement bootstrap, fixed phase ordering, special path fallbacks, outcome verification, or mission-specific setup into the generic engine.
- Do not broaden this into placeholder effect-handler implementation or all end-to-end AI Manager operations.
- Do not lock blueprint-dependent quantities, masses, costs, crew/equipment counts, schedules, or other mission values while blueprint work remains in progress.
- Keep task files thin and point to the active wiki for durable design decisions.
- Do not commit raw JSON data files; follow the current local-data workflow and preserve ignored/uncommitted files.
- All tasks remain drafts until independently reviewed and approved. Dispatch one task at a time; `tasks/active/` must contain no more than one task.

## Design authority and starting points

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/config/initializers/game_data_paths.rb`
- `galaxy_game/lib/tasks/luna_mission.rake`
- Current local `data/json-data/missions_v2/` templates, profiles, mission plans, manifests, phases, and tasks; these may be gitignored and must be inspected in the actual checkout.

## Completion

The package is ready for owner review when schema evidence, owner contract decisions, documentation alignment, the narrow profile-to-plan loader, downstream phase/task loaders, read-only profile-data inventory, and later owner-approved profile-specific corrections remain clearly sequenced; the broad historical loader cannot be mistaken for a dispatchable task; and the separate bus-routing reconciliation remains independent. Nothing is promoted or dispatched by creating or revising this package.