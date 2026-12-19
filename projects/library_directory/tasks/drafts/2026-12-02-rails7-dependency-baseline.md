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

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `Library Directory`, `library_directory`, `current` and `2026-12-02-rails7-dependency-baseline` in the file when the task is drafted, so the block carries no other placeholders at dispatch; the only substitution made at dispatch is `<agent-tasks>`. If the project's backlog is flat (no subfolders), omit the `current/` segment from the paths. Change nothing else.

```
You are **Implementation Agent**.

Project: Library Directory
Task: <agent-tasks>/projects/library_directory/tasks/backlog/current/2026-12-02-rails7-dependency-baseline.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/library_directory/tasks/backlog/current/2026-12-02-rails7-dependency-baseline.md
       git ls-files --error-unmatch projects/library_directory/tasks/backlog/current/2026-12-02-rails7-dependency-baseline.md
     If the source is not tracked, stage the source first:
       git add projects/library_directory/tasks/backlog/current/2026-12-02-rails7-dependency-baseline.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/library_directory/tasks/backlog/current/2026-12-02-rails7-dependency-baseline.md \
              projects/library_directory/tasks/active/2026-12-02-rails7-dependency-baseline.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/library_directory/tasks/active/2026-12-02-rails7-dependency-baseline.md
       test ! -e projects/library_directory/tasks/backlog/current/2026-12-02-rails7-dependency-baseline.md && test -f projects/library_directory/tasks/active/2026-12-02-rails7-dependency-baseline.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation or implementation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/library_directory/tasks -name "2026-12-02-rails7-dependency-baseline.md"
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

# Task: Establish Rails 7 Dependency and Environment Baseline

**Created:** 2026-12-02  
**Status:** draft — inspection only  
**Application:** WVU Libraries Directory (wvulibraries/library_directory)  
**Current evidence:** Rails 7.0.10 in Gemfile.lock; Dockerfiles still declare RAILS_VERSION=7.0.8 (usage unverified)  
**Development:** active branch develop; directorydev.lib.wvu.edu is the recorded host; owner reported DevOps applied the Ruby 3.3.14 and MySQL 8.4.13.1 updates to this VM  
**Production:** directory.lib.wvu.edu

## Checkpoint context — 2026-12-03

The Ruby runtime change is already committed and pushed to `develop` as `68dedd3`. Both Dockerfiles use `ruby:3.3.14-bookworm`; Gemfile declares Ruby `3.3.14`. The lockfile also changed multiple gem versions and dropped `aarch64-linux`, leaving `x86_64-linux`. Local Docker startup and basic page smoke tests passed. Do not repeat the runtime update or treat all lockfile changes as an approved security update.

The immediate follow-up is to establish the exact current baseline and document:
- lockfile/platform portability and the actual architectures used by local, CI, and deployment;
- whether `ENV RAILS_VERSION=7.0.8` in both Dockerfiles is consumed, given Rails `7.0.10` in the lockfile;
- the actual duplicate Gemfile declarations and their locations;
- the complete dependency changes already present in commit `68dedd3`.

The owner subsequently reported that DevOps applied the Ruby 3.3.14 and MySQL 8.4.13.1 updates to both development and production VMs. Treat this as owner-reported rollout confirmation; exact live version output and deployed image identifiers are not attached. Do not repeat these updates. DevOps discussion and explicit owner approval remain required before any new rollout.

## Objective

Establish the verified application/runtime and dependency baseline before approving changes. Existing gem-version tables and vulnerability labels in NEEDS_REVIEW.md and related drafts are historical planning inputs, not authoritative current state. Use commit `68dedd3` as the new application-branch checkpoint and distinguish its already-resolved gem changes from future candidates.

Inspection and reporting only. Do not edit application files, change dependencies, rebuild/restart services, or deploy anything. Detailed advisory research and remediation evidence belong in the separate vulnerability investigation task.

## Required inspection

1. Confirm repository, checked-out branch, commit SHA, working-tree state, and Rails version from the actual application checkout.
2. Record Ruby version from application configuration and runtime; inspect Gemfile, Gemfile.lock, and relevant Bundler configuration.
3. Record resolved versions and direct/transitive relationships for every gem listed in NEEDS_REVIEW.md and existing gem drafts.
4. Compare candidate versions/constraints with the actual Rails 7 / Ruby baseline. Flag mismatches, major-version changes, and compatibility questions; do not make upgrade recommendations that require deeper research.
5. Record Docker base images and service versions from actual Compose and CI configuration, including MySQL, Elasticsearch, Selenium/Chromium, and Ruby. Record image tags only; image CVE research belongs in the separate vulnerability investigation.
6. Record available local and development checkout/deployment identifiers without claiming that a particular service update was deployed. Detailed MySQL remediation verification belongs in the vulnerability investigation.
7. Run read-only checks where practical (for example bundle check, bundle outdated, configuration inspection). Do not run bundle update.

## Deliverables

Create a dated report in the agent-tasks project summaries folder containing:
- checkout and runtime baseline;
- dependency inventory with installed, proposed, and constrained versions;
- Docker/CI image and service-version inventory;
- compatibility discrepancies and open questions;
- discrepancies in NEEDS_REVIEW.md and existing drafts;
- recommended order of narrowly scoped follow-up tasks.

Do not modify the application repository. Update NEEDS_REVIEW.md only through a separately authorized documentation change, preserving confirmed findings versus unresolved claims.

## Acceptance criteria

- [ ] Actual Rails and Ruby versions are evidenced, not copied from planning notes.
- [ ] Actual Gemfile and lockfile state is captured.
- [ ] Every listed dependency is tied to the actual resolved version and dependency source.
- [ ] Compatibility discrepancies and major-version changes are identified for follow-up assessment.
- [ ] Local, development, and production environments are kept distinct.
- [ ] Local and development identifiers are distinguished; no remote deployment is inferred.
- [ ] No application code, Gemfile, lockfile, Docker configuration, or deployed service is changed.
- [ ] Follow-up work is recommended as small, independent tasks.

## Guardrails

- Do not upgrade Rails to 8 as part of this work.
- Do not assume a gem's newest release is compatible with this Rails 7 application.
- Do not broaden dependency constraints without a documented compatibility reason.
- Do not treat Puma 8, CarrierWave 3, Font Awesome 6, or other major migrations as routine security bumps.
- Do not deploy to directory.lib.wvu.edu.

This draft requires review and explicit approval before execution. See drafts/README.md for the staged workflow and deployment gates.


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
