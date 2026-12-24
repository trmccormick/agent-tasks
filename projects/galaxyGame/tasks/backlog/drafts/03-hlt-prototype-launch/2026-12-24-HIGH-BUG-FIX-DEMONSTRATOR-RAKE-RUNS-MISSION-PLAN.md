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

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `drafts/03-hlt-prototype-launch` and `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN` when drafting the task. Use `current` as the default `drafts/03-hlt-prototype-launch`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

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

---

# TASK: Demonstrator Rake runs the mission plan and reports real failures
**Status**: DRAFT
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
2. `rules/WIKI.md`, `rules/TASK_REVIEW.md`, and the relevant GalaxyGame wiki pages linked below
3. `projects/galaxyGame/README.md`, `projects/galaxyGame/SESSION_GUIDANCE.md`, and `projects/galaxyGame/DOCKER_COMMAND_GUIDE.md`
4. This task file, in full
5. Local, gitignored mission JSON listed under **Read first (local mission data)**

## Context

The `missions_v2:demonstrator` Rake task is intended to load and execute the HLT Prototype demonstrator mission plan in phase/task order and report real gaps or runtime failures. The demonstrator JSON passed the owner's two file checks on 2026-12-23 (reported: 0 errors); that was a data-file check, not an engine execution.

The creator-reported source findings below were read against `develop` at `4b674c5a` but were not runtime-tested by the creator. The implementation agent must re-check them against the actual task branch base before changing code. This task is deliberately limited to the demonstrator Rake entry point. It does not authorize engine, schema, or mission-data changes.

The phase README at `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md` distinguishes the finite bootstrap Rake from post-landing operations: the bootstrap establishes landing, settlement, and inventory handoff, then exits; the AI Manager owns subsequent equipment deployment and robot operations. This task must preserve that boundary. Before running the mission plan, map its phases/tasks against that handoff. If the plan would make this Rake perform post-landing equipment deployment or robot operations that belong to the AI Manager, stop and ask the owner whether this Rake is a separate test-only harness or whether the task's intended execution boundary is wrong. Do not resolve that architectural question by changing mission data or wiring the Manager.

### Relevant Architecture Docs

- `galaxyGame/docs/wiki/services/ai_manager.md` — mission execution responsibilities and AI Manager boundaries.
- `galaxyGame/docs/wiki/technical/missions_v2_current_plan_and_intent.md` — mission-plan/phase/task organization and current V2 intent.
- `galaxyGame/docs/wiki/engineering/hlt_prototype_demonstration.md` — demonstrator scope and validation boundary.
- Start from `galaxyGame/docs/wiki/README.md` and follow its current links.

## Architecture Gotchas

- An unknown effect action must not be treated as success. Preflight must use an authoritative engine-supported-action contract; never maintain a second hard-coded action list in the Rake.
- A rescued error must never lead to a success or "Complete" message.
- `execute_task` is reported to execute effects only; this task must state plainly that preconditions and completion criteria are not evaluated.
- A Rake-created Luna and settlement must be reused safely on a rerun; do not create duplicate records.
- The mission task effects themselves may not be idempotent. Do not rerun a plan after task execution unless repeat safety is established or the owner authorizes a reset procedure.
- The HLT Prototype phase README reserves post-landing equipment deployment and robot operations to the AI Manager. The demonstrator Rake must not silently become a pre-Manager or permanent deployment loop.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

**You MAY NOT commit, push, or mark any task step as "complete" until BOTH conditions below are met:**

1. **Reviewer GO** — an independent reviewer has assessed the implementation and issued a `GO` disposition (not merely a pending review).
2. **Human authorization** — the owner explicitly authorizes the particular operation. Commit and push require separate authorizations; authorization to commit does not imply authorization to push.

Both conditions must be documented in the Completion Report. A reviewer GO does not authorize a commit or push.

### What This Means In Practice

| You CAN do | You CANNOT do |
|---|---|
| Implement the single-file Rake change within the scope below | Commit, push, or mark complete without both required conditions |
| Run the one authorized demonstrator Rake validation and targeted checks | Run the full RSpec suite or reset/reseed the database |
| Create the required evidence summary and documentation closeout | Expand into engine, schema, or mission JSON changes |
| Report results and request review | Override a reviewer REVISE or STOP disposition |

### Review-Gate Workflow

1. Complete the implementation and authorized verification steps.
2. Create/update the required evidence summary and documentation closeout.
3. Stop and request independent implementation review; provide only the evidence-summary path and concise status in chat.
4. Wait for GO / REVISE / STOP.
5. On REVISE, correct only authorized in-scope issues, re-test safely, and request review again.
6. On STOP, do not proceed; await owner guidance.
7. On GO, wait for explicit human authorization to commit. Push requires a separate later authorization.
8. Only after both authorizations may the Commit Instructions be followed.

## Problem Statement

**Creator-reported findings (not yet independently re-verified on the task branch):**

- `lib/tasks/missions_v2_demonstrator.rake` calls `engine.execute_next_task`; the creator reported that `TaskExecutionEngineV2` does not define this method. The error is rescued and the Rake still prints "Demonstrator Mission Complete!".
- The Rake does not load the mission plan, phases, or tasks.
- It passes the mission id to the engine as the target body instead of the persisted Luna record's primary key.
- The engine task library is reported to read `missions/tasks_v2`, not `missions_v2/tasks`.
- `execute_task` is reported to be private and to run effects only; preconditions and completion criteria are not checked.
- An unknown effect action is reported to print "skipping" and return success.
- `parameterize_task` is reported to replace only `$target_body`, and only inside `steps`.

The implementation agent must verify each relevant claim against the actual base commit and record any discrepancy. Do not broaden scope to fix an engine defect.

## Files Involved

| File (under `galaxy_game/` unless noted) | Access | Purpose |
|---|---|---|
| `lib/tasks/missions_v2_demonstrator.rake` | edit | Sole application-code file in scope |
| `app/services/ai_manager/task_execution_engine_v2.rb` | read only | Confirm constructor, settlement access, supported-action contract, and `execute_task` signature/behavior |
| `config/initializers/game_data_paths.rb` | read only | Confirm `GalaxyGame::Paths::MISSIONS_V2_*` constants |
| Relevant model/seed/setup source | read only | Identify Luna/settlement lookup keys and existing setup behavior; do not run seeds or reset data |
| `data/json-data/missions_v2/**` | read only; gitignored | Local mission plan, profile, manifest, phases, and referenced task files |
| `docs/changes/YYYY-MM-DD-*.md` | create | Dated engineering-history summary |
| `docs/changes/README.md` | create/update | Index the dated change summary; create this index if it does not exist |
| `docs/wiki/README.md` | read only pending owner decision | Its current wiki standard says not to link outside `docs/wiki/`; the root task template separately says to index engineering-history summaries from this file. Do not edit it unless the owner resolves this conflict |

No migration is authorized or expected.

## Scope

**Application code:** edit `galaxy_game/lib/tasks/missions_v2_demonstrator.rake` only.

**Explicitly permitted documentation closeout:** one dated file under `galaxy_game/docs/changes/` and `galaxy_game/docs/changes/README.md` (create if absent). The root `TASK_TEMPLATE.md` also says to index this history from `docs/wiki/README.md`, but the current GalaxyGame wiki standard says "No links out of the wiki." This is an unresolved documentation-policy conflict: treat `docs/wiki/README.md` as read-only and ask the owner before making any change there.

**Out of scope:** any second application source file, engine change, schema/migration change, JSON edit, `luna_mission.rake`, `hlt_prototype_bootstrap.rake`, new effect action, database reset/reseed, concurrency, or wider AI Manager redesign.

## Read First (Local, Git-Ignored Mission Data)

From the GalaxyGame repository root, inspect:

- `data/json-data/missions_v2/mission_plans/hlt_prototype_mission_plan_v2.json`
- The profile and manifest referenced by that plan
- Every phase file referenced by the plan
- Every task file referenced by those phases

Use the `GalaxyGame::Paths::MISSIONS_V2_*` constants for application paths. Take field names and references from the actual local files; do not assume them. These files are gitignored and must remain local: do not stage, force-add, move, or otherwise pass anything under `data/` through Git.

**Stop before implementation or execution** if any required local file is missing, malformed, or uses a field/reference shape inconsistent with the task's assumptions. Record the exact path and discrepancy; do not repair the JSON under this task.

## Implementation Steps

### Step 1 — Establish the task branch and verify the starting point

1. Start from `develop`. The creator reported `4b674c5a` as the 2026-12-24 base; this is a historical claim, not a verified current branch tip.
2. Before creating the task branch, inspect the checkout, working tree, local/remote refs, and current `develop` SHA. Do not start with unrelated uncommitted changes.
3. Record the actual base SHA in the evidence summary. If `develop` is not at the expected project state or the source findings materially differ, stop and report before implementing.
4. Create/use `fix/demonstrator-rake-mission-plan` from the verified `develop` base. Do not merge or promote it.

### Step 2 — Inspect setup and establish safe rerun behavior

1. Read the existing demonstrator Rake, relevant Luna/settlement model and setup code, and the engine constructor. Identify the persisted Luna record's primary key; pass `luna.id` as the target-body identifier if that is the identifier expected by the engine. Do not pass the mission-plan id.
2. Make the Rake's Luna and settlement setup idempotent using the existing canonical lookup keys/patterns. A rerun must reuse the same persisted Luna and settlement rather than create duplicates. Do not invent a new natural key.
3. Do not create database records manually. `SESSION_GUIDANCE.md` does not document an approved seed/reset command for this task. Do not run `db:seed`, `db:prepare`, truncation, or any reset command by assumption. If required baseline records are absent and the Rake cannot safely establish them using its existing authorized setup path, stop and ask the owner for the exact approved procedure.
4. If safe setup/rerun behavior cannot be implemented within the single Rake file, stop and report the required additional file or architectural change.

### Step 3 — Load the plan and preflight the complete task set

1. Read the HLT Prototype phase README and map the mission plan's phases/tasks against its bootstrap-to-AI-Manager handoff. The bootstrap Rake is finite and exits after landing/settlement/inventory handoff; post-landing equipment deployment and robot operations belong to the AI Manager. If the plan would cross that boundary, stop before task execution and ask the owner to resolve whether this Rake is a separate test-only harness. Do not alter the plan or wire the Manager under this task.
2. Load the mission plan, then all referenced phases in the plan's listed order, then every task referenced by each phase, using the `GalaxyGame::Paths::MISSIONS_V2_*` constants.
3. Build and print the complete ordered phase/task inventory before any mission task effects can run. Missing or malformed phase/task files must be collected rather than causing the first error to hide later gaps.
4. After the Rake has established/reused Luna and its settlement, construct the engine and verify its public settlement reader as described in Step 4. Determine supported effect actions only from an authoritative, programmatically accessible contract exposed by the engine (for example, an engine registry or explicit supported-actions interface). Do not hard-code a second action list in the Rake and do not parse engine source text to infer support. If the engine exposes no such contract, record that as a preflight gap.
5. Preflight every loaded task without executing effects. Collect all detected gaps into one consolidated report, including:
   - Missing plan, phase, or task files/references
   - Malformed or unsupported phase/task structures
   - Unknown or unsupported effect actions
   - Unresolved `---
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

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `drafts/03-hlt-prototype-launch` and `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN` when drafting the task. Use `current` as the default `drafts/03-hlt-prototype-launch`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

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

---

# TASK: Demonstrator Rake runs the mission plan and reports real failures
**Status**: DRAFT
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
2. `rules/WIKI.md`, `rules/TASK_REVIEW.md`, and the relevant GalaxyGame wiki pages linked below
3. `projects/galaxyGame/README.md`, `projects/galaxyGame/SESSION_GUIDANCE.md`, and `projects/galaxyGame/DOCKER_COMMAND_GUIDE.md`
4. This task file, in full
5. Local, gitignored mission JSON listed under **Read first (local mission data)**

## Context

The `missions_v2:demonstrator` Rake task is intended to load and execute the HLT Prototype demonstrator mission plan in phase/task order and report real gaps or runtime failures. The demonstrator JSON passed the owner's two file checks on 2026-12-23 (reported: 0 errors); that was a data-file check, not an engine execution.

The creator-reported source findings below were read against `develop` at `4b674c5a` but were not runtime-tested by the creator. The implementation agent must re-check them against the actual task branch base before changing code. This task is deliberately limited to the demonstrator Rake entry point. It does not authorize engine, schema, or mission-data changes.

The phase README at `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md` distinguishes the finite bootstrap Rake from post-landing operations: the bootstrap establishes landing, settlement, and inventory handoff, then exits; the AI Manager owns subsequent equipment deployment and robot operations. This task must preserve that boundary. Before running the mission plan, map its phases/tasks against that handoff. If the plan would make this Rake perform post-landing equipment deployment or robot operations that belong to the AI Manager, stop and ask the owner whether this Rake is a separate test-only harness or whether the task's intended execution boundary is wrong. Do not resolve that architectural question by changing mission data or wiring the Manager.

### Relevant Architecture Docs

- `galaxyGame/docs/wiki/services/ai_manager.md` — mission execution responsibilities and AI Manager boundaries.
- `galaxyGame/docs/wiki/technical/missions_v2_current_plan_and_intent.md` — mission-plan/phase/task organization and current V2 intent.
- `galaxyGame/docs/wiki/engineering/hlt_prototype_demonstration.md` — demonstrator scope and validation boundary.
- Start from `galaxyGame/docs/wiki/README.md` and follow its current links.

## Architecture Gotchas

- An unknown effect action must not be treated as success. Preflight must use an authoritative engine-supported-action contract; never maintain a second hard-coded action list in the Rake.
- A rescued error must never lead to a success or "Complete" message.
- `execute_task` is reported to execute effects only; this task must state plainly that preconditions and completion criteria are not evaluated.
- A Rake-created Luna and settlement must be reused safely on a rerun; do not create duplicate records.
- The mission task effects themselves may not be idempotent. Do not rerun a plan after task execution unless repeat safety is established or the owner authorizes a reset procedure.
- The HLT Prototype phase README reserves post-landing equipment deployment and robot operations to the AI Manager. The demonstrator Rake must not silently become a pre-Manager or permanent deployment loop.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

**You MAY NOT commit, push, or mark any task step as "complete" until BOTH conditions below are met:**

1. **Reviewer GO** — an independent reviewer has assessed the implementation and issued a `GO` disposition (not merely a pending review).
2. **Human authorization** — the owner explicitly authorizes the particular operation. Commit and push require separate authorizations; authorization to commit does not imply authorization to push.

Both conditions must be documented in the Completion Report. A reviewer GO does not authorize a commit or push.

### What This Means In Practice

| You CAN do | You CANNOT do |
|---|---|
| Implement the single-file Rake change within the scope below | Commit, push, or mark complete without both required conditions |
| Run the one authorized demonstrator Rake validation and targeted checks | Run the full RSpec suite or reset/reseed the database |
| Create the required evidence summary and documentation closeout | Expand into engine, schema, or mission JSON changes |
| Report results and request review | Override a reviewer REVISE or STOP disposition |

### Review-Gate Workflow

1. Complete the implementation and authorized verification steps.
2. Create/update the required evidence summary and documentation closeout.
3. Stop and request independent implementation review; provide only the evidence-summary path and concise status in chat.
4. Wait for GO / REVISE / STOP.
5. On REVISE, correct only authorized in-scope issues, re-test safely, and request review again.
6. On STOP, do not proceed; await owner guidance.
7. On GO, wait for explicit human authorization to commit. Push requires a separate later authorization.
8. Only after both authorizations may the Commit Instructions be followed.

## Problem Statement

**Creator-reported findings (not yet independently re-verified on the task branch):**

- `lib/tasks/missions_v2_demonstrator.rake` calls `engine.execute_next_task`; the creator reported that `TaskExecutionEngineV2` does not define this method. The error is rescued and the Rake still prints "Demonstrator Mission Complete!".
- The Rake does not load the mission plan, phases, or tasks.
- It passes the mission id to the engine as the target body instead of the persisted Luna record's primary key.
- The engine task library is reported to read `missions/tasks_v2`, not `missions_v2/tasks`.
- `execute_task` is reported to be private and to run effects only; preconditions and completion criteria are not checked.
- An unknown effect action is reported to print "skipping" and return success.
- `parameterize_task` is reported to replace only `$target_body`, and only inside `steps`.

The implementation agent must verify each relevant claim against the actual base commit and record any discrepancy. Do not broaden scope to fix an engine defect.

## Files Involved

| File (under `galaxy_game/` unless noted) | Access | Purpose |
|---|---|---|
| `lib/tasks/missions_v2_demonstrator.rake` | edit | Sole application-code file in scope |
| `app/services/ai_manager/task_execution_engine_v2.rb` | read only | Confirm constructor, settlement access, supported-action contract, and `execute_task` signature/behavior |
| `config/initializers/game_data_paths.rb` | read only | Confirm `GalaxyGame::Paths::MISSIONS_V2_*` constants |
| Relevant model/seed/setup source | read only | Identify Luna/settlement lookup keys and existing setup behavior; do not run seeds or reset data |
| `data/json-data/missions_v2/**` | read only; gitignored | Local mission plan, profile, manifest, phases, and referenced task files |
| `docs/changes/YYYY-MM-DD-*.md` | create | Dated engineering-history summary |
| `docs/changes/README.md` | create/update | Index the dated change summary; create this index if it does not exist |
| `docs/wiki/README.md` | read only pending owner decision | Its current wiki standard says not to link outside `docs/wiki/`; the root task template separately says to index engineering-history summaries from this file. Do not edit it unless the owner resolves this conflict |

No migration is authorized or expected.

## Scope

**Application code:** edit `galaxy_game/lib/tasks/missions_v2_demonstrator.rake` only.

**Explicitly permitted documentation closeout:** one dated file under `galaxy_game/docs/changes/` and `galaxy_game/docs/changes/README.md` (create if absent). The root `TASK_TEMPLATE.md` also says to index this history from `docs/wiki/README.md`, but the current GalaxyGame wiki standard says "No links out of the wiki." This is an unresolved documentation-policy conflict: treat `docs/wiki/README.md` as read-only and ask the owner before making any change there.

**Out of scope:** any second application source file, engine change, schema/migration change, JSON edit, `luna_mission.rake`, `hlt_prototype_bootstrap.rake`, new effect action, database reset/reseed, concurrency, or wider AI Manager redesign.

## Read First (Local, Git-Ignored Mission Data)

From the GalaxyGame repository root, inspect:

- `data/json-data/missions_v2/mission_plans/hlt_prototype_mission_plan_v2.json`
- The profile and manifest referenced by that plan
- Every phase file referenced by the plan
- Every task file referenced by those phases

Use the `GalaxyGame::Paths::MISSIONS_V2_*` constants for application paths. Take field names and references from the actual local files; do not assume them. These files are gitignored and must remain local: do not stage, force-add, move, or otherwise pass anything under `data/` through Git.

**Stop before implementation or execution** if any required local file is missing, malformed, or uses a field/reference shape inconsistent with the task's assumptions. Record the exact path and discrepancy; do not repair the JSON under this task.

## Implementation Steps

### Step 1 — Establish the task branch and verify the starting point

1. Start from `develop`. The creator reported `4b674c5a` as the 2026-12-24 base; this is a historical claim, not a verified current branch tip.
2. Before creating the task branch, inspect the checkout, working tree, local/remote refs, and current `develop` SHA. Do not start with unrelated uncommitted changes.
3. Record the actual base SHA in the evidence summary. If `develop` is not at the expected project state or the source findings materially differ, stop and report before implementing.
4. Create/use `fix/demonstrator-rake-mission-plan` from the verified `develop` base. Do not merge or promote it.

### Step 2 — Inspect setup and establish safe rerun behavior

1. Read the existing demonstrator Rake, relevant Luna/settlement model and setup code, and the engine constructor. Identify the persisted Luna record's primary key; pass `luna.id` as the target-body identifier if that is the identifier expected by the engine. Do not pass the mission-plan id.
2. Make the Rake's Luna and settlement setup idempotent using the existing canonical lookup keys/patterns. A rerun must reuse the same persisted Luna and settlement rather than create duplicates. Do not invent a new natural key.
3. Do not create database records manually. `SESSION_GUIDANCE.md` does not document an approved seed/reset command for this task. Do not run `db:seed`, `db:prepare`, truncation, or any reset command by assumption. If required baseline records are absent and the Rake cannot safely establish them using its existing authorized setup path, stop and ask the owner for the exact approved procedure.
4. If safe setup/rerun behavior cannot be implemented within the single Rake file, stop and report the required additional file or architectural change.

### Step 3 — Load the plan and preflight the complete task set

1. Read the HLT Prototype phase README and map the mission plan's phases/tasks against its bootstrap-to-AI-Manager handoff. The bootstrap Rake is finite and exits after landing/settlement/inventory handoff; post-landing equipment deployment and robot operations belong to the AI Manager. If the plan would cross that boundary, stop before task execution and ask the owner to resolve whether this Rake is a separate test-only harness. Do not alter the plan or wire the Manager under this task.
2. Load the mission plan, then all referenced phases in the plan's listed order, then every task referenced by each phase, using the `GalaxyGame::Paths::MISSIONS_V2_*` constants.
3. Build and print the complete ordered phase/task inventory before any mission task effects can run. Missing or malformed phase/task files must be collected rather than causing the first error to hide later gaps.
 placeholders in fields used by the task execution path
   - Any phase/task that cannot be interpreted or parameterized safely
   - Inability to establish the engine's supported-action contract
6. If any preflight gap exists, print the entire ordered phase/task inventory and the complete consolidated gap list, exit non-zero, and execute **zero** mission tasks. Do not partially run the plan up to the first gap. The preflight decision is made before execution.

### Step 4 — Confirm task-execution compatibility before execution

1. The engine must already have been constructed after the Rake established/reused Luna and its settlement, as part of preflight setup.
2. Inspect the actual constructor and arguments. Pass the persisted Luna record's primary key (`luna.id`, once confirmed against the engine contract) as the target-body identifier.
3. Confirm that the engine exposes a public `settlement` reader and that it resolves to the same persisted settlement created/reused by the Rake (compare persisted record identity, not display name alone). If the reader is absent, inaccessible, or points elsewhere, record a preflight gap; do not change the engine.
4. Inspect the actual `execute_task` method signature and implementation to establish exactly what input it accepts and what its return value means. It is reported private; call it with `send` only if inspection confirms it accepts the Rake-loaded task object/hash directly and does not silently reload the task by an incompatible id/path.
5. If `execute_task` requires an engine-internal task-library lookup, cannot accept the Rake-loaded task, or its result cannot distinguish accepted success from failure, stop and escalate. Do not edit the engine or expand scope.
6. Any compatibility blocker is reported as a preflight gap with a non-zero exit and zero mission tasks executed.

### Step 5 — Execute a gap-free plan and report truthful outcomes

1. Execute the already-preflighted tasks in the plan's exact phase/task order.
2. Stop at the first runtime task failure. Do not rescue and continue. Preserve the original exception and enough context to identify the phase, task, and failing operation.
3. A task with no effects is **not a preflight gap by itself**. Report clearly that it did nothing (warning/no-op); do not describe it as successful work. If the task definition requires an effect but none is present, report that as a malformed task/preflight gap.
4. Exit non-zero for any preflight gap or runtime failure. Never print "Complete" after a gap or failure.
5. Print "Complete" only if every planned task was actually invoked and returned an accepted success result. The completion message must immediately state that this demonstrator path runs effects only and does **not** evaluate task preconditions or completion criteria.
6. Do not claim mission success, settlement readiness, or satisfaction of completion criteria based solely on successful effect calls.

### Step 6 — Targeted verification in the development container

1. Use the already-running `web` container. Do not run Compose up/build/restart/stop/down commands.
2. The project's `SESSION_GUIDANCE.md` requires direct `docker exec` (not `docker compose exec`) for project commands. Run the demonstrator Rake once, with host-shell exit-code capture:

   ```bash
   docker exec -it web bash -c 'bundle exec rake missions_v2:demonstrator'
   rake_exit=$?
   printf '\nRake exit code: %s\n' "$rake_exit"
   ```

3. Record the exact command, complete terminal output, and captured exit code in the evidence summary. A pasted output without the exit code is insufficient.
4. A preflight-gap run is an acceptable task outcome if it reports the full inventory and all gaps, executes zero mission tasks, and exits non-zero. A runtime-failure run is acceptable if it stops at the first failure, preserves context, and exits non-zero.
5. Do not run the full RSpec suite. Do not repeat the Rake after any task effects have executed unless the effects are proven idempotent or the owner explicitly authorizes a safe reset/repeat procedure. Do not run targeted RSpec unless the owner separately authorizes a specific spec and command.

### Step 7 — Documentation closeout

1. Add a dated engineering-history summary under `galaxy_game/docs/changes/` describing the Rake behavior change, the truthful limits of the demonstrator, and the verification result.
2. Index that summary in `galaxy_game/docs/changes/README.md` (create the index if absent).
3. Do not edit `docs/wiki/README.md` or any topic page in this task. The root task template asks for an index link from `docs/wiki/README.md`, while the current wiki standard prohibits links out of `docs/wiki/`. Record this conflict in the evidence summary and request the owner's decision; do not choose which standard to override.

### Step 8 — Evidence summary and review handoff

Create and maintain the required evidence artifact:

`projects/galaxyGame/summaries/2026-12-24-EVIDENCE-DEMONSTRATOR-RAKE-MISSION-PLAN.md`

It must contain:

- Exact GalaxyGame repository, branch, verified base SHA, and working-tree state before implementation
- Step 0 source Git inspection, any staging command, move command, verification output, and YAML status change (recorded after dispatch)
- Relevant source paths and the actual engine constructor, settlement-reader, supported-action-contract, and `execute_task` signature findings
- Local mission-data paths checked and the plan/phase/task inventory
- Every preflight gap in the consolidated list, or confirmation that preflight was gap-free
- Exact Rake command, complete unabridged terminal output, and captured exit code
- Which acceptance criteria were demonstrated by the observed path and which were not demonstrated because execution stopped early
- Documentation files changed and the final review request

Do not create additional scratch reports. In chat, provide only the evidence-summary path and concise status at implementation closeout.

## Acceptance Criteria

- [ ] The output identifies every phase and task in mission-plan order, including when preflight finds gaps.
- [ ] The mission plan is shown to respect the phase README's finite bootstrap/AI Manager handoff; otherwise the Rake stops before mission-task execution and requests an owner decision.
- [ ] Preflight evaluates the complete loaded plan before any mission task executes.
- [ ] All detected gaps appear in one consolidated list; if any gap exists, zero mission tasks execute and the Rake exits non-zero.
- [ ] Supported actions come from an authoritative engine-exposed contract; no duplicated hard-coded action list or source-text parsing is used.
- [ ] The Rake passes the persisted Luna primary key as the target-body identifier, and the engine uses the Rake's persisted settlement.
- [ ] The Rake invokes the existing `execute_task` only if its inspected contract accepts the Rake-loaded task without engine changes; otherwise it stops and reports the blocker.
- [ ] Runtime failure stops at the first failing task, exits non-zero, preserves failure context, and never prints "Complete".
- [ ] A task with no effects is explicitly reported as doing nothing; it is not silently counted as work or treated as a gap unless its definition requires an effect.
- [ ] "Complete" appears only after every planned task was invoked successfully and is accompanied by the caveat that preconditions and completion criteria were not evaluated.
- [ ] Luna/settlement setup is safe to rerun without duplicate records; mission task effects are not repeated unsafely.
- [ ] The evidence summary contains the complete output, captured exit code, branch/base SHA, Step 0 evidence, and verification limits.
- [ ] The dated engineering-history summary and `docs/changes/README.md` index are updated. The `docs/wiki/README.md` conflict is explicitly recorded for owner decision and is not changed without that decision.

## Stop Conditions — escalate to the owner immediately if:

- Any required local mission JSON file is missing, malformed, or inconsistent with the expected references/fields.
- The mission plan crosses the phase README's bootstrap-to-AI-Manager handoff boundary and the owner has not clarified the intended Rake role.
- The engine exposes no authoritative supported-action contract.
- The engine settlement reader is absent/inaccessible or resolves to a different settlement.
- `execute_task` cannot accept the Rake-loaded task without engine changes.
- Luna/settlement setup cannot be made safely idempotent within the single Rake file, or a safe repeat would require an unapproved reset.
- Required baseline records are missing and no approved seed/setup procedure is documented; do not invent or run a seed/reset command.
- The change requires any additional application source file, engine, schema, migration, or mission JSON edit.
- A documentation-index change in `docs/wiki/README.md` is requested before the owner resolves its conflict with the wiki's no-outbound-links rule.
- An architectural decision is required.
- The same implementation failure persists after two attempts.

---

## Commit Instructions

> ⚠️ **PRE-COMMIT CHECK**: Before running ANY command below, confirm:
> - [ ] Reviewer has issued GO disposition (not just pending).
> - [ ] Human has explicitly authorized the command about to be run (commit or push) in a message that names it.
> - [ ] Both conditions are documented in the Completion Report.
>
> If either condition is unmet, DO NOT proceed. Wait for the missing authorization.

Run Git commands on the host, not inside Docker, as required by GalaxyGame `SESSION_GUIDANCE.md`.

```bash
git add galaxy_game/lib/tasks/missions_v2_demonstrator.rake docs/changes/2026-12-24-demonstrator-rake-mission-plan.md docs/changes/README.md
git commit -m "bug-fix: make demonstrator Rake run mission plan and report failures"
git push origin fix/demonstrator-rake-mission-plan
```

On completion, move the task file with `git mv` from `tasks/active/` to `tasks/completed/[YYYY-MM]/` only under the established task lifecycle and after the required completion approvals.

## Documentation

- [ ] Create/update `docs/changes/YYYY-MM-DD-demonstrator-rake-mission-plan.md` with the implementation summary and validation outcome.
- [ ] Create/update `docs/changes/README.md` to index the dated summary.
- [ ] Record the unresolved `docs/wiki/README.md` index-policy conflict in the evidence summary; do not edit that file without owner direction.
- [ ] No other wiki/topic-page edits are in scope.

## Dependencies

**Blocked by**: none  
**Blocks**: none (any engine capability gap discovered here is evidence for a separately scoped follow-up task; do not create it as part of this task)  
**Related tasks**: `2026-12-12-HIGH-HLT-PROTOTYPE-PRE-RAKE-DEPLOYMENT-READINESS.md`; `2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md`

## Git Branch Setup

**Task starting/base branch**: `develop`; creator-reported reference SHA `4b674c5a` (must be re-verified at dispatch; do not assume it is still the branch tip).  
**Task branch**: `fix/demonstrator-rake-mission-plan`  
**Integration target**: `develop`, only after explicit human approval  
**Release target**: `main`, separately authorized

Follow the repository's established branch lifecycle. Inspect local/remote refs, current checkout, working tree, branch tips, default branch/protections, and preserve existing work. Never reset, force-push, discard, or silently delete branches. If the correct base or represented version is unclear, stop and ask.

## Workstream / Phase Context

**Phase folder**: `drafts/03-hlt-prototype-launch` while in draft; after promotion, the designated checker must place it according to the phase/workstream README and update all path references.  
**Phase README**: `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md` (verify at final check)  
**Phase integration branch**: none specified; task branch integrates to `develop` only after approval  
**Position in phase sequence**: standalone demonstrator Rake repair; no implementation dependency is declared

## Development and Review Path

**Local verification**: one controlled `missions_v2:demonstrator` Rake run in the already-running development `web` container; no full RSpec suite  
**Development/review environment**: GalaxyGame local development Docker stack; Git operations on host  
**Review confirmation**: independent reviewer inspects the diff and evidence summary, including exact exit code and whether the run stopped before or after task execution; owner confirms  
**PR target**: `develop`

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
**Final test result**: [Rake result and exit code; targeted specs only if separately authorized]  
**Evidence basis:** [direct verification / review of pasted evidence / reported by agent / human assertion] — [one-line source or note when not direct verification]

### What was changed
- `[file]` — [description of change]

### Issues discovered
[Any problems found during implementation that weren't in the original task]

### Follow-up tasks needed
[Any new backlog items identified — do not create the files, just list them here]

### Lessons learned
[What worked, what didn't, what future tasks in this area should know]

### Authorization record
- Reviewer disposition and evidence:
- Human commit authorization:
- Human push authorization:

---

## Handoff Summary

*Filled in at end of session — one scannable line for next agent*

HANDOFF SUMMARY: [files updated] | [structural changes] | [next action needed]

