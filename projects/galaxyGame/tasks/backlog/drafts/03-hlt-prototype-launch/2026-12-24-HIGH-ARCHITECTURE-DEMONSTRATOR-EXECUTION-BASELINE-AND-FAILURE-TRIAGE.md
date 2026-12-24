---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: architecture
system_domain: AI_MANAGER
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
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md \
              projects/galaxyGame/tasks/active/2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md && test -f projects/galaxyGame/tasks/active/2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md"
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

# TASK: Reconcile the demonstrator execution baseline and triage reported failures
**Status**: DRAFT  
**Priority**: HIGH  
**Type**: architecture / read-only investigation  
**Created**: 2026-12-24  
**Last Updated**: 2026-12-24

## Objective

Establish which Rake task and exact code/worktree produced the latest reported HLT demonstrator run, reconcile that run with the committed source, and classify the reported task failures into evidence-backed root-cause groups. This is a read-only investigation. Its output will define the smallest valid follow-up implementation tasks.

## Why this task comes first

The current `projects/galaxyGame/status.md` reports that Qwen ran a nine-phase mission-plan sequence on 2026-12-24: 20 tasks, 11 passed, 9 failed, while the Rake process still exited with code 0.

The reported failure categories are:
- ISRU stockpile initiation: PVE deployment prerequisite not met.
- PUH/PPMU deployment: PMU has no available internal ports.
- Solar-rig deployment: inventory shortage.
- Volatiles-storage deployment: foundation prerequisite not met.
- Inflatable tank-shell printing: LSPU not yet deployed.
- Inflatable-tank deployment: foundation prerequisite not met.
- Thermal-extraction deployment: inventory shortage.
- PVE deployment: PVE has no available internal ports.
- Gas-separator deployment: inventory shortage.

Those results are important, but the exact execution target and source state need reconciliation. The checked-in `luna_mission:execute` and `missions_v2:demonstrator` Rake entry points are distinct. The currently visible committed versions do not, by themselves, establish that either produced the nine-phase/20-task result. Qwen also reported uncommitted local Rake changes. Do not assume the status summary and committed source describe the same revision.

## Read first

1. `projects/galaxyGame/status.md` and the latest HLT demonstrator handoff/evidence available in the agent-tasks repository.
2. `projects/galaxyGame/SESSION_GUIDANCE.md` and `projects/galaxyGame/DOCKER_COMMAND_GUIDE.md`.
3. `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md`.
4. GalaxyGame `docs/wiki/README.md`, then:
   - `docs/wiki/engineering/hlt_prototype_demonstration.md`
   - `docs/wiki/services/ai_manager.md`
   - relevant current mission-plan / task-execution documentation.
5. The exact Rake source, engine source, mission profile/plan, phases, and referenced task JSON from the working checkout that produced the reported run.
6. The matching Git branch, commit, and working-tree diff. Local mission JSON under `data/json-data/` is gitignored and read-only; never stage or modify it.

## Scope

Read-only inspection of:
- The exact Rake command and Rake file used for the reported run.
- The application repository, branch, HEAD SHA, and working-tree state at the time of the run.
- The mission profile/plan and ordered phase/task files actually loaded.
- The task execution engine methods and result semantics actually called.
- The complete task-level output/evidence for the reported 20 tasks, if available.
- The documented bootstrap / AI Manager handoff boundary.

For each of the nine reported failures, trace the task reference and relevant effect/requirement to the source that determines the observed prerequisite, inventory, port, or foundation condition. Distinguish a confirmed root cause from a reported symptom or an unverified hypothesis. Group failures only when the evidence shows a shared cause.

## Explicit exclusions

- No application-code, spec, wiki, task JSON, profile, manifest, blueprint, operational-data, or database changes.
- Do not run either Rake task; the mission harness mutates persisted game state.
- Do not seed, reset, clean, or otherwise modify the database.
- Do not repair failures or create follow-up task files.
- Do not infer that the finite bootstrap Rake may execute post-landing equipment deployment or robot operations.

## Required owner decision to surface

The current workstream documentation distinguishes a finite bootstrap Rake—which establishes the tracked craft/landing/settlement/inventory handoff and exits—from post-landing equipment deployment and robot operations owned by the AI Manager. The HLT demonstration documentation also describes an integrated mission-profile test harness.

After inspecting the actual Rake entry points, present the owner with this precise distinction:
- Should the finite bootstrap and the integrated mission-plan test remain separate Rake entry points?
- If a separate integration harness is intended, does it test the real AI Manager-directed post-landing path rather than running a competing pre-Manager deployment loop?

Do not answer this on the owner's behalf. Record the evidence and the decision needed. Do not let this question block read-only inspection.

## Deliverable

Create one evidence-based report:

`projects/galaxyGame/summaries/2026-12-24-RESEARCH-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md`

Include:
- Exact application repository, branch, commit SHA, and working-tree state.
- Exact Rake command, Rake file, and source revision that produced the reported output—or a clear statement that this cannot be established.
- The ordered phases and tasks actually loaded, with reported status for each where evidence exists.
- A nine-row failure table: task, observed failure, source evidence, confirmed root cause / reported symptom / unresolved, and recommended bounded follow-up.
- Any mismatch between the Qwen run report, `status.md`, committed GitHub source, and current local working tree.
- The bootstrap versus integration-harness boundary and the owner decision required.
- A recommended implementation order. Do not create the implementation tasks.

If the original run output or local working-tree state is unavailable, mark those facts UNVERIFIED. Do not rerun the Rake to fill the gap.

## Verification and handoff

This task is read-only. No tests or Rake commands are authorized. Verify the report against the inspected source and cite exact paths/line ranges or method names in the report. In chat, hand off only the report path and a concise statement of what is verified versus still unverified.

## Acceptance Criteria

- [ ] The exact Rake entry point and source revision for the reported run are identified, or explicitly marked unverified with the reason.
- [ ] The discrepancy between the reported nine-phase run and the committed/local source state is reconciled or clearly documented.
- [ ] The nine reported task failures are individually traced as far as available evidence allows; symptoms are not mislabeled as root causes.
- [ ] Any shared root-cause groups are supported by source evidence.
- [ ] The finite bootstrap / AI Manager handoff conflict is described accurately and the owner decision is stated without being made by the agent.
- [ ] The report recommends bounded next tasks without creating them.
- [ ] No application, data, database, or documentation source files are changed.

## Stop Conditions

Stop and report if:
- The working checkout or exact Qwen run evidence is unavailable.
- The current branch/worktree cannot be distinguished from the committed source.
- Mission JSON is missing from the expected local data location; do not repair or substitute it.
- A proposed conclusion would require running the Rake, changing data, or making an owner decision.
- The actual failures differ materially from the status summary.

## Dependencies

**Blocked by**: none  
**Blocks**: `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md` — the focused Rake failure-status correction must be based on the reconciled execution path.  
**Related**: `projects/galaxyGame/status.md`; HLT Prototype workstream README; HLT Prototype Demonstration wiki.

## Branch / execution

- Application branch operations: none.
- Application source and local data: read-only.
- Task file lifecycle: follow the standard agent-tasks draft → approved backlog → active process. This task remains in drafts until the human review and final-pass workflow is complete.
- Do not create an application branch or commit.

## Synthesis

Required report path is specified under **Deliverable**. No separate scratch reports.


## Agent Assignment

**Assigned To**: Human-selected Git-aware investigator with access to the GalaxyGame working checkout and local mission data  
**Supervision Level**: watched carefully  
**Authority**: Read-only investigation only. No implementation, Rake execution, database changes, or task creation.

## Prerequisites — READ FIRST (Sequential Order)

1. `agent-tasks/README.md` and `rules/GUARDRAILS.md`.
2. `projects/galaxyGame/README.md`, `SESSION_GUIDANCE.md`, `DOCKER_COMMAND_GUIDE.md`, and `status.md`.
3. This phase folder's `README.md`.
4. GalaxyGame `docs/wiki/README.md`, then the HLT Prototype Demonstration and AI Manager service pages.
5. The exact local checkout and evidence used for the reported 2026-12-24 run.

## Problem Statement

The status record describes a nine-phase run with mixed task outcomes and a successful process exit, but the committed Rake sources visible on GitHub do not establish that same run. The exact command, source revision, and uncommitted local changes must be reconciled before implementation tasks can be accurately scoped.

## Files Involved

| File / area | Access | Purpose |
|---|---|---|
| `projects/galaxyGame/status.md` and existing HLT handoffs | read | Reported run evidence |
| Phase 03 `README.md` | read | Phase sequence and bootstrap/Manager boundary |
| GalaxyGame `lib/tasks/luna_mission.rake` | read | Candidate Rake entry point |
| GalaxyGame `lib/tasks/missions_v2_demonstrator.rake` | read | Separate V2 demonstrator entry point |
| GalaxyGame `lib/tasks/hlt_prototype_bootstrap.rake` | read | Finite bootstrap intent |
| EngineV2 and invoked services | read | Actual task/result semantics |
| Local `data/json-data/missions_v2/**` | read only | Actual plan/profile/phase/task inputs |

## Commit Instructions

No GalaxyGame commit or push is authorized or expected. The report belongs in the separate agent-tasks repository.

## Documentation

Read-only investigation. Do not edit GalaxyGame wiki or engineering-history files. The required report belongs in `projects/galaxyGame/summaries/`.

## Git Branch Setup

No application branch creation, checkout, or update. Record the branch and SHA being inspected. Do not change the working tree.

## Workstream / Phase Context

**Phase folder**: `drafts/03-hlt-prototype-launch`. This is the first bounded investigation in the revised demonstrator follow-up sequence. The phase README defines later decision and implementation order.

## Development and Review Path

Read-only Git-aware investigation → evidence report → human review of findings and Rake responsibility decision → only then create/revise implementation tasks. No implementation review is part of this investigation.

## Progress / Resume

- **Done so far**: Drafted from the 2026-12-24 status report and independently observed differences in committed Rake sources.
- **Next step**: Human review, then dispatch to a Git-aware investigator after normal draft approval.
- **Last verified fact**: `status.md` reports 9 phases / 20 tasks / 11 pass / 9 fail / exit code 0; exact producing source remains to be reconciled.
- **Local-only commits**: N/A — no application Git changes.
- **Owning session**: Human-selected investigator.

## Completion Report

**Completed by**: [agent]  
**Completion date**: YYYY-MM-DD  
**Evidence basis**: Direct read-only source inspection and supplied run evidence.

### Findings
- Exact Rake command/source:
- Phase/task inventory:
- Failure root-cause groups:
- Owner decision required:

### Follow-up tasks recommended
[List only evidence-backed bounded tasks. Do not create them.]

## Handoff Summary

HANDOFF SUMMARY: Read-only baseline reconciliation and nine-failure triage | no application changes or Rake execution | deliver the specified report and owner decision.
