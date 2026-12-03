---
status: draft
resume: false
priority: HIGH
type: implementation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

# Draft Task: Diagnose and Correct ACDA Record-Page Citation Layout Overlap

**Project:** ACDA Portal — `wvulibraries/hydra_acda_portal_public`  
**Created:** 2026-12-03  
**Status:** Draft — requires review and explicit approval before dispatch.

## Objective

Investigate and correct the pre-existing public record-page layout defect shown in the owner-provided screenshot dated 2026-12-03. The record metadata content and the right-hand Chicago citation panel overlap, making both difficult to read.

This is an existing ACDA user-interface issue that should be addressed on its own merits. Do not assume it was introduced by the Rails, Ruby, PostgreSQL, or asset-pipeline modernization work.

## Observed evidence

The supplied screenshot shows an ACDA record page titled:

- `1988 - U.S. House of Representatives - Jane Greenebaum - Eskind - "Social"`
- Identifier: `P-1014-40791`

Visible layout symptoms:
- The main record metadata area extends horizontally into the right-hand citation column.
- The Contributing Institution value visibly runs underneath/behind the citation panel text.
- The Chicago citation text is constrained to a narrow column and occupies the same horizontal space as the main record content.
- The record title and metadata are otherwise displayed in the main content region; the issue is most apparent around the metadata/citation relationship.

The screenshot establishes the visual defect, but does not establish its CSS, grid, markup, or JavaScript cause.

## Scope

1. Reproduce the defect using the same record, or an equivalent record with a long Contributing Institution value, on the current application branch and the live site where access is available.
2. Record the viewport dimensions, browser, page zoom, and any responsive breakpoint relevant to reproduction.
3. Inspect the record-page view/partial, citation component, Bootstrap grid/container structure, and related CSS/SCSS.
4. Identify the actual cause before changing layout rules. Check for column sizing, grid nesting, floats, fixed widths, overflow, positioning, and responsive breakpoint behavior as applicable.
5. Correct the layout so the record metadata and citation panel occupy distinct available space without overlap at supported desktop/tablet/mobile widths.
6. Preserve the existing record fields, citation content, Chicago citation behavior, and other record-page tools.
7. Verify long titles, long institution names, long citations, records with missing optional fields, and narrow viewports.
8. Add or update focused view/system/browser tests where the existing test setup supports meaningful layout assertions; otherwise document the manual verification performed.
9. Capture before/after evidence and summarize the root cause and files changed.

## Guardrails

- Treat this as a pre-existing ACDA defect, not proof of a Rails 8/Propshaft regression.
- Do not broaden this into a portal redesign or unrelated search/browse styling work.
- Do not remove, truncate, or silently hide citation or metadata content to make the overlap disappear.
- Do not change record data, Solr configuration, database schema, or migration behavior.
- Do not mix this task with Ruby/Rails dependency updates or PostgreSQL/ActiveRecord migration work.
- Do not deploy to production as part of this task.
- Verify the current application branch and working tree before implementation; do not assume the screenshot's exact rendering environment.
- Keep the fix narrowly scoped and report any larger structural issue separately for review.

## Acceptance Criteria

- [ ] The overlap shown in the supplied screenshot is reproduced or the exact environmental difference preventing reproduction is documented.
- [ ] The root cause is identified from the actual view/layout/CSS implementation, not guessed from the screenshot.
- [ ] Main record metadata and the citation panel no longer overlap at supported viewport sizes.
- [ ] Long institution names, long citations, and long record titles remain readable.
- [ ] Existing Chicago citation output and record-page tools continue to work.
- [ ] Relevant automated tests pass, or manual checks and their limitations are recorded.
- [ ] Before/after screenshots and a concise implementation summary are provided.
- [ ] No production deployment or unrelated modernization work is included.

## Dependencies and ownership

This is a bounded public-portal UI defect. Frontend assistance may be appropriate after capacity is confirmed. Backend, data, dependency, integration, and release decisions remain with the project owner. Keep the task in draft status until explicitly approved.
