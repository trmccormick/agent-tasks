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

`parameterize_task` currently substitutes `$target_body` only inside `steps`. The 2026-12-28 owner note reports additional live placeholders in demonstrator task preconditions and effects: `$unit`, `$satellite`, `$robot`, `$area`, and `$result_flag`. Parameter substitution is therefore required, not conditional. The cleaned local JSON is not in the GitHub snapshot, so the exact occurrence paths and binding source must be rechecked against that data before implementation.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Implementation steps:**
1. Inspect the current `parameterize_task` implementation and the cleaned local mission/profile/plan/phase/task JSON. Record every supported placeholder occurrence in preconditions, steps, effects, and done/completion checks, including exact file and JSON path.
2. Trace each placeholder to its intended binding source in the cleaned data and approved authoring schema. Do not assume all placeholders bind to the target body or that a global parameter map already exists. If any binding source is ambiguous, stop and report the exact decision needed rather than inventing one.
3. Implement recursive substitution for the confirmed placeholder set across all supported task-definition string values, including nested hashes and arrays. Preserve keys, structure, and non-string values unless the approved contract explicitly says otherwise.
4. Do not hard-code craft names or substitute guessed fallback values when a binding is missing. Missing required bindings must produce a clear failure rather than silently leaving an invalid placeholder or inventing a value.
5. Add focused examples covering `$target_body`, `$unit`, `$satellite`, `$robot`, `$area`, and `$result_flag` wherever they occur in verified data, including preconditions and effects, nested arrays/hashes, multiple occurrences in one string, and unchanged ordinary strings/numbers/booleans. If the cleaned data establishes further placeholders, report them and obtain approval before extending the supported set.
6. Run the focused EngineV2 spec.

**Out of scope:**
Mission plan/phase loading, task execution semantics, effect-handler implementation, mission JSON edits, Rake, settlement setup, and inventing parameter names or binding rules not established by cleaned data and approved schema.

## Required verification

Run the focused EngineV2 spec from the GalaxyGame repository root using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] Every confirmed placeholder used by the selected mission is substituted recursively in all supported task-definition string-value locations, including preconditions, steps, effects, and done/completion checks.
- [ ] Binding sources for `$target_body`, `$unit`, `$satellite`, `$robot`, `$area`, and `$result_flag` are established from cleaned data and approved schema, not guessed.
- [ ] Arrays and nested hashes retain their shape; keys and non-string values remain unchanged unless the approved contract says otherwise.
- [ ] Missing required bindings fail clearly; no craft-name or other fallback is hard-coded.
- [ ] Any additional placeholder or ambiguous binding is reported for owner approval, not silently generalized.
- [ ] Focused tests pass; no mission Rake or full suite is run.

## Dependencies

**Requires:** Cleaned demonstrator JSON and a reviewed authoring/binding contract.  
**Blocks:** Execution of mission tasks that use parameter placeholders. Parameter substitution is a required EngineV2 capability for the current demonstrator data reported in the 2026-12-28 owner note.

## Stop conditions

- The inspected code or data contract differs materially from the verified starting point.
- The cleaned local task data or approved schema is unavailable, so placeholder binding cannot be established.
- Any required placeholder has no unambiguous binding source; stop rather than inventing a fallback.
- The task cannot be completed within the listed files without unrelated changes.
- A prerequisite is incomplete or its interface differs from what this task expects.
- The required focused test cannot be run using the project's documented environment.
- Do not broaden scope to fix newly discovered issues; report them separately.

## Handoff

Do not commit or push. Provide the exact diff, focused test command and result, and confirmation that out-of-scope files were untouched. Stop for independent review and human approval.
