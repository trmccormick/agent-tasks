---
status: draft
resume: false
priority: HIGH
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
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md \
              projects/galaxyGame/tasks/active/2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md && test -f projects/galaxyGame/tasks/active/2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "2026-12-13-HIGH-BUG-FIX-NATIVE-JSON-COLUMN-SERIALIZATION.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/rails-8.1-compatibility is not current, read that folder's README.md and follow its dispatch/deployment sequence.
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

**Current State**: In `tasks/backlog/drafts/rails-8.1-compatibility/` (committed only when the human directs). The draft-location paths in the dispatch block remain valid while the task is under review.  
**Next Step**: Perplexity review → incorporate and verify all mandatory revisions in this draft → Gemini review of the revised draft → human final review → final-pass handoff to Qwen/designated checker → checker verifies readiness, updates every path reference to the approved post-promotion location, and promotes on PASS to `tasks/backlog/current/` by default, or to an explicitly approved documented workstream folder.  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. During promotion, the checker must update the Task path, every Step 0 source/destination command, status note, footer, and any other path reference that changes when the task leaves `drafts/`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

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

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `tasks/backlog/drafts/rails-8.1-compatibility/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

Draft location for this project: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`. Promotion target: `projects/galaxyGame/tasks/backlog/current/` by default, unless the workstream README specifies a different approved destination.

---

# TASK: Remove incompatible JSON coders on native json columns
**Priority**: HIGH
**Type**: bug-fix
**Created**: 2026-12-13
**Last Updated**: 2026-12-14

## Context
Rails 8.1 compatibility work only (branch Gemfile: Rails `~> 8.1.4`, Ruby `3.4.13`) on GalaxyGame branch `upgrade/rails-8.2`. The branch name is a label only; no Rails 8.2 compatibility is claimed.

The December 13 runtime review was performed at `6f7491cf`; it is historical evidence, not a fresh runtime verification of the current tip. The last recorded branch tip was `0f779b372dfa20432cdb0c0f87aefa13e66fbf8d` on 2026-12-14. Static inspection at that revision confirmed all 13 declarations listed below remained present. This is a dated reference only: re-read the live branch tip and repeat the declaration inventory at implementation dispatch. Do not treat this hash or its line numbers as current evidence without re-verification. Runtime behavior and targeted specs must be re-verified against the current branch before this task can be considered complete.

Evidence: `projects/galaxyGame/summaries/2026-12-13-REVIEW-RAILS-8.1-COMPATIBILITY.md`. Current sequence and shared boundaries: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/README.md`.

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
The 13 declarations listed below use `serialize ..., coder: JSON` on columns reported as native `json`. Rails raises `ActiveRecord::AttributeMethods::Serialization::ColumnNotSerializableError` when the attribute types resolve because the native column type already handles serialization.

Runtime failure was confirmed for `PlayerContract` and `InsurancePolicy` during the December 13 review at `6f7491cf`. That is historical evidence, not current-tip runtime verification. The other declarations were not reached in that run. Static inspection at the previously recorded branch tip found all 13 declarations, but the implementation agent must re-read the branch tip and verify every declaration before editing.

**Expected technical direction:** remove the redundant JSON coder declarations from native JSON columns, retaining the database column types and intended application data shapes. Do not assume every declaration is a simple `coder: JSON` declaration: inspect the exact options and consumers first. If any declaration has additional options or behavior that would change when removed, stop and report rather than silently changing semantics.

## Files Involved
All paths are relative to the GalaxyGame application repository, under `galaxy_game/app/models/`. The line numbers below are historical navigation aids only; verify the actual declarations at the current branch tip.

| File | Previously recorded lines | Attributes |
|---|---:|---|
| `player_contract.rb` | 16, 17, 18, 22 | requirements, reward, collateral, security_terms |
| `insurance_policy.rb` | 17, 18 | risk_factors, underwriting_data |
| `claims/claim_denial.rb` | 7 | loss_details |
| `claims/claim_payout.rb` | 7 | loss_details |
| `story_events/multi_wormhole_event.rb` | 16–20 | system_assessments, strategic_decisions, stabilization_results, learning_patterns, event_characteristics |

Expected total: 13 declarations across five model files. Add targeted specs under `galaxy_game/spec/models/`; inspect the current spec tree before choosing filenames so existing specs are extended rather than duplicated.

## Verification Dependencies (record, do not repair here)
- **Database adapter and column types:** verify the active test database adapter and schema definitions. The earlier report said all 13 columns were `json`, but the implementation agent must confirm this on the current branch/test database. If the adapter is not PostgreSQL, identify and use the equivalent read-only JSON-type inspection; do not run PostgreSQL-only SQL blindly.
- **Claims tables:** Rails namespace conventions are reported to produce `claims_claim_denials` and `claims_claim_payouts`, matching the schema. Verify the schema and test database. If either table is absent, record the exact evidence as an environment/schema setup issue; do not invent or add a migration in this task.
- **MultiWormholeEvent:** the file under `story_events/` reportedly defines top-level `MultiWormholeEvent`, so it may not autoload under Zeitwerk. Verify the current file and loader behavior. This pre-existing naming mismatch is out of scope; do not rename the class, move the file, or change autoload configuration here.
- `MissionContract` has similar declarations but no table and remains out of scope.

## Implementation Steps
1. **Revalidate current repository state before editing.**
   - Confirm the GalaxyGame checkout, branch, current HEAD, and working-tree state.
   - Confirm Rails and Ruby versions from the current branch's Gemfile/lockfile.
   - Re-run a focused search for all 13 declarations and record each verbatim declaration, including every option and coder argument. Confirm the exact count is 13 and identify any difference from the table above.
   - Inspect schema definitions for column type, default, and null constraint for all 13 columns.
   - Search application code, validations, callbacks, factories, and specs for consumers of these attributes. Record any use that assumes a non-nil value, a particular Ruby type, symbolized keys, or a default value.
   - If a declaration includes options beyond the plain JSON coder, if schema/default/consumer behavior would change, or if the current declaration inventory differs, stop and report the exact evidence before editing.

2. **Perform a read-only existing-row data pre-check before changing model declarations.**
   - For each of the 13 columns, inspect existing non-null stored values using the active adapter's JSON type functions. On PostgreSQL, count rows for which `json_typeof(column) = 'string'` (or the adapter-equivalent expression for the actual column type). Record table, column, total non-null rows, and string-typed row count.
   - A string-typed JSON value may indicate double-encoded data and would be returned as a Ruby String rather than the expected Hash/Array after removing the coder. If any string-typed rows exist, stop and report the affected table/column/count. Do not convert data or write to the database.
   - If the adapter cannot support a safe read-only type check, stop and report the limitation rather than assuming the data is clean.

3. **Remove only the 13 verified redundant declarations.**
   - Preserve native column types, defaults, null constraints, validations, callbacks, and application-level behavior.
   - Do not add migrations, data conversions, namespace/autoload fixes, or unrelated cleanup.
   - The resulting diff must show exactly 13 removed `serialize ..., coder: JSON` declaration lines and no other model-code changes. Record the verbatim removed declarations and the zero-context diff evidence. If any additional code change appears necessary, stop for human direction.

4. **Add focused model specs.**
   - Inspect the existing spec layout and factories first. Create or extend these focused specs as appropriate: `spec/models/player_contract_spec.rb`, `spec/models/insurance_policy_spec.rb`, `spec/models/claims/claim_denial_spec.rb`, `spec/models/claims/claim_payout_spec.rb`, and `spec/models/story_events/multi_wormhole_event_spec.rb`.
   - For each model/attribute that can be loaded and persisted in the test environment, cover save/reload of the intended nested Hash shape and verify the returned keys have the expected string-key behavior.
   - Cover nil and empty-value behavior in accordance with each column's actual null constraint and database default. Cover empty Hash (`{}`) and empty Array (`[]`) where those values are valid for the attribute. Cover symbol-keyed input and verify the documented read-back shape. Cover Array-valued data only for columns whose intended schema/application contract permits arrays.
   - Assert the model's resolved attribute type can be accessed without `ColumnNotSerializableError`. Include a stored-type assertion or equivalent persistence check demonstrating that the value remains a JSON object/array rather than a JSON string.
   - Respect required validations and associations. Record whether factories/tables exist; do not weaken validations or create schema changes merely to make a spec pass.
   - For `MultiWormholeEvent`, attempt a narrowly scoped explicit load only if that can be done without changing production autoload configuration. If it cannot be loaded safely, record the exact load error and mark runtime coverage as not verified. The declaration-removal diff is still required; the Zeitwerk naming mismatch is not to be fixed here. "Blocked" means the exact verification could not run and is reported; it is not a passing test result.

5. **Run only the named targeted specs** using the GalaxyGame Docker/test procedure in `projects/galaxyGame/SESSION_GUIDANCE.md`. Confirm the command and working-directory assumptions against that guide before execution. Do not pipe test output through `tail` in a way that hides the exit code or failure summary. Capture the complete command, exit status, example count, failure count, and relevant failure output in the evidence record. Do not run the full suite unless separately authorized.

6. **Record evidence and stop for review.**
   - Record the current app repository branch and HEAD used for implementation, the declaration inventory, schema/default/null findings, consumer search, read-only data pre-check results, exact diff, spec paths, and full targeted test results.
   - Keep Rails compatibility work separate from HLT changes already present on the branch.
   - Do not commit or push unless separately authorized under the review gate below.

## Acceptance Criteria
- [ ] Current branch, HEAD, working-tree state, Rails/Ruby versions, and all 13 declarations are re-verified and recorded.
- [ ] Verbatim declarations/options, schema types/defaults/null constraints, and application consumers are inspected; no unreviewed behavior-changing option is removed.
- [ ] Read-only existing-row inspection is completed for all 13 columns; no string-typed JSON values are present. Any such value is a stop condition, not an invitation to convert data.
- [ ] Exactly 13 redundant declarations are removed; the diff contains no unrelated model-code changes.
- [ ] Focused specs verify intended Hash persistence/reload, string-key behavior, nil/empty semantics, valid Array cases, native JSON stored types, and attribute-type resolution as applicable to each model/column.
- [ ] Claims model specs pass where the test schema/factories permit; any setup blocker is recorded with exact evidence and is not represented as a pass.
- [ ] MultiWormholeEvent's declaration removal is verified; runtime coverage is either passing or explicitly reported as not verified with the exact load error. No Zeitwerk repair is included.
- [ ] All runnable targeted specs are named and run with full example/failure counts and exit status recorded; zero failures for the runnable targeted specs.
- [ ] No migrations, data conversions, database writes outside test setup, or unrelated changes are made.

## Stop Conditions
- Any declaration has additional options or behavior that may alter defaults, nil handling, key conversion, or type constraints when removed.
- Any existing row contains a string-typed JSON value, or a safe read-only stored-type check cannot be performed.
- Column types/defaults/null constraints or application consumers contradict the expected native JSON behavior.
- A migration, data rewrite, namespace/autoload fix, or code change outside the listed declarations/specs appears necessary.
- The declaration inventory is not exactly the expected 13 without a human-approved scope adjustment.
- The same targeted failure persists after two focused attempts; record the exact error and stop.

## Commit Instructions
Only after the implementation review gate above and explicit human authorization. Target repository: `trmccormick/galaxyGame`, existing branch: `upgrade/rails-8.2` (Rails 8.1 compatibility scope only). Use host Git only, stage only the specific approved files, never `git add .`, and do not create branches or pull requests. Agent-tasks task-file commits are a separate repository operation and require their own explicit human authorization.
 
## Dependencies
**Prerequisite satisfied**: `2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX` is completed. Its fix is present in branch commit `0f779b37`; the claims files now parse. Do not treat this task as blocked by Task 1.
**Blocked by**: none
**Blocks**: none
**Related tasks**: `2026-12-13-CRITICAL-BUG-FIX-RESTORE-CLAIMS-MODEL-SYNTAX` (completed prerequisite)

## Workstream / Phase Context
**Workstream folder while under review**: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/`
**Workstream README while under review**: `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/README.md`
**Promotion destination**: `projects/galaxyGame/tasks/backlog/current/` by default. Qwen/designated final checker updates all path references during the authorized promotion; do not pre-move or pre-rewrite the draft paths.
**Feature branch**: `upgrade/rails-8.2` (existing)
**Base/integration branch**: `main`

---

## Progress / Resume

*Updated by the session whenever it stops before the task is finished (SESSION_CLOSEOUT.md section 2a).*

- **Done so far:**
- **Next step:**
- **Last verified fact (with command):**
- **Local-only commits (`git log --oneline origin/main..HEAD`):**
- **Owning session / window label:**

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
