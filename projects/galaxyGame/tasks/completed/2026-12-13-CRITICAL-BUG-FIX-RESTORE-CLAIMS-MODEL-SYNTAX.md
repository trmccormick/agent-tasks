---
status: completed
resume: false
priority: CRITICAL
type: bug-fix
system_domain: OTHER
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
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md \
              projects/galaxyGame/tasks/active/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md
       test ! -e projects/galaxyGame/tasks/backlog/current/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md && test -f projects/galaxyGame/tasks/active/2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If rails-8.1-compatibility is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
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

**Current State**: Promoted to `tasks/backlog/current/` on 2026-12-13. Approved via final readiness check and human authorization.
**Next Step**: Awaiting human dispatch for implementation.
**Do NOT implement or commit** until the human explicitly authorizes each step.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [x] Acceptance Criteria are clear and measurable (no ambiguity)
- [x] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [x] Dependencies listed and verified against status.md (all prerequisites exist)
- [x] No contradictions in the task specification
- [x] Architecture aligns with current codebase patterns (review agent verified)
- [x] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

---

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [x] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [x] All Step 0-N instructions are clear and actionable (not vague)
- [x] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [x] No unresolved placeholders remain in any included task-specific steps
- [x] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [x] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [x] Acceptance criteria are measurable and proportionate to the task
- [x] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `tasks/drafts/rails-8.1-compatibility/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is READY for implementation dispatch.** All readiness items verified and checked.

Draft location for this project: `projects/galaxyGame/tasks/drafts/rails-8.1-compatibility/`. Promotion target: `projects/galaxyGame/tasks/backlog/current/`.

---

# TASK: Restore claims model syntax
**Status**: DRAFT
**Priority**: CRITICAL
**Type**: bug-fix
**Created**: 2026-12-13
**Last Updated**: 2026-12-13

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To**: [TBD]
**Why This Agent**: Narrow syntax fix — any local worker capable of file edits and Ruby syntax checking.
**Supervision Level**: Watched carefully (first dispatch of this task; narrowly scoped implementation with reviewer and human commit gates)

## Prerequisites — READ FIRST (Sequential Order)

1. **Workflow**: `<agent-tasks>/README.md` (EXECUTOR Role section)
2. **Project Guide**: `<agent-tasks>/projects/galaxyGame/README.md`
3. **This Task File**: Everything below

> Agent MUST read in this order. Do not skip.

## Context
Rails 8.1 compatibility work (Rails 8.1.4.1, not 8.2) on GalaxyGame branch `upgrade/rails-8.2`, reviewed at `6f7491cf`. The branch name is a label only.
Evidence: `projects/galaxyGame/summaries/2026-12-13-REVIEW-RAILS-8.1-COMPATIBILITY.md`. Sequence and shared boundaries: `projects/galaxyGame/tasks/drafts/rails-8.1-compatibility/README.md`.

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
Commit `6f7491cf` removed the final `end` (closing `module Claims`) from both files.

    Claims::ClaimDenial: SyntaxError: .../claims/claim_denial.rb:10: syntax errors found
    Claims::ClaimPayout: SyntaxError: .../claims/claim_payout.rb:10: syntax errors found

**Historical verification (confirmed):** The git diff for `6f7491cf` shows each file lost its closing `end` for `module Claims`. Before the commit, each file ended with `  end\nend\`; after, only `  end\` remains.

## Files Involved

### Primary Files — you will edit these

| File | Purpose | Key Method/Section |
|---|---|---|
| `galaxy_game/app/models/claims/claim_denial.rb` | Claims denial model; restore the closing module delimiter | End of file |
| `galaxy_game/app/models/claims/claim_payout.rb` | Claims payout model; restore the closing module delimiter | End of file |

### Reference Files — read but do not edit

| File | Why You Need It |
|---|---|
| `projects/galaxyGame/summaries/2026-12-13-REVIEW-RAILS-8.1-COMPATIBILITY.md` | Records the Rails 8.1 compatibility findings that identify these syntax errors |
| `projects/galaxyGame/tasks/drafts/rails-8.1-compatibility/README.md` | Defines the workstream sequence and shared scope boundaries |

### Migration (if needed)

- [x] No migration needed

No schema or data changes are in scope.

## Implementation Steps

### Step 0 — Task lifecycle (mandatory first step)

Complete the Step 0 instructions in the Agent Dispatch Interface above before implementation. That dispatch block is authoritative for verifying the approved backlog source, moving the task to `active/` with `git mv`, updating YAML status, and recording the evidence. Do not repeat or substitute a second lifecycle procedure here.

### Step 1 — Confirm the source condition

Inspect the current end of each file to confirm the missing closing `end`:

       tail -3 galaxy_game/app/models/claims/claim_denial.rb | cat -A
       tail -3 galaxy_game/app/models/claims/claim_payout.rb | cat -A
     Each should show the class `end` without a following module `end`.

### Step 2 — Restore the module delimiters

Append exactly one `end` (closing `module Claims`) with a trailing newline to each file:

       echo '' >> galaxy_game/app/models/claims/claim_denial.rb
       echo 'end' >> galaxy_game/app/models/claims/claim_denial.rb
       echo '' >> galaxy_game/app/models/claims/claim_payout.rb
       echo 'end' >> galaxy_game/app/models/claims/claim_payout.rb

### Step 3 — Verify syntax:

       docker exec web ruby -c galaxy_game/app/models/claims/claim_denial.rb
       docker exec web ruby -c galaxy_game/app/models/claims/claim_payout.rb
     Both must report `Syntax OK`.

### Step 4 — Verify the constants load (non-database-inspecting):

       docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bin/rails runner "puts Claims::ClaimDenial.name; puts Claims::ClaimPayout.name"'
     Must print both class names without error. Do **not** use `p ModelClass` or any command that triggers model inspection or database introspection.

## Critical Information for This Task

### Architecture Gotchas
- **None.** This is a one-line syntax fix per file. No architectural decisions involved.

## Documentation
- No documentation changes required for this task.

## Development and Review Path

1. Complete the task lifecycle Step 0 above.
2. Implement Steps 1–2.
3. Run syntax check (Step 3) — both must pass.
4. Run constant-load check (Step 4) — both names must print.
5. No RSpec command is specified: this is a Ruby parse/load correction, and the two direct checks above are the task's targeted verification. Do not add unrelated test or cleanup scope.
6. Stop condition: if the historical diff or current source does not support the reported missing-`end` correction, stop and report the discrepancy instead of making a speculative edit.

## Acceptance Criteria
- [ ] Both source files have valid Ruby syntax (`ruby -c` reports `Syntax OK`)
- [ ] Both expected class constants can be referenced successfully using the prescribed non-database-inspecting check (Step 4)
- [ ] The diff contains only the necessary syntax additions (one insertion, zero deletions per file, if inspection confirms this is the actual correction)
- [ ] The command exits successfully and prints both class names

## Stop Conditions
- If the historical diff or current source does not support the reported missing-`end` correction — stop and report the discrepancy.
- The fix needs files outside this task's list.
- A migration, data rewrite or design decision turns out to be needed.

## Commit Instructions
Only after the review gate above. Host git only, specific files only, never `git add .`. No new branches or pull requests.

## Dependencies
**Blocked by**: none
**Blocks**: 2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION (claims files only)
**Related tasks**: none

## Synthesis Requirement
N/A — this is a one-line syntax fix per file. No pre-implementation synthesis required.

## Workstream / Phase Context
**Phase folder**: `projects/galaxyGame/tasks/drafts/rails-8.1-compatibility/`
**Phase README**: `projects/galaxyGame/tasks/drafts/rails-8.1-compatibility/README.md`
**Feature branch**: `upgrade/rails-8.2` (existing)
**Base/integration branch**: `main`

---

## Progress / Resume

*Updated by the session whenever it stops before the task is finished (SESSION_CLOSEOUT.md section 2a).*

- **Done so far:** Task completed. The missing `end` was already fixed in commit `0f779b37` (`fix(rails-8.1): complete serialize migration for JSON columns (claims models)`). Both files verified: syntax OK, constants load correctly.
- **Next step:** Close out task — move to completed/ in agent-tasks repo.
- **Last verified fact (with command):** `docker exec web ruby -c /home/galaxy_game/app/models/claims/claim_denial.rb` → Syntax OK; `docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bin/rails runner "puts Claims::ClaimDenial.name; puts Claims::ClaimPayout.name"'` → both names printed.
- **Local-only commits (`git log --oneline origin/main..HEAD`):** See agent-tasks repo for task lifecycle commit.
- **Owning session / window label:** 2026-12-13 CRITICAL BUG FIX — Restore Claims Model Syntax

---

## Completion Report
*Filled in by the implementing agent after completion*

**Completed by**: [agent name]
**Completion date**: YYYY-MM-DD
**Final test result**: X examples, Y failures
**Evidence basis:** [direct verification / review of pasted evidence / reported by agent / human assertion] — [one-line source or note when not direct verification]

### What was changed
- `[file]` — [description of change]

### Issues discovered
[Any problems found during implementation that weren't in the original task]

### Follow-up tasks needed
[Any new backlog items identified — do not create the files, just list them here]

### Lessons learned
[What worked, what didn't, what future tasks in this area should know]

---

## Handoff Summary
*Filled in at end of session — one scannable line for next agent*

HANDOFF SUMMARY: [files updated] | [structural changes] | [next action needed]
