---
status: draft
resume: false
creator: ChatGPT
priority: MEDIUM
type: data
system_domain: OTHER
mvp_alignment: "Standalone SimEarth-style demo"
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `Project Genesis`, `genesis`, `drafts` and `2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md` when drafting the task. Use `current` as the default `drafts`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: Project Genesis
Task: <agent-tasks>/projects/genesis/tasks/backlog/drafts/2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/genesis/tasks/backlog/drafts/2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md
       git ls-files --error-unmatch projects/genesis/tasks/backlog/drafts/2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md
     If the source is not tracked, stage the source first:
       git add projects/genesis/tasks/backlog/drafts/2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/genesis/tasks/backlog/drafts/2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md \
              projects/genesis/tasks/active/2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/genesis/tasks/active/2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md
       test ! -e projects/genesis/tasks/backlog/drafts/2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md && test -f projects/genesis/tasks/active/2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/genesis/tasks -name "2026-12-21-MEDIUM-DATA-VALIDATE-KNOWN-WORLD-BASELINES-AND-IMPORT.md.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/genesis/README.md
  3. <agent-tasks>/projects/genesis/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/genesis/summaries/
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

**Current State**: In tasks/backlog/drafts/  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to tasks/backlog/current/  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with status: backlog. Approval does not itself dispatch or move the task to active/; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

- [ ] Acceptance Criteria are clear and measurable
- [ ] Task scope is well-bounded and does not overlap active work
- [ ] Dependencies are verified against status.md
- [ ] No contradictions remain
- [ ] Architecture aligns with current source and wiki (Git-aware reviewer verifies)
- [ ] Independent reviewer disposition is GO

## 🔴 CRITICAL: Task Readiness Checklist

- [ ] Agent Dispatch Interface is complete and accurate
- [ ] Step 0-N instructions are actionable
- [ ] Report requirement is proportionate to risk
- [ ] No unresolved placeholders remain before promotion
- [ ] Concrete source paths are verified in the private application checkout and are not copied into this public tracking task
- [ ] Wiki references are current
- [ ] Acceptance criteria are measurable
- [ ] Dependencies are real or explicitly none

**Task is NOT READY for promotion or implementation dispatch until all checklist items are completed by the designated final checker.**

# TASK: Validate Known-World Starting Conditions and System-Data Import

## Agent Assignment (Human-filled, not seen by agents)

- Assigned agent: Human to select after review based on actual repository access and capabilities.
- Creator: ChatGPT (draft author).
- Execution mode: Local repository-aware agent; use eligible local subagents for bounded investigation/implementation where useful. The planner must orchestrate rather than silently do all delegated work directly.
- Access: Private application source checkout plus public tracking repository; keep detailed source findings in the private project wiki or private handoff.

## Prerequisites — READ FIRST (Sequential Order)

1. Read the canonical guardrails and project guidance from the agent-tasks workspace.
2. Read the private application's root README and docs/wiki/README.md, then the relevant wiki pages.
3. Confirm the actual local source checkout, Git branch, and working-tree state. Do not assume a local path.
4. Read this task and confirm its scope remains appropriate.
5. No implementation begins until the task has passed review/promotion and the human dispatches it.

## Context

The demo should start known planets from credible system data rather than arbitrary approximations that the player must correct. The application already has a standalone system-data import path and is intended to reuse suitable existing GalaxyGame data. The next bounded step is to establish which known-world data is available, confirm that the import path preserves its important values and units, and identify only the minimum corrections needed for the SimEarth-style experience. Venus atmospheric pressure is an explicit calibration example.

This is a future task draft, not authorization to begin work. The public tracking record intentionally avoids private source paths and detailed source findings. The assigned repository-aware agent must identify exact source files privately during its investigation and record them in a private handoff.

## Critical Information for This Task

### Credentials (if needed)

No credentials should be needed beyond the already-authorized repository access. Do not print, copy, or expose secrets.

### Architecture Gotchas (Critical to understand BEFORE starting)

- Genesis is a small SimEarth-style experiment, not a second GalaxyGame.
- Prefer adapting existing GalaxyGame capabilities over rebuilding equivalent systems.
- Keep Genesis's player-facing model simpler than GalaxyGame's operational simulation.
- Preserve credible initial conditions and explain material sources, destinations, and limits.
- Do not extract a gem as part of this task unless a separately approved scope explicitly requires it.
- Treat comments and design documents as intent, not proof of runtime behavior.

### Multi-Domain / Multi-Tenant Routing (if applicable)

Not applicable.

## Optional: Status Synthesis / Evidence Report (when required by task or risk)

A concise private evidence handoff is required because the task touches existing application behavior. Do not copy detailed findings or private source paths into the public tracking repository. No separate long-form synthesis report is required unless the Git-aware reviewer or human determines that the investigation warrants one.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

Do not commit source changes until the human has reviewed the implementation summary and explicitly authorizes the commit. Preserve unrelated working-tree changes. Do not create branches or perform destructive Git operations unless the human explicitly authorizes them and project guidance permits them.

### What This Means In Practice

- Inspect current Git state before editing.
- Make only changes required by the approved scope.
- Run only targeted tests after stating the exact command, environment, and scope.
- Report all changed files and test results.
- Stop for human review before committing.

### Review-Gate Workflow

1. Complete the bounded work and targeted verification.
2. Present the result, changed-file list, and evidence.
3. Wait for explicit human commit authorization.
4. Commit only the authorized changes.

## Problem Statement

The demo should start known planets from credible system data rather than arbitrary approximations that the player must correct. The application already has a standalone system-data import path and is intended to reuse suitable existing GalaxyGame data. The next bounded step is to establish which known-world data is available, confirm that the import path preserves its important values and units, and identify only the minimum corrections needed for the SimEarth-style experience. Venus atmospheric pressure is an explicit calibration example.

## Files Involved

### Primary Files — you will edit these

To be enumerated by the Git-aware reviewer from the private source checkout before promotion. Do not place private source paths in this public task.

### Reference Files — read but do not edit

- The Genesis wiki index and the subsystem pages identified by the assigned agent.
- The GalaxyGame comparison page in the private project wiki.
- Existing focused specs identified during repository investigation.

### Migration (if needed)

No migration is assumed. If a migration becomes necessary, stop and obtain human approval before generating or running it.

## Implementation Steps

### Step 0 — Move task file to active/ and update status (MANDATORY FIRST STEP)

Only after promotion and human dispatch. Follow the Agent Dispatch Interface exactly from the agent-tasks repository root. Confirm the unique task-file path after the move.

### Step 1 — Reconfirm the current implementation

Inventory the available known-system data and the data formats expected by the standalone application. Identify authoritative provenance, units, completeness, and any version/schema assumptions.

### Step 2 — Perform the bounded work

Trace the chosen known-world records through import into the application's planetary models. Compare the resulting baseline values—especially Venus atmospheric pressure and composition—with the source data. Correct only importer/mapping defects or missing minimal integration needed to preserve the existing data.

### Step 3 — Verify

Add focused import and baseline regression tests. Run only those targeted tests in the authorized Docker environment after stating the exact command and test scope.

### Step 4 — Synthesis / Evidence Update (when required)

Update the private project wiki with durable verified facts. Provide a concise private handoff with source paths, changes, targeted test commands/results, unresolved questions, and any follow-up recommendation. Keep this public task record sanitized.

## Acceptance Criteria

- [ ] Chosen known-world source data and its provenance are documented privately, including units and uncertainty where relevant.
- [ ] The import path preserves the selected source values or explicitly reports unsupported fields; it does not silently substitute arbitrary planetary baselines.
- [ ] Venus's initial atmospheric pressure and composition are traceable to the selected data source and are not left for the player to repair.
- [ ] Any changed mapping is covered by focused regression tests.
- [ ] No new planetary database, parallel baseline source, or GalaxyGame-scale system is introduced.

## Stop Conditions — escalate to user immediately if:

- The source data or existing design intent conflicts with the requested behavior.
- The task would require broad refactoring or expansion into GalaxyGame-scale systems.
- A required source file, dependency, or runtime is unavailable.
- A migration, destructive operation, branch change, or container lifecycle action appears necessary.
- Targeted verification reveals unrelated or potentially data-destructive behavior.

## Commit Instructions

Do not commit until the human reviews the completed work and explicitly authorizes the commit. Do not stage unrelated files.

## Documentation

Update the relevant private wiki page(s) with verified durable knowledge. Update the private wiki index if new pages are created. Do not copy private source findings into the public task tracker.

## Dependencies

- Private wiki page: Implementation Status and GalaxyGame Relationship (consult through the private application checkout).

## Git Branch Setup (required for every implementation task)

Do not create or switch branches without explicit human authorization. Confirm the current branch and preserve the existing working tree. Follow the project's current branch policy.

## Workstream / Phase Context (only when this task belongs to a documented phase)

Standalone task; no workstream folder is created.

## Development and Review Path

Independent draft review → human review → Git-aware repository validation → designated final readiness check → promotion to backlog → explicit human dispatch. The creator must not count as an independent reviewer.

## Progress / Resume

- Current state: draft only; no execution has begun.
- Next step: human decides whether to submit this draft for independent review.
- Resume: false.

## Completion Report

### What was changed

Report the exact changes and private source paths in the private handoff.

### Issues discovered

Separate confirmed behavior, test evidence, and source-level concerns requiring further verification.

### Follow-up tasks needed

Recommend only bounded follow-up work that remains within the SimEarth demo scope.

### Lessons learned

Record reusable findings about module adaptation, source data, and the simplified game model.

## Handoff Summary

Return a concise evidence-based handoff. Do not claim implementation or runtime verification that did not occur.
