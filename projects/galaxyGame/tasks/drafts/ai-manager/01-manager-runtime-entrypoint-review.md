---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: AI_MANAGER
mvp_alignment: Luna operational benchmark
local_worker_safe: true
last_updated: 2026-12-09
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `current` and `01-manager-runtime-entrypoint-review.md` when drafting the task. Use `current` as the default `current`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md.md \
              projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md.md
       test ! -e projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md.md && test -f projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "01-manager-runtime-entrypoint-review.md.md"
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

# Establish the AI Manager runtime entry point and orchestration ownership

## Objective

Determine how the AI Manager is intended to run in the actual application: who creates each Manager, what advances it, how per-settlement work is scheduled, and whether system-wide coordination is part of the same lifecycle or a separate service.

The current wiki records a source review finding that `AIManager::Manager#advance_time` exists but a production constructor/tick caller was not found in the tracked application search. `SystemOrchestrator` is optional and was found constructed in specs/manual tooling, not the default Manager path. Sidekiq location jobs form a separate path.

## Required review

1. Trace production boot, game-time/tick processing, NPC settlement lifecycle, Sidekiq schedules, job enqueue points, and admin/pre-player simulation entry points.
2. Search all current production callers of `AIManager::Manager`, `advance_time`, `SystemOrchestrator`, and the location-operation jobs. Include configuration and deployment scheduling, not only Ruby call sites.
3. Map which component owns:
   - per-settlement strategic evaluation;
   - recurring simulation-time checks;
   - asynchronous substantive work;
   - system-wide coordination;
   - job completion/failure reconciliation into authoritative state.
4. Identify whether `Manager` should be instantiated per settlement, whether a shared/system orchestrator is injected, and how those objects live across ticks. Do not choose an architecture by assumption.
5. Compare the actual lifecycle with the canonical AI Manager wiki and record any conflict in `projects/galaxyGame/NEEDS_REVIEW.md`.

## Deliverable

A concise source-backed lifecycle diagram and call-site table showing verified production entry points, test/manual-only paths, missing links, and the smallest recommended follow-up tasks.

## Boundaries

- Read-only review; no code, schema, scheduler, or job changes.
- Do not make every operation a Sidekiq job. Preserve the distinction between simulation-time checks and asynchronous work.
- Do not claim a missing deployment scheduler solely because no Ruby caller was found; inspect the actual configuration available in the checkout.
- Stop for owner review if the intended Manager lifecycle or ownership of the game tick is unclear.

## Acceptance criteria

- [ ] Production and test/manual call paths are distinguished.
- [ ] Manager construction, tick invocation, and object lifetime are traced or explicitly unresolved.
- [ ] Sidekiq job scheduling and result reconciliation are traced.
- [ ] SystemOrchestrator ownership/injection is documented.
- [ ] The wiki is updated only with verified findings and approved intent.
- [ ] Follow-up implementation work is split into thin drafts; no code is changed.

## Dependencies

**Blocked by:** None. This is a read-only lifecycle investigation.
**Blocks:** Any decision to wire or consolidate the production AI Manager lifecycle.
**Related:** Draft 02 may be investigated in parallel; this task does not authorize implementation.

## Draft review notes

- This task is a source-backed investigation only. Its output should identify verified entry points and unresolved deployment/runtime questions, not prescribe a new scheduler or force all work into Sidekiq.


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
