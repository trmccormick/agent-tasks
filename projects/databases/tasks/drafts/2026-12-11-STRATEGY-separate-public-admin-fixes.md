# Styling Fixes: Public vs Admin Page Strategy
**Status:** ⚠️ BRANCHING STRATEGY - Multiple CSS approaches affecting different pages
**Date:** 2026-12-11 14:22
**Current State:** Changes stashed, planning separate branch approach

---

## The Challenge

We have CSS changes that:
- ✅ **Improve admin page layout** (some recent flexbox/spacing adjustments)
- ❌ **Break public page layout** (same changes push "Databases By Subject" to wrong position)
- ⚠️ **Cannot apply both simultaneously** without breaking one or the other

**Root Issue:** Public and admin pages are using the same `_databases.scss` file, so a single CSS change that fixes one breaks the other.

---

## Strategy: Separate Branches by Page

### Branch Structure

**Main working branch:** `styling-wip` (current)
- **Status:** Holds the stashed flexbox changes (preserves work)
- **Contains:** Public page fixes attempted
- **Issue:** Breaks admin page

**New branches to create:**

1. **`styling/public-page-fix`** - PUBLIC PAGE ONLY
   - Branch from: `styling-wip` 
   - Goal: Fix "Databases By Subject" layout to match production
   - Current state: Float-based layout (from bba24b5 revert commit)
   - Testing: `http://localhost:3000/` (public landing page)
   - **Question for you:** What was the 12:07 PM screenshot showing? Was it the float-based or flexbox version?

2. **`styling/admin-page-fix`** - ADMIN PAGE ONLY
   - Branch from: `styling-wip`
   - Goal: Fix admin page formatting to match production
   - Testing: `https://databases.lib.wvu.edu/admin` or similar admin path
   - **Need:** Screenshot comparison with production admin page

---

## Current Git State

**Stashed changes (preserved):**
```
Saved working directory and index state WIP on styling-wip: bba24b5 revert: return to working float-based subject list layout
```

**What was stashed:**
- Changes to `.subject-list` (flex layout: `display: flex; flex-wrap: wrap; gap: 1.5em;`)
- Changes to `.subject-group` (flex basis: `flex: 1 1 calc(33.333% - 1.5em)` at breakpoints)
- Removal of `clear: left` rule (nth-of-type selector)

**To view stashed changes:**
```bash
git stash show -p
```

**To apply stashed changes later:**
```bash
git stash pop  # or git stash apply if you want to keep the stash
```

---

## Workflow for Fixing Both Pages

### Phase 1: Public Page Fix
1. **Determine what layout was correct at 12:07 PM**
   - Was it float-based or flexbox?
   - Take fresh screenshot to compare
   
2. **Create public-page-fix branch**
   ```bash
   git checkout -b styling/public-page-fix
   ```
   
3. **Apply only the CSS changes needed for public page**
   - Likely stashed flexbox changes OR keep current float-based
   - Test on `http://localhost:3000/`
   
4. **Commit when working**
   ```bash
   git commit -m "fix: adjust public page layout to match production"
   ```

### Phase 2: Admin Page Fix
1. **Take screenshot of production admin page**
   - Visit `https://databases.lib.wvu.edu/admin`
   
2. **Create admin-page-fix branch**
   ```bash
   git checkout -b styling/admin-page-fix
   ```
   
3. **Compare production CSS with local CSS**
   - Identify specific differences
   - Apply surgical fixes
   
4. **Test locally and commit**

### Phase 3: Merge Both Fixes
Once both branches are working independently:
1. Test public page on `styling/public-page-fix`
2. Test admin page on `styling/admin-page-fix`
3. Merge both to `styling-wip` (or directly to `develop`/`main` depending on deployment strategy)

---

## Key Questions to Answer

1. **12:07 PM Screenshot Layout:**
   - What CSS approach was showing the clean layout?
   - Float-based or flexbox?
   - Can you identify the commit/changes from that time?

2. **Admin Page Issues:**
   - What specific formatting is broken?
   - Menu expansion delay - is that CSS or JavaScript?
   - Any spacing/font issues like the public page?

3. **File Scope:**
   - Are public and admin pages using the SAME `_databases.scss` file?
   - Or are they separate CSS files that could be modified independently?

---

## Stashed Changes Reference

**Current stash:** Flexbox conversion (from ee88404 commit)

**To inspect:**
```bash
git stash list              # See all stashes
git stash show -p           # View current stash changes
git stash show -p stash@{0} # View specific stash
```

**To apply to a different branch:**
```bash
# Switch to new branch
git checkout -b styling/public-page-fix

# Apply stashed changes
git stash apply

# Or pop to remove from stash
git stash pop
```

---

## Files Involved

| File | Used By | Current Status |
|------|---------|-----------------|
| `app/assets/stylesheets/public/elements/_databases.scss` | Public + Admin? | Shared by both pages - PROBLEM |
| `app/assets/stylesheets/interface/...` | Admin interface | May need separate fixes |
| `app/views/public/base/index.html.erb` | Public page only | Two-column layout (.left/.right) |
| `app/views/admin/...` | Admin pages | Unknown template structure |

**Important:** Need to verify if admin and public pages share the same CSS file or if they can be modified independently.

---

## Next Steps

1. ✅ Stash current changes (DONE)
2. ⏳ **Determine 12:07 PM layout state** - What was correct?
3. ⏳ **Create separate branches:**
   - `styling/public-page-fix`
   - `styling/admin-page-fix`
4. ⏳ **Fix public page first** (single page focus)
5. ⏳ **Fix admin page second** (single page focus)
6. ⏳ **Merge both** when each is working independently

---

## Important Reminders

- **Don't modify both pages in one commit** - keep them separate for clarity
- **Test one page at a time** - easier to debug
- **Document what works** - screenshot and note the commit
- **Preserve the stash** - we can apply it selectively to each branch
- **Use git checkout to switch between branches** - keeps work isolated

---

**Created By:** Copilot SDK in VS Code
**Task:** Develop independent fix strategies for public and admin pages
**Status:** Awaiting user input on 12:07 PM screenshot and admin page issues
