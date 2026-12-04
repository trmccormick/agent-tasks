---
status: draft
resume: false
priority: HIGH
type: bug-fix
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]` and `[FILENAME]` in the file when the task is drafted, so the block carries no other placeholders at dispatch; the only substitution made at dispatch is `<agent-tasks>`. The default approved destination is `tasks/backlog/current/`. If the project has an established workstream or phase folder and its `README.md` defines the task grouping and dispatch/deployment order, place the approved task in that folder when it belongs to that sequence. Do not create a phase/workstream folder merely to categorize an individual task; define its purpose and order in its README first. Change nothing else.

```
You are **Implementation Agent**.

Project: ACDA Portal
Task: <agent-tasks>/projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
     If the source is not tracked, stage the source first:
       git add projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md \
              projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
       test ! -e projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md && test -f projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation or implementation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/hydra_acda_portal_public/tasks -name "2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/hydra_acda_portal_public/README.md
  3. <agent-tasks>/projects/hydra_acda_portal_public/SESSION_GUIDANCE.md (if the project has one)
  4. The task file. It holds what is specific to this task; the files above hold standing rules.

CRITICAL: Save synthesis report as MD file to summaries folder BEFORE starting investigation.
  Summaries path: <agent-tasks>/projects/hydra_acda_portal_public/summaries/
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

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting review approval. It has NOT yet been approved for backlog.

**Current State**: In ACDA's `tasks/backlog/drafts/` directory, committed to git.  
**Approved destination**: `tasks/backlog/current/` (the default approved backlog location; no ACDA workstream/phase sequence currently applies to this task).  
**Next Step**: Review agent assessment → Human approval → Move the file to `tasks/backlog/current/` and change `status: draft` to `status: backlog`.  
**Do NOT dispatch to implementation agents** until this task is approved, moved to `tasks/backlog/current/`, and has `status: backlog`.

The draft-only folder remains `tasks/backlog/drafts/`. Once approved, tasks move to `tasks/backlog/current/` by default. A project may instead group related approved tasks in a workstream or phase folder when that grouping has a `README.md` defining its purpose, prerequisites, and dispatch/deployment order. Use such a folder only when the task belongs to that coordinated sequence; otherwise keep it in `current/`. No workstream/phase sequence currently applies to this ACDA task.

## 🟡 DRAFT REVIEW CHECKLIST (Human — before approving move from drafts/ to backlog/)

**APPLIES ONLY IF status: draft above. Use this checklist BEFORE moving task to the approved backlog location.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once ALL boxes checked:** Human approves by moving the task from the project's draft directory to the approved backlog location and changing `status: draft` to `status: backlog`.

---

## 🔴 CRITICAL: Task Readiness Checklist (Human — before dispatching to implementation)

**APPLIES ONLY IF status: backlog. STOP. Do not send this task to an agent until ALL boxes are checked.**

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] Synthesis report template is provided (copy/paste ready, not as example)
- [ ] No placeholder text remains in Implementation Steps
- [ ] All file paths are verified to exist
- [ ] Architecture Gotchas are specific (not generic)
- [ ] Acceptance Criteria are measurable
- [ ] Dependencies and Blocked/Blocks relationships are clear

**Task is NOT READY until all checkboxes are completed.**

---

# TASK: Diagnose and Correct ACDA Record-Page Citation Layout Overlap
**Status**: DRAFT  
**Priority**: HIGH  
**Type**: bug-fix  
**Created**: 2026-12-03  
**Last Updated**: 2026-12-04

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To**: Pending human assignment  
**Why This Agent**: Bounded frontend defect; choose based on verified repository/browser access and current frontend capacity  
**Local attempts before cloud**: N/A  
**Supervision Level**: watched carefully

## Prerequisites — READ FIRST (Sequential Order)

1. **Workflow**: `<agent-tasks>/README.md` and `<agent-tasks>/rules/GUARDRAILS.md`
2. **Project Guide**: `<agent-tasks>/projects/hydra_acda_portal_public/README.md`
3. **Project Session Guidance**: `<agent-tasks>/projects/hydra_acda_portal_public/SESSION_GUIDANCE.md`, if present
4. **This Task File**.

Do not assume a project session-guidance file exists; check and report if absent.

## Context

ACDA is a standalone Blacklight discovery portal. Its public record page presents record metadata and a right-hand Chicago citation panel. The owner supplied a screenshot showing the metadata column extending underneath the citation panel. This task addresses that user-facing defect independently of Ruby/Rails dependency maintenance and PostgreSQL/ActiveRecord modernization.

## Evidence Boundary and Prior Investigation Notes

### Owner-supplied screenshot

The owner supplied a screenshot on 2026-12-03 showing this record:

- Title: `1988 - U.S. House of Representatives - Jane Greenebaum - Eskind - "Social"`
- Identifier: `P-1014-40791`

Visible symptoms in the supplied screenshot:
- The main record metadata area extends horizontally into the right-hand Chicago citation column.
- The Contributing Institution value visibly runs underneath/behind citation text.
- The citation text is constrained to a narrow column.

The screenshot is supplied evidence of the visible rendering only. It does not independently establish the browser, viewport, zoom, markup, CSS, or technical cause.

### Background — previously reported citation sanitization work

A separate prior change was reported for `hydra/app/services/chicago_citation_service.rb`: `sanitize_value` was changed from Loofah's `:strip` scrubber to `ActionView::Base.full_sanitizer.sanitize`, and the change was reported as merged to `main`. This is background only. It is not part of this layout task, is not a prerequisite, and must not be reopened or repeated here. The current task concerns only the record-page layout overlap. If the executor independently encounters evidence of a separate sanitization defect, stop and raise it as a separate issue rather than expanding this task.

### Preliminary layout notes supplied in the draft

The previous draft reported the following as its understanding of the view:
- Main content classes: `col-lg-9 col-md-8`
- Citation sidebar classes: `col-lg-3 col-md-4`
- Candidate view: `hydra/app/views/catalog/show.html.erb`
- Candidate layout: `hydra/app/views/layouts/application.html.erb`
- Candidate stylesheet: `hydra/app/assets/stylesheets/partials/_custom.scss`

These paths/classes are **unverified leads from the prior draft**, not confirmed current code facts. Verify them against the current application repository and branch before relying on them. Other likely relevant areas include the actual citation partial/component and the loaded Bootstrap/custom stylesheet chain.

## Problem Statement

On the owner-supplied screenshot, the public record metadata and right-hand Chicago citation panel occupy overlapping horizontal space. The Contributing Institution value appears underneath citation text, reducing readability.

**Current behavior (from supplied screenshot)**: metadata text extends into the citation panel's visible area.  
**Expected behavior**: metadata and citation content occupy distinct layout regions at supported viewport sizes, remain readable, and preserve all existing content and functionality.

## Objective

Reproduce the reported layout defect, identify its actual cause from the current application implementation, and make the smallest safe UI correction that prevents metadata/citation overlap without hiding or losing content.

Do not assume the defect was introduced by Rails, Ruby, Propshaft, PostgreSQL, or another modernization change. The owner identifies it as pre-existing; preserve that distinction unless repository history or reproduction evidence establishes otherwise.

## Scope and Implementation Steps

Perform these steps in order. Do not change application code until reproduction and root-cause findings are recorded in the synthesis report and the owner approves the proposed correction.

1. **Verify repository state and candidate paths**
   - Confirm the application repository, current branch, HEAD SHA, and working-tree state.
   - Verify the actual record-page view, layout, citation partial/component, and loaded stylesheet paths against the current repository tree; all paths listed in this draft are preliminary candidates until confirmed.
   - Determine the active Bootstrap version from the actual Gemfile/lockfile and any package manifests or asset/vendor configuration used by the application. Record the exact dependency and version; do not infer Bootstrap 3, 4, or 5 from class names alone.
   - Confirm the grid/container conventions and breakpoint behavior supported by that installed version, including any application-specific overrides.
   - Do not investigate or modify the separate citation sanitization change as part of this task. It is background context only.
   - Do not overwrite, discard, or absorb unrelated working-tree changes.

2. **Reproduce and characterize**
   - Reproduce with record identifier `P-1014-40791`, if available, or an equivalent record with a long Contributing Institution value.
   - Record browser and version, operating system, viewport width/height, zoom, device emulation, and responsive breakpoint.
   - Use the ACDA application's current, repository-documented local startup instructions (inspect its README/developer setup and applicable compose/config files); do not borrow GalaxyGame commands. Record the exact startup command or state that the environment was already running, plus the exact test command used. Do not invent commands when repository guidance is absent; report the gap.
   - Verify whether record `P-1014-40791` exists in the local indexed dataset using a read-only application page or read-only Solr query. Do not reindex, import, seed, reset, or mutate Solr/database data to create it. If the record is absent, stop that reproduction attempt and report the limitation; use an equivalent existing long-value record only if its source can be verified.
   - Capture a baseline screenshot and note whether the issue occurs on the current branch and local environment. Live-site inspection is optional, read-only, and requires explicit owner permission before access; do not sign in, submit forms, change settings, or perform any write/admin action. Do not assume local and production assets are identical.

3. **Inspect and identify root cause**
   - Before proposing or changing any view or stylesheet, use browser DevTools on a reproduced page to inspect the actual DOM hierarchy and computed styles for both the metadata and citation regions. Record the relevant elements/selectors and computed display, flex/float, width, min/max-width, margin, positioning, overflow, and box-sizing values.
   - Verify the actual container/row/column nesting and grid sizing against the installed Bootstrap version and the application's overrides. Check floats, fixed widths, negative margins, positioning, overflow, CSS cascade/order, and breakpoint behavior as relevant.
   - Specifically test long and unbroken metadata values, including long institution names/identifiers and URLs. Determine whether missing or ineffective wrapping/word-breaking or overflow constraints cause the metadata column to expand into the citation region. Inspect the citation text for the same failure mode. Do not assume a utility class such as `text-break` or `text-wrap` exists or behaves as expected until the installed Bootstrap version is confirmed.
   - Identify the specific responsible markup/style rule(s). Do not select a fix based only on the screenshot or the candidate causes listed above.
   - If the defect cannot be reproduced, record the exact attempts and environmental differences; do not make speculative CSS changes.

4. **Propose the smallest correction**
   - Record the root cause, proposed file-level change, expected responsive behavior, regression risks, and test plan in the synthesis report.
   - Stop and obtain owner approval of the proposed approach before implementation.
   - Keep any broader structural issue or redesign proposal separate for later review.

5. **Implement the approved correction**
   - Ensure metadata and citation regions occupy distinct available space without overlap.
   - Preserve all record fields, full citation text, Chicago citation output, bookmarks, media controls, and other existing record-page tools.
   - Do not truncate, remove, or silently hide long content to mask the layout issue.

6. **Verify**
   - Test the same record and representative records with long titles, long institution names, long citations, and missing optional fields.
   - Test at minimum these CSS viewport widths: desktop 1440px and 1200px; tablet 1024px and 768px; mobile 480px and 375px. Record actual viewport dimensions and browser/OS for each run.
   - Verify responsive transitions around the actual breakpoints used by the application; do not assume Bootstrap defaults without checking the installed version/configuration.
   - Run the focused automated tests and any relevant broader test set supported by the application. Record exact commands and results. If automated tests cannot assert layout, document the manual browser checks and limitations.
   - Capture comparable before/after screenshots at the same viewport sizes.

7. **Report and hand off**
   - Update the synthesis report with changed files, root cause, exact verification evidence, test results, acceptance-criteria status, and remaining issues.
   - Update project status/NEEDS_REVIEW documentation only if the result changes project planning or resolves the tracked issue; do not rewrite unrelated modernization notes.
   - Stop for independent reviewer assessment before any commit/push or completion status change.

## Architecture Gotchas

- **Do not conflate this defect with modernization.** It is tracked as a pre-existing UI issue; a visual overlap alone is not evidence of a Rails 8/Propshaft regression.
- **Do not guess at Bootstrap structure.** The previous draft's class names and paths are unverified until checked in the current branch; confirm the installed Bootstrap version and its actual grid/utilities before relying on them.
- **Inspect before editing.** Browser DevTools DOM and computed-style evidence is required before any view or CSS modification.
- **Check long-value wrapping.** Long or unbroken institution values, identifiers, and URLs must be tested for wrapping/overflow; do not rely on a utility class without confirming version support and behavior.
- **Keep CSS local.** Prefer a narrowly scoped record-page or citation-component correction. Do not introduce broad global overrides in `_custom.scss` or other shared stylesheets unless evidence proves a shared rule is the root cause and the owner approves the wider impact.
- **Preserve Blacklight conventions.** Verify custom view overrides and retain applicable Blacklight accessibility behavior and plugin/content hooks.
- **Do not fix by hiding content.** Citation and record metadata must remain complete and accessible.
- **Do not deploy.** This task is limited to local implementation and verification. Production deployment is a separate owner-authorized operation.
- **Preserve unrelated changes.** Inspect Git state before work and do not reset, clean, stash, or overwrite another developer's changes without explicit instruction.

## Files Involved

### Primary candidate files — verify before editing

| File | Purpose | Status |
|---|---|---|
| `hydra/app/views/catalog/show.html.erb` | Reported record-page view structure | Candidate path; not independently verified |
| `hydra/app/views/layouts/application.html.erb` | Reported master layout/container | Candidate path; not independently verified |
| `hydra/app/assets/stylesheets/partials/_custom.scss` | Reported custom stylesheet | Candidate path; not independently verified |
| Actual citation partial/component and relevant loaded stylesheet(s) | Citation markup and layout rules | Identify from current code; not yet known |

### Reference files — inspect, do not edit unless approved

| File/area | Why |
|---|---|
| Gemfile, lockfile, package manifests, and asset/vendor configuration | Identify the actual active Bootstrap dependency/version and how its CSS is loaded |
| Bootstrap grid and utility documentation corresponding to the verified installed version | Confirm actual grid behavior, breakpoints, and supported wrapping utilities |
| Blacklight record-page view conventions | Preserve existing application patterns |
| `hydra/app/services/chicago_citation_service.rb` | Background reference only; do not inspect or edit for this layout task |

### Migration

- [x] No database migration expected.
- Any discovery that a schema/data migration is required is outside this task and triggers a stop/escalation.

## 🔴 REQUIRED: Status Synthesis Report (Before Investigation or Implementation)

After completing Step 0 and updating task status, but before investigation commands, browser navigation, or application-file changes, create the initial synthesis report in:

`<agent-tasks>/projects/hydra_acda_portal_public/summaries/`

Use filename pattern `YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md`. Update the same report after initial investigation and before implementation, then after implementation and verification.

**Synthesis Report Template** (save as Markdown; do not paste the report or raw command output into chat):

```markdown
## STATUS SYNTHESIS REPORT

**Task**: 2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP
**Status**: draft → backlog/current (or an applicable phase folder) → active → completed
**Date**: YYYY-MM-DD

### Stage 1 — Initial understanding and Step 0
[Record exact Step 0 Git commands/results, source/destination verification, YAML status, task objective, boundaries, unknowns, and planned evidence.]

### Stage 2 — Investigation findings (complete before implementation)
[Record verified source paths, reproduction/browser/viewport evidence, root cause or unresolved status, proposed correction, exact edit paths, regression risks, and test plan. Obtain owner approval of the proposed approach before implementation.]

### Stage 3 — Implementation and verification
[Record actual changes, exact test commands/results, browser/viewport evidence, before/after screenshots, acceptance disposition, documentation updates, and remaining issues.]

### What I'm About to Do
[Goal, verification method, and success criteria.]

### Files I'll Reference
| File | Purpose | Status |
|---|---|---|
| [verified path] | [description] | [not started / pending / done] |

### Prerequisites Completed
[Record only prerequisites actually completed. Do not pre-check items.]

### Expected Outcomes
[Metadata and citation regions no longer overlap; all content and tools remain functional; tests and browser evidence are recorded.]

### Critical Gotchas I Will Avoid
- Do not infer root cause from screenshot or unverified paths/classes.
- Do not hide/truncate metadata or citation content.
- Do not mix the fix with Rails/Ruby/database modernization or deploy it.
- Do not implement before owner approval of the proposed correction.

---

**SYNTHESIS STATUS**: [initial / investigation complete — awaiting owner approval / implementation verified — awaiting reviewer]
```

In chat, provide only the report path and concise status. Do not begin implementation until investigation findings are recorded and the owner approves the proposed approach.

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
3. **STOP** — save all evidence in the synthesis/evidence report. In chat, provide only the report path and a concise update stating: *"Implementation and verification are complete. Requesting reviewer assessment."* Do not paste the report or raw command output.
4. **Wait for reviewer disposition** (GO / REVISE / STOP)
5. If **REVISE**: address the listed issues, re-test, return to step 3
6. If **STOP**: do not proceed; await human guidance
7. If **GO**: wait for an explicit human message that authorizes commit. Push needs a separate, later human message that authorizes push.
8. Once **both** conditions are satisfied: proceed to Commit Instructions below

> **This checkpoint is NOT optional.** It applies to all implementation tasks regardless of size or perceived risk. The reviewer does not commit directly; only the human authorizes commits.

## Acceptance Criteria

- [ ] The reported overlap is reproduced, or exact attempts and environmental differences preventing reproduction are documented; no speculative fix is made if it cannot be reproduced.
- [ ] The root cause is identified from current DOM, view/layout, and computed-style evidence.
- [ ] The owner approves the proposed correction before implementation.
- [ ] At every specified viewport width, the rendered metadata and citation region bounding rectangles have no positive-area intersection; the document has no horizontal page overflow (`document.documentElement.scrollWidth` does not exceed `window.innerWidth`). Record measurements or equivalent DevTools evidence.
- [ ] Long titles, institution names, identifiers, URLs, and citations wrap as needed and remain fully readable without clipping, truncation, or hiding; missing optional fields do not break layout.
- [ ] Existing Chicago citation output and record-page tools continue to work.
- [ ] Focused automated tests pass; manual browser verification is documented where automation cannot assert layout.
- [ ] Before/after screenshots are captured at comparable viewport sizes, with browser/OS and dimensions recorded.
- [ ] No production deployment, data/schema change, unrelated modernization, or unapproved scope expansion occurs.

## Stop Conditions — escalate to owner immediately if

- The defect cannot be reproduced and the only proposed path is speculative CSS/layout changes.
- The root cause requires a broad layout redesign or affects shared layouts beyond the record page.
- A change to citation semantics, record data, Solr, database schema, or migration behavior appears necessary.
- The proposed correction requires dependency/framework/asset-pipeline upgrades.
- The fix requires editing files outside the verified and approved scope.
- Existing unrelated working-tree changes would be affected.
- Tests reveal unrelated failures or the issue persists after two focused correction attempts.
- Browser/live-site access or test data is unavailable and blocks meaningful verification.

## Commit Instructions

> ⚠️ **PRE-COMMIT CHECK**: Before running ANY of the commands below, confirm:
> - [ ] Reviewer has issued GO disposition (not just pending)
> - [ ] Human has explicitly authorized the command I am about to run (commit or push) in a message that names it
> - [ ] Both conditions documented in your completion report
>
> If either condition is unmet, DO NOT proceed. Wait for the missing authorization.

Run git commands on **host only** — never inside the Docker container:
```bash
git add [specific files only — never git add .]
git commit -m "[type]: [spec/file name] — [brief description of root cause and fix]"
git push
```

**Task file move on completion:**
```bash
# Tracked file (already committed): use git mv
git mv projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md projects/hydra_acda_portal_public/tasks/completed/[YYYY-MM]/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md

# New/untracked file: stage the source first, then move with Git
git add projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
git mv projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md projects/hydra_acda_portal_public/tasks/completed/[YYYY-MM]/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md

git commit -m "chore: move 2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md to completed/"
```

No production deployment is included in this task. Follow `SESSION_CLOSEOUT.md` after completion authorization.

## Documentation

- [ ] Update ACDA `status.md` and `NEEDS_REVIEW.md` only if verified findings change project status or resolve the tracked issue; otherwise record that no project-tracking update was warranted. Do not select both outcomes.
- [ ] Record any new follow-up issue separately; do not silently expand this task.

## Dependencies

**Blocked by**: None identified for investigation. Implementation is blocked by reproduction/root-cause findings and owner approval of the proposed correction.  
**Blocks**: None currently identified.  
**Related tasks**: Rails/Ruby dependency maintenance and PostgreSQL/ActiveRecord modernization are separate workstreams, not prerequisites or scope for this defect.

## Progress / Resume

- **Done so far:** Owner supplied screenshot; visible overlap documented; prior draft and Stage 1 review reconciled into this revised specification.
- **Next step:** Independent Stage 1 re-review of this revised task against the current template and guide.
- **Last verified fact (with command):** No application repository command has been run as part of task drafting; screenshot and prior-work notes are owner-supplied.
- **Local-only commits (`git log --oneline origin/main..HEAD`):** Not checked; implementation repository state must be inspected by the executor.
- **Owning session / window label:** To be recorded by executor at dispatch.

## Completion Report

*Filled in by the implementing agent after implementation and verification.*

**Completed by**:  
**Completion date**:  
**Final test result**:  
**Evidence basis**: Direct verification / review of supplied evidence / reported by agent / human assertion — identify source.

### What was changed
- File — change description.

### Issues discovered
- Record new issues or state none found.

### Follow-up tasks needed
- List required follow-ups; do not create them without authorization.

### Lessons learned
- Record useful implementation and verification lessons.

## Handoff Summary

HANDOFF SUMMARY: [files updated] | [root cause/fix] | [verification evidence] | [next action needed]
