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

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

---

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

---

# TASK: Demonstrator Rake runs the mission plan and reports real failures
**Status**: BACKLOG
**Priority**: HIGH
**Type**: bug-fix
**Created**: 2026-12-24
**Last Updated**: 2026-12-24

---

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To**: not yet selected
**Supervision Level**: watched carefully

---

## Prerequisites — READ FIRST (Sequential Order)

1. `agent-tasks/README.md` and `rules/GUARDRAILS.md`
2. `rules/WIKI.md`, the relevant project wiki pages, and `rules/TASK_REVIEW.md`
3. `projects/galaxyGame/README.md` and `SESSION_GUIDANCE.md`
4. This task file, in full

---

## Context
`missions_v2:demonstrator` should prove the HLT Prototype demonstrator mission runs. The demonstrator JSON passed the owner's two file checks on 2026-12-23 (0 errors; not an engine run). The remaining work is code.

---

## Architecture Gotchas

- An unknown effect action returns success. A passing `execute_task` alone does not show work was done; preflight is required.
- A rescued error must never lead to a "Complete" message.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

**You MAY NOT commit, push, or mark any task step as "complete" until BOTH of the following conditions are met:**

1. **Reviewer has issued a GO disposition** — a reviewer has assessed your work and disposed it as one of: `GO`, `REVISE`, or `STOP`. See REVIEW_AGENT_GUIDE.md for reviewer authority definitions.
2. **Human authorization** — Requires an explicit human message that authorizes commit (for example, 'commit it') and an explicit human message that authorizes push (for example, 'push it'). Authorization to commit does not imply authorization to push, and authorization to push does not imply authorization to commit.

Confirming a command in an agent's own approval prompt counts as authorization only after a reviewer GO is on record and the human explicitly authorizes that particular operation; before a GO, a click does not authorize commit or push.

### What This Means In Practice

| You CAN do | You CANNOT do |
|---|---|
| Implement changes per task instructions | Commit/push/mark-complete without both conditions above |
| Run tests and verify your changes locally | Assume reviewer GO is sufficient to proceed to commit |
| Create synthesis and evidence artifacts | Proceed to the next task step if review disposition is REVISE or STOP |
| Report results and request review | Override a reviewer's REVISE or STOP disposition |

### Review-Gate Workflow

1. **Complete all implementation and verification steps** listed below this section
2. **Create evidence artifacts** (test output, synthesis reports)
3. **STOP** — save all evidence in the synthesis/evidence report. In chat, provide only the report path and a concise update stating: *"Implementation and verification are complete. Requesting reviewer assessment."* Do not paste the report or raw command output into chat.
4. **Wait for reviewer disposition** (GO / REVISE / STOP)
5. If **REVISE**: address the listed issues, re-test, return to step 3
6. If **STOP**: do not proceed; await human guidance
7. If **GO**: wait for an explicit human message that authorizes commit. Push needs a separate, later human message that authorizes push.
8. Once **both** conditions are satisfied: proceed to Commit Instructions below

> **This checkpoint is NOT optional.** It applies to all implementation tasks regardless of size or perceived risk. The reviewer does not commit directly; only the human authorizes commits.

---

## Problem Statement
(VERIFIED by reading `develop` at `4b674c5a`, not run)
- `lib/tasks/missions_v2_demonstrator.rake` calls `engine.execute_next_task`. `TaskExecutionEngineV2` has no such method. The error is rescued and the Rake still prints "Demonstrator Mission Complete!".
- The Rake never loads the mission plan, phases or tasks.
- It passes the mission id to the engine as the target body. It should pass the Luna record's identifier.
- The engine's task library reads `missions/tasks_v2`, not `missions_v2/tasks`.
- `execute_task` is private. It runs effects only: preconditions and completion criteria are not checked.
- An unknown effect action prints "skipping" and returns success.
- `parameterize_task` replaces only `$target_body`, and only inside `steps`.

## Files Involved

| File (under `galaxy_game/`) | Access |
|---|---|
| `lib/tasks/missions_v2_demonstrator.rake` | edit |
| `app/services/ai_manager/task_execution_engine_v2.rb` | read only |
| `config/initializers/game_data_paths.rb` | read only |

No migration needed.

## Scope
Edit `galaxy_game/lib/tasks/missions_v2_demonstrator.rake` only.

Out of scope: engine changes, new actions, JSON edits, `luna_mission.rake`, `hlt_prototype_bootstrap.rake`, concurrency.

## Read first (local, gitignored JSON)
`data/json-data/missions_v2/`: `mission_plans/hlt_prototype_mission_plan_v2.json`, its profile, manifest, and every phase and task file the plan refers to. Take field names from these files. Do not assume them.

## Implementation Steps

### Step 0 — Move task to active/
Follow Step 0 in the Agent Dispatch Interface above, after the human dispatches the task.

1. Branch from `develop`. Do not start while the working tree holds another task's uncommitted changes; stop and report.
2. Load the mission plan, then its phases in listed order, then each phase's tasks, using the `GalaxyGame::Paths::MISSIONS_V2_*` constants.
3. Preflight every task before running any. List all of: missing file, effect action the engine does not handle, unresolved `$` placeholder, phase or task not understood.
4. Create the engine only after the Rake has created Luna and its settlement, passing the Luna identifier. The engine picks its own settlement, so check that `engine.settlement` is the Rake's settlement and stop if it is not. Run tasks in order with the existing `execute_task` (via `send`). Stop at the first task that has a preflight gap or fails.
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

## Stop Conditions — escalate to the owner immediately if:
- The fix needs an engine, schema or JSON change, or a second file
- An architectural decision is required
- The same failure persists after two attempts

---

## Commit Instructions

Only after a reviewer GO, and after the owner explicitly authorizes commit. Push needs its own authorization.

```bash
git add galaxy_game/lib/tasks/missions_v2_demonstrator.rake
git commit -m "bug-fix: missions_v2 demonstrator rake runs the mission plan and reports failures"
git push
```

On completion, move the task file with `git mv` from `tasks/active/` to `tasks/completed/[YYYY-MM]/`.

---

## Documentation
- [ ] Add a dated change summary under `docs/changes/` and index it, as the template requires for code changes

---

## Dependencies
**Blocked by**: none
**Blocks**: engine gap fixes for the demonstrator (not yet drafted; use this task's gap list)
**Related tasks**: `2026-12-12-HIGH-HLT-PROTOTYPE-PRE-RAKE-DEPLOYMENT-READINESS.md`, `2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md`

## Git Branch Setup

**Task starting/base branch**: `develop` (GitHub `4b674c5a` on 2026-12-24; re-check at dispatch)
**Task branch**: `fix/demonstrator-rake-mission-plan`
**Integration target**: `develop`, only after explicit human approval
**Release target**: `main`, separately authorized

## Workstream / Phase Context
**Phase folder**: none at promotion (use `tasks/backlog/current/`)
**Position in phase sequence**: standalone

## Development and Review Path
**Local verification**: the Rake run in Step 7
**Development/review environment**: local development Docker stack on the task branch
**Review confirmation**: a reviewer checks the recorded output; the owner confirms
**PR target**: `develop`
