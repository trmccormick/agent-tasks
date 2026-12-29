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
- [ ] The required evidence report is created at the specified summaries path and contains the task-specific evidence listed in the Evidence Report section
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

---


# TASK: EngineV2 runs one task per request and reports the outcome
**Status**: DRAFT
**Priority**: HIGH
**Type**: feature
**Created**: 2026-12-29
**Last Updated**: 2026-12-29

## Agent Assignment

**Assigned To**: Human-selected
**Supervision Level**: watched carefully

## Prerequisites — READ FIRST (Sequential Order)

1. `<agent-tasks>/README.md` and `rules/GUARDRAILS.md`
2. `<agent-tasks>/rules/WIKI.md`, `rules/TASK_REVIEW.md`, and the GalaxyGame wiki page `docs/wiki/services/ai_manager.md`
3. `<agent-tasks>/projects/galaxyGame/README.md`, `SESSION_GUIDANCE.md`, and the Phase 03 README
4. This task file, in full

## Workstream / Phase Context

**Phase folder**: `drafts/03-hlt-prototype-launch`
**Phase README**: `drafts/03-hlt-prototype-launch/README.md`
**Phase integration branch**: none
**Position in phase sequence**: candidate task; aggregate-results/public-settle ordering remains an owner decision.

## Design authority

[AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md), sections "Mission task failure and retry" and "Manager and task engine agreement" (owner decisions, 2026-12-28). This text was confirmed on `main` while drafting; do not assume `develop` has it. The implementation agent must verify the exact sections on its checked-out `develop` branch before changing the wiki. If this task and the wiki disagree, stop and report.

## Context

The agreement: the AI Manager asks the engine to run the next task, and the engine answers done, failed (with the reason), still working (with progress) or nothing left.

## Problem Statement

DRAFTER-REPORTED from reading `develop` at `c893ef0f` on 2026-12-29; not independently re-verified in this draft and not run:
- EngineV2 has no one-task entry point. `execute_tasks` runs the whole plan and returns no outcome.
- `execute_task` returns true/false; the failure reason is only printed.
- A record with no effects returns true. Inline phase records from `plan_tasks` contain phase metadata (`phase_name`, `location`, `objectives`), not executable task definitions, so passing them to `execute_task` would incorrectly count them as done without work.
- `@task_plan` is initialized as an Array before planning; `plan_tasks` replaces it with a Hash. An unplanned engine must not be confused with a planned-but-empty plan.
- The older `TaskExecutionEngine#execute_next_task` is a separate API. The current `missions_v2_demonstrator.rake` also calls `engine.send(:execute_next_task)` on a `TaskExecutionEngineV2` instance, where that method is absent. This task adds `run_next_task`; it does not add an alias, change the Rake caller, or resolve demonstrator failure reporting. That Rake correction remains a separate task.

## Single objective

Add a public `run_next_task` to EngineV2 that processes at most one executable `@task_plan` entry per call and returns its outcome. For this API, one task is one plan entry; preserve the existing `execute_task` semantics within that selected entry, but do not advance to a later plan entry until a subsequent call.

## Outcome contract — owner-approved core and specified outcome behavior

The owner-approved decisions are limited to (a) the exact three-key Hash shape and nil semantics, and (b) the no-effects result and exact reason string. Other rows below are task-specified behavior, not separate owner approvals.

The return value is always a Hash with exactly these three symbol keys: `:status`, `:task_key`, and `:reason`. Do not omit keys. Use `nil` for a field that does not apply. `:task_key` is the actual key of the selected entry in `@task_plan`, not a derived display label.

| Situation | Exact return shape | Position |
|---|---|---|
| All effects for the selected executable entry succeed | `{ status: :done, task_key: key, reason: nil }` | advances exactly one entry |
| An effect returns false | `{ status: :failed, task_key: key, reason: "action <name> returned false" }` | stays on the failed entry |
| Execution raises an exception that reaches `run_next_task` | `{ status: :failed, task_key: key, reason: "<Class>: <message>" }` | stays on the failed entry |
| Executable task record has no effects | `{ status: :failed, task_key: key, reason: "task has no effects" }` | stays |
| Entry is inline phase metadata, not an executable task | `{ status: :failed, task_key: key, reason: "phase metadata is not an executable task" }` | stays |
| Entry is not a Hash | `{ status: :failed, task_key: key, reason: "task entry is not a Hash" }` | stays |
| Entry contains both phase metadata and executable-task markers | `{ status: :failed, task_key: key, reason: "ambiguous phase metadata and executable task markers" }` | stays |
| Engine is unplanned (`@task_plan` remains its initial Array) | `{ status: :failed, task_key: nil, reason: "task plan has not been prepared" }` | unchanged |
| Planned Hash is empty, or cursor is past its last entry | `{ status: :nothing_left, task_key: nil, reason: nil }` | unchanged |

All failure reasons must be non-empty and specific. For effect failures, identify the action. For raised exceptions, include both exception class and message. Clear per-call failure-capture state before processing an entry so a later result cannot inherit a stale reason.

**Phase-record and executable-task classification (verified against `develop` at `e33adfc365e4afa49c4ab44130caa4c718c9b400`):** phase metadata is a Hash containing all three phase fields `phase_name`, `location`, and `objectives` as symbol keys, with no executable-task marker. The current executable-task markers are either an `"effects"` key or a `"tasks"` key whose value is an Array; task definitions loaded from JSON use string keys, while the phase metadata emitted by `plan_tasks` uses symbol keys. Classification must therefore recognize the relevant key forms rather than checking only symbols or only strings. Treat an entry containing all phase fields and either executable marker as ambiguous and return `{ status: :failed, task_key: key, reason: "ambiguous phase metadata and executable task markers" }` without calling `execute_task`. An executable entry with neither marker is not established by the current schema and must not be inferred from display labels. A leading phase-metadata entry remains at the cursor and blocks later entries until a separate loader/normalization task resolves it; this is an explicit limitation.

A selected plan value that is not a Hash returns `{ status: :failed, task_key: key, reason: "task entry is not a Hash" }` without calling `execute_task`.

The owner has approved the exact three-key Hash shape and the no-effects failure row for this task. The four status values remain `:done`, `:failed`, `:nothing_left`, and reserved `:still_working`; this task must not produce `:still_working`.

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

Edit only the following files, subject to the documentation-scope decision below.

**Code/spec implementation core:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` — add the public one-task outcome API.
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb` — focused contract coverage.

**Documentation closeout (conditional on the owner decision below):**
- `docs/wiki/services/ai_manager.md` — update current implementation status and document the verified API contract/limits. Compare the `develop` copy with the owner-approved contract on `main`; preserve existing content and stop if the owner decision cannot be reconciled safely.
- `docs/changes/YYYY-MM-DD-engine-v2-run-next-task-outcomes.md` — create the dated engineering-history summary using the actual completion date, not the task creation date; substitute the actual completion date in the filename.
- `docs/changes/README.md` — append this summary to the existing engineering-history index. The Rake task is designated to create this shared index first; do not recreate or overwrite it. If it does not yet exist at documentation closeout, stop and report the sequencing dependency.
**DRAFTER-REPORTED documentation boundary (Git-aware verification required):** The GalaxyGame `docs/wiki/README.md` copy on `main` was reported during drafting to say “No links out of the wiki” and to prohibit edits outside `docs/wiki/`. The final checker must verify this policy against the task's `develop` base before promotion. This task deliberately follows that reported project-specific policy instead of the generic template's wiki-index instruction: do not edit `docs/wiki/README.md` or add a link from it to `docs/changes/README.md` unless the final checker finds the reported policy is absent or materially different; in that case stop for owner guidance.

## Implementation Steps

Complete Step 0 from the dispatch interface first.

1. Confirm the code still matches the Problem Statement. If not, stop and report.
2. Add `run_next_task` using the insertion-ordered keys of the planned `@task_plan` Hash and the existing `@current_task_index`. The cursor is a zero-based index into `@task_plan.keys`; the selected `task_key` is the actual key at that position, and the selected value is the corresponding entry. It does not call `plan_tasks`. If `@task_plan` is still the initial Array, return `:failed` because planning has not occurred; an empty Hash after planning means `:nothing_left`. `execute_tasks` currently iterates the full plan and ignores `@current_task_index`; leave it unchanged and document that mixing the two execution APIs on one engine instance can make their progress semantics inconsistent.
3. Validate the selected plan entry before execution. A non-Hash entry returns `:failed` with reason `"task entry is not a Hash"`. Recognize phase metadata using the three symbol-keyed fields `phase_name`, `location`, and `objectives`. Recognize executable entries using either an `"effects"` key or a `"tasks"` key whose value is an Array, including the string-keyed JSON task representation. If all phase fields coexist with either executable marker, return `:failed` with reason `"ambiguous phase metadata and executable task markers"`. A phase-only entry returns `:failed` with reason `"phase metadata is not an executable task"`. For a valid executable entry, determine the actual effects collection using the source's schema; a nested `"tasks"` Array is an executable-task marker but is not itself proof that effects exist. If the executable entry has no effects, return `:failed` with the exact owner-approved reason `"task has no effects"`.
4. Invoke `execute_task` exactly once only for a selected, schema-valid executable task entry that has effects. Invoke it zero times for an unplanned engine, past-end/empty plan, non-Hash entry, phase-only entry, ambiguous entry, or no-effects entry. Reset all per-call failure-capture fields before each attempt. Use the zero-based cursor to select from the insertion-ordered `@task_plan.keys`, and return that actual Hash key as `:task_key`. `execute_tasks` currently iterates the full plan and ignores `@current_task_index`; do not change it. Capture the failed action name needed for the exact false-effect reason without changing `execute_task`'s public boolean return contract—for example, capture the selected entry's effect/action context in the new entry point or a private helper while preserving the existing callers' behavior. The captured action must be the action whose execution returned false, not merely the first action in the entry. Rescue only `StandardError` across selection, classification, and the selected-entry execution boundary so ordinary errors in those stages still produce the required failed Hash; include the selected key when it is known, otherwise use `nil`, and format the reason as exception class plus message. `execute_task` does not currently rescue exceptions, so an exception from its effect handling can reach the new entry point. Do not loop over later `@task_plan` entries in the same call; nested tasks/effects inside the selected entry retain the existing `execute_task` semantics. All unplanned/empty/past-end checks, non-Hash validation, phase/ambiguous classification, and no-effects detection must complete before any call to `execute_task`.
5. Leave `settle` and `execute_tasks` unchanged; verify this by reviewing the implementation diff, not by rewriting those methods.
6. Add focused specs for every outcome row, including unplanned Array versus planned empty Hash, non-Hash entry, inline phase-metadata entry, ambiguous phase/executable-marker entry, executable task with no effects, effect returning false, raised exception, successful task, and past-end position. Assert exact Hash equality (including exactly the three symbol keys and nil values) for every row. Assert the exact owner-approved no-effects result, including reason `"task has no effects"`. Assert `execute_task` is called exactly once only for an executable entry with effects, and zero times for the unplanned, past-end/empty, non-Hash, phase-only, ambiguous, and no-effects cases; verify its existing true/false return contract. Also verify successive `:done` calls preserve plan order; repeated `:nothing_left` calls leave the cursor unchanged; a failed task is returned again on the next call; no later plan entry runs during the same call after success or failure; and a later success has no stale failure reason. Set `@task_plan` directly with small task hashes; do not load or rewrite mission data.
7. Run only the focused spec, from the GalaxyGame repository root:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process, the full suite or any mission Rake task.

8. Documentation closeout, if the owner retains the wiki update in this task: update the AI Manager wiki page to distinguish the owner-approved design from the implemented behavior, and record the exact three-key Hash shape and nil semantics, supported statuses, task identity/reason fields, plan-shape limitations, retry behavior, and the fact that `:still_working` remains unsupported. The final checker records whether the owner-approved design sections were present on `develop` at promotion; the implementer re-checks them at closeout and records the base commit and sections actually found. Create the dated engineering-history summary using the actual completion date and append it to `docs/changes/README.md` only after that index exists on the task's `develop` base (after the designated Rake task has merged). Do not edit `docs/wiki/README.md` or add an outbound wiki link. Do not claim Manager integration, Rake integration, persisted progress, or multi-day progress was implemented.

## Out of scope

Saving the position between engine instances; Manager pause, report and retry timing; still-working and game days; effect handlers, including ones that report success without doing work; mission/profile/phase loading or converting inline phase metadata into executable task definitions; changing any Rake caller or adding `execute_next_task` compatibility; callers of the older engine.

## Known limits (record, do not fix here)

- `plan_tasks` may emit inline phase metadata before executable task entries. Because this API leaves a phase record at the cursor and returns `:failed`, a leading phase record blocks all later entries until a separate loader/normalization task resolves it.
- The position lives in memory, so a new engine instance starts at the first task.
- Retrying a task repeats effects that already succeeded, which could duplicate work such as deploying a unit.
- `:done` is only as truthful as the handlers.

## Acceptance Criteria
- [ ] Each table row is covered by a focused spec, including successive success calls preserving order and repeated `:nothing_left` calls preserving the cursor.
- [ ] An unplanned engine (`@task_plan` still an Array) returns `:failed`; a planned empty Hash returns `:nothing_left`.
- [ ] Inline phase-metadata records are not passed to `execute_task` or reported as `:done`.
- [ ] An executable task record with no effects returns exactly `{ status: :failed, task_key: key, reason: "task has no effects" }`.
- [ ] `execute_task` is invoked exactly once only for a selected executable entry with effects, and zero times for unplanned, empty/past-end, non-Hash, phase-only, ambiguous, and no-effects cases; no call processes a later plan entry until the next call.
- [ ] `execute_task` retains its existing true/false return contract; tests prove both values.
- [ ] Every return has exactly the three symbol keys; `nil` is used for non-applicable fields as specified, and specs assert exact Hash equality for each outcome row.
- [ ] Failure reasons identify the action or include exception class and message; per-call capture resets and later success has no stale reason.
- [ ] Phase-only and mixed phase/executable-marker entries are classified safely; ambiguous entries are never passed to `execute_task` and return the exact ambiguity reason specified above.
- [ ] A non-Hash selected entry returns a failed three-key Hash with reason `"task entry is not a Hash"` and does not invoke `execute_task`.
- [ ] A failed task is returned again on the next call.
- [ ] `settle` and `execute_tasks` are unchanged, confirmed by diff inspection.
- [ ] Focused spec passes, with the command and result recorded.
- [ ] If the wiki update remains in scope, the AI Manager wiki accurately records the exact three-key Hash shape and nil semantics, distinguishes implemented behavior from unsupported `:still_working`, Manager integration, and persistence behavior, and the final checker records whether the owner-approved design sections were present on `develop` at promotion while the implementer re-checks them at closeout.
- [ ] The dated engineering-history summary uses the actual completion date and is appended to `docs/changes/README.md`; `docs/wiki/README.md` is not edited.

## Stop Conditions
- An existing spec fails.
- A real executable task definition is meant to be done with no effects (the owner-approved no-effects row would be wrong).
- The current plan-entry shape cannot be distinguished safely from an executable task hash without changing the separate loader/plan contract.
- A selected non-Hash entry cannot be handled with a stable failed outcome.
- `execute_tasks` shares or mutates `@current_task_index` in a way that prevents reliable one-entry cursor ownership without changing that method.
- The owner-approved outcome contract cannot be reconciled with the `develop` wiki copy without a separate owner decision.
- The documentation update would require a new design decision rather than recording the implemented contract.
- More than the listed files would need to change.

## Commit Instructions

No commit or push without the Review Gate conditions. After reviewer GO and separate explicit human authorization to commit, run the repository's required pre-commit checks and stage only the paths actually changed for this task. If the wiki update was split out, omit `docs/wiki/services/ai_manager.md` from the staging command:

```bash
git add galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb docs/wiki/services/ai_manager.md docs/changes/README.md "$CHANGE_SUMMARY"
git commit -m "feat: run one EngineV2 task and report its outcome"
```

Set `CHANGE_SUMMARY` to the exact dated summary file created under `docs/changes/`. Do not stage unrelated files. Push requires separate explicit human authorization. Move the task to `completed/` with `git mv` per `SESSION_CLOSEOUT.md`.

## Documentation

- [ ] If the wiki update remains in scope, update `docs/wiki/services/ai_manager.md` only after verifying the relevant owner-approved sections exist on `develop`; the final checker records presence at promotion, and the implementer records the sections and base commit re-checked at closeout.
- [ ] Create the dated summary under `docs/changes/` and append to the existing `docs/changes/README.md` only when that index exists on the task's `develop` base after the designated Rake task has merged.
- [ ] Do not edit `docs/wiki/README.md` or add links out of the wiki.
- [ ] If the index is absent or a policy/source conflict is found, stop and report rather than recreating or editing the wiki index.

## Development and Review Path

**Local verification**: focused EngineV2 spec only, as specified above
**Development/review environment**: local GalaxyGame `web` container on the named task branch
**Review confirmation**: independent reviewer GO, then explicit human authorization
**PR target**: `develop`

## Progress / Resume

- **Done so far:** draft revised after Perplexity and Gemini reviews; owner approved the exact outcome Hash shape and no-effects failure result; Gemini Packet A re-review returned GO; Grok's initial Git-aware review returned REVISE with four technical clarifications, which were applied; Grok's post-adjustment Git-aware re-review returned GO on 2026-12-29 against GalaxyGame `develop` at `e33adfc365e4afa49c4ab44130caa4c718c9b400`. Grok found no remaining technical edits or technical promotion blockers.
- **Next step:** owner human final review. Decide whether the implemented-status update to `docs/wiki/services/ai_manager.md` remains in this task or is split into a separate documentation task. Keep the task in draft until the owner explicitly authorizes promotion.
- **Last verified fact:** Grok's read-only post-adjustment review reconfirmed the corrected task against the unchanged `develop` HEAD `e33adfc365e4afa49c4ab44130caa4c718c9b400` and returned GO. Aggregate-results sequencing and public-`settle` contract sharing remain documented owner decisions for later integration, not blockers to this task.
- **Local-only commits:** none
- **Owning session:** unassigned

## Evidence Report (required)

Create one Markdown evidence report in `projects/galaxyGame/summaries/` using the project naming convention, with filename `YYYY-MM-DD-IMPLEMENTATION-ENGINE-V2-RUN-NEXT-TASK-OUTCOMES.md` and the actual completion date. Record the exact task branch/base SHA, changed paths, focused spec command and result, diff evidence that `settle` and `execute_tasks` remain unchanged, exact outcome examples, documentation decisions and updates, and the reviewer/human authorization state. Do not paste raw command output into chat; provide the report path at handoff.

## Completion Report

**Completed by**:
**Completion date**:
**Task branch and base commit**:
**Final test command and result**:
**Diff review confirming `settle` and `execute_tasks` unchanged**:
**Outcome Hash examples for all statuses**:
**Evidence basis (source inspection vs executed verification)**:

### What was changed
### Issues discovered
### Follow-up tasks needed

Record the separate loader/normalization follow-up required to prevent a leading inline phase-metadata record from blocking this API at the cursor.
### Lessons learned

## Handoff Summary

HANDOFF SUMMARY:
- Task file and final status:
- Task branch/base SHA:
- Files changed:
- Focused verification and results:
- Outcome contract actually implemented:
- Known limitations and unresolved owner decisions:
- Documentation updates:
- Reviewer disposition:
- Human authorization status for commit/push:

## Dependencies
**Owner decisions retained for later integration (not blockers to promotion of this narrowly scoped task):** (1) whether this task precedes, replaces, or remains separate from the aggregate-results candidate; and (2) whether public-settle uses the same outcome/status, task-identity, cursor-advance, and failure/retry contract or requires a separate adapter/sequence. Reconcile those concrete interface points against both task drafts and their wiki authority before integrating the APIs; do not silently rewrite either task. The owner retains both decisions. The Phase 03 README's candidate order should be checked by the final checker, but the two architecture decisions do not block promotion or implementation of this isolated one-task API.

**Owner decision — documentation scope:** Grok recommends retaining the implemented-status update to `docs/wiki/services/ai_manager.md` in this task because it documents the new public contract on the existing EngineV2 page. The owner may accept that recommendation or split the documentation work into a separate task. Resolve this scope choice during human final review; it does not block the technical corrections or another Git-aware review. If split out, remove the wiki file from Files Involved, remove the wiki-update instruction from Step 8, remove or revise the wiki acceptance criterion and Documentation checkbox, and omit `docs/wiki/services/ai_manager.md` from the `git add` command. The engineering-history summary and its `docs/changes/README.md` entry remain in this task either way.

**Owner-approved contract decisions:** exact three-key Hash shape with all keys always present and nil semantics; no-effects task result `:failed` with exact reason `"task has no effects"`. These decisions are settled and must not be reopened absent a concrete technical contradiction.

**Documentation sequencing:** `docs/changes/README.md` must exist on the task's `develop` base after the designated Rake task has merged. This is a documentation-closeout dependency only, not an implementation-code dependency. Do not recreate or overwrite the index.

**Git-aware verification:** The final checker verifies the owner-approved AI Manager design sections and wiki policy on `develop`, and records the base commit and evidence. The implementer re-checks the relevant design sections at documentation closeout. Stop if they are absent or materially different.
**Blocks**: none
**Related tasks**: `2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md` and `2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md`. This task is not a prerequisite for the separate demonstrator Rake failure-reporting correction.

## Git Branch Setup

- **Repository**: GalaxyGame application repository (`trmccormick/galaxyGame`), not `agent-tasks`.
- **Base branch**: `develop`.
- **Starting SHA**: `c893ef0f` is drafter-reported only; record the actual `origin/develop` tip used.
- **Task branch to create**: `feature/engine-v2-run-next-task`.
- From the GalaxyGame repository root, create it from the updated `develop` branch:

  ```bash
  git fetch origin
  git switch develop
  git pull --ff-only origin develop
  git switch -c feature/engine-v2-run-next-task
  ```

- First check whether the task branch already exists locally or on `origin`. If it exists, do not recreate, reset, or overwrite it; inspect its base/worktree and stop for owner guidance if it is not the intended branch.
- Record the resulting branch and exact base commit in the handoff.
- **Integration target**: `develop`, after independent review and human approval.
