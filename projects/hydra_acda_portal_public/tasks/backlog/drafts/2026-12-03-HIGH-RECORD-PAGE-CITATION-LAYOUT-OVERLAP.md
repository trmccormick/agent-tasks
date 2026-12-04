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

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: WVU Libraries ACDA Portal
Task: <agent-tasks>/projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
     If the source is not tracked, stage the source first:
       git add projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md \
              projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
       test ! -e projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md && test -f projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the synthesis report. Do not begin investigation or implementation until Step 0 and the initial synthesis report are complete.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/hydra_acda_portal_public/tasks -name "2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/hydra_acda_portal_public/README.md
  3. <agent-tasks>/projects/hydra_acda_portal_public/SESSION_GUIDANCE.md (if the project has one)
  4. If current is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. The task file. It holds what is specific to this task; the files above hold standing rules.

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



## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and human approval. It has NOT yet been approved for dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review GO → Human final review and approval → Qwen final repository-path audit → Qwen moves with `git mv` to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder, and changes `status: draft` to `status: backlog`  
**Do NOT dispatch to implementation agents** until the human has approved promotion, Qwen has completed the final path audit and move, and the task is in its approved backlog location with `status: backlog`

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 🟡 DRAFT REVIEW CHECKLIST (Human — before approving move from backlog/drafts/ to an approved backlog folder)

**APPLIES ONLY IF status: draft above. Use this checklist BEFORE approving the move.**

- [x] Acceptance Criteria are clear and measurable (reviewed by Gemini and Grok)
- [x] Task scope is well-bounded (reviewed by Gemini and Grok)
- [ ] Dependencies listed and verified against status.md (human/reviewer confirmation still required)
- [x] No contradictions in the task specification identified by reviewers
- [x] Architecture aligns with current codebase patterns (static repository review completed; runtime validation remains part of task)
- [x] Review agent disposition is GO (Gemini and Grok returned GO)

**Once ALL boxes are checked:** The human may approve by moving this task from `tasks/backlog/drafts/` to `tasks/backlog/current/` by default (or the documented workstream/phase folder) and changing `status: draft` to `status: backlog`.

## 🔴 CRITICAL: Task Readiness Checklist (Human — before dispatching to implementation)

**APPLIES ONLY IF status: backlog. STOP. Do not send this task to an agent until ALL boxes are checked.**

- [x] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [x] All Step 0-N instructions are clear and actionable
- [x] Synthesis report template is provided (copy/paste ready)
- [ ] No placeholder text remains in Implementation Steps
- [ ] All file paths are verified to exist
- [ ] Architecture Gotchas are specific (not generic)
- [ ] Acceptance Criteria are measurable
- [ ] Dependencies and Blocked/Blocks relationships are clear

**Task is NOT READY until all checkboxes are completed.**

---

# Draft Task: Diagnose and Correct ACDA Record-Page Citation Layout Overlap

**Project:** ACDA Portal — `wvulibraries/hydra_acda_portal_public`  
**Created:** 2026-12-03  
**Status:** Draft — requires review and explicit approval before dispatch.

## Objective

Investigate and correct the pre-existing public record-page layout defect shown in the owner-provided screenshot dated 2026-12-03. The record metadata content and the right-hand Chicago citation panel overlap, making both difficult to read.

Treat this as an existing ACDA UI issue. Do not assume it was introduced by Rails, Ruby, PostgreSQL, Propshaft, or other modernization work unless repository history and reproduction evidence establish that connection.

The goal is the smallest evidence-based correction that keeps metadata and citation content in distinct readable regions without hiding, truncating, or removing content.

## Observed evidence

The supplied screenshot shows an ACDA record page titled:

- `1988 - U.S. House of Representatives - Jane Greenebaum - Eskind - "Social"`
- Identifier: `P-1014-40791`

Visible symptoms:

- The main record metadata area extends horizontally into the right-hand citation column.
- The Contributing Institution value visibly runs underneath/behind the citation panel text.
- The Chicago citation is constrained to a narrow column and occupies the same horizontal space as the main record content.
- The screenshot establishes the visual defect, but does not establish its markup, CSS, grid, or JavaScript cause.

## Scope and implementation steps

Perform these steps in order. Do not change application code until the defect has been reproduced (or reproduction limitations documented), the root cause has been identified, and the proposed correction has been recorded for owner approval.

### 1. Verify repository and environment

- Confirm the application repository, current branch, HEAD SHA, and working-tree state before investigation. Preserve unrelated changes; do not reset, clean, stash, or overwrite them.
- Verify the actual record-page view, layout, citation partial/component, and loaded stylesheet paths against the current application repository. All paths listed later in this task are preliminary leads only until confirmed.
- Determine the active Bootstrap version from the actual Gemfile/lockfile and any package manifests, vendor assets, or asset configuration used by the application. Record the dependency and version; do not infer Bootstrap 3, 4, or 5 from class names.
- Confirm the grid/container conventions, breakpoints, and utility behavior supported by that installed version, including application-specific overrides.
- Follow the ACDA application's own README/developer setup and applicable compose/configuration files for local startup and tests. Do not invent commands or borrow instructions from another project. Record exact commands used; report missing setup guidance as a limitation.
- Do not assume local and production assets or data are identical.

### 2. Reproduce and characterize the defect

- Attempt reproduction with record identifier `P-1014-40791`, if available, or an equivalent existing record with a long Contributing Institution value.
- Check record availability using a read-only application page or read-only Solr query. Do not reindex, import, seed, reset, or mutate Solr/database data to create the record. If the record is absent, document that limitation and use an equivalent record only when its source can be verified.
- Record browser and version, operating system, viewport width/height, page zoom, device emulation, and responsive breakpoint.
- Capture a baseline screenshot and state whether the defect occurs on the current branch/local environment.
- Live-site inspection is optional, read-only, and requires explicit owner permission before access. Do not sign in, submit forms, change settings, or perform write/admin actions.

### 3. Inspect and establish the actual root cause

Before proposing or changing any view or stylesheet:

- Use browser DevTools on a reproduced page to inspect the actual DOM hierarchy and computed styles for both metadata and citation regions.
- Record relevant elements/selectors and computed `display`, flex/float behavior, width/min-width/max-width, margins, positioning, overflow, and box-sizing values.
- Verify the actual container/row/column nesting and grid sizing against the installed Bootstrap version and application overrides.
- Check column sizing, grid nesting, floats, fixed widths, negative margins, positioning, overflow, CSS cascade/order, and responsive breakpoint behavior as evidence indicates.
- Test long and unbroken metadata values, including institution names, identifiers, and URLs. Determine whether wrapping/word-breaking or overflow constraints allow a metadata column to expand into the citation region. Inspect citation text for the same failure mode.
- Do not assume a utility such as `text-break` or `text-wrap` exists or behaves as expected until the installed Bootstrap version is confirmed.
- Identify the specific responsible markup/style rule(s). Do not select a fix based only on the screenshot or the preliminary candidate causes below.
- If the defect cannot be reproduced, document exact attempts and environmental differences. Do not make speculative CSS changes.

### 4. Propose the correction and obtain approval

Before implementation, record:

- Reproduction evidence and verified source paths.
- Root cause, supported by DOM/computed-style evidence.
- Proposed minimal file-level correction and expected responsive behavior.
- Regression risks, especially effects on shared layouts or other Blacklight record pages.
- Test plan and required viewport coverage.

Stop and obtain owner approval of the proposed correction before changing application code. If the cause requires a broad redesign, shared-layout change, dependency/framework/asset-pipeline upgrade, or changes outside the verified scope, stop and escalate separately.

### 5. Implement the approved correction

- Make the smallest scoped change that ensures metadata and citation regions occupy distinct available space without overlap.
- Prefer a narrowly scoped record-page or citation-component correction. Do not introduce broad global overrides in shared stylesheets unless evidence establishes a shared rule as the cause and the owner approves the wider impact.
- Preserve all record fields, full citation text, Chicago citation behavior, bookmarks, media controls, and other existing record-page tools.
- Preserve applicable Blacklight accessibility behavior, ARIA attributes, and plugin/content hooks in custom view overrides.
- Do not truncate, remove, or silently hide long content to mask the issue.

### 6. Verify the correction

- Test the same record and representative records with long titles, long institution names, long identifiers/URLs, long citations, and missing optional fields.
- Test at minimum these CSS viewport widths: desktop 1440px and 1200px; tablet 1024px and 768px; mobile 480px and 375px. Record actual viewport dimensions and browser/OS for each run.
- Verify responsive transitions around the application's actual breakpoints; do not assume Bootstrap defaults without checking the installed version/configuration.
- Confirm metadata and citation region bounding rectangles do not intersect at tested widths. Confirm the document has no unintended horizontal page overflow (for example, compare `document.documentElement.scrollWidth` with `window.innerWidth`).
- Confirm long and unbroken values wrap as needed and remain fully readable without clipping, truncation, or hiding.
- Run focused automated tests and any relevant broader test set supported by the application. Record exact commands and results. If automated tests cannot assert layout, document manual browser checks and their limitations.
- Capture comparable before/after screenshots at the same viewport sizes.

### 7. Report and hand off

Record changed files, root cause, exact test commands/results, browser and viewport evidence, before/after screenshots, acceptance-criteria status, and remaining issues. Update project status or review documentation only if the result changes project planning or resolves a tracked issue; do not rewrite unrelated modernization notes.

Stop for independent reviewer assessment before any commit/push or completion status change. Follow the repository's current review and authorization gates.

## Repository inspection note from Grok / GitAware review

A read-only static review of the public application repository's `main` branch identified these useful starting points for the implementer:

- The application does not contain an application-level `hydra/app/views/catalog/show.html.erb` override. The record show page appears to rely on Blacklight 7.40 defaults and the application's component configuration; verify the active render path at runtime before drawing conclusions.
- The custom stylesheet `hydra/app/assets/stylesheets/partials/_custom.scss` contains substantial metadata/layout styling, including wrapping and overflow rules and responsive media queries. Inspect its relevant selectors and their cascade alongside the actual rendered Blacklight markup.
- The repository's Gemfile indicates Bootstrap `~> 5.1`; confirm the resolved version in the lockfile and the CSS actually loaded by the running application before relying on Bootstrap behavior.
- `hydra/app/views/catalog/_document.html.erb` customizes document-card rendering and appears primarily index-oriented; do not assume it controls the record show page without runtime evidence.

These are repository-backed investigation leads, not a diagnosis or instruction to edit a particular file. The reproduction, DOM/computed-style inspection, and owner-approval gates below remain mandatory.

## Cross-Hydra Application Analysis — Bootstrap 5 Migration Finding

A comparative analysis of ACDA Portal against four other Hydra applications built from the same template (hydra-pec, hydra_mspl, hydra-iai, hydra-rockcards) reveals a **likely root cause: Bootstrap version mismatch and responsive grid misconfiguration**.

### Record-Page Layout Comparison

**ACDA Portal (Bootstrap 5.1):**
```erb
<div id="content" class="col-lg-9 col-md-8 show-document">
  ...document metadata...
</div>
<div id="sidebar" class="col-lg-3 col-md-4">
  ...Chicago citation...
</div>
```
- **Large screens (lg, ≥992px):** 9+3=12 columns ✓
- **Medium screens (md, 768–991px):** 8+4=12 columns ✓
- **Small screens (<768px):** Both revert to 100% width, causing horizontal overlap ⚠️

**Other Hydra applications (hydra-iai, hydra_mspl, hydra-pec, hydra-rockcards — Bootstrap 4):**
```erb
<div id="content" class="col-md-9 col-sm-8 show-document">
  ...document metadata...
</div>
<div id="sidebar" class="col-md-3 col-sm-4">
  ...sidebar content...
</div>
```
- **Medium screens (md, 768–1199px):** 9+3=12 columns ✓
- **Small screens (sm, 576–767px):** 8+4=12 columns ✓
- **No overlap at any breakpoint**

### Finding

ACDA Portal is the only application using Bootstrap 5. It defines responsive columns only for `lg` and `md` breakpoints, but provides no explicit sizing for Bootstrap 5's smaller breakpoints (sm, xs). The other Hydra applications use Bootstrap 4's `col-md` / `col-sm` pattern, which provides explicit handling at all responsive sizes.

**Bootstrap version:** Confirmed in `/hydra/Gemfile` line 35: `gem "bootstrap", "~> 5.1"`

### Hypothesis for Implementer

The overlap occurs on medium and smaller viewports because ACDA Portal's show page does not define responsive column sizing for Bootstrap 5's smaller breakpoints. When the viewport is <768px, Bootstrap 5 collapses both `col-lg-9` and `col-lg-3` to their block default (100% width), causing metadata and citation to stack horizontally and overlap.

### Suggested Investigation Path

1. **Confirm the Bootstrap 5 breakpoint behavior** in a local development environment by inspecting computed grid classes at various viewport widths (1440px, 1200px, 1024px, 768px, 576px, 375px).
2. **Check whether other ACDA-specific CSS rules** (particularly in `hydra/app/assets/stylesheets/partials/_custom.scss`, such as the existing `.document-metadata { width: 100%; overflow: hidden; }` rule) exacerbate the problem by preventing natural wrapping.
3. **Consider solutions aligned with Bootstrap 5 patterns:**
   - Add explicit responsive sizing for smaller breakpoints (e.g., `col-sm-12 col-md-8 col-lg-9` for content, `col-sm-12 col-md-4 col-lg-3` for sidebar to stack on mobile and share space on tablet+).
   - Adjust breakpoint thresholds in the show.html.erb layout OR
   - Add targeted media-query overrides in `_custom.scss` that force appropriate stacking or width constraints at ACDA's intended breakpoints.

**This analysis does not constitute a diagnosis or instruction to edit code.** It provides context from known, working Hydra applications. The implementer must still follow Steps 1–4 above (reproduction, DOM inspection, owner approval) before making any changes.

## Preliminary candidate paths — verify before editing

These paths came from the initial investigation notes and are not confirmed. Verify each against the current repository tree; do not assume it exists or is active.

- `hydra/app/views/catalog/show.html.erb` — possible record-page view structure
- `hydra/app/views/layouts/application.html.erb` — possible master layout/container
- `hydra/app/assets/stylesheets/partials/_custom.scss` — possible custom stylesheet
- Actual citation partial/component and loaded stylesheet(s) — identify from current code

## Reference areas — inspect as needed, do not edit without approval

- Gemfile, lockfile, package manifests, and asset/vendor configuration — identify the active Bootstrap dependency/version and CSS loading path.
- Bootstrap grid and utility documentation matching the verified installed version — confirm grid, breakpoints, and wrapping behavior.
- Blacklight record-page view conventions — preserve accessibility and extension hooks.
- `hydra/app/services/chicago_citation_service.rb` — background context only; not part of this layout task.

## Background — separate completed citation sanitization change

The earlier investigation identified a separate issue in `ChicagoCitationService#sanitize_value`: Loofah's `:strip` scrubber preserved formatting tags such as `<del>` and `<s>`. The sanitization was changed to use `ActionView::Base.full_sanitizer.sanitize(value.to_s)` and was reported merged to `main`.

That change improves citation text cleanliness. It is not the layout-overlap fix, is not evidence of the overlap's root cause, and must not be reopened or modified as part of this task unless a separate issue is raised and approved.

## Guardrails

- Treat this as a pre-existing UI defect, not proof of a Rails/Propshaft modernization regression.
- Do not guess at paths, Bootstrap version, markup, or CSS cause.
- Do not modify application code before reproduction/root-cause findings and owner approval of the proposed correction.
- Do not hide, truncate, or remove metadata or citation content.
- Do not change record data, Solr configuration, database schema, or migration behavior.
- Do not mix this task with Ruby/Rails dependency updates, PostgreSQL/ActiveRecord migration work, or unrelated search/browse styling.
- Do not deploy to production. Deployment is a separate owner-authorized operation.
- Preserve unrelated working-tree changes and keep any broader structural issue separate for review.

## Acceptance Criteria

- [ ] The reported overlap is reproduced, or exact attempts and environmental differences preventing reproduction are documented; no speculative fix is made if it cannot be reproduced.
- [ ] Actual source paths and active Bootstrap version are verified.
- [ ] Root cause is identified from current DOM, view/layout, and computed-style evidence.
- [ ] Proposed correction, affected files, risks, and test plan are recorded and approved by the owner before implementation.
- [ ] Metadata and citation regions do not overlap at all specified viewport widths.
- [ ] No unintended horizontal page overflow remains at tested widths.
- [ ] Long and unbroken titles, institution names, identifiers, URLs, and citations remain fully readable without clipping, truncation, or hiding.
- [ ] Missing optional fields do not break the layout.
- [ ] Existing Chicago citation output, accessibility behavior, and record-page tools continue to work.
- [ ] Focused automated tests pass, or manual browser checks and their limitations are documented.
- [ ] Comparable before/after screenshots and a concise implementation summary are provided.
- [ ] No production deployment, data/schema change, unrelated modernization, or unapproved scope expansion occurs.

## Stop Conditions — escalate to owner

Stop and report rather than proceeding if:

- The defect cannot be reproduced and the only available approach is speculative layout/CSS changes.
- The root cause requires a broad redesign or affects shared layouts beyond the record page.
- A change to citation semantics, record data, Solr, database schema, or migration behavior appears necessary.
- The proposed correction requires dependency/framework/asset-pipeline upgrades.
- The fix requires editing files outside the verified and approved scope.
- Existing unrelated working-tree changes would be affected.
- Tests reveal unrelated failures or the issue persists after two focused correction attempts.
- Browser/live-site access or test data is unavailable and blocks meaningful verification.

---

## 🔴 REQUIRED: Status Synthesis Report (Before Investigation or Implementation)

After completing the dispatch Step 0 move and YAML status update, but before investigation commands, browser navigation, or application-file changes, create the initial **synthesis report** as a Markdown file. Step 0 Git commands are the only commands permitted before this initial report. Update the same report after investigation and before implementation, then again after implementation and verification.

**Synthesis Report Template** (save as MD file; do not paste the report or raw command output into chat):
```markdown
## STATUS SYNTHESIS REPORT

**Task**: 2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP
**Status**: backlog → active → completed
**Date**: YYYY-MM-DD

### Stage 1 — Initial understanding and Step 0
[Record exact Step 0 Git commands/results, source/destination verification, YAML status, task objective, boundaries, unknowns, and planned evidence.]

### Stage 2 — Investigation findings (complete before implementation)
[Record verified source paths, investigation/reproduction evidence, root cause or unresolved status, proposed correction, exact edit paths, and test plan. Obtain human approval of the proposed approach before implementation.]

### Stage 3 — Implementation and verification
[After implementation, append actual changes, exact test commands/results, runtime evidence, acceptance disposition, documentation updates, and remaining issues.]

### What I'm About to Do
[2-3 sentences: the goal, verification method, and success criteria]

### Files I'll Reference
| File | Purpose | Status |
|---|---|---|
| `path/to/file` | [description] | [not started / pending / done] |

### Prerequisites Completed
- [ ] Step 0: Task file moved to active/ with git mv (find output recorded in this report)
- [ ] Step 0: YAML status updated from backlog → active
- [ ] Read README.md and applicable project guidance
- [ ] Read this task file
- [ ] Understand architecture gotchas and stop conditions

### Expected Outcomes
[Exact description of what "done" looks like]

### Critical Gotchas I Will Avoid
- [wrong approach] — instead [right approach]

---

**SYNTHESIS COMPLETE.** Ready to proceed only after required human approval.
```

In chat, provide only the report path and a concise status update. Do not start implementation until the investigation report is complete and the human has approved the proposed approach.

---

## Dependencies and ownership

This is a bounded public-portal UI defect. Frontend assistance may be appropriate after capacity is confirmed and the task is approved. Backend, data, dependency, integration, and release decisions remain with the project owner. Keep the task in draft until review and explicit approval; do not dispatch it as an implementation task before that approval.
