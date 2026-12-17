# Folklife Maintenance Backport Recommendations

**Last Updated:** 2026-12-17  
**Reference:** hydra_folklife on `maintenance/ruby-3.4-runtime-alignment` (HEAD: 0a1db28)  
**Analysis Period:** Dec 16–17, 2026

## Summary

The Folklife maintenance work includes critical runtime alignment for Ruby 3.4 and Fedora 7, infrastructure fixes, and dependency updates. This document classifies which changes should be backported to other WVU Hydra applications and in what sequence.

## Folklife Maintenance Commits Analyzed

| SHA | Message | Scope | Backport Applicability |
|---|---|---|---|
| **e809255** | Align Folklife runtime with Ruby 3.4 and Fedora 7 | Infrastructure: Dockerfile, docker-compose, Gemfile, Puma | Conditional: Ruby 3.4+/Fedora 7+ only |
| **10eab98** | Fix Docker Compose: fcrepo network for DNS resolution | Networking config | ✓ All apps (critical fix) |
| **ffa1a10** | Fix import infrastructure: control flow, missing methods | Import library, workflows | Folklife-pattern (generalizable) |
| **35eb8b8** | Remove deprecated version declarations from docker-compose | Compose cleanup | ✓ All apps (best practice) |
| **0a1db28** | Fix tombstone deletion: add Fedora credentials | Fedora 7+ operations | Fedora 7+ only |

## Backport Categories

### **Category 1: Immediate Backport (All Applications)**

These changes are low-risk, infrastructure-focused, and benefit all current applications regardless of version.

#### 1.1 Docker Compose Network Configuration (Commit 10eab98)

**What:** Add `fcrepo` service to `hydra` network bridge for DNS resolution.

**Current state:** ✓ All 28 evaluated applications already have correct configuration.

**Action:** None needed. No backport required.

---

#### 1.2 Remove Docker Compose Version Declarations (Commit 35eb8b8)

**What:** Remove top-level `version:` field from `docker-compose.yml`. Docker Compose 2.0+ ignores it and treats all files as "version 3" compatible.

**Current state:** Most applications still have version declarations (typically `version: "3.8"`).

**Files affected:** `docker-compose.dev.local.yml`, `docker-compose.prod.local.yml`

**Backport Priority:** HIGH (best practice, removes deprecated syntax)

**Complexity:** Very low (1–2 line deletions per file)

**Applications affected:** 25+ apps with version declarations

**Implementation:** Remove `version: "3.8"` or similar from top of compose files; apply uniformly across all Hydra apps.

**Testing:** Run `docker-compose config` to verify syntax validity.

---

### **Category 2: Ruby 3.4 Alignment (Applications with Ruby 3.4.x)**

These changes support upgrading from Ruby 3.3.x to 3.4.13 and address breaking changes (removed default gems).

#### 2.1 Dockerfile and System Dependencies (Commit e809255)

**What:**
- Base image: `ruby:3.3` → `ruby:3.4.13`
- Install `fiddle`, `base64`, `mutex_m` as explicit gems (no longer bundled with Ruby 3.4)
- Jemalloc: Hardened dynamic path detection (not x86_64-specific)
- ImageMagick: Dynamic policy discovery (handles multiple policy file formats)

**Files affected:** `Dockerfile`, `Dockerfile.dev`

**Backport Priority:** HIGH for Ruby 3.4+ applications

**Complexity:** Medium (requires Gemfile updates + Docker rebuilds)

**Applications affected:**
- **Ready now (3.4.13):** hydra-pec, hydra-wvcp, hydra-storer, hydra_strother
- **Patch needed (3.4.3):** hydra-gbe, hydra-holt, hydra-ptp, hydra-rahall, hydra-jerrywest, hydra-usswv, hydra_mspl, hydra_orcid
- **Minor upgrade needed (3.3.x):** 10+ applications

**Key code changes:**

```ruby
# Gemfile additions (Ruby 3.4+)
gem 'mutex_m'
gem 'base64'
gem 'fiddle'
```

```dockerfile
# Dockerfile changes
FROM ruby:3.4.13  # was 3.3.5 or 3.3.x

# Jemalloc hardening (dynamic discovery)
RUN find /usr -name "*jemalloc*" -type f | head -1 | xargs -I {} \
    ln -sf {} /usr/lib/x86_64-linux-gnu/libjemalloc.so || true

# ImageMagick policy handling
RUN update-alternatives --install /etc/ImageMagick-6/policy.xml \
    policy /usr/share/ImageMagick-6/policy-web.xml 100 || true
```

**Testing checklist:**
- [ ] Gemfile.lock resolves without conflicts
- [ ] Docker image builds successfully
- [ ] Application starts (bin/rails server)
- [ ] RSpec suite passes (or existing tests)
- [ ] ActiveFedora integration works (Fedora connectivity)
- [ ] Jemalloc loads correctly (`ruby -e "require 'fiddle'; ..."`))

**Implementation sequence:** Fedora 7 upgrade first (see Category 3); then Ruby 3.4 alignment.

---

#### 2.2 Puma Configuration (Commit e809255)

**What:** Ensure Puma is configured to use 3+ threads per process for optimal performance under Ruby 3.4.

**Files affected:** `config/puma.rb`

**Backport Priority:** MEDIUM (performance, not breaking)

**Complexity:** Low (config update)

**Current state:** Most applications have Puma configuration; verify thread counts.

**Key config:**
```ruby
# config/puma.rb
workers ENV.fetch("WEB_CONCURRENCY") { 1 }.to_i
threads_count = ENV.fetch("RAILS_MAX_THREADS") { 5 }.to_i
threads threads_count, threads_count
```

---

### **Category 3: Fedora 7 Upgrade (Applications with Fedora 6.4.0 or 6.5.1)**

These changes support upgrading from Fedora 6.4.0 to 7-tomcat10 and address breaking changes (authentication, tombstone deletion).

#### 3.1 Docker Compose: Fedora Image Update (Commit e809255)

**What:** Update Fedora image from `fcrepo/fcrepo:6.4.0` or `6.5.1` to `fcrepo/fcrepo:7-tomcat10`.

**Files affected:** `docker-compose.dev.local.yml`, `docker-compose.prod.local.yml`

**Backport Priority:** HIGH (necessary for maintenance support; breaking changes)

**Complexity:** Medium (image upgrade; requires testing)

**Applications affected:** 17 apps with Fedora 6.x

**Current state:**
- 4 apps already on 7-tomcat10 (reference)
- 4 apps on 6.5.1 (minor version)
- 13 apps on 6.4.0 (older)

**Breaking changes in Fedora 7:**
- Authentication: curl commands now require `-u fedoraAdmin:fedoraAdmin` (or configured credentials)
- Tombstone deletion: requires explicit deletion + credential passing
- LDP behavior: some subtle differences in resource state handling

**Key docker-compose change:**
```yaml
# Before
fcrepo:
  image: fcrepo/fcrepo:6.4.0

# After
fcrepo:
  image: fcrepo/fcrepo:7-tomcat10
```

**Testing checklist:**
- [ ] Fedora container starts and reports healthy
- [ ] ActiveFedora can connect and authenticate
- [ ] Import workflows work (control files, object ingest)
- [ ] Tombstone cleanup (if used) works with credentials
- [ ] Solr indexing triggered by Fedora events
- [ ] No data loss or index corruption

**Implementation sequence:** Coordinate with Solr 9.8.0 upgrade; both should be tested together.

---

#### 3.2 Solr Version Alignment (Commit e809255)

**What:** Update Solr image from `solr:9.5.0` to `solr:9.8.0` and ensure module loading for extraction/analysis-extras.

**Files affected:** `docker-compose.dev.local.yml`, `docker-compose.prod.local.yml`, `solr9-setup/` configuration

**Backport Priority:** HIGH (security patches, feature alignment)

**Complexity:** Low–Medium (image update; ensure modules load)

**Applications affected:** 16 apps with Solr 9.5.0

**Current state:**
- 4 apps already on 9.8.0 (reference)
- 16 apps on 9.5.0 (older)

**Key docker-compose change:**
```yaml
# Before
solr:
  image: solr:9.5.0

# After
solr:
  image: solr:9.8.0
  command: >
    bash -c "
    cp -r /opt/solr/modules/extraction/lib/* /opt/solr/server/solr-webapp/webapp/WEB-INF/lib/ &&
    cp -r /opt/solr/modules/analysis-extras/lib/* /opt/solr/server/solr-webapp/webapp/WEB-INF/lib/ &&
    sh /scripts/startup.sh hydra_dev"
```

**Testing checklist:**
- [ ] Solr container starts and reports healthy
- [ ] Solr core/collection loads
- [ ] Extract and analysis modules available (check Solr UI)
- [ ] Indexing works (ingest test objects)
- [ ] Search functionality unchanged
- [ ] No index corruption or stale data

---

#### 3.3 Fedora 7 Operations: Tombstone Deletion and Curl Auth (Commit 0a1db28)

**What:** Add authentication credentials to curl commands for Fedora 7; include timing fixes for tombstone cleanup.

**Files affected:** Library import scripts, any fedora-deletion operations (e.g., `hydra/lib/import_library.rb`)

**Backport Priority:** HIGH (Fedora 7 only; operations fail without this)

**Complexity:** Medium (requires audit of import workflows)

**Applications affected:** Any app doing bulk import or cleanup operations on Fedora 7

**Key code changes:**
```ruby
# Before (Fedora 6)
curl -X DELETE "#{FEDORA_URL}/rest/#{resource_path}"

# After (Fedora 7)
curl -u fedoraAdmin:fedoraAdmin -X DELETE "#{FEDORA_URL}/rest/#{resource_path}"
sleep(1)  # Ensure tombstone is created before attempting further operations
```

**Testing checklist:**
- [ ] Import workflows complete without 401/403 errors
- [ ] Objects created and indexed correctly
- [ ] Tombstone cleanup (if used) works without race conditions
- [ ] No orphaned fcrepo-home locks

---

### **Category 4: Postgres Version Alignment (Applications with Postgres 15 or older)**

#### 4.1 Postgres Version Update (Commit e809255)

**What:** Update Postgres image from `postgres:15-alpine` to `postgres:16-alpine`.

**Files affected:** `docker-compose.dev.local.yml`, `docker-compose.prod.local.yml`

**Backport Priority:** MEDIUM (security, performance; most apps already on 16)

**Complexity:** Low (image update; straightforward migration)

**Applications affected:** 2 apps with Postgres 15; most already on target

**Current state:**
- 21 apps already on 16-alpine (target)
- 2 apps on 15-alpine
- 7 apps unknown/incomplete data

**Key docker-compose change:**
```yaml
# Before
db:
  image: postgres:15-alpine

# After
db:
  image: postgres:16-alpine
```

**Testing checklist:**
- [ ] Database container starts
- [ ] Rails migrations run successfully
- [ ] No data loss or type incompatibilities
- [ ] ActiveRecord queries work correctly

---

### **Category 5: Import Infrastructure Pattern (Folklife-Specific, Generalizable)**

#### 5.1 Control File Workflow and Status Tracking (Commit ffa1a10)

**What:** Folklife implemented a robust import control-file workflow with status tracking:
- Input directory: `mfcs/`
- Processing directory: `in-progress/`
- Completion directories: `finished/`, `failed/`
- Status tracking and error logging

**Backport Priority:** LOW–MEDIUM (operational best practice; not all apps may need it)

**Complexity:** Medium–High (requires workflow refactoring)

**Applications affected:** Any app doing bulk imports (Folklife, ACDA Portal, others)

**Current state:** Folklife recently overhauled this; other apps may still use older patterns.

**Assessment:** This is a generalizable pattern but Folklife-specific in implementation. Recommend reviewing on a per-application basis; do not force uniformity. Link to Folklife's approach as a reference but allow application-specific adaptations.

---

### **Category 6: Investigation Required (Special Cases)**

#### 6.1 ACDA Portal (hydra_acda_portal)

**Status:** Unclear; uses Ruby 3.7 (non-standard); has distinct architecture (PostgreSQL, Bulkrax).

**Action:** Manual review needed to understand ACDA architecture and dependency constraints. Treat as distinct cohort from other Hydra Heads if infrastructure differs materially.

**Next step:** Schedule ACDA-specific inventory and backport assessment.

---

#### 6.2 hydra-rockefeller-1 (Experiment/Duplicate)

**Status:** Duplicate of hydra-rockefeller with significant local modifications; unclear purpose.

**Action:** Clarify with team whether this is an active experimental branch or archived work. If experimental, track separately; if archived, mark SKIP.

**Next step:** Determine retention/archive status.

---

## Recommended Backport Sequence

### **Phase 1: Foundation (Low Risk, Immediate)**

**Scope:** All applications; cleanup and best practices.

**Work:**
- Remove Docker Compose version declarations (all apps)
- Document remote update state

**Complexity:** Very Low  
**Duration:** 1–2 days  
**Testing:** Docker Compose syntax validation; no functional changes

**Success Criteria:** All compose files are consistent; no version declarations; docker-compose config runs without warnings.

---

### **Phase 2: Reference Application Validation (Medium Risk, 1–2 weeks)**

**Scope:** hydra-pec, hydra-wvcp, hydra-storer, hydra_strother (match reference).

**Work:**
- Verify these apps are truly in reference state
- Establish them as known-good baselines
- Document any divergences from Folklife reference
- Create formal task records

**Complexity:** Low–Medium  
**Duration:** 1 week  
**Testing:** Full RSpec suite; Fedora/Solr integration tests; import workflows

**Success Criteria:** 4 reference apps verified; test suites passing; documented as official baselines.

---

### **Phase 3: Patch Upgrades (Low–Medium Risk, 2–3 weeks)**

**Scope:** 4 apps with Ruby 3.4.3 or Fedora 6.5.1 (hydra-gbe, hydra-holt, hydra-ptp, hydra-rahall).

**Work:**
- Ruby 3.4.3 → 3.4.13 patch upgrade
- Fedora 6.5.1 → 7-tomcat10 upgrade
- Solr 9.5.0 → 9.8.0 upgrade
- Postgres 15 → 16 (if applicable)

**Complexity:** Medium  
**Duration:** 2–3 weeks  
**Testing:** Full test suite; Fedora/Solr integration; import workflows

**Success Criteria:** All 4 apps upgrade successfully; test suites pass; documented divergences from Folklife identified.

---

### **Phase 4: Minor Upgrades (Medium–High Risk, 4–6 weeks)**

**Scope:** 10+ apps with Ruby 3.3.x and/or Fedora 6.4.0 (hydra-archmoore, hydra-clarysville, hydra-iai, hydra-jerrywest, hydra-rockcards, hydra-rockefeller, hydra_fsoc, hydra_mcppc, hydra_rockefeller_ssci, hydra-usswv).

**Work:**
- Ruby 3.3.x → 3.4.13 minor upgrade
- Fedora 6.4.0 → 7-tomcat10 major upgrade
- Solr 9.5.0 → 9.8.0 upgrade
- Postgres upgrade (if applicable)

**Complexity:** High (Gemfile.lock audit required; Fedora breaking changes)  
**Duration:** 4–6 weeks  
**Testing:** Full test suite; Fedora/Solr integration; import workflows; data migration (if applicable)

**Success Criteria:** All 10+ apps upgrade; Gemfile.lock resolves; test suites pass; zero data loss; documented breaking changes addressed.

---

### **Phase 5: Investigation & Special Cases (Varies)**

**Scope:** hydra_acda_portal, hydra-rockefeller-1, apps with incomplete data.

**Work:**
- ACDA Portal: Architecture review; independent backport plan
- hydra-rockefeller-1: Clarify status; archive or formalize
- Incomplete-data apps: Fill in missing config information

**Complexity:** Varies  
**Duration:** 1–2 weeks  
**Testing:** Varies by application

**Success Criteria:** Clear decision on each special case; documented rationale.

---

## Decision Framework

**Backport vs. Defer:**

For each application, use this framework:

| Condition | Decision | Rationale |
|---|---|---|
| Ruby 3.4+ + Fedora 7+ + Test suite passing | Backport immediately | Low risk; aligns with reference |
| Ruby 3.4+ + Fedora 6.x | Backport in Phase 2–3 | Conditional; test Fedora 7 compatibility first |
| Ruby 3.3.x + Fedora 6.x | Backport in Phase 4 | Medium–High risk; requires Gemfile audit |
| Ruby 2.x EOL | Skip | Application is end-of-life; do not invest |
| Unclear infrastructure (ACDA, rockefeller-1) | Investigate | Determine architecture first |

**Local modifications (dirty working trees):**

Do NOT force backports to applications with heavy local modifications without understanding the local context first. Coordinate with application maintainers; pull requests and reviews are essential.

---

## Outstanding Questions for Review

1. **ACDA Portal independence:** Is hydra_acda_portal a distinct architecture (fully Bulkrax-based, no traditional Hydra Head operations)? Should it be tracked separately from other Hydra Heads?

2. **hydra-rockefeller-1 status:** Is this an active experimental branch or archived work? Should we maintain it or archive it?

3. **hydra_byrd deployment:** How is this application deployed? No docker-compose configuration found; is it used?

4. **hydra_mcppc and hydra_fsoc:** Why are these applications not on the latest Fedora/Solr? Are there known incompatibilities?

5. **Local modifications:** For 24 repositories with dirty working trees, should we capture a formal record of local changes before attempting backports?

6. **Testing infrastructure:** What is the standard test suite and integration test coverage expected for validating Fedora 7 + Solr 9.8.0 upgrades?

7. **Deployment coordination:** When applications are ready for backports, is there a deployment window or approval process?

---

## References

- **Folklife maintenance branch:** hydra_folklife on `maintenance/ruby-3.4-runtime-alignment`
- **Folklife key commits:** e809255, 10eab98, ffa1a10, 35eb8b8, 0a1db28
- **Repository inventory:** [REPOSITORY_INVENTORY.md](REPOSITORY_INVENTORY.md)
- **Remote state findings:** Verified 2026-12-17; hydra-pec, hydra-ptp, hydra-clarysville have remote updates available

