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

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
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

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.


---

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

# TASK: Make the demonstrator Rake return failure when mission tasks fail
**Status**: DRAFT  
**Priority**: HIGH  
**Type**: bug-fix  
**Created**: 2026-12-24  
**Last Updated**: 2026-12-24

## Objective

Correct the Rake process result so it exits non-zero whenever the intended demonstrator run contains a failed, errored, skipped, missing, or otherwise incomplete required phase/task. It may exit zero only when the complete expected run has been executed and every required task has an accepted passing result.

This task is deliberately limited to truthful result aggregation and process exit status. It does not repair the mission's nine runtime failures.

## Prerequisites

1. Complete `2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md` and review its evidence report.
2. Confirm the exact Rake entry point and source revision that produced the 2026-12-24 run.
3. Confirm the owner-approved role of that Rake entry point. This task must not turn the finite bootstrap into a post-landing deployment loop or change the AI Manager handoff boundary.

If the baseline report cannot identify the Rake/source that produced the run, stop. Do not guess which Rake file to edit.

## Context

The current status report records 20 task outcomes (11 passed, 9 failed) across a reported nine-phase run, but the Rake process exited with code 0. The run therefore cannot be used reliably by automation or an operator to distinguish a fully successful demonstration from a partial/failed one.

The exact Rake source and working-tree revision must be taken from the baseline reconciliation report, not inferred from a similarly named committed Rake task.

## Architecture constraints

- The Rake must report the result of the workflow it actually executes; do not invent a second mission execution path.
- A phase that is missing, skipped, or failed cannot be treated as a successful complete run.
- A task that returns false, raises, is skipped, cannot be loaded, or fails post-execution verification must contribute to the failed result.
- Do not convert rescued exceptions into success.
- Print the final summary before returning a non-zero process status, preserving the task/phase failure details.
- Preserve the existing mission order and execution semantics. Do not change task selection, task definitions, mission data, inventory seeding, hardware requirements, engine behavior, or AI Manager ownership.

## Files Involved

| File | Access | Purpose |
|---|---|---|
| Exact Rake source identified by the baseline report | edit | Correct aggregate result and process exit status; do not select a different Rake by guesswork |
| Existing focused Rake/task spec location, if present | edit | Add or update a targeted regression test for mixed pass/fail/skip outcomes |
| `docs/changes/YYYY-MM-DD-demonstrator-rake-failure-status.md` | create | Record the behavior correction and targeted verification |
| `docs/changes/README.md` | create/update | Index the engineering-history summary |

No engine, model, schema, migration, mission JSON, manifest, profile, phase, task-definition, blueprint, or operational-data file is in scope.

## Implementation Steps

### Step 1 — Reconfirm the target and baseline

- Read the completed baseline reconciliation report.
- Verify the application branch, base SHA, working-tree state, and exact Rake file at dispatch.
- Compare the task's target Rake file with the inspected run source.
- If the file or behavior has changed since the report, stop and request a refreshed read-only check. Do not silently retarget the task.

### Step 2 — Correct aggregate result handling

- Inspect how the Rake currently records phase and task outcomes.
- Define success from the complete expected phase/task set, not merely from the absence of an uncaught exception or the number of tasks that passed.
- Ensure failed, errored, skipped, missing, and incomplete required phases/tasks make the aggregate result fail.
- Ensure an empty or partially loaded plan cannot be reported as a successful complete run.
- Print the full summary and relevant failure details, then exit non-zero when the aggregate result is not fully successful.
- Preserve a zero exit code only when every expected phase and required task completed and passed.
- Do not modify how tasks are executed or how their underlying runtime prerequisites are satisfied.

### Step 3 — Add focused regression coverage

- Inspect existing Rake-task test conventions before choosing a test location.
- Add the smallest targeted regression coverage for:
  - all expected tasks passing → success;
  - at least one failed or errored task → failure;
  - skipped or missing required phase/task → failure;
  - no tasks / incomplete plan → failure, where that state is possible in the actual contract.
- If no safe focused test seam exists without expanding application scope, stop and report the smallest additional testability change needed. Do not create a generic execution framework.

### Step 4 — Targeted verification and documentation

- Run only the focused spec(s) for the result aggregation change, following GalaxyGame's mandatory test preflight.
- Do not run the mission Rake; it mutates persisted game state. A Rake run requires separate explicit owner authorization.
- Add the dated engineering-history summary and index it in `docs/changes/README.md`.
- Do not edit `docs/wiki/README.md` while its no-outbound-links rule conflicts with the task-template index instruction; record the conflict for owner decision rather than choosing a policy.

## Review and authorization gate

- Do not commit or push.
- Present the focused diff and targeted test evidence for independent review.
- A reviewer GO does not authorize commit or push. Each requires explicit human authorization under the project guardrails.

## Acceptance Criteria

- [ ] The exact Rake entry point is the one identified by the completed baseline report.
- [ ] A fully successful complete run returns exit code 0.
- [ ] Any failed, errored, skipped, missing, or incomplete required phase/task returns a non-zero exit code.
- [ ] The final report is printed before the non-zero exit and retains actionable phase/task failure details.
- [ ] An empty or incomplete plan cannot produce a false success.
- [ ] Focused regression tests cover success and representative failure/incomplete outcomes.
- [ ] No task execution, mission ordering, inventory seeding, mission data, engine, or AI Manager behavior is changed.
- [ ] Only the target Rake, its focused regression spec, and the stated engineering-history files are changed.
- [ ] No Rake execution, database reset, full RSpec suite, commit, or push occurs without separate explicit authorization.

## Stop Conditions

Stop and report if:
- The baseline report does not identify the exact Rake file/source revision.
- The current source differs materially from the baseline and requires a new investigation.
- Correct exit semantics require changes to EngineV2, mission data, schema, or AI Manager runtime behavior.
- No safe focused test can be written within the bounded scope.
- The work would cross the finite bootstrap / AI Manager handoff boundary.
- The required test command is broad, unclear, or not targeted.

## Dependencies

**Blocked by**: `2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md`  
**Blocks**: none — runtime prerequisite corrections are separate follow-up tasks created only after the baseline report and human review.  
**Related**: `projects/galaxyGame/status.md`; HLT Prototype phase README; `docs/wiki/services/ai_manager.md`.

## Branch Setup

- **Base branch**: `develop`; verify the actual branch tip and working tree at dispatch.
- **Task branch**: `fix/demonstrator-rake-failure-status`.
- **Integration target**: `develop`, only after independent review and explicit human approval.
- Do not commit, push, merge, or release without separate human authorization.

## Verification

Targeted regression spec(s) only. No full suite. No mission Rake run unless the owner separately authorizes the exact command and run.

## Synthesis

N/A — the focused regression spec, engineering-history summary, and completion report are sufficient. Do not create a separate synthesis report.
