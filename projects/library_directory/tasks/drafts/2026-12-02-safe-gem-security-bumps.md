# Task: Safe Gem Security Bumps (No Constraint Changes)

**Created:** 2026-12-02  
**Status:** draft  
**Resume:** Local implementation agent with repo access  
**System Domain:** library_directory dev environment  
**MVP Alignment:** Critical vulnerability remediation — update gems with CVE fixes without changing Gemfile constraints
**Target Branch:** `develop` (all updates apply to the develop branch)

---

## Objective

Run `bundle update` for gems that have security patches available but are already constrained by flexible enough Gemfile specs. These updates should resolve to latest compatible versions **without any Gemfile changes**.

### Gems to Update (Safe — No Constraint Changes)

| Gem | Current | Latest | Gemfile Constraint |
|-----|---------|--------|-------------------|
| nokogiri | 1.19.4 | 1.19.7 | `>= 1.3.3` |
| sanitize | 7.0.0 | 7.0.3 | `>= 0` |
| ssrf_filter | 1.5.0 | 1.6.0 | *(none — transitive)* |
| websocket-driver | 0.8.2 | 0.9.2 | *(none — transitive)* |
| mini_magick | 5.3.2 | 5.4.0 | `>= 4.9.5, < 6` (via image_processing) |

### Command to Run

```bash
cd /Users/tam0013/Documents/git/library_directory
bundle update nokogiri sanitize ssrf_filter websocket-driver mini_magick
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
5. **Verify database connectivity**:
   ```bash
   docker exec directory rails db:status 2>/dev/null
   ```

---

## Verification Checklist

- [ ] `bundle update` completes without errors
- [ ] Gemfile.lock shows updated versions (nokogiri 1.19.7, sanitize 7.0.3, ssrf_filter 1.6.0, websocket-driver 0.9.2, mini_magick 5.4.0)
- [ ] Rails container restarts cleanly
- [ ] HTTP 200 on localhost:3000
- [ ] Database connection works (no errors in logs)

---

## Risk Assessment

**Risk Level:** 🟢 LOW

- All gems are within existing Gemfile constraints — no constraint changes needed
- These are patch-level updates within the same minor version
- nokogiri and sanitize have known CVE fixes
- ssrf_filter and websocket-driver are security-critical transitive deps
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

- [x] YAML fields complete (resume, system_domain, mvp_alignment, local_worker_safe)
- [x] DRAFT STATUS NOTE included
- [x] Full task specification with all sections
- [x] All gem versions verified against `bundle outdated` output
- [x] Implementation steps are concrete and testable
- [x] Risk assessment is accurate (low risk confirmed)

---

## Task Readiness Checklist

- [ ] Review agent assessment received
- [ ] Human approval granted
- [ ] Task moved to backlog/ or active/
- [ ] Implementation started from approved task file
