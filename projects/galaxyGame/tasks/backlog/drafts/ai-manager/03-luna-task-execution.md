---
status: draft
resume: false
priority: HIGH
type: feature
system_domain: AI_MANAGER
mvp_alignment: Luna operational benchmark — task definitions must produce real, verifiable game operations
local_worker_safe: true
last_updated: 2026-12-09
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/03-luna-task-execution.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/03-luna-task-execution.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/03-luna-task-execution.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/03-luna-task-execution.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/03-luna-task-execution.md \
              projects/galaxyGame/tasks/active/03-luna-task-execution.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/03-luna-task-execution.md
       test ! -e projects/galaxyGame/tasks/backlog/current/03-luna-task-execution.md && test -f projects/galaxyGame/tasks/active/03-luna-task-execution.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "03-luna-task-execution.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If current is not current, read that folder's README.md and follow its dispatch/deployment sequence.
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

# Make the Luna-selected V2 task effects authoritative and verifiable

> **Disposition — 2026-12-25: parent map only; do not dispatch this file as one implementation task.** The objective remains valid, but its effect inventory and implementation scope must be decomposed from the exact prepared Luna profile → mission plan → phase → task reference chain in the producing local checkout. First establish which effects are actually selected and which authoritative domain operations already exist. Then create small, independently verifiable handler/effect tasks only for confirmed gaps. This work is separate from the generic EngineV2 profile/plan/phase/task loading tasks.


## Objective

Make the exact task definitions selected by the current Luna mission profile/plan produce their intended game outcomes through existing domain operations. The executor must report success only when the requested result is reflected in authoritative game state.

The source-backed 2026-11-23 review remains relevant: V2 can persist deployed units and selected connection/state metadata, but construction, transfer, and manufacturing handlers are log-only; state checks can report success without checking; unknown actions are skipped as success; some handlers return success without a settlement; and unsupported verification can count as a pass.

## Required work

1. Read the canonical AI Manager wiki and the separate draft `tasks/drafts/missions-v2-profile-loading/`. Keep generic profile loading separate from effect execution.
2. Resolve the exact local Luna profile → mission plan → phase → task reference chain from the current working checkout. The local V2 fixture tree may be gitignored; do not substitute the reusable `missions/tasks_v2` library.
3. Build an effect coverage table for every action in the selected task set: handler, current behavior, authoritative domain service/model/job, persisted outcome, and independent verification.
4. Reuse existing construction, manufacturing, material-processing, inventory, logistics, and unit-operation paths. Do not create parallel services.
5. Replace log-only or unsupported success with explicit failure/unsupported/in-progress outcomes until the authoritative operation is implemented.
6. Verify state checks against actual unit/settlement state. Missing settlement/target/prerequisite must not return success.
7. Distinguish deployed equipment from equipment that the normal simulation/operational path actually recognizes and operates.
8. Keep the Luna Rake as the integration benchmark. Preserve its selected task references and mission-specific setup; do not move its hardcoded phase order into generic strategic planning.
9. Add focused handler tests and an integration test for the selected Luna task set using a safe test database. The Rake's inventory reset must not run against valuable development data.
10. Report exactly what the benchmark proves: persisted records, completed domain operations, asynchronous work, and sustained simulation are separate claims.

## Acceptance criteria

- [ ] Every effect in the exact selected Luna task set has an explicit execution contract.
- [ ] Existing authoritative domain operations are reused where available.
- [ ] Unknown, unsupported, missing-target, log-only, and unverified effects cannot pass as completed.
- [ ] Construction, transfer, manufacturing, and verification reflect real persisted outcomes.
- [ ] Deployed units are distinguished from units proven operational by the normal game loop.
- [ ] The Rake preserves the intended Luna selection and reports truthful per-task/phase outcomes.
- [ ] Focused specs cover success, failure, missing prerequisites, and persisted outcomes.
- [ ] Wiki implementation status and remaining blockers are updated.

## Boundaries

- Do not migrate the full reusable task library.
- Do not implement generic V2 profile/plan/phase/task loading here.
- Do not rewrite the Luna mission design or invent a new mission sequence.
- Do not create new domain frameworks where an existing service owns the operation.
- Do not commit local/gitignored JSON fixtures or overwrite the user's uncommitted data.
- Stop for review if an effect's intended physical/domain outcome is ambiguous or no authoritative operation exists.

**Related draft:** `tasks/drafts/missions-v2-profile-loading/2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md`.

## Dependencies

**Blocked by:** The V2 authoring-contract/template task must establish the file contract first. End-to-end execution acceptance also depends on the generic V2 profile-loader task and mission-profile data correction. The effect-coverage investigation may proceed independently, but integration acceptance must identify what remains blocked until those prerequisites are resolved.
**Blocks:** Reliable execution of the selected Luna V2 task set through the AI Manager.
**Related:** `tasks/drafts/missions-v2-profile-loading/` — keep profile loading and effect execution separate.

## Draft review notes

- First identify the exact local Luna profile → plan → phase → task chain from the user's current checkout. The local fixture tree may be gitignored; the checked-in reusable task library is not a substitute.
- Do not make this draft responsible for implementing generic profile loading, authoring-schema correction, or Rake-only setup.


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
