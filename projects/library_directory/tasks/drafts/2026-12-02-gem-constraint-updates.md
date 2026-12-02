---
status: draft
resume: false
priority: MEDIUM
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Task: Gem Constraint Updates Requiring Test Suite Verification

**Created:** 2026-12-02  
**Status:** draft  
**Resume:** Local implementation agent with repo access  
**System Domain:** library_directory dev environment  
**MVP Alignment:** Vulnerability remediation — update gem constraints to get security patches, requires full test suite verification
**Target Branch:** `develop` (deployed on `directorydev.lib.wvu.edu`). Verify the checked-out branch before implementation.

---

## Objective

Review proposed Gemfile constraint changes against the actual application branch, then split approved changes into independent, narrowly scoped implementation tasks. Do not apply all listed changes as one batch. The versions and constraints below are draft claims and must be verified against the current Gemfile, Gemfile.lock, and vendor release notes before approval.

### Gems Requiring Constraint Updates

| Gem | Current Version | Latest Available | Old Constraint | New Constraint | Risk Level |
|-----|----------------|-----------------|---------------|----------------|------------|
| puma | 6.4.3 | 8.1.4 | `~> 6.4.0` | `~> 8.0` | ⚠️ Medium |
| carrierwave | 2.2.7 | 3.1.4 | `~> 2.2` | `~> 3.1` | ⚠️ Medium |
| selenium-webdriver | 4.46.0 | 4.54.0 | `~> 4.4` | `>= 4.4` | 🟡 Low |
| coffee-rails | 4.2.2 | 5.0.0 | `~> 4.2` | `~> 5.0` | 🟡 Medium |
| font-awesome-sass | 5.15.1 | 6.7.2 | `>= 5.15.1, < 6.0` | `>= 5.15.1` | 🟡 Medium |
| spring-watcher-listen | 2.0.1 | 2.1.0 | `~> 2.0.0` | `~> 2.1` | 🟢 Low |

---

## Required Review Before Any Implementation

This draft combines multiple independent upgrades, including major-version changes with different compatibility risks. It is **not ready to dispatch as a single implementation task**.

- Separate Puma, CarrierWave, Font Awesome, Selenium, Spring Watcher, and Coffee Rails decisions.
- Puma 8 and CarrierWave 3 require individual compatibility review and focused tests.
- Font Awesome 5-to-6 is a UI migration, not merely a constraint relaxation; inventory icon usage and test affected pages.
- Selenium and Spring Watcher should be evaluated independently from production runtime dependencies.
- Coffee Rails appears in the version table but is omitted from the Gemfile edit list; decide whether it is in scope or remove it.
- Do not broaden Selenium's constraint to `>= 4.4` without an explicit upper-bound/compatibility rationale.
- Do not describe these upgrades as vulnerability remediation unless a specific advisory applies to the current version.

After review, create separate draft tasks for each approved change. Each task must state its own rollback considerations and focused verification, with a full RSpec run where appropriate.

## Implementation Steps

### Step 1 — Inspect and report only

Do not edit the Gemfile or run bundle updates under this combined draft. Verify the actual branch, Gemfile, Gemfile.lock, runtime configuration, and vendor compatibility notes. Produce a recommendation identifying which individual upgrade tasks should be created.

### Deferred implementation outline (for separate approved tasks)

### Step 1 — Update Gemfile Constraints

Edit `/Users/tam0013/Documents/git/library_directory/Gemfile`:

```ruby
# Before → After:
gem 'puma', '~> 6.4.0'          → gem 'puma', '~> 8.0'
gem 'carrierwave', '~> 2.2'      → gem 'carrierwave', '~> 3.1'
gem 'selenium-webdriver', '~> 4.4' → gem 'selenium-webdriver', '>= 4.4'
gem 'font-awesome-sass', '>= 5.15.1', '< 6.0' → gem 'font-awesome-sass', '>= 5.15.1'
gem 'spring-watcher-listen', '~> 2.0.0' → gem 'spring-watcher-listen', '~> 2.1'
```

**Note:** coffee-rails constraint update is optional — assess if FA6 migration justifies the change. If uncertain, defer this one.

### Step 2 — Run Bundle Install

```bash
cd /Users/tam0013/Documents/git/library_directory
bundle install
```

Verify Gemfile.lock updates correctly with no conflicts.

### Step 3 — Restart Containers

```bash
docker compose -f docker-compose.dev.yml restart rails
```

### Step 4 — Smoke Test

```bash
curl -s -o /dev/null -w "%{http_code}" http://localhost:3000
# Should return 200
```

### Step 5 — Run Full Test Suite

```bash
cd /Users/tam0013/Documents/git/library_directory
docker exec directory bundle exec rspec
```

### Step 6 — Manual Verification

- [ ] Login page loads correctly
- [ ] Search functionality works
- [ ] File uploads work (carrierwave test)
- [ ] UI renders correctly with font-awesome-sass changes (check for class name changes in FA5 → FA6)
- [ ] Feature tests pass (selenium-webdriver)

---

## Risk Assessment by Gem

### puma 6.4 → 8.0 (⚠️ Medium)
- Puma v7+ changed worker model (cluster mode is now default)
- May need to review `config/puma.rb` for compatibility
- Check for any custom worker lifecycle hooks

### carrierwave 2.2 → 3.1 (⚠️ Medium)
- v3 requires Ruby 3.0+ (we're on 3.3.5 — ✅ compatible)
- Upload behavior may have changed
- Review any custom uploaders for deprecation warnings

### selenium-webdriver 4.46 → 4.54 (🟡 Low)
- Same major version, feature tests must pass
- Check for any deprecated WebDriver API usage

### font-awesome-sass 5.x → 6.x (🟡 Medium)
- **FA6 has breaking CSS class changes** — icons renamed/removed
- Must review all views for icon class names
- Run `grep -r "fa-" app/views/` to find all icon usages
- Test every page that uses icons

### spring-watcher-listen 2.0 → 2.1 (🟢 Low)
- Minor patch within same major — low risk

---

## Verification Checklist

- [ ] Gemfile constraints updated
- [ ] `bundle install` completes without conflicts
- [ ] Gemfile.lock shows expected versions
- [ ] Rails container restarts cleanly (no startup errors)
- [ ] HTTP 200 on localhost:3000
- [ ] Database connection works
- [ ] Full RSpec suite passes
- [ ] Feature tests pass (Capybara/Selenium)
- [ ] File upload functionality verified
- [ ] UI icon rendering verified (font-awesome changes)
- [ ] Puma config reviewed for compatibility

---

## What This Does NOT Cover

- Rails 7 → 8 migration — separate project
- Elasticsearch 7 → 8 migration — separate project
- Rack 2 → 3 migration — separate project
- Production deployment — dev environment only

---

## Scope and Branch Guard

This is an inspection-only planning draft; no application files are authorized for modification. The current project record identifies `develop` as the active branch deployed at `directorydev.lib.wvu.edu`. Confirm the actual checkout and deployed commit before any future implementation. The production host is `directory.lib.wvu.edu` and is not a target for this development review.

## DRAFT STATUS NOTE

This is a **draft task**. It has NOT been reviewed or approved. Follow the standard workflow:
1. Commit this draft to `tasks/drafts/`
2. Send to web-based review agent for assessment
3. Wait for human approval before implementation

---

## Draft Review Checklist

- [x] YAML front matter added using the project task metadata convention
- [x] DRAFT STATUS NOTE included
- [x] Full task specification with all sections
- [ ] Candidate versions and constraints verified against the current application branch
- [x] Implementation steps are concrete and testable
- [ ] Individual risk assessments verified; combined task is not approved for implementation
- [x] Font Awesome 6 migration warning included

---

## Task Readiness Checklist

- [ ] Review agent assessment received
- [ ] Human approval granted
- [ ] Task moved to backlog/ or active/
- [ ] Implementation started from approved task file
