---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: library_directory full-stack modernization
mvp_alignment: Long-term — Align with modern WVU Libraries standards (Rails 8, PostgreSQL, Tailwind, Hotwire)
local_worker_safe: false
target_branch: develop
---

# Modernization Roadmap: Library Directory Stack Upgrade

**Filename:** `2026-12-02-MODERNIZATION-roadmap.md`  
**Created:** 2026-12-02  
**Reference:** [wvu-moonshot](https://github.com/wvulibraries/wvu-moonshot) — Modern WVU Libraries architecture

---

## Vision

Transform the Library Directory from a **legacy Rails 7 + MySQL 8 + jQuery/Slick stack** into a **modern Rails 8 + PostgreSQL 16 + Tailwind/Hotwire stack** aligned with current WVU Libraries standards and community best practices.

**Current State:**
- Rails 7.0.10
- MySQL 8
- jQuery + Slick Carousel
- Custom SCSS
- Aging asset pipeline
- Elasticsearch for search (may be simplified post-upgrade)

**Target State (wvu-moonshot as reference):**
- Rails 8.1+
- PostgreSQL 16
- Tailwind CSS 4
- Hotwire (Stimulus.js + Turbo)
- Minimal dependencies
- Modern frontend patterns

---

## Phased Approach

### Phase 1: Stabilize Current Stack (IN PROGRESS)
**Status:** Active  
**Timeline:** 2026-12 (current)  
**Goal:** Modernize dependencies on Rails 7 / Ruby 3.3 baseline

**Tasks:**
- ✅ Ruby 3.3.5 minor version fixes
- ✅ MySQL 8 minor patch
- ✅ JSON gem constraint (`< 2.10`)
- 🔲 Gem constraint updates (puma, carrierwave, selenium-webdriver, font-awesome-sass)
- 🔲 Safe gem security bumps (nokogiri, sanitize, ssrf_filter, websocket-driver)
- 🔲 Ruby 3.3.5 → 3.4.13 upgrade
- 🔲 Full test suite validation on Ruby 3.4

**Success Criteria:**
- All 41+ RSpec tests pass on Ruby 3.4
- No critical/high CVEs in dependencies
- Dev VM and local builds succeed consistently

---

### Phase 2: Frontend Modernization (FUTURE)
**Status:** Backlog  
**Timeline:** TBD (after Phase 1 complete)  
**Goal:** Replace legacy JavaScript/CSS with Tailwind + Hotwire

**Tasks (Draft):**
1. **Tailwind CSS Integration**
   - Install `tailwindcss-rails` gem
   - Migrate custom SCSS to Tailwind utilities
   - Remove font-awesome-sass, replace with Tailwind-compatible icons
   - Eliminate Slick Carousel, use native HTML/CSS carousel

2. **Hotwire Frontend Replacement**
   - Install `hotwire-rails` (Stimulus + Turbo)
   - Migrate jQuery event handlers to Stimulus controllers
   - Convert server-side page renders to Turbo streams where applicable
   - Maintain current UX, improve performance via native replacement

3. **Asset Pipeline Simplification**
   - Remove legacy `sprockets-rails` complexity
   - Simplify `app/assets/stylesheets/application.scss`
   - Move to simpler CSS import patterns

**Success Criteria:**
- All pages render with Tailwind styling
- Existing JavaScript behavior preserved via Stimulus controllers
- Zero visual regressions
- All tests pass

---

### Phase 3: Rails & Database Upgrade (FUTURE)
**Status:** Backlog  
**Timeline:** TBD (after Phase 2 complete)  
**Goal:** Upgrade to Rails 8 + PostgreSQL

**High-Level Tasks (Draft):**
1. **Rails 7 → 8 Upgrade**
   - Follow official Rails upgrade guide
   - Update Gemfile constraints
   - Validate all tests pass
   - Update configuration files (config/application.rb, etc.)

2. **MySQL → PostgreSQL Migration**
   - Create PostgreSQL 16 database schema
   - Migrate data from MySQL
   - Update database.yml configuration
   - Validate data integrity
   - Deprecate MySQL connection

3. **Dependency Review**
   - Audit all gems for Rails 8 compatibility
   - Remove deprecated gems (if any)
   - Update to latest compatible versions

4. **Testing & QA**
   - Full RSpec test suite pass
   - Capybara feature tests on new stack
   - Manual smoke testing of key workflows

**Success Criteria:**
- Rails 8.1+ running
- PostgreSQL 16 as primary database
- Zero data loss
- All tests pass
- Dev/prod environments synced

---

### Phase 4: Optional - Architectural Simplification (FUTURE)
**Status:** Backlog  
**Timeline:** TBD (pending Phase 3 results)  
**Goal:** Evaluate & potentially remove Elasticsearch complexity

**Investigation Needed:**
- Is Elasticsearch necessary for current search patterns?
- Could PostgreSQL full-text search + Postgres JSON operators replace it?
- Performance impact of PostgreSQL-only approach?
- Maintenance/complexity reduction achieved?

**Decision Point:**
- If Elasticsearch is essential → keep it, but update to modern version
- If PostgreSQL can handle search → remove Elasticsearch, simplify architecture

---

## Detailed Task Breakdown

Each phase will have dedicated task files in `agent-tasks/projects/library_directory/tasks/` with:
- Specific implementation steps
- File-by-file changes required
- Testing requirements
- Rollback procedures
- Risk assessment

**Current phase tasks location:**
```
/Users/tam0013/Documents/git/agent-tasks/projects/library_directory/tasks/
├── backlog/
│   ├── 2026-12-02-gem-constraint-updates.md
│   ├── 2026-12-02-safe-gem-security-bumps.md
│   └── 2026-12-02-RUBY-UPGRADE-ruby-3.3-to-3.4.md
├── active/
└── completed/
```

---

## Reference Architecture

**wvu-moonshot** (GitHub: [wvulibraries/wvu-moonshot](https://github.com/wvulibraries/wvu-moonshot))

Modern production-ready Rails app demonstrating:
- Rails 8.1.3 + PostgreSQL 16
- Tailwind CSS 4 + Stimulus.js + Turbo
- 41/41 RSpec tests passing
- Minimal dependencies
- Fast, maintainable codebase

**Study this codebase when:**
- Planning Phase 2 (Tailwind + Hotwire integration)
- Planning Phase 3 (Rails 8 migration)
- Evaluating architectural patterns

---

## Documentation

**Public Docs:** [docs/wiki/architecture.md](../../../docs/wiki/architecture.md#modernization-roadmap)

The modernization roadmap is documented in the project wiki under "Modernization Roadmap" section. This living document will be updated as phases progress.

---

## Success Metrics

| Phase | Metric | Target |
|-------|--------|--------|
| 1 | Test Pass Rate | 100% on Ruby 3.4 |
| 1 | Critical CVEs | 0 |
| 2 | CSS Coverage | 100% Tailwind |
| 2 | JavaScript Controllers | Stimulus via Hotwire |
| 3 | Test Pass Rate | 100% on Rails 8 |
| 3 | Data Integrity | 100% (no loss) |
| 4 | Performance Impact | TBD (Phase 3 results) |

---

## Maintenance Notes

- **Update this roadmap** as phases complete; move tasks to `completed/`
- **Link PR/commit hashes** when phase tasks are merged
- **Document blockers** in session notes if encountered
- **Review wvu-moonshot** regularly for best-practice updates

---

## Questions?

Refer to:
- [Architecture Wiki](../../../docs/wiki/architecture.md) — Current + target stack overview
- [Getting Started](../../../docs/wiki/getting-started.md) — Dev environment setup
- wvu-moonshot repository — Modern reference implementation
