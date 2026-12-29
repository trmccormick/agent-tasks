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
Task file: <agent-tasks>/projects/galaxyGame/tasks/backlog/<APPROVED_WORKSTREAM_OR_CURRENT_FOLDER>/2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md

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

## Design authority

The GalaxyGame wiki owns durable system intent and design. This document coordinates work only; it does not define or revise architecture. Consult the applicable pages before implementation:

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)

If a draft assumption conflicts with the wiki or an owner-approved decision, stop and resolve the design in the wiki first. Then reconcile the task or plan. Do not treat local data examples, Rake behavior, or a draft proposal as an approved contract.

## Task: Resolve task parameters throughout V2 task definitions

**Single objective**

Make parameter substitution generic across the task definition structure, without changing task structure or values that are not placeholders.

## Git Branch Setup

- **Task branch:** `fix/engine-v2-generic-task-parameters`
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

`parameterize_task` currently substitutes `$target_body` only inside `steps`. The helper must apply that already-supported placeholder consistently throughout nested task data. This task does not establish a general parameter-map contract or introduce additional placeholder names.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Implementation steps:**
1. Inspect the current `parameterize_task` implementation and the actual task/profile data available in the local checkout, including ignored mission JSON where applicable. Identify at least one `$target_body` occurrence in a task definition that the selected mission is intended to execute. If no such occurrence exists in the selected mission's actual task data, stop and report that there is no demonstrated current substitution requirement; do not implement a speculative recursive abstraction solely for hypothetical future data.
2. Implement recursive substitution of `$target_body` in string values throughout nested hashes and arrays. Preserve keys and all non-string values unchanged.
3. Do not add a generic parameter map, new placeholder names, key substitution, or new calling-context arguments in this task.
4. If the actual mission data contains any placeholder other than `$target_body`, stop and report its exact file/path/value; do not guess the parameter contract.
5. Add focused examples for `$target_body` in `steps`, `effects`, and completion criteria where those structures exist in the verified data, nested arrays/hashes, multiple occurrences in one string, and unchanged ordinary strings/numbers/booleans.
6. Run the focused EngineV2 spec.

**Out of scope:**
Mission plan/phase loading, task execution semantics, effect dispatch, mission JSON, Rake, settlement setup, and new domain-specific parameter names.

## Required verification

Run the focused EngineV2 spec from the GalaxyGame repository root using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] `$target_body` is substituted recursively in all verified nested string-value locations, but only if the selected mission's actual task data demonstrates a current use of this placeholder.
- [ ] Arrays and nested hashes retain their shape; keys and non-string values remain unchanged.
- [ ] No new parameter names or parameter-map contract are introduced.
- [ ] Any other placeholder found in actual mission data is reported as a stop condition, not silently generalized.
- [ ] Focused tests pass; no mission Rake or full suite is run.

## Dependencies

**Requires:** None. This can be investigated independently of mission-plan orchestration.  
**Blocks:** Public mission-plan execution only if the selected mission's actual task data contains `$target_body`. If no such placeholder exists, close this draft as not applicable and do not block the phase-task loader or public execution on speculative parameter support.

## Stop conditions

- The inspected code or data contract differs materially from the verified starting point.
- The selected mission's actual task definitions contain no `$target_body` placeholder; stop rather than implementing speculative future-proofing.
- The task cannot be completed within the listed files without unrelated changes.
- A prerequisite is incomplete or its interface differs from what this task expects.
- The required focused test cannot be run using the project's documented environment.
- Do not broaden scope to fix newly discovered issues; report them separately.

## Handoff

Do not commit or push. Provide the exact diff, focused test command and result, and confirmation that out-of-scope files were untouched. Stop for independent review and human approval.
