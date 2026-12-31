---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: bug-fix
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
Task file: <agent-tasks>/projects/galaxyGame/tasks/backlog/<APPROVED_WORKSTREAM_OR_CURRENT_FOLDER>/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md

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

This task implements a narrow change within the existing GalaxyGame design; it does not define or revise system intent. The GalaxyGame wiki is authoritative:

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)

Follow the applicable wiki guidance and any explicit owner-approved decisions recorded there. If this task's assumptions conflict with the wiki or the approved contract, stop and report the discrepancy; do not infer a new design from this task, a Rake script, or a local data example. Design changes belong in the wiki first, followed by reconciliation of this task.

## Task: Return an aggregate result from EngineV2 task execution

**Single objective**

Make `execute_tasks` return a truthful mission-task execution result that stops at the first failure, identifies the failed task and preserves its failure reason for the AI Manager. The Manager—not this aggregate helper—owns pausing the mission and scheduling a later retry of that same task.

## Git Branch Setup

- **Task branch:** `fix/engine-v2-aggregate-task-results`
- **Starting/base branch:** `develop`
- **Starting commit SHA:** `[MUST BE RECORDED BY THE FINAL-READINESS CHECKER FROM THE VERIFIED CURRENT develop TIP BEFORE PROMOTION]`
- **Integration target:** `develop`

This task is not ready for promotion or dispatch until the starting SHA is recorded. Do not infer it from the branch used when this draft was researched; that branch is historical drafting context, not an authorized implementation base.

At dispatch, verify that `develop` is the intended integration base and that the required EngineV2 starting code is present. Create this task branch from the exact recorded SHA. Verify the branch points to that SHA before editing. Never implement directly on `develop` or `main`. If the recorded SHA is stale, the branch is missing, or required prerequisite work is not integrated into `develop`, stop and request a refreshed readiness check. Integration into `develop` requires independent review and explicit human approval. Promotion of `develop` to `main` is a separate release decision.

## Verified starting point

Repository: `trmccormick/galaxyGame`  
Branch inspected for drafting: `fix/missions-v2-phase-ref-and-v2-suffix`  
Engine: `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`  
Focused spec: `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

The private `execute_tasks` iterates over `@task_plan`, prints each task result, but does not return an aggregate success/failure value. A caller can therefore receive nil even when tasks have failed. The current `plan_tasks` inline-phase branch stores phase metadata (`phase_name`, `location`, and `objectives`) rather than executable task definitions; this aggregation task must be tested against the existing executable task-hash contract and must not adapt or reinterpret those inline phase records. Focused examples must seed `@task_plan` directly with valid executable task hashes, stub `execute_task`, and invoke the private method with `engine.send(:execute_tasks)`. The owner-approved contract below closes the invalid-plan behavior; no owner decision remains open for empty or non-executable plans.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Implementation steps:**
1. Inspect the current `execute_tasks` and `execute_task` contracts, including the task-hash shape and the logical-step/effect structure that `execute_task` can attempt. Keep tests isolated from `plan_tasks` and mission-file loading: seed `@task_plan` with executable task hashes, stub `execute_task`, and invoke the private method with `engine.send(:execute_tasks)` in the spec. Do not change its visibility.
2. Before iterating or executing any task, apply a thin structural executability gate using only the plan and task structure the existing engine already understands:
   - Reject an unprepared plan, including the initial/unprepared `@task_plan` state, with a failure outcome and a specific, non-empty reason such as `task plan has not been prepared`.
   - Reject an empty plan with a failure outcome and a specific, non-empty reason such as `task plan is empty`.
   - Require at least one executable task definition. A plan containing only phase metadata (for example, `phase_name`, `location`, or `objectives`) or entries the engine cannot execute must fail with a specific, non-empty reason such as `task plan has no executable tasks`.
   - Require every entry that would be iterated as a task to have the existing executable task-definition shape that `execute_task` can attempt, including its expected logical steps/effects structure. If any entry is metadata-only, malformed, or otherwise non-executable, reject the plan before running tasks; do not silently skip it and execute a partial or ambiguous plan.
   - A gate failure is a failure outcome, never success, and no task execution begins.
   This is a structural executability check only. Do not add deep requirement graphs, dependency solving, capability satisfaction, or full plan validation.
3. For a structurally executable plan, execute tasks in declared order and stop immediately at the first failed task. Never execute later tasks in the same mission attempt after a failure.
4. Return an outcome that distinguishes full success from failure and retains the failed task identity plus its available failure reason. Do not collapse a failure into a generic success/failure log line if the caller needs the reason to report it.
5. Do not implement retry timing or mission resumption here. The AI Manager owns pausing the mission, reporting why, and retrying the same failed task later.
6. Ensure exceptions are not converted into success. An exception must result in a failure outcome, with its available exception/failure reason preserved for the AI Manager; it must never be reported as successful completion.
7. Add focused tests for the structural gate and aggregate outcome: unprepared plan failure; empty plan failure; plan containing only non-executable entries failure; all-success execution with valid executable task hashes; first failure stopping execution with later tasks not run and failed task identity/reason preserved; and exception failure. Seed executable task hashes, stub `execute_task`, and call private `execute_tasks` via `send` for these isolated examples.
8. Run the focused EngineV2 spec.

**Out of scope:**
Mission-plan loading, phase/task reference resolution, parameter substitution, Rake exit status, changes to effect handlers, changes to task ordering beyond stopping at first failure, retry scheduling, Manager lifecycle/runtime wiring, or adapting the current inline phase-metadata plan shape into executable tasks. Deeper plan validation and requirement checking are future work and are not part of this task.

## Required verification

Run the focused EngineV2 spec from the GalaxyGame repository root using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] An unprepared plan (including the initial/unprepared `@task_plan` state) returns a failure outcome with a specific, non-empty reason; it is never treated as successful completion.
- [ ] An empty plan returns a failure outcome with a specific, non-empty reason; it is never treated as successful completion.
- [ ] A plan containing only non-executable entries, including phase metadata alone, returns a failure outcome with a specific, non-empty reason before any task is run.
- [ ] The structural gate rejects malformed or non-executable entries before iteration; it does not skip them and run a partial or ambiguous plan.
- [ ] For a structurally valid plan containing valid executable task hashes, all-success execution returns success.
- [ ] The first failed task stops the attempt; later tasks do not run, and the failed task identity plus its available failure reason are preserved in the returned outcome for the AI Manager.
- [ ] Exceptions are never reported as success and produce a failure outcome with the available exception/failure reason preserved.
- [ ] Declared task order is preserved; execution stops at first failure.
- [ ] Retry of the same task is owned by the AI Manager and is not implemented as an immediate loop in this helper.
- [ ] Focused tests cover the unprepared, empty, non-executable-only, all-success, first-failure/stop-and-preserve, and exception cases and pass.

## Dependencies

**Requires:** Unknown-effect handling must report unsupported effects as failures. This task also depends on the owner-approved failure/outcome contract. It remains separate from the AI Manager's one-task-at-a-time pause/retry lifecycle.  
**Blocks:** Public `settle` integration and any caller that needs a truthful mission result.

## Stop conditions

- The existing `execute_task` contract cannot be inspected sufficiently to identify the executable task-definition shape and its expected logical steps/effects structure; stop and report the precise code-contract limitation rather than weakening or guessing the structural gate.
- The aggregation behavior cannot be tested with valid executable task hashes using the required isolated spec approach without changing the separate phase/loader contract.
- The inspected code or data contract differs materially from the verified starting point.
- The task cannot be completed within the listed files without unrelated changes.
- A prerequisite is incomplete or its interface differs from what this task expects.
- The required focused test cannot be run using the project's documented environment.
- Do not broaden scope to fix newly discovered issues; report them separately.

## Handoff

Do not commit or push. Provide the exact diff, focused test command and result, and confirmation that out-of-scope files were untouched. Stop for independent review and human approval.
