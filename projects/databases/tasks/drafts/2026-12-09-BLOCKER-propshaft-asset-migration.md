# Rails 8 Propshaft Asset Migration — ARCHIVED
**Status:** ARCHIVED — Deferred to Phase 3  
**Created:** 2026-12-09  
**Priority:** Deferred — no longer blocking layout testing
**Branch:** `styling-wip` (experimental work preserved)

---

## Decision (2026-12-10)

This task has been ARCHIVED in favor of prioritizing Rails 8 stability with Bourbon/Neat + Sprockets approach.

**What Changed:**
- Propshaft migration work (7 commits) moved to `styling-wip` branch
- Core Rails 8 upgrade now uses restored Sprockets for asset pipeline
- Layout fix effort focuses on grid calculation, not asset pipeline modernization

**Reason:**
- Propshaft approach caused layout regressions and was less stable
- Sprockets is proven, requires minimal new code
- Asset pipeline modernization will be separate effort after Rails 8 is stable

## Archived Content

**Previous Task:** Convert app from Sprockets `//= require` directives to Propshaft ES6 `import` statements

**Files Previously Targeted:** 
- `app/assets/javascripts/interface.js`
- `app/assets/javascripts/application.js`
- Gemfile (Sprockets restoration status)

**Previous Analysis:**
- Option A (Propshaft): Modern, requires conversion of all manifests
- Option B (Sprockets): Quick unblock, proven approach
- **Decision Executed:** Chose Option B (Sprockets restored)

## Future Reference

All Propshaft experimental work is preserved on `styling-wip` branch (commits `47deace` through `3b105f0`) for future modernization effort after:
1. Rails 8 layout fix validates (Phase 1)
2. Changes are committed to `rails8-upgrade` (Phase 2)
3. Rails 8 core functionality is confirmed stable
4. Propshaft modernization becomes separate Phase 3 task

**Related Decision Document:** See `NEEDS_REVIEW.md` section 1 for full context.

---

**Status**: ARCHIVED  
**Assigned to**: Deferred  
**Last updated**: 2026-12-10
