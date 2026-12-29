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

# Task: Load a V2 mission profile and resolve its mission plan

## Agent Dispatch Interface

**DRAFT — not approved for promotion or dispatch.** The following lifecycle applies only after the owner separately approves this task. Dispatch one task at a time; if `tasks/active/` is not empty, stop.

At authorized dispatch, verify this exact draft is tracked and clean, confirm `projects/galaxyGame/tasks/active/` is empty, move only this file to active, and change only its status to `active`. Read the project guardrails, GalaxyGame README and SESSION_GUIDANCE, this workstream README, the approved authoring-contract decision/report, and this task. Do not promote or dispatch any other task.

**Task file:** `projects/galaxyGame/tasks/active/2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md`

**Authority:** Implement only the profile-file and mission-plan-reference loading boundary described below. No mission-data edits, Rake changes, effect execution changes, database operations, commits, pushes, or integration without separate authorization.

## Design authority — read before implementation

This task implements a narrow change within the existing GalaxyGame design; it does not define or revise system intent. The GalaxyGame wiki is authoritative:

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)

Follow the applicable wiki guidance and any explicit owner-approved decisions recorded there. If this task's assumptions conflict with the wiki or the approved contract, stop and report the discrepancy; do not infer a new design from this task, a Rake script, or a local data example. Design changes belong in the wiki first, followed by reconciliation of this task.

## Single objective

Add one generic EngineV2 entry point that loads a selected V2 profile file and resolves its declared mission-plan reference into a mission-plan document. Return a clearly defined resolved profile/plan value for the existing downstream phase-loading workflow. Do not load phase files or task definitions in this task.

## Prerequisite and evidence gate

**Blocked by:** Completion and review of `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`, followed by an explicit owner-approved profile/mission-plan contract decision. The older `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md` is a non-dispatchable parent record, not an executable prerequisite.

Before editing, verify the approved contract establishes all of the following:
- The supported profile file location and identifier/reference convention.
- The exact profile field that references a mission plan and the accepted reference shape.
- The mission-plan collection root and filename/path resolution rules.
- The public or internal EngineV2 boundary that should receive the selected profile identifier.
- Whether a manifest reference is part of this profile-to-plan boundary or is resolved separately.

If any required item is absent, contradictory, or based only on an unapproved proposed schema, stop and report the exact decision/evidence gap. Do not infer the schema from the Luna Rake alone and do not make this task unblock itself by editing the contract.

## Git Branch Setup

- **Task branch:** `fix/engine-v2-load-profile-and-mission-plan`
- **Starting/base branch:** `develop`
- **Starting commit SHA:** `[MUST BE RECORDED BY THE FINAL-READINESS CHECKER FROM THE VERIFIED CURRENT develop TIP BEFORE PROMOTION]`
- **Integration target:** `develop`

At dispatch, verify `develop` contains the approved authoring contract's required interface assumptions and the current EngineV2 code. Create the task branch from the exact recorded SHA. Never implement directly on `develop` or `main`. Stop if the SHA is stale or prerequisites are not integrated. Independent review and explicit approval are required before integration; promotion of `develop` to `main` is a separate release decision.

## Verified scope boundary

The December 24 drafts separately own:
- Loading phase documents in mission-plan declared order: `2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md`.
- Resolving task references from an already-loaded phase document: `2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md`.
- Runtime task parameter substitution: `2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md`.
- Public orchestration through `settle`: `2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md`.

This task must provide only the upstream profile → mission-plan input those focused tasks need. Do not reimplement their loaders or fold their tests into this change.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Implementation steps:**
1. Read the approved authoring-contract result and inspect the actual current EngineV2 constructor/public methods, path constants, and focused specs. Confirm the exact supported profile and mission-plan reference formats before coding.
2. Add the smallest generic method needed to load a selected profile JSON from the approved V2 profile root and resolve its mission-plan reference from the approved V2 plan root.
3. Return a stable, documented result containing the loaded profile and mission plan (or the contract-approved equivalent) without loading phase/task files or executing effects.
4. Validate missing profile files, malformed profile JSON, absent/invalid plan references, missing plan files, and malformed plan JSON with actionable errors that identify the source path/reference. Follow the approved contract for any optional or legacy profile shapes; do not silently reinterpret them.
5. Keep V2 path roots explicit. Do not use legacy `MISSIONS_PATH`, recursive folder discovery, string-prefix guessing, or Luna-specific path fallbacks.
6. Preserve existing inline-profile behavior and existing callers unless the approved contract explicitly supersedes them. If compatibility requires a policy decision, stop rather than silently changing behavior.
7. Add focused specs for successful profile/plan resolution, correct path-root use, missing/malformed profile, missing/invalid plan reference, missing/malformed plan, and verified compatibility behavior.
8. Run only the focused EngineV2 spec.

**Out of scope:**
- Loading phase documents or preserving phase order (owned by the ordered-phase task).
- Loading task definitions from phase references (owned by the phase-task-reference task).
- Manifest interpretation/loading unless the approved contract explicitly establishes it as inseparable from profile-to-plan resolution; if required separately, report that as a bounded follow-up rather than expanding this task.
- Runtime parameter substitution, DAG scheduling, task/effect execution, aggregate results, public `settle` orchestration, or Manager-to-deployment ownership decisions.
- Luna Rake refactoring, Rake/bootstrap changes, mission JSON edits, templates/wiki changes, and profile-data migration.
- LegacyPortAdapter or bus-routing behavior.

## Required verification

From the GalaxyGame repository root, run the documented focused command:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full suite or mission/demo Rake tasks. If the documented container/command is unavailable, stop and report the limitation rather than substituting an unverified command.

## Acceptance criteria

- [ ] The approved profile contract is implemented without inventing or broadening its schema.
- [ ] EngineV2 can load one selected profile and resolve its declared mission-plan reference from the correct V2 roots.
- [ ] The method returns the agreed profile/plan result and does not load phases, tasks, or execute effects.
- [ ] Missing/malformed profile or plan inputs fail explicitly and identify the offending reference/path.
- [ ] Existing supported callers and inline-profile behavior remain covered, or an explicit owner decision supersedes them.
- [ ] Only the two listed source/spec files change and the focused spec passes.

## Stop conditions

- The authoring-contract task has not been completed and approved.
- The selected profile format or plan-reference convention is not established by the approved contract and actual data.
- The profile has no mission-plan reference and no approved compatibility behavior exists.
- Required manifest handling cannot be separated without an owner decision.
- Existing caller compatibility cannot be preserved within the listed files.
- A prerequisite interface differs from the verified contract or required test environment is unavailable.

Stop and report the exact evidence gap; do not broaden the task.

## Handoff

Do not commit or push. Provide the exact diff, focused test command/result, confirmed files changed, and any remaining owner decision. Stop for independent review and human approval.

## Progress / Resume

- **Status:** Draft; blocked by schema evidence and the owner-approved contract decision; not approved for dispatch.
- **Next step:** Complete and approve the source-backed authoring contract, then independently review this narrow loader task.