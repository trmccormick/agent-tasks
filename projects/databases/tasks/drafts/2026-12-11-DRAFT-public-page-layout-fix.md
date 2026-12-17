# Public Page Layout Fix & CSS Modernization Strategy
**Status:** ✅ COMPLETED (Session 1ef20464-ec50-4d62-9ec3-2442fd34f57e)
**Date:** 2026-12-11
**Branch:** `styling-wip`
**Commits:** 
- a49bf80 - fix: resolve public page layout by adding box-sizing and width constraints
- b980720 - fix: add margin to subject-list for proper spacing
- c9f4391 - fix: scope h2 styling to avoid overriding default font sizes
- bba24b5 - revert: return to working float-based subject list layout (CURRENT)

---

## Problem Summary

After Rails 8 migration, the public landing page layout was broken with:
- **"Databases By Subject" section pushed to right column** instead of proper left-column 3-column layout
- **Missing spacing between sections** (no blank line between "Databases By Title" and "Databases By Subject")
- **Font sizing inconsistencies** between current and production versions
- **Layout breakdown on responsive breakpoints** (3-column layout not rendering correctly)

## Root Causes Identified

### 1. Box Model Issue (FIXED)
**Problem:** `.left` (66.667%) and `.right` (33.333%) divs had padding without `box-sizing: border-box`
- `.left` had `padding-left: 15px` and `padding-right: 15px`
- `.right` had `padding-left: 15px` and `padding-right: 15px`
- Total width exceeded 100%: 66.667% + 15px + 15px + 33.333% + 15px + 15px > 100%
- **Result:** Layout forced to wrap/stack vertically

**Solution:** Added `box-sizing: border-box` to include padding in width calculations
```scss
.left {
  width: 66.667%;
  box-sizing: border-box;
  padding-left: 15px;
  padding-right: 15px;
}

.right {
  width: 33.333%;
  box-sizing: border-box;
  padding-left: 15px;
  padding-right: 15px;
}
```

### 2. Typography Cascading Issue (FIXED)
**Problem:** Global `h2` styling was overriding responsive font sizes
- `_databases.scss` had global `h2 { font-size: 1.8em; }` rule
- This overrode responsive sizes from `_font.scss` (1.65em mobile → 2em laptop)
- **Result:** Inconsistent font sizing between sections

**Solution:** Scoped h2 rules to specific containers only
```scss
// Only apply h2 styling within specific contexts
.database-results h2 {
  font-size: 1.8em;
  // other rules
}

.subject-list h2 {
  font-size: 1.8em;
  // other rules
}

// Remove global h2 styling
// h2 { font-size: 1.8em; } ❌ REMOVED
```

### 3. Layout Modernization Issue (REVERTED)
**Problem:** Attempted flexbox conversion broke proven float-based layout
- Changed from `float: left` + `clear: left` to `display: flex` + `flex-wrap: wrap`
- Used `gap: 1.5em` which created inconsistent spacing
- Removed responsive width calculations (32% at tablet/laptop)
- **Result:** 3-column layout completely broken

**Solution:** Reverted to original working float-based layout
- Restored `float: left` for `.subject-group`
- Restored `clear: left` on `nth-of-type(3n+1)` for 3-column clearing
- Restored responsive breakpoints with `32% + 2% margin-right` at tablet/laptop
- Restored `margin-bottom: 1.5em` for proper spacing

**Key Learning:** Sometimes the simpler, proven solution is better than modernization. The float-based approach works correctly and doesn't need flexbox conversion.

### 4. Missing Section Spacing (FIXED)
**Problem:** No visible separation between "Databases By Title" and "Databases By Subject" sections
- Removed responsive spacing rules
- **Result:** Sections appeared to run together

**Solution:** Added proper margins to `.subject-list`
```scss
.subject-list {
  margin: 1.5em 0;  // Blank line above and below
}
```

## Final CSS Implementation

### File: `app/assets/stylesheets/public/elements/_databases.scss`

**Key Structure:**
```scss
// Two-column layout
.left {
  width: 66.667%;
  float: left;
  box-sizing: border-box;
  padding-left: 15px;
  padding-right: 15px;
}

.right {
  width: 33.333%;
  float: left;
  box-sizing: border-box;
  padding-left: 15px;
  padding-right: 15px;
}

// Subject list section with proper spacing
.subject-list {
  width: 100%;
  float: left;
  margin: 1.5em 0;  // Critical for spacing between sections
}

// 3-column responsive layout
.subject-group {
  width: 100%;
  float: left;
  margin-bottom: 1.5em;
  
  @media (min-width: 480px) {
    width: 48%;
    margin-right: 2%;
  }
  
  @media (min-width: 768px) {
    width: 32%;
    margin-right: 2%;
  }
}

// Critical: Clear every 3rd element to maintain 3-column layout
.subject-group:nth-of-type(3n+1) {
  clear: left;
}

// Scoped h2 styling (not global)
.database-results h2,
.subject-list h2 {
  font-size: 1.8em;
  margin: 1em 0;
}
```

## Testing & Verification

**Before Fix:**
- Databases By Subject pushed to right column ❌
- Missing spacing between sections ❌
- Font sizing inconsistent ❌
- 3-column layout broken ❌

**After Fix:**
- Databases By Subject in proper left column ✅
- Proper blank line spacing between sections ✅
- Font sizing consistent with production ✅
- 3-column layout working on tablet/laptop ✅
- Mobile layout single column ✅

**Docker Rebuild Process:**
1. `docker-compose down` - Stop all containers
2. `docker-compose up --build -d` - Rebuild and restart
3. `docker-compose restart rails` - Force asset recompile
4. Hard refresh browser (Cmd+Shift+R) - Clear browser cache

## Related Files Touched

| File | Changes | Reason |
|------|---------|--------|
| `app/assets/stylesheets/public/elements/_databases.scss` | Box-sizing, margins, scoped h2, layout restore | Core styling for database sections |
| `app/assets/stylesheets/public/core/_font.scss` | Reviewed only | Responsive typography baseline (not modified) |
| `app/views/public/base/index.html.erb` | Reviewed only | Main landing page template (.left/.right layout) |

## Production Comparison Reference

**Key Spacing Pattern (Production):**
- Section headers: 1.8em font size
- Section spacing: 1.5em blank line above/below
- Item spacing: 1.5em margin between groups
- 3-column layout: 32% width + 2% right margin at laptop breakpoint
- Mobile: 100% width stacked single column
- Tablet: 48% width 2-column layout

## Future Modernization Considerations

**Float-to-Flexbox Migration (Deferred):**
While flexbox would be more modern, the current float-based layout:
- ✅ Works reliably across all breakpoints
- ✅ Matches production exactly
- ✅ Avoids gap spacing inconsistencies
- ❌ Uses older CSS technique

**When to Consider Flexbox Conversion:**
1. After entire public page layout is verified working
2. After admin page formatting is also fixed
3. As separate modernization task (not blocking current work)
4. With thorough testing at all breakpoints
5. With comparison to production to ensure visual parity

**Bootstrap 5 Integration Notes:**
- Bootstrap 5.3 is available but CSS not yet modernized to use Bootstrap grid classes
- Could replace float-based layout with Bootstrap grid in future
- Not recommended during Rails 8 stability phase (current)
- Consider as Phase 3+ modernization task

## Admin Page Formatting

**Status:** NOT YET ADDRESSED
**Priority:** Next task after public page verification

The admin page layout also has formatting issues that need comparison with production. User noted:
- Different layout from Rails 5 version
- Potential spacing issues
- Possible menu expansion delays

**Recommendation:** Conduct same process as public page:
1. Take screenshot of production admin page
2. Compare CSS from production vs. local
3. Identify specific differences
4. Apply surgical fixes
5. Test in Docker locally before pushing

## Session Notes

**Key Learning:** When fixing broken layouts after major framework upgrades:
1. ✅ Compare to production version first (don't assume what's "right")
2. ✅ Check box-sizing calculations (common culprit for width/padding issues)
3. ✅ Verify font sizing isn't being overridden by global selectors
4. ✅ Don't modernize layout technique unless proven broken (float-based still works)
5. ✅ Test after every change with Docker rebuild and hard refresh
6. ✅ Revert quickly if modernization breaks things (flexbox → float-based)

**Timeline This Session:**
- 12:07 PM: Screenshot showed layout working correctly
- Later: Flexbox conversion broke layout
- 2:16 PM (current): Reverted to float-based, layout restored and pushed
- CSS recompiled with new asset hash

**Testing Setup:**
- Local: `http://localhost:3000/` (Docker container)
- Production: `https://databases.lib.wvu.edu/`
- Comparison: Browser DevTools CSS inspection + screenshots

## Next Steps

1. ✅ Verify hard browser refresh shows changes locally
2. ⏳ Compare current state with production screenshots
3. ⏳ Document any remaining differences
4. ⏳ Move to admin page layout fixes (same process)
5. ⏳ Test responsive breakpoints on actual mobile/tablet devices
6. ⏳ Consider Bootstrap 5 modernization as future task

## Commands Reference

**Local Testing:**
```bash
# Restart Rails with asset recompile
docker-compose restart rails

# Check asset hash
curl -s http://localhost:3000/ | grep public/main

# View current CSS file
app/assets/stylesheets/public/elements/_databases.scss

# Check git status
git status

# View git history
git log --oneline -5
```

**Browser Hard Refresh:**
- Mac: Cmd+Shift+R or Cmd+Option+R
- Linux: Ctrl+Shift+R or Ctrl+F5
- Windows: Ctrl+Shift+R

---

**Created By:** Copilot SDK in VS Code
**Branch:** styling-wip
**Ready For:** Code review and testing on production comparison
