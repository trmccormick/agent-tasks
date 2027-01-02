---
status: draft
resume: false
creator: "Claude (web session, 2027-01-01)"
priority: HIGH
type: bug-fix
system_domain: UNITS
mvp_alignment: OTHER
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md \
              projects/galaxyGame/tasks/active/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md && test -f projects/galaxyGame/tasks/active/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/03-hlt-prototype-launch/backend-readiness is not current, read that folder's README.md and follow its dispatch/deployment sequence.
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

# TASK: Satellite GCC mining pays the computer's data rate for elapsed game time
**Status**: BACKLOG
**Priority**: HIGH
**Type**: bug-fix
**Created**: 2027-01-01
**Last Updated**: 2027-01-01

---

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To**:
**Why This Agent**:
**Supervision Level**: watched carefully

---

## Prerequisites — READ FIRST (Sequential Order)

1. `~/Documents/git/agent-tasks/README.md` and `~/Documents/git/agent-tasks/rules/GUARDRAILS.md`
2. `~/Documents/git/agent-tasks/rules/WIKI.md`, and in galaxyGame: `docs/wiki/engineering/small_satellite_platforms.md`, `docs/wiki/engineering/game_time_and_simulation_loop.md`
3. `~/Documents/git/agent-tasks/projects/galaxyGame/README.md` and `SESSION_GUIDANCE.md`
4. This task file

---

## Context

The Mk1 satellite mines GCC with its installed computers. Sol is built up outside normal play with Rake tasks, so mining must depend on elapsed game time only, not on how fast that time is run.

Owner direction (2027-01-01, draft and subject to tuning, recorded in the wiki):
- The Mk1 mines **0.44 GCC per game hour** on its base computer. More hardware can raise output.
- Code must not depend on a particular unit name or type.

---

## Problem Statement

Source read on `develop` around `00b0ee39`. Recheck before editing.

- `mine_gcc` takes no duration. `process_tick(time_skipped)` counts days, so one call pays one amount however much time passed.
- A reloaded computer is a `Units::BaseUnit` (`base_units` has no type column), so the adapter reads `performance.mining_power` (9.7 for `basic_computer_mk1`) instead of `resource_management.generated.mining_gcc.rate` (0.44).
- A unit with no rate is paid a default: 45.0 in the adapter, 1.0 in `Units::Computer`.
- `mining_units` selects units by class or the text `computer`.
- `BaseSatellite#process_tick` deposits again after `mine_gcc` has deposited, using `Account` and `Currency` (the classes are `Financial::`). Not run: it may raise, or pay twice.
- `mine_gcc` deposits to `account`, which is not explicitly the GCC account.

**Reproduced** (temporary scenario script, test database, rolled back): one mining unit, 29.1 GCC over 3 calls, which is 9.7 per call.

**Expected behavior**: 0.44 x 24 = **10.56 GCC per game day** for one base computer with enough power.

---

## Files Involved

### Primary Files — you will edit these
Paths are under `galaxy_game/`.

| File | Purpose | Key Method/Section |
|---|---|---|
| `app/models/concerns/cryptocurrency_mining.rb` | mining and payout | `#mine_gcc`, `#mining_units`, `MiningUnitAdapter` |
| `app/models/craft/satellite/base_satellite.rb` | tick and power check | `#process_tick` |
| `app/models/units/computer.rb` | rate mapping | `#map_computer_specific_operational_data` |
| `spec/models/concerns/cryptocurrency_mining_spec.rb` | existing mining spec | |
| `spec/models/units/computer_spec.rb` | existing computer spec | expects default 1.0 today |

### Reference Files — read but do not edit
| File | Why |
|---|---|
| `integration-tests/support/scenario.rb` | safe rolled-back scenario runs (on the fix branch only, not on `develop`) |
| `lib/tasks/gcc_mining_sat.rake`, `lib/tasks/craft.rake` | existing callers of `mine_gcc` |
| `data/json-data/operational_data/units/computers/` | where rates live (local, not in Git) |

### Migration
- [x] No migration needed

---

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

---

## Implementation Steps

### Step 0 — Move task file to active/ and update status (MANDATORY FIRST STEP)

After reading the task and confirming the dispatch, perform this lifecycle move before implementation. Do not move a task merely because it is approved; the human's dispatch authorizes the move.

```bash
# From inside agent-tasks repo root:
git mv projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md \
       projects/galaxyGame/tasks/active/2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md
```

Then open the moved file and change the YAML status field:
```
status: backlog  →  status: active
```

Then verify only one copy exists:
```bash
find <agent-tasks>/projects/galaxyGame/tasks \
     -name "2027-01-01-HIGH-BUG-FIX-SATELLITE-GCC-MINING-PAYS-DATA-RATE.md"
```

**Paste the output of the find command in chat before proceeding.**
Expected: exactly one result, at the `active/` path.

> ❌ Do NOT proceed if two results appear — stop and report both paths to the human. Do not delete, move or overwrite either copy.
> ❌ Do NOT use cp or plain mv — always git mv for tracked files.

### Step 1 — Confirm current behavior
Recheck each point in the Problem Statement. List every caller of `mine_gcc` and the rate field in each computer data file. Record both before editing.

### Step 2 — Write failing specs for the acceptance criteria

### Step 3 — Fix
1. A unit mines if its operational data declares a mining rate, whatever its class or name.
2. Rate is read the same way before and after reload. Field: `resource_management.generated.mining_gcc.rate`, in GCC per game hour. If data files use other rate fields, report them and get a decision. `performance.mining_power` is not a rate.
3. No rate means zero. Remove the invented defaults.
4. `mine_gcc` accepts elapsed game hours, defaulting to 1 so existing callers still run. `process_tick` passes `time_skipped * 24`.
5. Exactly one deposit, into the owner's GCC account, and one mining log per call.
6. Pay nothing when generation is below usage and the battery cannot cover the shortfall for the elapsed time. Confirm the battery units before relying on them.

### Step 4 — Verify
Run the targeted specs only, using the command pattern in `SESSION_GUIDANCE.md`. A full suite needs separate human authorization.

---

## Acceptance Criteria
- [ ] One base computer, powered, `process_tick(1)`: GCC balance rises by 10.56
- [ ] `process_tick(30)` once, and `process_tick(1)` thirty times: each pays 316.8 in total
- [ ] Two base computers: 21.12 per game day
- [ ] Same result after the satellite and its units are reloaded from the database
- [ ] Insufficient power and no usable battery: 0
- [ ] A unit with no declared rate: 0
- [ ] Changing a unit's name or `unit_type` does not change its output
- [ ] Balance rises by exactly the amount in the mining log
- [ ] Targeted specs pass, with results recorded

## Out of Scope
- Halving and the supply cap
- Settlement computing demand, server farms, clusters, prices
- Battery charging model and power-data corrections
- Which `Game` class advances time, and the Rake build path (see below)

## Follow-ups (do not do here)
1. **One time-advance path for Rake, Admin and the background job.** With lazy loading in test, `Game#advance_by_days` resolves to `app/models/game.rb` line 42 (human-run check, 2027-01-01). That version does not tick deployed craft. Class resolution belongs to `terrasim/01-runtime-entrypoints-and-time-contract.md`.
2. `gcc_mining_sat.rake` calls `mine_gcc` itself after advancing a day, so with the 1-hour default it pays one hour per day. It should stop mining directly once follow-up 1 exists.
3. Halving should follow the game date.

---

## Stop Conditions — escalate to user immediately if:
- A settlement caller of `mine_gcc` depends on the old defaults
- Data files disagree on where the rate lives
- A database migration or data-file change is needed
- The fix needs files beyond those listed, or causes failures in untouched specs

---

## Commit Instructions

Only after reviewer GO and an explicit human "commit" message. Push needs its own message.

```bash
git add [specific files only]
git commit -m "fix: satellite mining pays data rate for elapsed game time"
```

## Documentation
- [ ] Update `docs/wiki/engineering/small_satellite_platforms.md` with verified behavior

---

## Dependencies
**Blocked by**: none
**Blocks**: none
**Related tasks**: `bootstrap-and-manager-handoff/demonstrator-validation/2026-12-27-DRAFT-DATA-DRIVEN-SATELLITE-MINING.md` (this task takes over its mining and payout points; do not dispatch both), `terrasim/01-runtime-entrypoints-and-time-contract.md`, `simulation-runtime/`

## Git Branch Setup

**Task starting/base branch**: `develop` (recheck the SHA at dispatch). The `fix/missions-v2-phase-ref-and-v2-suffix` branch is not merged and is not part of this task.

## Workstream / Phase Context
**Phase folder**: `drafts/03-hlt-prototype-launch/backend-readiness`
**Phase README**: check at final pass
**Phase integration branch**: none
**Position in phase sequence**: standalone

## Development and Review Path
**Local verification**: targeted specs in the `web` container
**Development/review environment**: owner's laptop, feature branch
**Review confirmation**: independent reviewer GO, then owner
**PR target**: `develop`

---

## Progress / Resume

- **Done so far:**
- **Next step:**
- **Last verified fact (with command):**
- **Local-only commits:**
- **Owning session / window label:**

---

## Completion Report
**Completed by**:
**Completion date**:
**Final test result**:
**Evidence basis:**

## Handoff Summary
HANDOFF SUMMARY:
