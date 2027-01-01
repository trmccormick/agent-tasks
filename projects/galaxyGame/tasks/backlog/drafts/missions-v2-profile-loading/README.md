# V2 mission profile loading and authoring cleanup

**Status:** Draft package — planning only; not approved for backlog promotion or dispatch.

## Purpose

This folder coordinates the focused EngineV2 mission-definition loading work and its dependencies. It is a planning index, not the authority for mission architecture, authoring rules, or runtime intent.

The GalaxyGame wiki owns the durable design. Implementation tasks must follow the applicable wiki guidance and any explicit owner-approved decisions recorded there. This README only tracks the workstream's evidence, unresolved decisions, draft locations, sequencing, and coordination. If research exposes a design gap, resolve the design in the wiki first; then update affected task links and acceptance criteria. Do not establish a competing contract here or in an implementation task.

This workstream does not authorize Manager runtime wiring, new task-effect handlers, mission-data edits, or conversion of the Luna Rake into a permanent operating model. Owner direction recorded 2026-12-28: the AI Manager runs mission tasks; Players and the Manager both build plans from reusable tasks. `missions/tasks_v2` is the unproven world-agnostic draft library; only needed tasks are copied into `missions_v2/tasks` and tested there. Mission JSON is corrected before code is changed, and code/tests follow cleaned data without hard-coded craft-name fallbacks. The current design authority is [AI Manager & Autonomous Coordinators](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/services/ai_manager.md), including its 2026-12-31 clarification of mission experiments, decision-time scoring, saved starting states, outcome evidence, and the long-term generalization goal.

Keep the concerns separate: this package owns mission/profile/phase/task loading and execution-contract work only. Mission definitions are candidate capabilities and scenarios; saved-state experiment orchestration, AI decision assessments, execution histories, comparative economic evaluation, and training-data pipelines are distinct concerns. The new wiki direction does not claim those capabilities are implemented and does not expand these EngineV2 tasks into training or strategic decision-scoring work.

## Work sequence and dependencies

Research is normally handled as a direct agent prompt, not as a formal implementation task file that passes through independent task review and promotion. The authoring-schema report is present at `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md` and received Grok GO as a research deliverable. Its findings are evidence for owner decisions, not an approved authoring contract. If additional read-only investigation is needed (for example, a fresh local profile-data inventory or bus-routing reconciliation), send a concise prompt that names the exact checkout/data scope, questions, evidence/report destination, and stop conditions. Do not add implementation-style branch, test, or acceptance ceremony to a research prompt.

The implementation sequence below is a planning map, not dispatch order. The unknown-effect fallback correction is complete and integrated on `develop`; its focused spec passed 24 examples with 0 failures. Unsupported actions now return `false`, so the older schema report's silent-success finding is superseded; the explicit `{ 'action' => nil }` regression example remains a separate deferred coverage follow-up in `NEEDS_REVIEW.md`. The aggregate-results task has been promoted to `tasks/backlog/current/` but is held from dispatch pending the owner decision recorded below about `execute_tasks` versus `run_next_task`; it is not currently the next authorized implementation. The data/schema reconciliation gate remains mandatory before any code work that consumes or interprets cleaned mission definitions. No EngineV2 code should compensate for unclean data. Each code item stays held until its prerequisites, review, and owner authorization are satisfied:

1. **Unknown-effect failure — completed** — `tasks/completed/2026-12/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md`. Unsupported actions now return `false`; no missing handlers were added. Focused spec: 24 examples, 0 failures. The explicit present-but-nil action test remains a deferred coverage follow-up.
2. **Stop-on-failure / aggregate task results — promoted but owner-held** — `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md`. Owns the thin structural gate (unprepared, empty, and non-executable plans fail), truthful aggregate outcome, and stop at the first failed task while preserving task identity and available reason. The AI Manager owns pausing, reporting, and retrying that same task later.
3. **Plan-executability checker — after the aggregate/API owner decision; not parallel dispatch** — `03-hlt-prototype-launch/2026-12-31-HIGH-FEATURE-ENGINE-V2-PLAN-EXECUTABILITY-CHECKER.md`. A fuller pre-execution validation callable before AI Manager/callers attempt to run a plan. The thin gate already belongs to the aggregate task; this checker is subsequent work, not a replacement or prerequisite for aggregate. Its authoritative task form, required effect fields, meaning of requirements at this layer, and caller enforcement point remain open review gates; do not infer answers here.
4. **Profile → mission-plan loader** — `2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md`. Load one selected profile and resolve its mission-plan reference only. It does not load phases/tasks or execute. Blocked by the owner-approved reference contract and selected local data verification.
5. **Ordered phase loader** — `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md`. Resolve existing phase documents in declared order; no task loading or execution. Depends on the profile/plan contract and loader.
6. **Phase task-reference loader** — `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md`. Resolve task definitions from one already-loaded phase; depends on ordered phase loading and the approved task-reference/path contract.
7. **Task parameter substitution — evidence-gated** — `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md`. The 2026-12-28 owner note reports `$unit`, `$satellite`, `$robot`, `$area`, and `$result_flag` in effects and preconditions, while the research report did not establish a selected mission use of `$target_body`. Confirm exact occurrences and binding sources from cleaned local JSON and the approved schema before implementation. No guessed bindings or hard-coded craft-name fallbacks.
8. **Public settle composition** — `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md`. A later integration slice only after the required loaders/results are implemented and reviewed and the Manager-to-deployment ownership decision is recorded. Do not use it to decide architecture.

Do not dispatch more than one implementation task at a time. A downstream task must be rechecked against the actual integrated interface, not assumed ready because its draft exists. If a prerequisite or actual selected mission data differs from the task's verified starting point, stop and split/revise the affected task rather than broadening it.

The original broad authoring-contract task is retained as a non-dispatchable parent map at `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md`. The original broad loader task is retained as a non-dispatchable parent/scope map at `2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md`. The original profile-data correction task is retained as a non-dispatchable parent map at `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-PROFILE-DATA-CORRECTION.md`. Do not dispatch it. Its profile-to-plan entry point is now a focused draft; phase loading, task references, parameter substitution, and public execution are already separately scoped. Luna Rake delegation is not bundled into these tasks and requires a separate owner decision after the public engine boundary is settled.

## Coordination with current EngineV2 and demonstrator work

- The EngineV2 sequence includes the completed unknown-effect correction, the promoted-but-held aggregate-results task (`03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md`), and the subsequent plan-executability checker draft (`03-hlt-prototype-launch/2026-12-31-HIGH-FEATURE-ENGINE-V2-PLAN-EXECUTABILITY-CHECKER.md`). Aggregate owns the thin structural gate and truthful stop-on-first-failure result if that batch API is retained; the checker is fuller pre-execution validation and retains its open schema/caller questions as review gates. Do not dispatch either task until the relevant owner decision and review gates are resolved.
- The December 24 HLT demonstrator baseline has its own provenance, mission-sequence, port-capacity, three prerequisite, inventory-shortage, and synthesis evidence tasks. Use those reports for the actual producing run; do not substitute a remote/default-branch snapshot.
- The EngineV2 bus-routing discrepancy was independently reviewed on 2027-01-01. Its existing draft, `2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md`, is retained as a reusable read-only research prompt brief, not a formal implementation task. Historical references were verified: LegacyPortAdapter commit `b3beff3490f424449270998ea4a18c0ad9253573`, `register_to_bus` implementation commit `bd549c1511819211490ed623895c79d7498f205d`, and follow-up `70fdc21a2564ceaf340db60262d2fc5962c9689f`. Current `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` retains the same registration/routing behavior and no tracked production consumer of `bus_routing_table`; actual persisted resource flow remains unverified. Owner selection/authorization is required before a direct research prompt. This remains separate from profile loading unless a later owner decision establishes a direct dependency.
- A focused task may identify a dependency or evidence gap, but must not silently expand into another task's scope or create implementation work without owner review.


## Reconciliation addendum — 2027-01-01

The one-task EngineV2 outcome API, `run_next_task`, was implemented and merged into GalaxyGame `develop` (commit `b8673be4`). The current `develop` source contains that method, while `settle` still calls the unchanged `execute_tasks` batch loop. The active AI Manager wiki records that no game code currently calls `run_next_task`, that its cursor is in-memory, and that `execute_tasks` ignores that cursor; do not mix both APIs on one engine instance.

The aggregate-results task remains in `tasks/backlog/current/`, but is **held from dispatch pending an owner decision**: should `execute_tasks` remain as a separate batch API with truthful aggregate/stop-on-first-failure semantics, or should it be superseded in favor of the Manager-facing one-task API? The numbered work sequence above is a dependency/review map, not authorization to dispatch the aggregate task. Do not infer the answer from the fact that the aggregate task was promoted.

The plan-executability-checker remains a separate draft after the aggregate-results decision. Its invalid-plan boundary is partly owner-approved, but the authoritative supported task forms, action-specific required fields, and enforcing caller still require evidence/owner review. Keep its fuller validation separate from the aggregate task's thin structural gate.

The Luna Rake inventory-preseeding and `KEEP=1` transaction findings remain outside this EngineV2 loader workstream. They are separate Rake/scenario-harness concerns and must not be folded into these generic EngineV2 tasks.

No application code, specs, mission data, branches, or task lifecycle state were changed by this reconciliation.

---

## Research handling and task sizing

The schema report is present at `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md` (blob `510bd0cee24b9c798b37f36a790a74938991df99`) and received Grok GO for research scope/evidence/completeness. Human authorization closed the research task only; it did not approve an authoring policy or implementation. Its evidence boundary is the reported local checkout at `develop` SHA `b74315a8b1dddeb8cb98e37108d2752a9042d2b4`. A later remote `develop` snapshot at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` tracks one profile and two mission-facing task files under `missions_v2/`, but no mission plans, phase documents, manifests, reusable `missions/tasks_v2` library, or validator scripts. The tracked profile still uses inline phases and has no `mission_plan_ref`. This newer tracked-tree evidence does not establish the contents of owner-local ignored files or identify the currently selected cleaned profile set. Recheck those files in the actual working checkout before data-dependent implementation.

The bus-routing reconciliation and any profile-data inventory are read-only investigations. Treat their existing draft files, if retained, as reusable prompt briefs rather than formal tasks that must pass implementation review. Most such work should be sent directly to the appropriate agent with concise evidence questions and a report destination.

Keep code tasks small enough for Qwen and the owner to complete and verify incrementally. The loader boundaries above are intentionally separate. Do not bundle profile resolution, phase loading, task loading, parameterization, effect dispatch, result aggregation, Rake behavior, and AI Manager decisions into one assignment. The next task should be selected only after its predecessor's behavior and interface are verified.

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

## Design authority

The following GalaxyGame wiki pages are authoritative for system intent and design. Read the relevant sections before reviewing or dispatching a task:

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md) — mission/profile/task concepts, execution lifecycle, shared Player/AI Manager boundary, operational visibility, and authoring/UI intent.
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md) — AI Manager responsibilities, EngineV2's intended execution role, domain-operation evidence, Luna/HLT sequencing, and implementation boundaries.

If the wiki and a draft disagree, do not treat the draft as an alternate design authority. Identify the discrepancy, resolve it through an owner-approved wiki change, and then reconcile the affected draft. The research report is evidence for owner decisions, not an approved design contract by itself.

## Completion

The package is ready for owner review when schema evidence, owner contract decisions, documentation alignment, the narrow profile-to-plan loader, downstream phase/task loaders, read-only profile-data inventory, and later owner-approved profile-specific corrections remain clearly sequenced; the broad historical loader cannot be mistaken for a dispatchable task; and the separate bus-routing reconciliation remains independent. Nothing is promoted or dispatched by creating or revising this package.

## Separate EngineV2 port compatibility research — 2026-12-31

The [connect_units port compatibility research draft](2026-12-31-HIGH-RESEARCH-ENGINE-V2-CONNECT-UNIT-PORT-COMPATIBILITY.md) traces task-effect port labels against current blueprint port schemas, the legacy adapter, and actual local mission data. It is distinct from bus-registration/routing reconciliation and from the general profile/phase/task inventory. It remains read-only and draft-only; do not add effect handlers or change mission data by assumption.
