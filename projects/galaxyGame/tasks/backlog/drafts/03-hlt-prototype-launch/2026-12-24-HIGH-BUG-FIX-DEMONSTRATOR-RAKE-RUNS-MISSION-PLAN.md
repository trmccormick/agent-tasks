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

## Decomposition and current disposition (2026-12-24)

This original broad task is retained as the parent planning record. It is **not** a single Qwen implementation assignment. Its EngineV2 work has been split into focused draft tasks in this folder:

1. `2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md` — reject unsupported effect actions.
2. `2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md` — substitute task parameters throughout nested task data.
3. `2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md` — resolve mission-plan phase references in order.
4. `2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md` — resolve each phase's task references.
5. `2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md` — return truthful aggregate task execution results.
6. `2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md` — connect the public `settle` entry point after its prerequisites are reviewed.

These are drafts, not dispatch authorization. Qwen should receive one task at a time, only after its prerequisites and exact code/data contracts have been independently checked. Each task is deliberately limited to its named objective and focused specs.

**Rake integration is deliberately not assigned yet.** The Phase 03 README defines the bootstrap Rake as a finite landing/settlement/inventory handoff and says post-landing deployment belongs to the AI Manager. The HLT demonstration guide also describes a Rake exercising EngineV2's public mission workflow. Those descriptions conflict. Resolve that ownership/entry-point decision before creating a Rake implementation task. Do not let Qwen decide the architecture or combine bootstrap changes with EngineV2 work.

The runtime mission JSON files were not available at their expected tracked GitHub paths during this review. The task loaders therefore require confirmation against the actual runtime data schema before implementation; do not infer missing files from GitHub 404 responses because the data may be local/ignored.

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

  4. Open the active task file and change YAML status from draft to active. Verify the updated status.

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

## Agent Assignment

**Assigned To**: Human-selected implementation agent with access to the confirmed Phase 03 application branch  
**Supervision Level**: watched carefully  
**Authority**: One focused Rake result-status correction only. No runtime prerequisite repairs.

## Prerequisites — READ FIRST (Sequential Order)

1. Complete `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-BASELINE-SYNTHESIS-AND-HANDOFF.md` and review its evidence report.
2. Obtain the owner's decision on the Rake's intended role relative to the finite bootstrap and AI Manager handoff.
3. Read GalaxyGame `SESSION_GUIDANCE.md`, `DOCKER_COMMAND_GUIDE.md`, relevant wiki pages, and the exact Rake source identified by the baseline report.
4. Verify the actual application branch, base SHA, and working-tree state at dispatch.

## Context

The current status report records 20 task outcomes (11 passed, 9 failed) across a reported nine-phase run, but the Rake process exited with code 0. The process result therefore cannot reliably distinguish a complete successful demonstration from a partial or failed run.

The exact Rake source and working-tree revision must come from the baseline reconciliation report, not from a similarly named committed Rake task.

## Critical Information for This Task

- Correct the result of the Rake workflow that actually ran; do not create a second execution path.
- A missing, skipped, or failed required phase cannot be treated as a successful complete run.
- A task that returns false, raises, is skipped, cannot be loaded, or fails its existing post-execution verification must contribute to the failed aggregate result.
- Do not convert rescued exceptions into success.
- Print the final summary and failure details before returning a non-zero process status.
- Preserve existing mission order and execution semantics.
- Do not change task selection, task definitions, mission data, inventory seeding, hardware requirements, engine behavior, or AI Manager ownership.
- The finite bootstrap remains finite; post-landing equipment deployment and robot operations remain the AI Manager's responsibility.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

Do not commit or push. Present the focused diff and targeted test evidence for independent review. A reviewer GO does not authorize commit or push; each requires explicit human authorization under the project guardrails.

## Problem Statement

The reported run reached task execution and produced mixed task outcomes, but the Rake returned a successful process status. Automation and operators therefore cannot trust the exit code. This task fixes only aggregate result handling and process exit status.

## Files Involved

| File | Access | Purpose |
|---|---|---|
| Exact Rake source identified by the baseline report | edit | Correct aggregate result and process exit status |
| Existing focused Rake/task spec location, if present | edit | Add targeted regression coverage for mixed pass/fail/skip outcomes |
| `docs/changes/2026-12-24-demonstrator-rake-failure-status.md` | create | Record behavior correction and targeted verification |
| `docs/changes/README.md` | create/update | Index the engineering-history summary |

No engine, model, schema, migration, mission JSON, manifest, profile, phase, task-definition, blueprint, or operational-data file is in scope.

## Implementation Steps

### Step 0 — Confirm the approved target

- Read the baseline report and owner decision.
- Verify the exact Rake file, application branch, base SHA, and working-tree state.
- Confirm that the current source still matches the inspected execution path.
- If the file or behavior differs materially, stop and request a refreshed read-only check. Do not silently retarget the task.

### Step 1 — Correct aggregate result handling

- Inspect how the Rake records phase and task outcomes.
- Define success from the complete expected phase/task set, not merely from the absence of an uncaught exception or the number of tasks that passed.
- Ensure failed, errored, skipped, missing, and incomplete required phases/tasks make the aggregate result fail.
- Ensure an empty or partially loaded plan cannot be reported as a successful complete run.
- Print the complete summary and relevant failure details, then exit non-zero when the aggregate result is not fully successful.
- Preserve a zero exit code only when every expected phase and required task completed and passed.
- Do not modify how tasks execute or how their runtime prerequisites are satisfied.

### Step 2 — Add focused regression coverage

- Inspect existing Rake-task test conventions before choosing a test location.
- Add the smallest targeted regression coverage for:
  - all expected tasks passing → success;
  - at least one failed or errored task → failure;
  - skipped or missing required phase/task → failure;
  - no tasks / incomplete plan → failure, where that state is possible in the actual contract.
- If no safe focused test seam exists without expanding application scope, stop and report the smallest additional testability change needed. Do not create a generic execution framework.

### Step 3 — Targeted verification and documentation

- Run only the focused spec(s) for the result aggregation change, following GalaxyGame's mandatory test preflight.
- Do not run the mission Rake; it mutates persisted game state. A Rake run requires separate explicit owner authorization.
- Add the dated engineering-history summary and index it in `docs/changes/README.md`.
- Do not edit `docs/wiki/README.md` while its no-outbound-links rule conflicts with the task-template index instruction; record the conflict for owner decision rather than choosing a policy.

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

## Stop Conditions — escalate to the owner immediately if

- The baseline report does not identify the exact Rake file/source revision.
- The current source differs materially from the baseline and requires a new investigation.
- Correct exit semantics require changes to EngineV2, mission data, schema, or AI Manager runtime behavior.
- No safe focused test can be written within the bounded scope.
- The work would cross the finite bootstrap / AI Manager handoff boundary.
- The required test command is broad, unclear, or not targeted.

## Commit Instructions

No commit or push is authorized by this task. After targeted verification, provide the diff and test evidence for independent review and await separate human authorization for each Git operation.

## Documentation

- Create `docs/changes/2026-12-24-demonstrator-rake-failure-status.md`.
- Create/update `docs/changes/README.md` to index the dated summary.
- Do not edit `docs/wiki/README.md` while the documented no-outbound-links rule conflicts with the task-template indexing instruction. Record the conflict for owner decision.

## Dependencies

**Blocked by**: `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-BASELINE-SYNTHESIS-AND-HANDOFF.md` and the owner's Rake-scope decision.  
**Blocks**: none — runtime prerequisite corrections are separate follow-up tasks created only after the baseline report and human review.  
**Related**: `projects/galaxyGame/status.md`; HLT Prototype phase README; `docs/wiki/services/ai_manager.md`.

## Git Branch Setup

- **Base branch**: Use the verified base established by the baseline report; recheck branch tip and working tree at dispatch.
- **Task branch**: Use the owner-confirmed Phase 03 implementation branch. Do not create a separate task branch if the Phase 03 workstream already has an active shared branch.
- **Integration target**: `develop`, only after independent review and explicit human approval.
- Do not commit, push, merge, or release without separate human authorization.

## Workstream / Phase Context

**Phase folder**: `drafts/03-hlt-prototype-launch`. This is a later implementation task in the demonstrator follow-up sequence. It remains blocked by the completed evidence synthesis and the owner's scope decision; it is not the next task to dispatch.

## Development and Review Path

Baseline report + owner decision → focused implementation → targeted regression spec → independent review → explicit human authorization for commit/push. No mission Rake run is included.

## Progress / Resume

- **Done so far**: Task narrowed to aggregate result handling and process exit status.
- **Next step**: Wait for the five focused read-only baseline tasks and the owner's scope decision; do not dispatch this implementation task yet.
- **Last verified fact**: `status.md` reports 11 passed / 9 failed with process exit code 0; exact producing source remains to be reconciled.
- **Local-only commits**: N/A at draft stage.
- **Owning session**: Human-selected implementation agent.

## Completion Report

**Completed by**: [agent]  
**Completion date**: YYYY-MM-DD  
**Final test result**: [focused regression spec and result]

### What was changed
- [Exact Rake file and aggregate-status behavior]

### Issues discovered
- [Any out-of-scope runtime blockers; do not fix them here]

### Follow-up tasks needed
- [List evidence-backed runtime fixes; do not create them]

### Authorization record
- Independent reviewer disposition:
- Human commit authorization:
- Human push authorization:

## Handoff Summary

HANDOFF SUMMARY: Corrected demonstrator aggregate exit status | focused regression coverage and engineering-history entry | await independent review and explicit Git authorization.

## Synthesis

N/A — focused regression coverage, engineering-history summary, and completion report are sufficient. Do not create a separate synthesis report.
