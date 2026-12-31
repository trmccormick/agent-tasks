---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: feature
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

## Agent Dispatch Interface

This task is currently a draft and is not dispatchable. Do not move it from `backlog/drafts/`, change its lifecycle status, or begin implementation while it remains a draft.

After independent review, human approval, and final-readiness promotion, the human may dispatch it from its approved backlog location. At that point, replace the task path below with the exact promoted path. The dispatched task must not point into `backlog/drafts/`.

```
You are the Implementation Agent.

Project: GalaxyGame
Task file: <agent-tasks>/projects/galaxyGame/tasks/backlog/<APPROVED_WORKSTREAM_OR_CURRENT_FOLDER>/2026-12-31-HIGH-FEATURE-ENGINE-V2-PLAN-EXECUTABILITY-CHECKER.md

Before implementation:
1. Read <agent-tasks>/README.md, rules/GUARDRAILS.md, rules/WIKI.md, SESSION_CLOSEOUT.md, projects/galaxyGame/README.md, and projects/galaxyGame/SESSION_GUIDANCE.md.
2. Read the README for the task's workstream folder and this task file in full.
3. Confirm the human has explicitly dispatched this task and that its status is active. Do not promote or activate another task.
4. Follow the Git Branch Setup section below exactly. Stop if the named base branch or starting SHA does not match the verified current state.
5. Work only within the task's stated scope and authorization. Do not commit, push, or integrate without separate explicit human authorization.
6. At closeout, provide the exact diff, required verification command and result, and confirmation that out-of-scope files were untouched. Follow SESSION_CLOSEOUT.md.
```

The handoff template is intentionally concise; task-specific instructions and evidence requirements belong in the task body.

## Draft status

This task is a draft awaiting independent review and human approval. It is not authorized for implementation or dispatch.

## Design authority — read before implementation

This task implements a narrow validation capability within existing GalaxyGame mission design; it does not define or revise mission semantics. The GalaxyGame wiki is authoritative:

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)
- [Missions V2 — Current Plan and Intent](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/missions_v2_current_plan_and_intent.md)

The wiki distinguishes profiles, mission plans, phases, manifests, and reusable task definitions. EngineV2 should execute a configured mission through its public mission interface; Rake is a test harness, not a second mission orchestrator. A file's presence or reference does not prove that its content is executable. Follow the wiki and owner-approved decisions. If implementation would require inventing mission semantics or changing the authoritative design, stop and report the decision needed.

## Task: Add an EngineV2 plan-executability checker

**Single objective**

Provide an automated plan-executability checker that the AI Manager and EngineV2 callers can invoke before attempting mission execution, so an unprepared, empty, or structurally non-executable plan fails fast with a clear reason instead of being treated as runnable.

The checker must establish that the plan contains executable task definitions with logical work/effects and the minimum required structure for the engine to make a real execution attempt. It must not claim that a plan is executable merely because it is non-empty or contains phase metadata.

## Git Branch Setup

- **Task branch:** `feature/engine-v2-plan-executability-checker`
- **Starting/base branch:** `develop`
- **Starting commit SHA:** `[MUST BE RECORDED BY THE FINAL-READINESS CHECKER FROM THE VERIFIED CURRENT develop TIP BEFORE PROMOTION]`
- **Integration target:** `develop`

This task is not ready for promotion or dispatch until the starting SHA is recorded. Do not infer it from the branch used when this draft was researched; that branch is historical drafting context, not an authorized implementation base.

At dispatch, verify that `develop` is the intended integration base and that the required EngineV2 and prerequisite changes are present. Create this task branch from the exact recorded SHA. Verify the branch points to that SHA before editing. Never implement directly on `develop` or `main`. If the recorded SHA is stale, the branch is missing, or a prerequisite is not integrated into `develop`, stop and request a refreshed readiness check. Integration into `develop` requires independent review and explicit human approval. Promotion of `develop` to `main` is a separate release decision.

## Verified starting point

Repository: `trmccormick/galaxyGame`  
Branch inspected for drafting: `main` (tracked GitHub source snapshot; not an implementation-base authorization)  
Engine: `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`  
Focused spec: `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

Source inspection established the following current shape and limitations:

- `initialize` sets `@task_plan = []`. `plan_tasks` later replaces it with a Hash. In the current inline-`phases` branch, the Hash values are phase metadata (`phase_name`, `location`, and `objectives`), not executable task definitions. The fallback branch selects and parameterizes task-library entries.
- The current private `execute_tasks` iterates the plan Hash and passes each value to `execute_task`; it does not first establish that the plan is prepared or executable.
- `execute_task` supports a top-level task Hash with either a nested `tasks` Array (each nested definition is inspected for `effects`) or a single task definition whose own `effects` are used. It defaults absent effects to an empty Array, so an empty/missing effects list can currently become a successful no-op. The executor does not use a `steps` Array as its execution sequence.
- `parameterize_task` contains a separate `steps`-array substitution path, but that is not evidence that `steps` are what `execute_task` executes. The checker must be based on the actual executor contract and approved task schema, not assume the two structures are interchangeable.
- `execute_effect` dispatches by effect `action`; the source snapshot inspected for this draft contains action-specific handlers and an unknown-action branch. Confirm the exact prerequisite version on `develop` before implementation; the unknown-effect failure correction is a dependency, not work to duplicate here.
- A representative tracked V2 task JSON has top-level `task_id`, `version`, `name`, `description`, payload/requirement-like data, top-level `effects`, and `metadata`. Its sample effects include actions not necessarily supported by the inspected dispatcher. Therefore the example is evidence of a data shape, not proof that every field or effect is valid or executable.

The source search did not establish a current `run_next_task` implementation in the inspected default-branch source. The public caller and demonstrator zero-task behavior must be located and verified against the actual `develop` starting point before wiring the checker. Do not infer a caller contract or claim existing integration from names or historical notes.

Relevant tracked sample inspected:
- `galaxy_game/data/json-data/missions_v2/tasks/task_titan_harvest_arrival_v2.json`

This is a source-level drafting baseline only. No tests, Rake tasks, or runtime flows were executed for this draft. The exact required task/effect fields and requirement semantics remain open where the existing source and approved wiki do not establish them.

## Scope

**Candidate edit surface (confirm at dispatch against the verified `develop` source and the caller contract):**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` — likely location for a focused private/public validation helper, depending on the existing public API and caller boundary.
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb` — focused checker specs.
- One adjacent AI Manager caller/spec pair only if source inspection proves a minimal integration change is required to ensure the checker runs before execution. Identify the exact paths and justify them before editing. Do not widen the surface pre-emptively.

**Implementation guidance:**

1. Inspect the verified `develop` versions of EngineV2, its focused specs, the AI Manager entry point/callers (including any `run_next_task` equivalent), the task/effect schema or guides, and the demonstrator path that must reject zero-task execution. Confirm the unknown-effect failure prerequisite is integrated. Update the verified starting-point notes in the implementation diff only if the actual contract differs; if the difference changes scope or design, stop for review.
2. Define a focused checker contract and a caller-usable result. It must distinguish valid/executable from invalid and provide a specific, non-empty reason for invalidity. The checker must be callable before any mission task/effect execution.
3. Reject an unprepared plan (including the initial `@task_plan` state) and an empty plan. Reject a plan containing only phase metadata or other non-executable entries.
4. Require at least one executable task definition and validate the minimum structure that the current executor needs to attempt real work: task-definition container shape, a non-empty logical execution/effect sequence, and the required fields of each effect under the approved/current action contract. A plan that would only iterate zero effects or silently do nothing is not executable.
5. Validate nested `tasks` definitions and top-level task definitions according to the actual supported executor contract. Do not treat phase metadata as task definitions, silently skip malformed entries, or report a partially invalid plan as executable.
6. Keep validation bounded and explainable. Check presence, types, and minimum structural requirements that can be established from the current task schema and effect handlers. Do not implement a general dependency solver, capability satisfaction engine, deep requirement graph, world-state feasibility simulator, or a new mission planner.
7. Ensure EngineV2 execution entry points and the relevant AI Manager caller check the plan before execution. A rejected plan must fail before task/effect side effects begin. Preserve the established caller's failure/result conventions; do not add pause/retry behavior.
8. Add focused specs for prepared/unprepared and empty plans; phase-metadata-only and malformed plans; valid executable task structures; missing/empty logical effects; missing required task/effect fields; unsupported actions under the prerequisite failure contract; and proof that invalid plans are rejected before any task/effect executes. Add the smallest caller-level spec needed to prove pre-execution enforcement.
9. Run the focused EngineV2 spec and any directly affected focused caller spec using the repository's documented test environment. Do not run broad suites or Rake demonstrations unless separately authorized.

**Open contract questions — review must close these before implementation:**

- Which task-definition forms are authoritative for this checker: top-level task `effects`, nested `tasks[*].effects`, or both? Current `execute_task` accepts both syntactically, but the approved reusable-task schema and mission-plan composition contract must determine which forms are supported rather than this task inventing a new one.
- What is the authoritative required-field schema for each supported effect action? The dispatcher shows action names and handlers, but the checker must not guess required fields from incidental handler fallbacks/defaults. Establish a minimal action-to-required-fields contract from approved task guides/schema and handler behavior; if none exists, stop for an owner/schema decision rather than making an incomplete checker appear comprehensive.
- What does “requirements” mean at this layer? Confirm the minimum task/step/effect requirements that can be structurally checked now. Do not infer that all domain preconditions, resource sufficiency, capabilities, dependencies, or runtime world-state conditions belong in this checker.
- Which public AI Manager/EngineV2 entry point must enforce the check, and what failure result shape does that caller consume? Confirm from source on the authorized base. If a minimal shared contract cannot be identified without redesigning mission loading or Manager lifecycle, stop and report the decision needed.

These are explicit review gates, not permission to guess. The owner-approved invalid-plan decisions are closed: unprepared, empty, and non-executable plans are invalid.

**Out of scope:**

Manager pause/retry lifecycle, retry scheduling, mission-plan loading, profile/plan/phase/task-reference resolution, parameter substitution, adapting inline phase metadata into executable tasks, redesigning mission loading or phase resolution, changing task ordering/aggregate result behavior, effect-handler implementation, execution of effects, Rake redesign, full requirement/dependency graphs, capability satisfaction, world-state simulation, resource/capacity feasibility, and broad mission-schema redesign.

## Required verification

Run the focused EngineV2 spec from the GalaxyGame repository root using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

If a directly affected AI Manager caller spec is changed, run that exact focused spec as well using the same documented container convention. Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] The checker is callable before mission execution by the relevant EngineV2/AI Manager caller and returns a clear valid/invalid result with a specific, non-empty reason for invalid plans.
- [ ] An unprepared plan, including the initial `@task_plan` state, is invalid.
- [ ] An empty plan is invalid.
- [ ] A plan containing only phase metadata or other non-executable entries is invalid.
- [ ] A plan with no executable task definitions is invalid even if it is non-empty.
- [ ] A plan is not accepted if task definitions are malformed, lack the required execution/effect structure, or would result in a silent no-op.
- [ ] Supported top-level/nested task forms and required task/effect fields are explicitly grounded in the approved/current schema and executor contract; the checker does not invent or silently broaden those forms.
- [ ] Required effect structure/fields are checked sufficiently to establish a real execution attempt; unsupported actions are rejected under the existing unknown-effect failure contract.
- [ ] Invalid plans are rejected before any task or effect execution begins.
- [ ] A valid structurally executable plan passes the checker; runtime domain preconditions and actual effect success remain execution concerns, not claims made by the checker.
- [ ] Focused specs cover unprepared, empty, phase-metadata-only, malformed/non-executable, valid executable, missing/empty effects, missing required fields, unsupported action, and no-side-effect-on-rejection behavior.
- [ ] No Manager pause/retry lifecycle, mission loading/phase resolution redesign, or deep requirement/dependency solver is introduced.
- [ ] Focused verification passes.

## Dependencies and relationship to adjacent work

**Requires:**
- The EngineV2 unknown-effect correction must be present on the verified `develop` base so unsupported actions cannot be treated as successful no-ops. Confirm the exact integrated implementation before dispatch.
- The owner-approved invalid-plan contract: unprepared, empty, and non-executable plans are invalid. This decision is already settled and must not be reopened.

**Relationship to aggregate task results:**
- [Stop on first failed task and return failure context](2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md) owns truthful aggregate results from `execute_tasks`, first-failure stopping, and failed-task identity/reason preservation. Its gate is deliberately thin: it rejects unprepared/empty/non-executable plan structures before iterating, without implementing deep validation.
- This checker is the separate, fuller structural/minimum-requirements validation capability. It must not be folded into or used to expand the aggregate-results task. The two contracts should agree on invalid-plan outcomes and should be reconciled during review so they do not duplicate or contradict one another.
- The ordered-phase, phase-task-reference, parameterization, and public-settle workflow drafts remain separate loader/integration work. This checker does not make those loading paths exist.

**Blocks:** Any AI Manager/EngineV2 caller that would otherwise attempt to execute an unvalidated mission plan, and an honest demonstrator zero-task execution path.

## Stop conditions

- The verified `develop` source does not match the drafting baseline materially, or the required unknown-effect prerequisite is absent.
- The authoritative task/effect schema or action-specific minimum required fields cannot be established from the approved wiki/guides and current code; stop for the smallest owner/schema decision rather than guessing.
- The supported task-definition form (top-level effects versus nested task definitions) cannot be determined without changing mission loading or phase composition.
- The public caller and its failure-result contract cannot be identified, or enforcement would require Manager lifecycle redesign.
- A minimal checker would require redesigning profile/plan/phase/task-reference loading or adapting inline phase metadata into executable tasks.
- The checker cannot reliably reject silent no-op structures without expanding into deep requirement graphs, dependency solving, capability satisfaction, or world-state simulation.
- The work cannot remain within the narrow candidate edit surface and focused specs.
- Required focused verification cannot be run using the documented environment.
- Do not broaden scope to repair newly discovered schema, effect, loader, or Manager issues; report them separately.

## Handoff

Do not commit or push. Provide the exact diff, focused test commands and results, the final exact file list, and confirmation that out-of-scope files were untouched. Record any contract questions that remain unresolved and stop for independent review and human approval.
