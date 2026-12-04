---
status: active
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

## Investigation & Work Completed (2026-12-03)

### ChicagoCitationService Sanitization Fix
**File:** `hydra/app/services/chicago_citation_service.rb`

Initial investigation found that the `sanitize_value` method was using Loofah's `:strip` scrubber, which preserves formatting tags like `<del>` and `<s>` (strikethrough). These tags were rendering in the citation output, though this was not the primary layout issue.

**Change Made:** Replaced `Loofah.fragment(value.to_s).scrub!(:strip).to_s` with `ActionView::Base.full_sanitizer.sanitize(value.to_s)` to remove all HTML tags completely, ensuring clean citation text.

**Status:** Merged to main branch. This improves citation cleanliness but does not resolve the layout overlap.

### Root Cause Analysis
**Layout Structure Review:**

The record-page view ([hydra/app/views/catalog/show.html.erb](hydra/app/views/catalog/show.html.erb)) uses Bootstrap grid:
- Main content: `col-lg-9 col-md-8` (9 columns on large displays, 8 on medium)
- Sidebar (citation): `col-lg-3 col-md-4` (3 columns on large, 4 on medium)

**Observed Issue:**
Screenshot shows Contributing Institution metadata text ("Senate, Public relations, Speeches, Organizations...") running underneath the citation panel, indicating the two columns are overlapping rather than occupying distinct space.

**Potential Causes to Investigate:**
1. Missing `<div class="row">` wrapper around content + sidebar columns
2. Missing or incorrect Bootstrap container (`container`, `container-fluid`)
3. Responsive breakpoint causing column stacking failure
4. CSS override affecting column widths or positioning
5. Relative/absolute positioning or floats in sidebar CSS interfering with grid layout
6. Narrow viewport or zoom level causing column compression

**Files to Inspect:**
- `hydra/app/views/catalog/show.html.erb` — view structure and grid wrapping
- `hydra/app/views/layouts/application.html.erb` — master layout and container setup
- `hydra/app/assets/stylesheets/partials/_custom.scss` — custom CSS for sidebar and content areas
- Blacklight default styles for record display

## Next Steps

1. **Reproduce the defect** on the current working container at `localhost:3000` with the same record (Identifier: `P-1014-40791`)
2. **Inspect the DOM** in browser dev tools to verify:
   - Row wrapper is present
   - Grid classes are applied correctly
   - No CSS is overriding column widths or applying negative margins
   - Responsive breakpoints are triggering appropriately
3. **Test at multiple viewports**: Desktop (1200px+), tablet (768-1199px), mobile (<768px)
4. **Fix and verify** that content and sidebar occupy distinct space without overlap
5. **Test edge cases**: Very long institution names, long citations, records with/without optional fields

---

## Dependencies and ownership

This is a bounded public-portal UI defect. Frontend assistance may be appropriate after capacity is confirmed. Backend, data, dependency, integration, and release decisions remain with the project owner. Keep the task in active status until work is complete.

