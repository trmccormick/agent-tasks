---
status: draft
resume: false
priority: MEDIUM
type: maintenance
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Task: Safe Gem Security Bumps (No Constraint Changes)

**Created:** 2026-12-02  
**Status:** draft  
**Resume:** Local implementation agent with repo access  
**System Domain:** library_directory dev environment  
**MVP Alignment:** Critical vulnerability remediation — update gems with CVE fixes without changing Gemfile constraints
**Target Branch:** `develop` (deployed on `directorydev.lib.wvu.edu`). Verify the checked-out branch before implementation.

---

## Objective

Run `bundle update` for gems that have security patches available but are already constrained by flexible enough Gemfile specs. These updates should resolve to compatible versions **without any Gemfile changes**. The listed versions are candidate targets from the draft, not verified current targets; the implementation agent must inspect the checked-out branch's Gemfile.lock and current vendor advisories before changing dependencies.

### Gems to Update (Safe — No Constraint Changes)

| Gem | Current | Latest | Gemfile Constraint |
|-----|---------|--------|-------------------|
| nokogiri | 1.19.4 | 1.19.7 | `>= 1.3.3` |
| sanitize | 7.0.0 | 7.0.3 | `>= 0` |
| ssrf_filter | 1.5.0 | 1.6.0 | *(none — transitive)* |
| websocket-driver | 0.8.2 | 0.9.2 | *(none — transitive)* |
| mini_magick | 5.3.2 | 5.4.0 | `>= 4.9.5, < 6` (via image_processing) |

### Pre-implementation checks

- Confirm the target branch with the project owner and inspect the actual Gemfile and Gemfile.lock.
- Verify each proposed version is still available and compatible with the current Gemfile constraints.
- Identify the specific CVE or vendor advisory for every gem described as a security fix. Do not label a version bump security-related without a supporting advisory.
- If the lockfile or constraints differ from this draft, stop and report the discrepancy rather than forcing the listed versions.

### Command to Run

```bash
cd /Users/tam0013/Documents/git/library_directory
bundle update nokogiri sanitize ssrf_filter websocket-driver mini_magick
# Then inspect the COMPLETE Gemfile.lock diff, including transitive dependency changes.
```

---

## Implementation Steps

1. **Run the bundle update command** in the workspace root
2. **Verify Gemfile.lock updated correctly** — check that versions match latest
3. **Restart Docker containers** to pick up new gems:
   ```bash
   docker compose -f docker-compose.dev.yml restart rails
   ```
4. **Quick smoke test** — verify app loads:
   ```bash
   curl -s -o /dev/null -w "%{http_code}" http://localhost:3000
   # Should return 200
   ```
5. **Run the full RSpec suite** (not just an HTTP smoke test):
   ```bash
   docker exec directory bundle exec rspec
   ```
6. **Verify database connectivity**:
   ```bash
   docker exec directory rails db:status 2>/dev/null
   ```

---

## Verification Checklist

- [ ] `bundle update` completes without errors
- [ ] Actual resolved versions are recorded from Gemfile.lock (do not assume the candidate versions in this draft remain current)
- [ ] Full Gemfile.lock diff reviewed, including transitive changes
- [ ] CVE/vendor advisory references recorded for each claimed security fix
- [ ] Rails container restarts cleanly
- [ ] HTTP 200 on localhost:3000
- [ ] Database connection works (no errors in logs)
- [ ] Full RSpec suite passes

---

## Risk Assessment

**Risk Level:** 🟢 LOW

- All gems are within existing Gemfile constraints — no constraint changes needed
- These are patch-level updates within the same minor version
- The draft's CVE claims for nokogiri and sanitize must be matched to current vendor advisories before implementation.
- Do not classify ssrf_filter or websocket-driver as security-critical without a specific advisory relevant to the resolved versions.
- mini_magick is a minor patch (5.3 → 5.4)

---

## What This Does NOT Cover

- Constraint updates (puma, carrierwave, selenium-webdriver, etc.) — see separate task
- Major version migrations (Rails 8, Elasticsearch 8, Rack 3) — deferred
- Production deployment — this is dev environment only

---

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
- [ ] Candidate gem versions and advisories re-verified against the current application branch before approval
- [x] Implementation steps are concrete and testable
- [ ] Risk assessment reviewed against actual dependency and application impact

---

## Task Readiness Checklist

- [ ] Review agent assessment received
- [ ] Human approval granted
- [ ] Task moved to backlog/ or active/
- [ ] Implementation started from approved task file
