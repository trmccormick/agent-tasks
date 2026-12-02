# Gem Audit — Needs Review

**Date:** 2026-12-02  
**Source:** `bundle outdated` output from running container (`directory`)  
**Branch:** `feature/dev-environment-updates`

---

## 🔴 CRITICAL — Security Fixes (Update Immediately)

These gems have known CVEs or security fixes in newer versions. Update ASAP.

| Gem | Current | Latest | Constraint in Gemfile | Risk |
|-----|---------|--------|----------------------|------|
| **nokogiri** | 1.19.4 | **1.19.7** | `>= 1.3.3` | ✅ Safe — same minor, CVE fixes included |
| **sanitize** | 7.0.0 | **7.0.3** | `>= 0` | ✅ Safe — XSS sanitization fixes |
| **ssrf_filter** | 1.5.0 | **1.6.0** | *(none)* | ✅ Safe — SSRF protection fix |
| **websocket-driver** | 0.8.2 | **0.9.2** | *(none)* | ✅ Safe — WebSocket security fix |

---

## 🟡 MODERATE — Constraint Updates (Need Testing)

These gems have newer versions available but the Gemfile constraint blocks them. Updating requires a constraint change + test run.

| Gem | Current | Latest | Constraint in Gemfile | New Constraint | Risk Level |
|-----|---------|--------|----------------------|----------------|------------|
| **puma** | 6.4.3 | **8.1.4** | `~> 6.4.0` | `~> 8.0` | ⚠️ Medium — Puma v7+ changed worker model, config may need review |
| **carrierwave** | 2.2.7 | **3.1.4** | `~> 2.2` | `~> 3.1` | ⚠️ Medium — v3 dropped Ruby < 3.0, upload behavior changes possible |
| **selenium-webdriver** | 4.46.0 | **4.54.0** | `~> 4.4` | `>= 4.4` | 🟢 Low — same major, feature tests needed |
| **coffee-rails** | 4.2.2 | **5.0.0** | `~> 4.2` | `~> 5.0` | 🟡 Medium — check asset pipeline compatibility |
| **font-awesome-sass** | 5.15.1 | **6.7.2** | `< 6.0` | remove upper bound | 🟡 Medium — FA6 has CSS class changes, review UI |
| **spring-watcher-listen** | 2.0.1 | **2.1.0** | `~> 2.0.0` | `~> 2.1` | 🟢 Low — minor patch within same major |

---

## 🟢 LOW PRIORITY — Dev/Test Only (Update When Convenient)

These are development or test gems with newer versions available. No production impact.

| Gem | Current | Latest | Constraint in Gemfile |
|-----|---------|--------|----------------------|
| bootsnap | 1.24.6 | 1.26.2 | `>= 1.4.2` |
| bullet | 8.1.3 | 8.3.1 | *(none)* |
| mini_magick | 5.3.2 | 5.4.0 | *(none)* |
| simplecov | 1.0.2 | 1.3.2 | *(none)* |
| faker | — | latest | *(none)* |

---

## ❌ MAJOR VERSION UPGRADES (Defer — Requires Full Migration Plan)

These are major version jumps that should NOT be done without a dedicated migration effort.

| Gem | Current | Latest | Why Defer |
|-----|---------|--------|-----------|
| **rails** | 7.0.10 | **8.1.4.1** | Requires Ruby 3.2+, full config rewrite, all gems must be Rails 8 compatible |
| **rspec-rails** | 7.1.1 | **8.1.0** | Major version — check Rails 7 compat before updating |
| **shoulda-matchers** | 4.5.1 | **8.0.1** | Major version — likely API changes in matchers |
| **elasticsearch-model/rails** | 7.x | **8.0.1** | ES client v8 has breaking API changes, requires index migration |
| **rack** | 2.2.23 | **3.2.9** | Rack 3 has breaking middleware/session API changes |
| **json** | 2.21.1 | **3.2.0** | Major version — check for JSON API usage in codebase |

---

## Transitive Dependencies with Security Relevance

These are not directly in the Gemfile but are pulled in by gems that are:

| Gem | Current | Latest | Pulled By | Notes |
|-----|---------|--------|-----------|-------|
| addressable | 2.9.0 | 2.10.0 | capybara, carrierwave, rack-cas | Update when carrierwave updates |
| public_suffix | 7.0.5 | 7.1.0 | validate_url | Update when carrierwave updates |
| loofah | 2.25.2 | 2.25.3 | rails-html-sanitizer | Update when Rails updates (or bump directly) |
| rubyzip | 3.4.1 | 3.7.1 | selenium-webdriver | Update when selenium updates |
| bigdecimal | 3.3.1 | 4.1.3 | mysql2 | Update when mysql2 updates |

---

## Action Summary

### Do Now (Safe — No Constraint Changes)
- `bundle update nokogiri sanitize ssrf_filter websocket-driver mini_magick`
- These will resolve to latest compatible versions automatically

### Do Next (Constraint Updates + Test Run)
- Draft task file for each constraint change group
- Run full test suite after each group
- Review UI if font-awesome-sass is updated

### Defer (Major Version Migrations)
- Rails 7 → 8: Plan as separate project
- Elasticsearch 7 → 8: Plan as separate project  
- Rack 2 → 3: Requires middleware review
