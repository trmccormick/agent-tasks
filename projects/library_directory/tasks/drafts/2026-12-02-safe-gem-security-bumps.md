---
status: draft
resume: false
priority: MEDIUM
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `Library Directory`, `library_directory`, `current` and `2026-12-02-safe-gem-security-bumps` in the file when the task is drafted, so the block carries no other placeholders at dispatch; the only substitution made at dispatch is `<agent-tasks>`. If the project's backlog is flat (no subfolders), omit the `current/` segment from the paths. Change nothing else.

```
You are **Implementation Agent**.

Project: Library Directory
Task: <agent-tasks>/projects/library_directory/tasks/backlog/current/2026-12-02-safe-gem-security-bumps.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/library_directory/tasks/backlog/current/2026-12-02-safe-gem-security-bumps.md
       git ls-files --error-unmatch projects/library_directory/tasks/backlog/current/2026-12-02-safe-gem-security-bumps.md
     If the source is not tracked, stage the source first:
       git add projects/library_directory/tasks/backlog/current/2026-12-02-safe-gem-security-bumps.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/library_directory/tasks/backlog/current/2026-12-02-safe-gem-security-bumps.md \
              projects/library_directory/tasks/active/2026-12-02-safe-gem-security-bumps.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/library_directory/tasks/active/2026-12-02-safe-gem-security-bumps.md
       test ! -e projects/library_directory/tasks/backlog/current/2026-12-02-safe-gem-security-bumps.md && test -f projects/library_directory/tasks/active/2026-12-02-safe-gem-security-bumps.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation or implementation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/library_directory/tasks -name "2026-12-02-safe-gem-security-bumps.md"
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

# Task: Assess Candidate Gem Security Updates Without Constraint Changes

**Created:** 2026-12-02  
**Status:** draft — inspection and recommendations only  
**Application:** Library Directory Rails 7 application  
**Target branch:** `develop` (verify against the actual checkout)

## Objective

Determine which proposed gem updates are supported by current advisory evidence, fit the application's existing Gemfile constraints, and are compatible with the verified Rails/Ruby baseline. Produce recommendations for separate implementation drafts.

This task does not authorize dependency changes.

## Candidate set

The following are unverified candidates from the historical audit. Treat all versions, constraints, and security descriptions as claims to verify against the actual Gemfile, Gemfile.lock, vendor release notes, and applicable advisories:

| Gem | Historical current | Candidate | Review question |
|---|---:|---:|---|
| nokogiri | 1.19.4 | 1.19.7 | Is an applicable advisory fixed by this version? |
| sanitize | 7.0.0 | 7.0.3 | Is an applicable advisory fixed by this version? |
| ssrf_filter | 1.5.0 | 1.6.0 | Is there a relevant advisory, and is it a direct/transitive dependency? |
| websocket-driver | 0.8.2 | 0.9.2 | Is there a relevant advisory, and is it a direct/transitive dependency? |
| mini_magick | 5.3.2 | 5.4.0 | Is this maintenance-only, and does it fit existing constraints? |

## Required review

1. Confirm the application checkout, branch, commit, working-tree state, Ruby/Rails versions, Gemfile, and Gemfile.lock.
2. For each candidate, record the installed/resolved version, dependency path, Gemfile constraint, candidate availability, and compatibility with the verified baseline.
3. Identify the exact vendor advisory/CVE and affected/fixed version range for every proposed security update. Mark claims without evidence as unverified; do not infer security significance from version recency.
4. Identify lockfile/transitive changes that a future update could cause, without running update commands.
5. Recommend one of: create a narrowly scoped implementation draft, defer pending compatibility work, or reject the candidate. Group candidates only when evidence shows a coherent and low-risk change set.

## Deliverable

Save a concise evidence report in `projects/library_directory/summaries/` with the verified baseline references, per-gem findings, advisory citations, compatibility concerns, and recommended follow-up task boundaries.

## Exclusions

- No Gemfile or Gemfile.lock edits.
- Do not run `bundle update`, `bundle install`, or other dependency-changing commands.
- No Docker rebuilds/restarts, application changes, deployment, or production access.
- Do not assume candidate versions remain current or compatible.
- Do not describe an update as a security fix without an applicable advisory.

## Acceptance criteria

- [ ] Actual branch, Ruby/Rails baseline, Gemfile, and lockfile are identified.
- [ ] Every candidate is assessed independently with evidence.
- [ ] Security claims are tied to applicable advisories or explicitly marked unverified.
- [ ] Recommendations identify separate, bounded implementation tasks where justified.
- [ ] No application files, dependencies, containers, or environments are changed.

## DRAFT STATUS NOTE

This is a **draft task**. It has NOT been reviewed or approved. Follow the standard workflow:
1. Commit this draft to `tasks/drafts/`
2. Send to web-based review agent for assessment
3. Wait for human approval before implementation

---

## Draft Review Checklist

- [x] YAML front matter added using the project task metadata convention
- [x] DRAFT STATUS NOTE included
- [x] Full task specification with all sections
- [ ] Candidate gem versions and advisories re-verified against the current application branch before approval
- [x] Implementation steps are concrete and testable
- [ ] Risk assessment reviewed against actual dependency and application impact

---

## Task Readiness Checklist

- [ ] Review agent assessment received
- [ ] Human approval granted
- [ ] Task moved to backlog/ or active/
- [ ] Implementation started from approved task file
