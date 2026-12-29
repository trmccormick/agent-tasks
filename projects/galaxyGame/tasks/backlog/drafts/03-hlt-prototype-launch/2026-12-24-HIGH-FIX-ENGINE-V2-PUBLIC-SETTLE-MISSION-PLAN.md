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
Task file: <agent-tasks>/projects/galaxyGame/tasks/backlog/<APPROVED_WORKSTREAM_OR_CURRENT_FOLDER>/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md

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

## Architecture gate — not yet cleared

This implementation draft is blocked by an unresolved owner-level architecture decision: the Manager-to-deployment handoff and whether the public `settle` entry point should own or coordinate EngineV2 execution have not yet been established.

Do not use this task to make that architecture decision. Before this task can pass final readiness, the owner decision must be recorded in the GalaxyGame project knowledge base, and the task must be reconciled against that decision. If the decision selects a different caller or orchestration boundary, replace or retire this implementation draft rather than forcing EngineV2 into the path.

Until that gate is cleared, this task remains a draft even if its code-level prerequisites are complete.

## Task: Connect the public settle entry point to the V2 mission-plan workflow

**Single objective**

Make the existing public `settle` method execute the configured mission plan through the loaders and execution methods already implemented by its prerequisite tasks.

## Git Branch Setup

- **Task branch:** `fix/engine-v2-public-settle-mission-plan`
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

The public `settle` method currently calls `plan_tasks` and `execute_tasks`, but `plan_tasks` does not load the separate mission-plan → phase → task structure. The existing `load_phase_tasks` helper is not part of this workflow. The existing `luna_settlement_integration_spec.rb` also asserts that `plan_tasks` on the inline Luna profile returns the phase keys `power_comms`, `isru_deployment`, and `gas_processing`; that is a planning-shape regression contract, not proof that those phase metadata hashes are executable tasks. Preserve this existing inline-profile behavior unless the owner explicitly decides to supersede it. The documented guide expects callers to use a public EngineV2 workflow rather than duplicate orchestration or call private methods.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Implementation steps:**
1. Confirm the prerequisite tasks are merged and reviewed; verify the current public method signatures before editing.
2. Inspect the actual local profile, mission-plan, phase, task, and manifest files and establish exactly how the public engine receives the target body and configured mission. If the public input contract is not already defined by the code/data, stop and report the smallest required owner decision; do not invent a constructor signature or Rake-only input path.
3. Compose the existing loader steps in this order: mission plan → ordered phases → ordered task definitions → parameterized task definitions → task execution.
4. Return the aggregate execution result to the caller.
5. Keep loading and execution orchestration inside the engine. Do not make private helpers public solely for Rake access.
6. Add a focused public-interface spec proving that a small fixture mission plan is loaded and executed in order and that a failed task makes `settle` return false. Keep the existing `luna_settlement_integration_spec.rb` inline-profile `plan_tasks` assertion passing; if the selected mission contract cannot support both the existing inline profile and the new mission-plan input without an owner-approved compatibility decision, stop rather than silently replacing the existing contract.
7. Run the focused EngineV2 spec.

**Out of scope:**
Rake integration, bootstrap/AI Manager ownership decisions, domain-specific satellite release implementation, mission JSON edits, new scheduling policy, or broad refactoring.

## Required verification

Run both the focused EngineV2 spec and the existing inline-profile integration spec from the GalaxyGame repository root using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb spec/services/ai_manager/luna_settlement_integration_spec.rb'
```

The second file protects the existing inline-profile `plan_tasks` contract while the public mission-plan path is added. Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] `settle` is the public entry point for the configured V2 mission plan.
- [ ] Existing inline-profile `plan_tasks` behavior remains covered by `luna_settlement_integration_spec.rb`, unless an explicit owner decision supersedes it.
- [ ] It executes phase/task references in declared order through the prerequisite helpers.
- [ ] It returns true only when all required tasks succeed; failures propagate as false or an explicit exception.
- [ ] A caller does not need `send`, `execute_task`, or `execute_next_task`.
- [ ] Focused public-interface tests pass.

## Dependencies

**Requires:** Reviewed completion of ordered phase loading, phase task-reference loading, aggregate task results, and unknown-effect failure handling. Generic parameter substitution is required only if the selected mission's actual task data contains `$target_body`; if the parameterization draft is correctly closed as not applicable because no such placeholder exists, record that disposition rather than blocking public integration on speculative support.  
**Blocks:** Any later Rake or AI Manager caller integration.

## Stop conditions

- The inspected code or data contract differs materially from the verified starting point.
- The Manager-to-deployment ownership decision or public settle orchestration boundary remains unresolved.
- The target-body/profile/mission-plan/manifest input contract is not established by the actual code and data.
- Supporting the configured mission plan would silently break the existing inline-profile `plan_tasks` contract; stop for an owner decision about compatibility.
- The task cannot be completed within the listed files without unrelated changes.
- A prerequisite is incomplete or its interface differs from what this task expects.
- The required focused test cannot be run using the project's documented environment.
- Do not broaden scope to fix newly discovered issues; report them separately.

## Handoff

Do not commit or push. Provide the exact diff, focused test command and result, and confirmation that out-of-scope files were untouched. Stop for independent review and human approval.
