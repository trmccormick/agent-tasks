---
status: draft
resume: false
creator: "Claude (web review/planning)"
priority: HIGH
type: bug-fix
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

```
You are **Implementation Agent**.

Project: galaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md \
              projects/galaxyGame/tasks/active/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md && test -f projects/galaxyGame/tasks/active/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/03-hlt-prototype-launch is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

# TASK: Demonstrator Rake runs the mission plan and reports real failures
**Created**: 2026-12-24

## Context
`missions_v2:demonstrator` should prove the HLT Prototype demonstrator mission runs. The demonstrator JSON passed the owner's two file checks on 2026-12-23 (0 errors; not an engine run). The remaining work is code.

## Problem (VERIFIED by reading `develop` at `4b674c5a`, not run)
- `lib/tasks/missions_v2_demonstrator.rake` calls `engine.execute_next_task`. `TaskExecutionEngineV2` has no such method. The error is rescued and the Rake still prints "Demonstrator Mission Complete!".
- The Rake never loads the mission plan, phases or tasks.
- It passes the mission id to the engine as the target body. It should pass the Luna record's identifier.
- The engine's task library reads `missions/tasks_v2`, not `missions_v2/tasks`.
- `execute_task` is private. It runs effects only: preconditions and completion criteria are not checked.
- An unknown effect action prints "skipping" and returns success.
- `parameterize_task` replaces only `$target_body`, and only inside `steps`.

## Scope
Edit `galaxy_game/lib/tasks/missions_v2_demonstrator.rake` only.

Out of scope: engine changes, new actions, JSON edits, `luna_mission.rake`, `hlt_prototype_bootstrap.rake`, concurrency.

## Read first (local, gitignored JSON)
`data/json-data/missions_v2/`: `mission_plans/hlt_prototype_mission_plan_v2.json`, its profile, manifest, and every phase and task file the plan refers to. Take field names from these files. Do not assume them.

## Steps
1. Branch from `develop`. Do not start while the working tree holds another task's uncommitted changes; stop and report.
2. Load the mission plan, then its phases in listed order, then each phase's tasks, using the `GalaxyGame::Paths::MISSIONS_V2_*` constants.
3. Preflight every task before running any. List all of: missing file, effect action the engine does not handle, unresolved `$` placeholder, phase or task not understood.
4. Run tasks in order with the existing `execute_task` (via `send`), bound to the Rake's Luna settlement. Stop at the first task that has a preflight gap or fails.
5. Remove the `execute_next_task` loop and the rescue that continues after errors. Exit non-zero on any failure or gap.
6. Print "Complete" only if every planned task ran. State that preconditions and completion criteria were not checked.
7. Run in the development stack and record the full output:
   `docker compose -f docker-compose.dev.yml exec -T web bundle exec rake missions_v2:demonstrator`
   Use the project's seeds. Do not create database records by hand. Do not run the full RSpec suite.

## Acceptance Criteria
- [ ] Output lists every phase and task from the mission plan, in order.
- [ ] All preflight gaps appear in one list.
- [ ] A gap or failure gives a non-zero exit and no "Complete" message.
- [ ] A task with no effects is reported as having done nothing.
- [ ] Real run output is recorded. A failing run that names its gaps is a successful result for this task.

## Stop Conditions
Stop and report if the fix needs an engine, schema or JSON change.

## Commit
No commit or push without a reviewer GO and the owner's explicit approval for each.

## Dependencies
**Blocked by**: none
**Blocks**: engine gap fixes for the demonstrator (not yet drafted; use this task's gap list)
**Related tasks**: `2026-12-12-HIGH-HLT-PROTOTYPE-PRE-RAKE-DEPLOYMENT-READINESS.md`, `2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md`

**Task starting/base branch**: `develop`
