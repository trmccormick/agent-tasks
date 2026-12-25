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

## Scope and dependency status

This is the focused implementation draft for one objective: make the demonstrator Rake return a non-zero process status when required mission work fails, is skipped, is missing, or is incomplete. It does not repair runtime prerequisites or alter mission execution.

The separate December 24 EngineV2 drafts cover unknown-effect failure, task parameter substitution, ordered phase loading, phase task references, aggregate EngineV2 results, and public settle integration. They are not part of this task.

**Blocked:** Do not dispatch until the demonstrator baseline synthesis is complete and reviewed, and the owner has decided the intended relationship between the finite bootstrap Rake and post-landing AI Manager operation. The exact Rake source and producing revision must be identified by that evidence; do not guess from a similarly named task.


---

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** This task remains in `tasks/backlog/drafts/` until independent review, human review, and the authorized final-readiness process are complete. Do not move it to `active/`, change its status, or begin implementation from this draft.

After it has been approved and promoted to its documented backlog location, dispatch still requires a separate explicit human instruction. At that point only:
1. Verify the exact approved task path and Git state; preserve all existing changes.
2. Verify `tasks/active/` is empty. If not, stop and report the active task.
3. Move only this approved task to `tasks/active/` using `git mv`, update its status to `active`, and verify there is exactly one tracked copy.
4. Follow the approved task scope, prerequisites, branch/base-SHA requirements, and project guardrails below.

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
