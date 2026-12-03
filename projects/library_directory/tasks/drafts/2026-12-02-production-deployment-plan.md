---
status: draft
resume: false
priority: HIGH
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---


## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `Library Directory`, `library_directory`, `current` and `2026-12-02-production-deployment-plan` in the file when the task is drafted, so the block carries no other placeholders at dispatch; the only substitution made at dispatch is `<agent-tasks>`. If the project's backlog is flat (no subfolders), omit the `current/` segment from the paths. Change nothing else.

```
You are **Implementation Agent**.

Project: Library Directory
Task: <agent-tasks>/projects/library_directory/tasks/backlog/current/2026-12-02-production-deployment-plan.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/library_directory/tasks/backlog/current/2026-12-02-production-deployment-plan.md
       git ls-files --error-unmatch projects/library_directory/tasks/backlog/current/2026-12-02-production-deployment-plan.md
     If the source is not tracked, stage the source first:
       git add projects/library_directory/tasks/backlog/current/2026-12-02-production-deployment-plan.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/library_directory/tasks/backlog/current/2026-12-02-production-deployment-plan.md \
              projects/library_directory/tasks/active/2026-12-02-production-deployment-plan.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/library_directory/tasks/active/2026-12-02-production-deployment-plan.md
       test ! -e projects/library_directory/tasks/backlog/current/2026-12-02-production-deployment-plan.md && test -f projects/library_directory/tasks/active/2026-12-02-production-deployment-plan.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation or implementation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/library_directory/tasks -name "2026-12-02-production-deployment-plan.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/library_directory/README.md
  3. <agent-tasks>/projects/library_directory/SESSION_GUIDANCE.md (if the project has one)
  4. The task file. It holds what is specific to this task; the files above hold standing rules.

CRITICAL: Save synthesis report as MD file to summaries folder BEFORE starting investigation.
  Summaries path: <agent-tasks>/projects/library_directory/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Update the report after Step 0/before investigation, after investigation/before implementation, and after implementation/verification.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.


---

# Task: Prepare Production Deployment and Rollback Plan

**Created:** 2026-12-02  
**Status:** draft — planning only; no production execution authorized  
**Production application:** WVU Libraries Directory  
**Production hostname:** directory.lib.wvu.edu  
**Development hostname:** directorydev.lib.wvu.edu

## Objective

Prepare a production-specific deployment, validation, and rollback plan for a specific change set after it has been implemented and validated in development.

Planning only. Do not connect to, inspect, or modify production services as part of this task. Use authorized deployment records and operator-provided information; record unavailable facts as blockers. This task does not authorize production changes.

## Additional hold — DevOps strategy and owner approval

This planning draft must not be dispatched as an operational task until the owner has discussed the deployment/runtime strategy with DevOps. It remains planning-only; no production access or execution is authorized. The owner reports that DevOps applied the Ruby `3.3.14` and MySQL `8.4.13.1` updates to both development and production VMs on 2026-12-03. This supersedes the earlier unconfirmed-deployment assumption for those runtime changes. Exact deployed image/build identifiers and live version command output are not attached. This draft must not be dispatched to repeat that completed rollout; it remains a planning template for a future, distinct change set.

## Preconditions

- Dependency baseline and security claims have been reviewed.
- For any future change set, the exact implementation and development validation must be documented, with deployed commit/image identified. The Ruby/MySQL runtime change is already owner-reported as deployed to both VMs.
- Development deployment and test results are documented.
- Production runtime/configuration differences have been supplied through authorized records or operator evidence; do not access production as part of this planning task.
- The production plan can be prepared from authorized deployment records and operator-provided evidence. A separate explicit owner authorization is required before any production deployment; this planning task does not request or grant it.

## Planning requirements

Document:

1. Current production application commit/branch and deployment mechanism, verified from authoritative deployment records.
2. Production Ruby, Rails, Bundler, MySQL, Elasticsearch, and container/image versions.
3. Differences between development and production configuration, secrets handling, environment variables, and service topology. Do not expose secret values.
4. Database backup/snapshot procedure, retention, restore validation, and migration implications.
5. Required maintenance window, expected user impact, service restart order, and responsible operator.
6. Deployment steps limited to the approved change set.
7. Smoke tests and functional checks appropriate to the change, including directory search and employee/department display.
8. Rollback triggers, exact rollback steps, data compatibility constraints, and decision owner.
9. Post-deployment monitoring and evidence to retain.

## Deliverables

Create a production rollout runbook in the project summaries folder for review. Distinguish verified facts from assumptions and list missing access or operational information.

## Acceptance criteria

- [ ] Production target is explicitly directory.lib.wvu.edu.
- [ ] Production state and development/production differences are evidenced.
- [ ] Backup and restore strategy is documented.
- [ ] Deployment and rollback steps are specific and testable.
- [ ] Validation and monitoring criteria are defined.
- [ ] Project owner review and explicit deployment authorization are recorded separately.

## Guardrails

- Planning only: do not connect to or modify production services as part of this task.
- Do not deploy merely because development validation passed.
- Do not include databasesdev or the separate databases application.
- Do not include unapproved changes or opportunistic upgrades.


---

## DRAFT STATUS NOTE

This task is a draft in `tasks/drafts/`. It has not been approved for implementation or deployment. It must receive independent review and human approval before promotion to the approved backlog.

## Draft Review Checklist

- [x] YAML front matter present
- [x] Agent Dispatch Interface included
- [x] Scope and exclusions stated
- [ ] Application-specific paths and procedures verified against the actual checkout
- [ ] Dependencies and acceptance criteria reviewed
- [ ] Human approval granted

## Task Readiness Checklist

- [ ] Review agent assessment received
- [ ] Human approval granted
- [ ] Task moved to approved backlog with `status: backlog`
- [ ] Implementation started only from the approved task file


## Status update — 2026-12-03

The owner confirms that DevOps applied the Library Directory Ruby and MySQL updates to both development and production VMs. Do not use this draft to plan or repeat that rollout. Retain it for a future production release only after a new change set is defined. The broader dependency/security review and other follow-up items remain separate.
