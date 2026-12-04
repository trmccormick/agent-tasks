---
status: draft
resume: false
priority: HIGH
type: implementation
system_domain: FRONTEND
mvp_alignment: OTHER
local_worker_safe: false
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

## Dependencies and ownership

This is a bounded public-portal UI defect. Frontend assistance may be appropriate after capacity is confirmed and the task is approved. Backend, data, dependency, integration, and release decisions remain with the project owner. Keep the task in draft until review and explicit approval; do not dispatch it as an implementation task before that approval.
