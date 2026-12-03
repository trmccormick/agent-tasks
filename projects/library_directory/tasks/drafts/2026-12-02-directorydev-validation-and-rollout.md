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

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `Library Directory`, `library_directory`, `current` and `2026-12-02-directorydev-validation-and-rollout` in the file when the task is drafted, so the block carries no other placeholders at dispatch; the only substitution made at dispatch is `<agent-tasks>`. If the project's backlog is flat (no subfolders), omit the `current/` segment from the paths. Change nothing else.

```
You are **Implementation Agent**.

Project: Library Directory
Task: <agent-tasks>/projects/library_directory/tasks/backlog/current/2026-12-02-directorydev-validation-and-rollout.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/library_directory/tasks/backlog/current/2026-12-02-directorydev-validation-and-rollout.md
       git ls-files --error-unmatch projects/library_directory/tasks/backlog/current/2026-12-02-directorydev-validation-and-rollout.md
     If the source is not tracked, stage the source first:
       git add projects/library_directory/tasks/backlog/current/2026-12-02-directorydev-validation-and-rollout.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/library_directory/tasks/backlog/current/2026-12-02-directorydev-validation-and-rollout.md \
              projects/library_directory/tasks/active/2026-12-02-directorydev-validation-and-rollout.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/library_directory/tasks/active/2026-12-02-directorydev-validation-and-rollout.md
       test ! -e projects/library_directory/tasks/backlog/current/2026-12-02-directorydev-validation-and-rollout.md && test -f projects/library_directory/tasks/active/2026-12-02-directorydev-validation-and-rollout.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation or implementation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/library_directory/tasks -name "2026-12-02-directorydev-validation-and-rollout.md"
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

# Task: Verify and Validate Library Directory Development Rollout

**Created:** 2026-12-02  
**Status:** DRAFT — original Ruby/MySQL rollout scope superseded by owner-confirmed DevOps deployment on 2026-12-03; do not dispatch to repeat it  
**Target branch:** develop  
**Development environment:** directorydev.lib.wvu.edu  
**Production environment:** directory.lib.wvu.edu (not in scope for deployment)

## Objective

Historical objective: define a controlled development rollout for a specific approved dependency or infrastructure change set. The Ruby/MySQL runtime rollout described in this draft is now reported complete on both development and production VMs (2026-12-03). Do not use this draft to repeat that work or to imply that other gem updates were deployed.

## Additional hold — DevOps discussion required

The owner reports that DevOps has now applied the Ruby and MySQL updates to both `directorydev.lib.wvu.edu` and `directory.lib.wvu.edu`. This draft is therefore superseded for that runtime change and must not be dispatched to repeat it. Preserve it as historical planning context. Reuse or replace it only for a new, explicitly scoped development rollout; capture exact deployed commit/image and runtime versions in that future task.

## Preconditions

- The Rails 7 dependency baseline task is completed and reviewed.
- A separate, narrowly scoped implementation task identifies exact changes, advisories, compatibility notes, and tests.
- The project owner has discussed the deployment approach with DevOps and approves the specific change set and intended deployment window.
- A known-good development state and rollback method are documented.

## Procedure

1. Confirm the application checkout, develop branch, commit SHA, clean working tree, and exact target deployment commit.
2. Confirm the deployed application at directorydev.lib.wvu.edu corresponds to the expected branch/commit. Record evidence.
3. Establish recovery points for relevant persistent data and configuration before any database or service change.
4. Apply only the approved change set using the project's established deployment procedure. Do not combine unrelated dependency upgrades.
5. For Gemfile/lockfile changes, inspect the complete lockfile diff, rebuild/restart only required development services, and capture logs.
6. For MySQL changes, verify the actual server/container version and application connectivity after rollout. Record SELECT VERSION() and deployment evidence. Do not claim the previously completed local update was deployed unless verified.
7. Run the targeted tests and smoke/feature checks agreed for the approved change set. Include search, authentication, uploads, and other affected paths where relevant. Do not start a full project-wide RSpec run unless the owner explicitly authorizes it and the project test workflow permits it.
8. Verify the development site and record deployed commit, service versions, test results, warnings, and any rollback.
9. Stop and report if deployed branch/commit, configuration, or runtime differs materially from the approved task.

## Acceptance criteria

- [ ] Exact approved change set is applied; no unrelated upgrades included.
- [ ] Deployment branch and commit are verified.
- [ ] Development deployment evidence is recorded.
- [ ] Required targeted tests and smoke/feature checks pass, or failures are documented.
- [ ] Logs and service health are reviewed.
- [ ] Rollback path is known and was not compromised.
- [ ] Results are recorded in project status and task summary.
- [ ] Production has not been changed.

## Explicit exclusions

No production deployment, no unapproved dependency changes, no Rails 8 migration, and no changes to the separate databases application or databasesdev environment.

This task is a draft. It requires review and explicit approval before any rollout.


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


## Supersession note — 2026-12-03

Owner confirmation: DevOps applied the Library Directory Ruby and MySQL updates on both development and production VMs. The recorded targets are Ruby `3.3.14` and MySQL `8.4.13.1`. Exact deployed image/build identifiers and live version command output are not attached to this file. This task remains a draft for history only; no further action is required for the completed runtime rollout.
