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
Task file: <agent-tasks>/projects/galaxyGame/tasks/backlog/<APPROVED_WORKSTREAM_OR_CURRENT_FOLDER>/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md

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

## Task: Load ordered phase definitions from the V2 mission plan

**Single objective**

Add one focused EngineV2 loader that reads the mission plan's ordered phase references and returns the corresponding phase documents in the declared order.

## Git Branch Setup

- **Task branch:** `fix/engine-v2-load-ordered-phases`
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

The current `plan_tasks` reads `manifest['phases']` as inline phase metadata. The checked-in `precursor_mission_profile_v1.json` also uses an inline `phases` array and does not establish a `mission_plan_ref` contract. Separately, `luna_mission.rake` contains a V2 profile branch that reads `mission_plan_ref`, then resolves mission-plan entries by `phase_id` and `reference_file`. The engine does not currently resolve that mission-plan → phase-file relationship in its public planning path. This task applies only when the selected local mission profile actually references an existing mission plan and that plan references existing phase documents; do not convert an inline-only profile or invent missing plan/phase data here.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Implementation steps:**
1. Inspect the selected profile, mission-plan, and phase files in the local checkout, including ignored JSON data. Verify that the selected profile actually has a `mission_plan_ref`, that the plan's `phases` entries identify phase files (compare the observed `phase_id` / `reference_file` pattern in `luna_mission.rake` without assuming it is authoritative), and that every referenced file exists. If the selected profile is inline-phase-only, or the plan/phase files are absent or ambiguous, stop and report the exact evidence gap; do not convert the profile or invent a schema.
2. Add a small loader that resolves the mission plan through `GalaxyGame::Paths::MISSIONS_V2_PLANS_PATH` and its phase references through `GalaxyGame::Paths::MISSIONS_V2_PHASES_PATH`.
3. Preserve declared phase order exactly; do not sort by filename or phase label.
4. Fail clearly when a required mission plan, phase reference, or referenced phase file is missing or malformed. Do not silently skip a required phase. Do not fall back to legacy `MISSIONS_PATH`.
5. Add focused tests using temporary fixture data or stubs for ordered loading, empty phase list if allowed by schema, missing phase file, and malformed phase data.
6. Run the focused EngineV2 spec.

**Out of scope:**
Loading task JSON from each phase, executing phases, parameter substitution, Rake changes, changing mission data, inventing a new mission-plan schema, or adding phase ownership policy.

## Required verification

Run the focused EngineV2 spec from the GalaxyGame repository root using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] For a selected profile with an established `mission_plan_ref`, the loader returns phase documents in the mission plan's declared order.
- [ ] A missing or malformed required phase is reported as a failure, not omitted.
- [ ] Path resolution uses `MISSIONS_V2_PLANS_PATH` and `MISSIONS_V2_PHASES_PATH`; it does not use legacy `MISSIONS_PATH` or hardcode Luna-specific directories.
- [ ] Focused tests pass.

## Dependencies

**Requires:** None for the loader itself. Public `settle` integration is a later dependent task.  
**Blocks:** Load phase task references from the resolved phase definitions; public mission-plan execution.

## Stop conditions

- The inspected code or data contract differs materially from the verified starting point.
- The selected profile uses only inline `phases` and has no established mission-plan reference; stop for an owner decision rather than introducing a second profile format.
- The task cannot be completed within the listed files without unrelated changes.
- A prerequisite is incomplete or its interface differs from what this task expects.
- The required focused test cannot be run using the project's documented environment.
- Do not broaden scope to fix newly discovered issues; report them separately.

## Handoff

Do not commit or push. Provide the exact diff, focused test command and result, and confirmation that out-of-scope files were untouched. Stop for independent review and human approval.
