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
Task file: <agent-tasks>/projects/galaxyGame/tasks/backlog/<APPROVED_WORKSTREAM_OR_CURRENT_FOLDER>/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md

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

## Task: Resolve phase task references into task definitions

**Single objective**

For one already-loaded phase document, resolve its task references into task-definition hashes in the order declared by that phase.

## Git Branch Setup

- **Task branch:** `fix/engine-v2-load-phase-task-references`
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

`load_phase_tasks` is currently a disconnected helper. It assumes a hardcoded `luna_base_establishment/` path and silently returns an empty array for a missing phase file. It is not integrated into the public planning flow.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Implementation steps:**
1. Inspect the actual `task_ref` shape and referenced files in the local V2 phase/task JSON data, including ignored files. If the expected files or reference format are absent or ambiguous, stop and report the gap.
2. Refactor or replace `load_phase_tasks` so it accepts a resolved phase document and resolves each task reference through `GalaxyGame::Paths::MISSIONS_V2_TASKS_PATH`. Do not use legacy `MISSIONS_PATH` or the reusable-library `TASKS_V2_PATH` for these mission-specific references.
3. Load each referenced task JSON definition and preserve the order of references.
4. Return a clear failure for missing, malformed, or invalid task references. Do not silently omit required tasks.
5. This task only resolves and loads task definitions; do not execute or parameterize them.
6. Add focused tests for ordered references, valid task loading, missing task file, and malformed task JSON.
7. Run the focused EngineV2 spec.

**Out of scope:**
Mission-plan phase resolution itself, task parameter substitution, effect execution, task scheduling, Rake changes, or mission JSON edits.

## Required verification

Run the focused EngineV2 spec from the GalaxyGame repository root using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] A phase's task references resolve to task-definition hashes in declared order.
- [ ] No Luna-specific hardcoded directory is required.
- [ ] Missing or malformed required task references fail explicitly rather than yielding an apparently successful empty phase.
- [ ] No task effects execute during loading.
- [ ] Focused tests pass.

## Dependencies

**Requires:** Requires the ordered phase-definition loader task to be completed and reviewed.  
**Blocks:** Public mission-plan execution integration.

## Stop conditions

- The inspected code or data contract differs materially from the verified starting point.
- The task cannot be completed within the listed files without unrelated changes.
- A prerequisite is incomplete or its interface differs from what this task expects.
- The required focused test cannot be run using the project's documented environment.
- Do not broaden scope to fix newly discovered issues; report them separately.

## Handoff

Do not commit or push. Provide the exact diff, focused test command and result, and confirmation that out-of-scope files were untouched. Stop for independent review and human approval.
