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

The private `execute_tasks` iterates over `@task_plan`, prints each task result, but does not return an aggregate success/failure value. A caller can therefore receive nil even when tasks have failed. The current `plan_tasks` inline-phase branch stores phase metadata (`phase_name`, `location`, and `objectives`) rather than executable task definitions; this aggregation task must be tested against the existing executable task-hash contract and must not adapt or reinterpret those inline phase records. Focused examples should seed `@task_plan` with valid executable task hashes and stub `execute_task`; if that isolated contract cannot be established without changing the plan/loader boundary, stop and report it.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Implementation steps:**
1. Inspect current `execute_tasks` and `execute_task` contracts, including the shape expected by the task-name logging expression. Keep the tests isolated from `plan_tasks` and mission-file loading; use executable task hashes in `@task_plan`, stub `execute_task`, and invoke the private method with `engine.send(:execute_tasks)` in the spec. Do not change its visibility.
2. Execute tasks in declared order and stop immediately at the first failed task. Never execute later tasks in the same mission attempt after a failure.
3. Return an outcome that distinguishes full success from failure and retains the failed task identity plus its available failure reason. Do not collapse a failure into a generic success/failure log line if the caller needs the reason to report it.
4. Do not implement retry timing or mission resumption here. The AI Manager owns pausing the mission, reporting why, and retrying the same failed task later.
5. Ensure exceptions are not converted into success. Preserve or expose the failure reason in the outcome according to the existing exception contract; stop if that contract needs an owner decision.
6. Inspect existing callers, documentation, and tests to establish the empty-plan contract. If no contract is established, stop and report the smallest owner decision needed; do not implement a guessed behavior. Add focused tests for all-success, first-task failure, no later task after failure, failure-reason propagation, the established empty-plan behavior, and raised exception behavior.
7. Run the focused EngineV2 spec.

**Out of scope:**
Mission-plan loading, phase/task reference resolution, parameter substitution, Rake exit status, changes to effect handlers, changes to task ordering beyond stopping at first failure, retry scheduling, Manager lifecycle/runtime wiring, or adapting the current inline phase-metadata plan shape into executable tasks.

## Required verification

Run the focused EngineV2 spec from the GalaxyGame repository root using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] For a plan containing valid executable task hashes, all-success execution returns true.
- [ ] The first failed task stops the current mission attempt; no later task executes.
- [ ] The returned failure outcome identifies the failed task and exposes its available reason to the AI Manager.
- [ ] Empty-plan behavior matches an existing documented contract or established caller expectation. If neither exists, stop and request an owner decision; do not choose a neutral result in this implementation task.
- [ ] Exceptions are never reported as success.
- [ ] Declared task order is preserved; execution stops at first failure.
- [ ] Retry of the same task is owned by the AI Manager and is not implemented as an immediate loop in this helper.
- [ ] Focused tests pass.

## Dependencies

**Requires:** Unknown-effect handling must report unsupported effects as failures. This task also depends on the owner-approved failure/outcome contract. It remains separate from the AI Manager's one-task-at-a-time pause/retry lifecycle.  
**Blocks:** Public `settle` integration and any caller that needs a truthful mission result.

## Stop conditions

- No established empty-plan contract can be found; stop for an owner decision rather than selecting true or false.
- The aggregation behavior cannot be tested with valid executable task hashes without changing the separate phase/loader contract.
- The inspected code or data contract differs materially from the verified starting point.
- The task cannot be completed within the listed files without unrelated changes.
- A prerequisite is incomplete or its interface differs from what this task expects.
- The required focused test cannot be run using the project's documented environment.
- Do not broaden scope to fix newly discovered issues; report them separately.

## Handoff

Do not commit or push. Provide the exact diff, focused test command and result, and confirmation that out-of-scope files were untouched. Stop for independent review and human approval.
