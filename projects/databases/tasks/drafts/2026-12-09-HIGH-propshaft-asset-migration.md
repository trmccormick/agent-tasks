# Rails 8 Propshaft Asset Pipeline Migration
**Status:** Ready for Qwen  
**Created:** 2026-12-09  
**Branch:** `rails8-upgrade`  
**Scope:** Convert Sprockets manifests to Propshaft ES6 imports

---

## Objective

Convert the app from Sprockets asset pipeline to Rails 8 Propshaft. This means:
- Replace `//= require` directives with ES6 `import` statements
- Update manifest files to use modern JavaScript module syntax
- Ensure all JS/CSS dependencies load correctly
- Remove Sprockets from Gemfile (keep it removed)

---

## Files to Modify

### 1. `databases/app/assets/javascripts/interface.js` (PRIMARY)

**Current (Sprockets):**
```javascript
//= require jquery3
//= require rails-ujs
//= require activestorage
//= require multiselect/js/jquery.multi-select
//= require bootstrap/dist/js/bootstrap.bundle
//= require plugins/alerts 
//= require plugins/search_filter
//= require plugins/multi_selects
//= require plugins/off_canvas
//= require plugins/stat_csv_export
```

**Convert to (Propshaft imports):**
```javascript
// Rails core libraries
import '@rails/ujs';

// jQuery (from vendor or gem)
// Note: Rails doesn't include jQuery by default in Rails 8
// May need to handle this separately or use Bootstrap's JS directly

// Bootstrap (from node_modules via yarn)
import 'bootstrap';

// Local plugins
import './plugins/alerts.js';
import './plugins/search_filter.js';
import './plugins/multi_selects.js';
import './plugins/off_canvas.js';
import './plugins/stat_csv_export.js';
```

**Issues to solve:**
- `activestorage` - commented out in config, remove the require
- `jquery3` - check if still needed; Hiraku/Bootstrap may need jQuery
- `multiselect/js/jquery.multi-select` - verify this exists in node_modules
- All `.js` files must exist in `app/assets/javascripts/plugins/`

### 2. `databases/app/assets/javascripts/application.js` (PUBLIC)

**Check if it exists and convert similarly:**
```bash
cat databases/app/assets/javascripts/application.js
```

If it has Sprockets directives, convert using same pattern as interface.js.

### 3. `databases/Gemfile` (VERIFY)

**Confirm:**
- `sprockets-rails` is NOT listed (should be removed)
- `sassc-rails` IS listed (Propshaft needs this for SCSS)
- `jquery-rails` status (check if needed with Bootstrap 5)

---

## Steps to Execute

### 1. Identify all asset manifest files
```bash
find databases/app/assets/javascripts -name "*.js" -type f | head -20
grep -l "require\|require_tree" databases/app/assets/javascripts/*.js
```

### 2. Convert interface.js
- Replace all `//= require` with `import`
- Handle special cases (jquery3, activestorage, multiselect)
- Ensure all imported plugins are actual `.js` files

### 3. Check application.js (public layout)
```bash
cat databases/app/assets/javascripts/application.js
```
Convert if it also has Sprockets directives.

### 4. Verify Gemfile
- Confirm `sprockets-rails` is NOT present
- Confirm `sassc-rails` IS present
- Check `jquery-rails` - may not be needed with Bootstrap 5

### 5. Test the migration
```bash
cd /Users/tam0013/Documents/git/databases
docker compose down
docker compose build rails
docker compose up -d rails db elasticsearch
sleep 25
curl -s http://localhost:3000/admin | head -100
```

### 6. Report findings

Create: `/Users/tam0013/Documents/git/agent-tasks/projects/databases/tasks/completed/propshaft-asset-migration.md`

Include:
- Files converted (list each with before/after)
- Test result: Admin page loads? (HTTP 200 or error?)
- CSS/JS loading status
- Any errors from browser console or server logs
- Next steps recommendation

---

## Success Criteria

✅ No `//= require` or `//= require_tree` directives in `.js` files  
✅ interface.js uses only `import` statements  
✅ application.js (if exists) also converted  
✅ No Sprockets errors in logs  
✅ Admin page `/admin` loads without asset errors  
✅ CSS files load properly  
✅ JavaScript files load properly  

---

## References

- **Propshaft docs:** https://github.com/rails/propshaft
- **Rails 8 upgrade guide:** Asset pipeline is Propshaft by default
- **Current broken state:** `Sprockets::FileNotFound` errors
- **Goal:** Modernize to ES6 imports, Propshaft asset serving

---

## Notes for Qwen

- This is a straightforward conversion task
- Focus on getting admin page loading without errors
- If you encounter missing files or dependencies, report them
- Don't attempt to fix Hiraku/Bootstrap issues - just get assets loading
- Keep the layout CSS/grid fix intact (don't touch _layout.scss or _grid.scss)

**Stop after creating the report. Report any blockers but don't fix them without approval.**
