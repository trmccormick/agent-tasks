---
status: draft
resume: false
creator: "Claude (web agent)"
priority: HIGH
type: feature
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md \
              projects/galaxyGame/tasks/active/2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md && test -f projects/galaxyGame/tasks/active/2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-29-HIGH-FEATURE-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md"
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


# TASK: EngineV2 runs one task per request and reports the outcome
**Status**: BACKLOG
**Priority**: HIGH
**Type**: feature
**Created**: 2026-12-29
**Last Updated**: 2026-12-29

## Design authority

[AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md), sections "Mission task failure and retry" and "Manager and task engine agreement" (owner decisions, 2026-12-28). This text is on `main`; do not assume `develop` has it. If this task and the wiki disagree, stop and report.

## Context

The agreement: the AI Manager asks the engine to run the next task, and the engine answers done, failed (with the reason), still working (with progress) or nothing left.

## Problem Statement

VERIFIED by reading `develop` at `c893ef0f` (not run):
- EngineV2 has no one-task entry point. `execute_tasks` runs the whole plan and returns no outcome.
- `execute_task` returns true/false; the failure reason is only printed.
- A record with no effects returns true. Inline phase records from `plan_tasks` contain phase metadata (`phase_name`, `location`, `objectives`), not executable task definitions, so passing them to `execute_task` would incorrectly count them as done without work.
- `@task_plan` is initialized as an Array before planning; `plan_tasks` replaces it with a Hash. An unplanned engine must not be confused with a planned-but-empty plan.
- The older `TaskExecutionEngine#execute_next_task` is a separate API. The current `missions_v2_demonstrator.rake` also calls `engine.send(:execute_next_task)` on a `TaskExecutionEngineV2` instance, where that method is absent. This task adds `run_next_task`; it does not add an alias, change the Rake caller, or resolve demonstrator failure reporting. That Rake correction remains a separate task.

## Single objective

Add a public `run_next_task` to EngineV2 that processes at most one executable `@task_plan` entry per call and returns its outcome. For this API, one task is one plan entry; preserve the existing `execute_task` semantics within that selected entry, but do not advance to a later plan entry until a subsequent call.

## Outcome contract (PROPOSED shape for the agreed answers)

Return a Hash with `:status`, `:task_key` (the `@task_plan` key) and `:reason`. Preserve the four owner-defined status values; use `:failed` with a specific reason for invalid/unexecutable plan state rather than inventing another status.

| Situation | `:status` | Position |
|---|---|---|
| Task's effects all succeed | `:done` | moves to the next task |
| An effect returns false | `:failed`, reason names the action | stays |
| An effect raises | `:failed`, reason is the error message | stays |
| An executable task record has no effects at all (PROPOSED) | `:failed`, reason says so | stays |
| The current plan entry is inline phase metadata rather than an executable task definition | `:failed`, reason identifies the unsupported/unresolved plan entry | stays |
| The engine has not been planned (`@task_plan` is still its initial Array) | `:failed`, reason says the plan has not been prepared | unchanged |
| Position is past the last task, or the planned Hash is empty | `:nothing_left`, no key or reason | unchanged |

`:still_working` is reserved. No current handler can report it, so this task must not produce or fake it. Progress in game days needs its own task.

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

## Files Involved

Edit only:
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` — add the public one-task outcome API.
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb` — focused contract coverage.
- `docs/wiki/services/ai_manager.md` — update the current implementation status and document the verified API contract/limits. Compare the `develop` copy with the owner-approved contract on `main`; preserve existing content and stop if the owner decision cannot be reconciled safely.
- `docs/changes/YYYY-MM-DD-enginev2-run-next-task-outcomes.md` — engineering-history summary; use the actual completion date, not the task creation date.
- `docs/changes/README.md` — create/update the engineering-history index.
- `docs/wiki/README.md` — index the internal `docs/changes/README.md` page. `rules/WIKI.md` prohibits references to the separate `agent-tasks` repository, not links to GalaxyGame's own documentation.

## Implementation Steps

Complete Step 0 from the dispatch interface first.

1. Confirm the code still matches the Problem Statement. If not, stop and report.
2. Add `run_next_task` using the ordered entries of `@task_plan` and the existing `@current_task_index`. It does not call `plan_tasks`. If `@task_plan` is still the initial Array, return `:failed` because planning has not occurred; an empty Hash after planning means `:nothing_left`.
3. Validate the selected plan entry before execution. Do not pass inline phase-metadata records (`phase_name`, `location`, `objectives`) to `execute_task`; return `:failed` with a clear reason that the entry is not an executable task definition. An executable task record with no effects also returns `:failed`, never `:done`.
4. Invoke `execute_task` exactly once for the selected executable `@task_plan` entry and reuse its existing `execute_effect` behavior. Capture the failed action when an effect returns false and capture exception class/message when execution raises, without changing what `execute_task` returns to existing callers. Do not loop over later `@task_plan` entries in the same call; nested effects/task definitions inside the selected entry retain the existing `execute_task` semantics.
5. Leave `settle` and `execute_tasks` unchanged.
6. Add focused specs: one per outcome row, including unplanned Array versus planned empty Hash, inline phase-metadata entry, executable task with no effects, effect returning false, raised exception, successful task, and past-end position. Also verify order is preserved, `execute_task` is invoked only once per call for the selected plan entry, a failed task is returned again on the next call, and no later plan entry runs during the same call after success or failure. Set `@task_plan` directly with small task hashes; do not load or rewrite mission data.
7. Run only the focused spec, from the GalaxyGame repository root:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process, the full suite or any mission Rake task.

8. Documentation closeout: update the AI Manager wiki page to distinguish the owner-approved four-outcome design from the implemented behavior, and record the exact supported statuses, task identity/reason fields, plan-shape limitations, retry behavior, and the fact that `:still_working` remains unsupported. Create the dated engineering-history summary using the actual completion date, index it in `docs/changes/README.md`, and link that index from `docs/wiki/README.md`. Do not claim Manager integration, Rake integration, persisted progress, or multi-day progress was implemented.

## Out of scope

Saving the position between engine instances; Manager pause, report and retry timing; still-working and game days; effect handlers, including ones that report success without doing work; mission/profile/phase loading or converting inline phase metadata into executable task definitions; changing any Rake caller or adding `execute_next_task` compatibility; callers of the older engine.

## Known limits (record, do not fix here)

- The position lives in memory, so a new engine instance starts at the first task.
- Retrying a task repeats effects that already succeeded, which could duplicate work such as deploying a unit.
- `:done` is only as truthful as the handlers.

## Acceptance Criteria
- [ ] Each table row is covered by a focused spec.
- [ ] An unplanned engine (`@task_plan` still an Array) returns `:failed`; a planned empty Hash returns `:nothing_left`.
- [ ] Inline phase-metadata records are not passed to `execute_task` or reported as `:done`.
- [ ] An executable task record with no effects returns `:failed` with a clear reason.
- [ ] One call invokes `execute_task` at most once for one `@task_plan` entry and does not process a later plan entry until the next call.
- [ ] A failed task is returned again on the next call.
- [ ] `settle` and `execute_tasks` are unchanged.
- [ ] Focused spec passes, with the command and result recorded.
- [ ] The AI Manager wiki accurately distinguishes the implemented API from unsupported `:still_working`, Manager integration, and persistence behavior.
- [ ] The dated engineering-history summary uses the actual completion date and is indexed from both `docs/changes/README.md` and `docs/wiki/README.md`.

## Stop Conditions
- An existing spec fails.
- A real executable task definition is meant to be done with no effects (the PROPOSED row would be wrong).
- The current plan-entry shape cannot be distinguished safely from an executable task hash without changing the separate loader/plan contract.
- The owner-approved outcome contract cannot be reconciled with the `develop` wiki copy without a separate owner decision.
- The documentation update would require a new design decision rather than recording the implemented contract.
- More than the listed files would need to change.

## Commit Instructions

Commit and push only after reviewer GO and separate, explicit human authorization for each. Stage only the listed files by path.

## Dependencies
**Blocked by**: Owner decision on this task's position relative to the existing aggregate-results candidate before promotion. The unknown-effect fix is already integrated into `develop`; no other implementation prerequisite is claimed.
**Blocks**: none
**Related tasks**: `2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md` and `2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md` need reconciliation with this outcome shape before either task is promoted. The Phase 03 README currently identifies aggregate results as the next EngineV2 candidate and does not yet include this new draft. The owner must decide whether this task precedes, replaces, or remains separate from aggregate-results work before promotion; this new draft does not by itself change the documented sequence. This task is not a prerequisite for the separate demonstrator Rake failure-reporting correction.

## Git Branch Setup
- **Task branch:** `feature/engine-v2-run-next-task`
- **Starting/base branch:** `develop`
- **Starting commit SHA:** recorded by the final-readiness checker from the verified `develop` tip
- **Integration target:** `develop`, after independent review and human approval

## Completion Report

Changed files, focused spec result, issues found and follow-ups.
