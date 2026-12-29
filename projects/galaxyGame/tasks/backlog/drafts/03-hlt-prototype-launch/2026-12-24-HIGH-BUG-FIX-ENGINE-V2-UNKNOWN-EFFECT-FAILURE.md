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
Task file: <agent-tasks>/projects/galaxyGame/tasks/backlog/<APPROVED_WORKSTREAM_OR_CURRENT_FOLDER>/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md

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

## Task: Make unknown EngineV2 effect actions fail

**Problem**

`AIManager::TaskExecutionEngineV2#execute_effect` currently prints that an unknown effect action is being skipped and returns `true`. This reports an unsupported operation as successful. The existing private `execute_task` method already treats a false effect result as task failure, so the incorrect success value can hide an invalid task definition.

**Single objective**

Change the unknown-action fallback in `execute_effect` so an unsupported action returns `false` instead of `true`.

This task is only about the fallback result. Do not add new effect actions or redesign effect dispatch. The checked-in V2 arrival-task examples contain effects such as `add_to_inventory`, `set_status_flag`, and `gate_open`, which are not present in the inspected dispatcher. After this correction those effects should be reported as unsupported failures until separately designed and implemented; do not add them here merely to keep those examples green.

## Git Branch Setup

- **Task branch:** `fix/engine-v2-unknown-effect-failure`
- **Starting/base branch:** `develop`
- **Starting commit SHA:** `[MUST BE RECORDED BY THE FINAL-READINESS CHECKER FROM THE VERIFIED CURRENT develop TIP BEFORE PROMOTION]`
- **Integration target:** `develop`

This task is not ready for promotion or dispatch until the starting SHA is recorded. Do not infer it from the branch used when this draft was researched; that branch is historical drafting context, not an authorized implementation base.

At dispatch, verify that `develop` is the intended integration base and that the required EngineV2 starting code is present. Create this task branch from the exact recorded SHA. Verify the branch points to that SHA before editing. Never implement directly on `develop` or `main`. If the recorded SHA is stale, the branch is missing, or required prerequisite work is not integrated into `develop`, stop and request a refreshed readiness check. Integration into `develop` requires independent review and explicit human approval. Promotion of `develop` to `main` is a separate release decision.

## Verified starting point

Repository: `trmccormick/galaxyGame`  
Branch inspected for drafting: `fix/missions-v2-phase-ref-and-v2-suffix`  
Engine file: `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`  
Existing spec: `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

The inspected fallback is:

```ruby
else
  puts "  → Unknown effect action: #{effect['action']} (skipping)"
  true
end
```

Reconfirm the branch and current code at dispatch. If this fallback has already changed or the method has moved, stop and report the discrepancy rather than expanding the task.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Required behavior:**
- An unsupported action name returns `false`.
- The log message identifies the unsupported action and does not describe it as a successful skip.
- Existing supported action dispatch remains unchanged.

**Out of scope:**
- Adding or implementing effect actions (including `add_to_inventory`, `set_status_flag`, `gate_open`, or satellite release).
- Changing mission plans, phase files, task JSON, manifests, profiles, or Rake tasks.
- Changing task/phase scheduling, parameter substitution, mission orchestration, or AI Manager ownership.
- Refactoring the effect dispatcher or introducing a new registry/abstraction.
- Fixing other EngineV2 defects discovered during this task.

If another defect is encountered, report it separately; do not fix it under this task.

## Implementation steps

1. Verify the branch, working tree, and current `execute_effect` fallback.
2. Add focused examples to the existing EngineV2 spec for:
   - an unrecognized action string returns `false`;
   - a missing/nil action returns `false`, if nil reaches the fallback under the current method contract;
   - at least one existing supported action still dispatches through its existing handler (use an isolated stub/double; do not exercise database mutations).
3. Change only the fallback return value and its message as needed.
4. Run the focused spec file using the project's documented Docker/test command. Do not run the demonstrator Rake or full RSpec suite.
5. Review the diff and confirm only the two in-scope files changed. Stop before commit or push and provide the test output summary.

## Required verification

Run the focused EngineV2 spec from the GalaxyGame repository root using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] An unknown effect action returns `false`.
- [ ] A currently unsupported checked-in example action is rejected rather than silently treated as success; no new handler is added.
- [ ] A missing/nil action is rejected if it reaches the fallback.
- [ ] A supported action still dispatches to its existing handler and preserves its result.
- [ ] Focused regression examples pass in the documented test environment.
- [ ] Only the EngineV2 service and its existing focused spec are changed.
- [ ] No mission Rake, database-mutating workflow, full RSpec suite, commit, or push is run.

## Stop conditions

Stop and report without broadening scope if:
- The fallback no longer matches the verified starting point.
- The focused spec requires unrelated factory, database, or engine changes.
- A supported action currently relies on the unknown-action fallback returning true.
- The required focused test command cannot be identified from project guidance.
- The fix appears to require changes outside the two allowed files.

## Dependencies

**Blocked by:** none.  
**Blocks:** none.  
**Related:** `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md` (broader demonstrator follow-up); `docs/wiki/services/ai_manager.md`.

## Review and handoff

Do not commit or push. Present:
- the exact two-file diff;
- the focused spec command and result;
- confirmation that the out-of-scope files and Rake were untouched;
- any separately observed issues, without fixing them.

Independent review and human approval are required before any commit or integration.
