# Rails 8 UI Layout Fix — Planning & Coordination
**Status:** In Progress  
**Created:** 2026-12-09  
**Branch:** `rails8-upgrade`  
**Scope:** Fix content left-shift in admin/public layouts; restore Rails 5 visual design

---

## Problem Statement

The Rails 8 upgrade broke the admin and public page layouts. Content appears shifted left and doesn't fill available width correctly. Comparison with Rails 5 shows:

| Aspect | Rails 5 | Rails 8 | Issue |
|--------|---------|---------|-------|
| Content positioning | Centered, full width | Shifted left | 8.34% gap on right side |
| Grid system | Bourbon/Neat floats | Custom mixins | Gutter calculation mismatch |
| Gutter width | 1em (fluid) | 15px (fixed) | Responsive spacing broken |
| Menu overlay | Gray darken full left | Small gray square | Overlay positioning wrong |

**Root cause identified:** Custom grid mixins calculate `width: 83.33% + margin-left: 8.33% = 91.66%` (leaves gap). Original Bourbon/Neat used `1em` fluid gutters accounting for the full grid.

---

## Work Completed (2026-12-09)

### Analysis & Diagnosis
✅ Qwen (local): Analyzed original Bourbon/Neat v7.3.0 + Neat v1.7.4 grid system  
  - **Output:** `/Users/tam0013/Documents/git/agent-tasks/projects/databases/tasks/completed/bourbon-neat-analysis.md`
  - Original grid used `@include grid-column()` with padding-based gutters, not margin
  - Push values used margins but were calculated with gutter-width awareness
  - Identified mismatch in current implementation

✅ Me (planner): Identified root cause in CSS output
  - Width + margin-left = 91.66% (8.34% gap)
  - Removed `margin: 0 auto` conflicts
  - Planned fix: restore 1em fluid gutters

### Code Changes (Commit: cd873a8)
✅ Removed `sprockets-rails` from Gemfile (Propshaft is Rails 8 default)  
✅ Changed `$grid-gutter: 1em` in `_grid.scss` (was 15px)  
✅ Removed `margin: 0 auto` from `.content-zone` (conflicted with float)  
✅ Cleaned up asset pipeline config  
✅ Added Rails server start command to Dockerfile  

---

## Work In Progress

### Current Task (Qwen - Local)
🔄 **Rebuild & Test Layout Fix**  
  - Agent ID: `49673bb4-53c0-4f1f-88e5-860dc7041568`
  - Status: Running
  - Scope: 
    - Rebuild Docker image with changes
    - Start Rails app
    - Extract CSS output for `.content-zone` at all breakpoints
    - Report build success/failure + actual CSS generated
  - **Deliverable:** `/Users/tam0013/Documents/git/agent-tasks/projects/databases/tasks/completed/layout-rebuild-test.md`

---

## Work Pending

### Phase 2: Verify Layout Visually (after rebuild test passes)
**Agent:** Qwen (local task agent)  
**When:** Once rebuild test completes successfully  
**Scope:**
- Navigate to `/admin` and screenshot menu state (closed/open)
- Compare with Rails 5 layout visually
- Verify no left-shift, centered content, full width usage
- Document any remaining CSS issues

**Deliverable:** Screenshots + visual comparison notes

---

### Phase 3: Fix Overlay Positioning (after layout verified)
**Agent:** Qwen (local general-purpose)  
**When:** After layout is correct  
**Scope:**
- Implement overlay darkening when menu opens (gray left-side effect)
- Match Rails 5 visual: full left-side gray overlay, not small square
- Account for Hiraku body transform in CSS/JS
- Test menu open/close behavior

**Deliverable:** Updated `off_canvas.js` + `_nav.scss` with working overlay

---

## Decision Gates

| Gate | Condition | Action |
|------|-----------|--------|
| **Build Success** | Docker builds without error | Proceed to Phase 2 (visual verification) |
| **Build Failure** | Docker build fails | Qwen reports error; me (planner) diagnoses root cause |
| **Layout Correct** | CSS shows centered content, no left-shift | Proceed to Phase 3 (overlay fix) |
| **Layout Broken** | Content still shifted or CSS wrong | Qwen investigates further; iterate on grid math |
| **Overlay Working** | Menu overlay matches Rails 5 (gray left-side) | Complete; commit and test full flow |

---

## Token Budget Strategy

- **Qwen (local Ollama)**: Investigation, rebuilds, testing, visual verification, implementation
  - Saves premium tokens on routine work
  - Runs in background while planner coordinates
  
- **Me (planner/copilot)**: Coordination, decision-making, final review
  - Minimal direct work
  - Focus on planning, task coordination, diagnostics of blockers
  - Use premium only if Qwen hits unexpected issues

**Expected total:** ~2000 local tokens (Qwen) + ~200 premium tokens (planner coordination)

---

## Workflow Notes

This follows the agent-tasks coordination pattern:
1. Planner identifies problem + creates scoped tasks
2. Local Qwen agents execute with clear deliverables
3. Planner reviews results and gates next phase
4. No premium budget burned on routine rebuild/test work
5. Premium reserved for strategic decisions and blocker resolution

**Handoff ready:** No. Work is in progress; waiting for Qwen to report on build/test phase.

---

## Related Issues

- **CAS Authentication Toggle:** Already merged (commit 47deace)
  - Feature: Set `ENABLE_CAS_AUTH=false` env var for development
  - Status: Approved, in production code
  - Not blocked by this layout fix

- **Sprockets Asset Compilation:** Addressed by removing `sprockets-rails`
  - Was causing "couldn't find file 'activestorage'" errors
  - Propshaft now handles all asset management (Rails 8 default)

---

## References

- **Bourbon/Neat Analysis:** `tasks/completed/bourbon-neat-analysis.md`
- **Rails 5 Grid Configuration:** 1em gutter, 12 columns, float-based layout
- **Current Broken State:** width (83.33%) + margin-left (8.33%) = 91.66% (gap on right)
- **Fix Approach:** Restore 1em fluid gutters to match Bourbon/Neat math

---

## Next Update

Expected: When Qwen completes rebuild & test phase (within 10-15 minutes)  
Report will include:
- Build success/failure status
- Rails app startup confirmation
- Actual CSS output for `.content-zone`
- Recommendation for next phase
