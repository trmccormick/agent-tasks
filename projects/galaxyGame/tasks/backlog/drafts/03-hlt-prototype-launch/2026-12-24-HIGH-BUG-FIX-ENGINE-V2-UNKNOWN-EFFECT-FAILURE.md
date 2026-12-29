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

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md \
              projects/galaxyGame/tasks/active/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md && test -f projects/galaxyGame/tasks/active/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md"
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

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the task file sections below.
The dispatch interface above is ONLY the bootstrap instructions.

## DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/03-hlt-prototype-launch/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

Once satisfied: Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] N/A — no pre-implementation synthesis/evidence report is required for this narrow correction; the task-specific closeout evidence is sufficient.
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

---

# TASK: Make unknown EngineV2 effect actions fail
**Status**: BACKLOG  
**Priority**: HIGH  
**Type**: bug-fix  
**Created**: 2026-12-24  
**Last Updated**: 2026-12-28

## Context

EngineV2 is intended to report whether an effect was actually accepted for execution. Its unknown-action fallback currently reports success for an unsupported operation, masking invalid task definitions. This task corrects that narrow behavior; the GalaxyGame wiki remains authoritative for design intent.

**Relevant Architecture Docs** — read before starting:
- `docs/wiki/ui/07_mission_profiles_tasks_and_execution.md` — mission profiles, task execution, and shared execution boundaries.
- `docs/wiki/services/ai_manager.md` — AI Manager responsibilities and execution foundation.

## Problem Statement

`AIManager::TaskExecutionEngineV2#execute_effect` currently prints that an unknown effect action is being skipped and returns `true`. The existing private `execute_task` method already treats a false effect result as task failure, so the incorrect success value can hide an invalid task definition.

**Current behavior:** an unrecognized action reaches the fallback, emits a "skipping" message, and returns `true`.

**Expected behavior:** an unrecognized action reaches the fallback, emits a diagnostic that identifies the unsupported action without describing it as successfully skipped, and returns `false`.

**Error output:** Not applicable; this is incorrect success handling rather than an exception.

## Single Objective

Change the unknown-action fallback in `execute_effect` so an unsupported action returns `false` instead of `true`.

This task is only about the fallback result and its diagnostic message. Do not add new effect actions or redesign effect dispatch.

**Expected behavior change:** mission/task definitions containing unsupported effects that previously appeared successful will now be reported as failures. The checked-in V2 arrival-task examples have been reported to contain names such as `add_to_inventory`, `set_status_flag`, and `gate_open`; their current dispatcher support is unverified in this specification review and must be checked during Git-aware validation. If unsupported, they will fail until separately designed and implemented. Do not add those handlers here merely to keep examples green.

## Design authority — read before implementation

This task implements a narrow change within the existing GalaxyGame design; it does not define or revise system intent. The GalaxyGame wiki is authoritative:

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)

Follow the applicable wiki guidance and any explicit owner-approved decisions recorded there. If this task's assumptions conflict with the wiki or the approved contract, stop and report the discrepancy; do not infer a new design from this task, a Rake script, or a local data example. Design changes belong in the wiki first, followed by reconciliation of this task.

## Files Involved

### Primary Files — edit only these
| File | Purpose | Key Method/Section |
|---|---|---|
| `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` | EngineV2 effect dispatch | `#execute_effect`, unknown-action fallback |
| `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb` | Focused EngineV2 regression coverage | effect dispatch examples |

### Reference Files — read only
| File | Why You Need It |
|---|---|
| `projects/galaxyGame/SESSION_GUIDANCE.md` | Project paths, Docker working directory, branch lifecycle, and test restrictions |
| `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md` | Workstream sequence and coordination context |
| `docs/wiki/ui/07_mission_profiles_tasks_and_execution.md` | Authoritative mission/task execution intent |
| `docs/wiki/services/ai_manager.md` | Authoritative AI Manager and execution-foundation intent |
| Relevant EngineV2 specs and callers discovered during read-only preflight | Check assumptions and existing dependencies without editing them |

### Migration
- [x] No migration needed
- [ ] Migration needed

## Implementation Steps

All steps are limited to the two primary files unless a stop condition requires reporting an issue.

1. **Verify starting state and dependencies.** Confirm the named task branch/base/starting SHA at dispatch, inspect the working tree, and verify the current fallback. Perform a read-only repository search for `execute_effect`, its callers, and relevant specs/fixtures that may rely on the fallback returning `true`. Record the search scope and relevant findings. If a supported action, caller, spec, or fixture depends on the fallback's current success result, stop and report; do not broaden the task.
2. **Add focused regression examples.** In the existing EngineV2 spec, cover:
   - an arbitrary unrecognized action string returns `false`;
   - an effect hash with an omitted or nil `action` returns `false` if that hash shape reaches the fallback under the method's existing contract;
   - the diagnostic includes the unsupported action name and does not contain the word `skipping`;
   - at least one existing supported action still dispatches through its existing handler and preserves its result. Use an isolated stub/double; do not exercise database mutations.
3. **Make the narrow correction.** Change only the unknown-action fallback return value and diagnostic message as needed. Do not alter supported dispatch branches.
4. **Run focused verification.** Run only the focused EngineV2 spec command below. Do not run the demonstrator Rake or full RSpec suite.
5. **Review and report.** Inspect the diff and confirm only the two primary files changed. Provide the exact diff summary, test output summary, and any separately observed issue without fixing it.

## Required Verification

Project guidance documents the web container working directory as `/home/galaxy_game`. The following command executes the spec relative to that directory:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task for this task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Acceptance Criteria

- [ ] An arbitrary unrecognized effect action string returns `false`.
- [ ] An effect hash with a missing or nil `action` returns `false` when that hash shape reaches the fallback under the existing method contract; the spec establishes the behavior rather than leaving it as an untested conditional.
- [ ] The fallback diagnostic includes the unsupported action value and does not describe the action as "skipping"; the focused spec asserts the diagnostic.
- [ ] At least one supported action still dispatches to its existing handler and preserves that handler's result.
- [ ] A read-only search of `execute_effect` callers and relevant specs/fixtures is recorded; no dependency on the fallback's old success behavior is left unreported.
- [ ] Focused regression examples pass in the documented test environment.
- [ ] Only the EngineV2 service and its existing focused spec are changed.
- [ ] No mission Rake, database-mutating workflow, full RSpec suite, commit, or push is run.

## Stop Conditions

Stop and report without broadening scope if:
- The fallback no longer matches the verified starting point.
- The read-only search identifies a supported action, caller, spec, or fixture that depends on the fallback returning `true`.
- The focused spec requires unrelated factory, database, or engine changes.
- The missing/nil action hash does not reach the fallback under the existing method contract; record the actual behavior and ask before changing the contract.
- The required focused test command or its working directory cannot be confirmed from project guidance.
- The fix appears to require changes outside the two allowed files.
- Any wiki/owner-approved design contract conflicts with the task assumptions.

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
| Report results and request review | Override a reviewer's REVISE or STOP |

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

## Commit Instructions

> ⚠️ **PRE-COMMIT CHECK**: Before running ANY of the commands below, confirm:
> - [ ] Reviewer has issued GO disposition (not just pending)
> - [ ] Human has explicitly authorized the command I am about to run (commit or push) in a message that names it
> - [ ] Both conditions documented in your completion report
>
> If either condition is unmet, DO NOT proceed. Wait for the missing authorization.

Run Git commands in the repository environment specified by the project's SESSION_GUIDANCE.md; do not assume Git runs inside or outside a container:
```bash
git add [specific files only — never git add .]
git commit -m "[type]: [spec/file name] — [brief description of root cause and fix]"
git push
```

**Task file move on completion:**
```bash
# Tracked file (already committed): use git mv
git mv projects/[project]/tasks/active/[FILENAME] projects/[project]/tasks/completed/[YYYY-MM]/[FILENAME]

# New/untracked file: stage the source first, then move with Git
git add projects/[project]/tasks/active/[FILENAME]
git mv projects/[project]/tasks/active/[FILENAME] projects/[project]/tasks/completed/[YYYY-MM]/[FILENAME]

git commit -m "chore: move [FILENAME] to completed/"
```

## Documentation

- [x] No wiki/design-document change is needed for this narrow behavioral correction.
- [ ] Update docs/wiki — only if Git-aware validation establishes that the current wiki is materially inaccurate and the human separately authorizes a design/documentation update.
- [ ] Flag documentation gap — none currently identified from the supplied review materials.

## Dependencies

**Blocked by:** none known; verify against current project status at dispatch.  
**Blocks:** none.  
**Related tasks:** `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md` (broader demonstrator follow-up; separate scope).

## Git Branch Setup

- **Task branch:** `fix/engine-v2-unknown-effect-failure`
- **Starting/base branch:** `develop`
- **Starting commit SHA:** PENDING — the designated final-readiness checker must record the verified current `develop` tip before promotion.
- **Integration target:** `develop`

This task is not ready for promotion or dispatch until the starting SHA is recorded. Do not infer it from the branch used when this draft was researched; that branch is historical drafting context, not an authorized implementation base.

At dispatch, verify that `develop` is the intended integration base and that the required EngineV2 starting code is present. Create this task branch from the exact recorded SHA. Verify the branch points to that SHA before editing. Never implement directly on `develop` or `main`. If the recorded SHA is stale, the branch is missing, or required prerequisite work is not integrated into `develop`, stop and request a refreshed readiness check. Integration into `develop` requires independent review and explicit human approval. Promotion of `develop` to `main` is a separate release decision.

## Workstream / Phase Context

**Phase folder:** `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/`  
**Phase README:** `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md`  
**Phase integration branch:** `develop`  
**Position in phase sequence:** Standalone narrow EngineV2 correction; does not authorize dispatch of dependent or adjacent workstream tasks.

## Development and Review Path

**Local verification:** Focused EngineV2 RSpec file using the documented web container command above.  
**Development/review environment:** GalaxyGame task branch created from the recorded `develop` SHA; Git operations on host, RSpec inside `web` container.  
**Review confirmation:** Independent code review confirms the fallback behavior, regression coverage, two-file diff, and focused test result.  
**PR target:** `develop`; integration only after independent review and explicit human approval.

These are planning instructions, not authorization to commit, push, switch shared environments, merge, or deploy.

## Progress / Resume

- **Done so far:** Draft reviewed by Perplexity; revision incorporates required template structure and specified technical refinements. No application code or tests changed.
- **Next step:** Submit this revised complete draft to Gemini using the canonical Gemini draft-review prompt; reconcile Gemini findings before any human final review.
- **Last verified fact (with command):** Current task draft, root task template, review policy, and GalaxyGame session guidance were read through GitHub file access on 2026-12-28; no application repository or runtime state was inspected.
- **Local-only commits:** None verified in this planning session.
- **Owning session / window label:** ChatGPT planning session.

## Completion Report

*Filled in by the implementing agent after completion.*

**Completed by:** [agent name]  
**Completion date:** YYYY-MM-DD  
**Final test result:** [examples/failures or N/A if no test was run]  
**Evidence basis:** [direct verification / review of pasted evidence / human assertion] — [one-line source or note]

### What was changed
- `[file]` — [description of change]

### Issues discovered
[Any problems found during implementation that were not in the original task.]

### Follow-up tasks needed
[Any new backlog items identified — do not create the files, just list them here.]

### Lessons learned
[What worked, what did not, and what future tasks in this area should know.]

## Handoff Summary

HANDOFF SUMMARY: [files updated] | [structural changes] | [next action needed]
