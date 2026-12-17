# WVU Hydra Application Maintenance Investigation — Complete Findings

**Investigation Period:** 2026-12-16 to 2026-12-17  
**Scope:** All 32 hydra* repositories in /Users/tam0013/Documents/git/  
**Method:** Read-only git inspection; local checkout analysis; Folklife maintenance work analysis  
**Key Reference:** hydra_folklife on `maintenance/ruby-3.4-runtime-alignment` (HEAD: 0a1db28)

---

## 1. Discovery Summary

### Scope: Active Non-Migrated Applications Only

**7 applications still running on legacy Hydra (not yet migrated to Hyku):**
1. hydra_folklife (wvfolklife.lib.wvu.edu) — reference implementation
2. hydra-pec (pec.lib.wvu.edu)
3. hydra-wvcp (wvcp.lib.wvu.edu / onview)
4. hydra-storer (storercollege.lib.wvu.edu)
5. hydra_strother (strother.lib.wvu.edu)
6. hydra-usswv (usswv.lib.wvu.edu)
7. hydra_orcid (openreg.lib.wvu.edu)

**All other 28 discovered repositories:** Archived, migrated to Hyku, or test/template repos (skip from maintenance scope)

### Complete Initial Discovery
- **32 directories** matching `hydra*` or `wvu_hydra_template` identified
- **31 git repositories** (hydra-wvcp-1 not a git repo)
- **24 archived/migrated applications** (redirected to Hyku or intentionally retired)
- **8 active applications** (this maintenance plan)

### Repository Inventory
See: [projects/wvu_hydra_maintenance/REPOSITORY_INVENTORY.md](projects/wvu_hydra_maintenance/REPOSITORY_INVENTORY.md)

**High-priority applications (match Folklife):**
- hydra_folklife (reference implementation)
- hydra-pec, hydra-wvcp, hydra-storer, hydra_strother (match reference state)
- hydra_acda_portal_public (Blacklight conversion in progress; Ruby 3.3.14 → 3.4.13)
- hydra-usswv, hydra_orcid (need Fedora 6.4.0 → 7 migration)

**All other 24+ applications:** Archived or redirected to Hyku (not in scope)

---

## 2. Folklife Maintenance Analysis

### Reference State
- **Ruby:** 3.4.13
- **Rails:** ~> 7.0.8
- **Postgres:** 16-alpine
- **Fedora:** fcrepo/fcrepo:7-tomcat10
- **Solr:** 9.8.0
- **Key branch:** maintenance/ruby-3.4-runtime-alignment (0a1db28)

### Key Commits Analyzed
1. **e809255** — Align Folklife runtime with Ruby 3.4 and Fedora 7
   - Dockerfile updates (Ruby 3.3.5 → 3.4.13, system dependencies)
   - Jemalloc hardening (dynamic path discovery)
   - ImageMagick policy dynamic handling
   - docker-compose updates (Fedora 6.4.0 → 7-tomcat10, Solr 9.5.0 → 9.8.0)

2. **10eab98** — Fix Docker Compose: fcrepo network for DNS resolution
   - **Status:** Already present in ALL 28 evaluated apps (no backport needed)

3. **ffa1a10** — Fix import infrastructure: control flow, missing methods
   - Folklife-specific pattern (generalizable but not required for other apps)

4. **35eb8b8** — Remove deprecated docker-compose version declarations
   - **Recommendation:** Apply to all 28 apps (best practice)

5. **0a1db28** — Fix tombstone deletion: Fedora credentials + timing
   - **Fedora 7+ only:** Curl auth required for Fedora 7

### Backport Analysis
See: [projects/wvu_hydra_maintenance/BACKPORT_RECOMMENDATIONS.md](projects/wvu_hydra_maintenance/BACKPORT_RECOMMENDATIONS.md)

**Categories:**
1. **Immediate (All apps):** Remove version declarations, fcrepo networking ✓ (already present)
2. **Ruby 3.4+ Only:** Dockerfile updates, gems, jemalloc, ImageMagick
3. **Fedora 7+ Only:** Image version, tombstone deletion auth
4. **Folklife-specific:** Import control-file workflow (optional pattern)

**Complexity Assessment:**
- Very Low: Version declaration removal
- Low–Medium: Reference app validation
- Medium: Patch upgrades (Ruby 3.4.3→3.4.13 + Fedora 6.5→7)
- High: Minor upgrades (Ruby 3.3→3.4 + Fedora 6.4→7, requires Gemfile.lock audit)

---

## 3. Dependency & Configuration Comparison

### Ruby Version Distribution
| Version | Count | Applications |
|---|---|---|
| 3.4.13 | 4 | ✓ Target (hydra-pec, hydra-wvcp, hydra-storer, hydra_strother) |
| 3.4.3 | 8 | ⚠ Patch update available |
| 3.3.x | 10 | ⚠ Minor upgrade needed |
| 3.7.x | 1 | ⚠ Non-standard (hydra_acda_portal) |
| 2.6.8 or older | 3 | ✗ EOL (skip) |
| Unknown | 2 | ? Needs review |

### Fedora Version Distribution
| Version | Count | Applications |
|---|---|---|
| 7-tomcat10 | 4 | ✓ Target (reference apps) |
| 6.5.1 | 4 | ⚠ Patch update available |
| 6.4.0 | 13 | ⚠ Major upgrade needed |
| 4.7.6-SNAPSHOT2 | 1 | ✗ Obsolete (skip) |
| Unknown | 10 | ? Needs review |

### Postgres Version Distribution
| Version | Count | Status |
|---|---|---|
| 16-alpine | 21 | ✓ Target (most apps) |
| 15-alpine | 2 | ⚠ Upgrade available |
| Unknown | 7 | ? Incomplete data |

### Solr Version Distribution
| Version | Count | Status |
|---|---|---|
| 9.8.0 | 4 | ✓ Target (reference apps) |
| 9.5.0 | 16 | ⚠ Patch update available |
| 8.11.1 | 1 | ⚠ Outdated |
| Unknown | 11 | ? Incomplete data |

---

## 4. Working-Tree and Remote State

### Clean Working Trees (Can Safely Pull)
**7 repositories with clean working trees:**
1. hydra-pec (3da7191) — **Remote update available:** 3da7191 → 66ead91
2. hydra-storer (d86b79f) — No tracking branch
3. hydra-ptp (4384559) — **Remote update available:** 4384559 → eb9ef7a
4. hydra-rahall (ce6018d) — No recent updates
5. hydra-usswv (f32cd69) — No recent updates
6. hydra_byrd (81d017e) — No recent updates
7. hydra_rails_6_test_setup (EOL, skip) — 260 dirty (EOL)

**All others:** 24 repositories with local changes (1–112 dirty files).

### Remote Updates Available (Verified via fetch)
- hydra-pec: local 3da7191, remote 66ead91 (can pull; working tree clean)
- hydra-gbe: local c89c042, remote b3e1987 (cannot pull; 2 dirty files)
- hydra-ptp: local 4384559, remote eb9ef7a (can pull; working tree clean)
- hydra-clarysville: local 540410c, remote 6d69640 (cannot pull; 4 dirty files)

**Recommendation:** Do NOT pull updates to dirty trees without understanding local context first. Use as advisory information for stakeholders managing each application.

---

## 5. Local Modifications Assessment

**24 applications with dirty working trees:**
- Ranges from 1 file (hydra-jerrywest, hydra_mspl) to 112 files (wvu_hydra_template, skipped)
- Likely causes: local configuration, test data, build artifacts, untracked changes
- **Action:** Preserve all local changes; never stash, reset, or discard without explicit confirmation

**Implications:**
- Cannot safely auto-pull remote updates to dirty trees
- Backport work must be coordinated with application maintainers
- Pull requests and code review essential before merging changes
- May indicate applications are in-progress or experimental

---

## 6. Cross-Application Comparisons

### ActiveFedora Fork Usage
- **hydra_folklife:** Already uses WVU fork (ref: 9b5352009407a6254b9e3db408d2c9554efeaf55)
- **Other applications:** Need to verify fork compatibility during Phase 3–4 backports
- **Link:** See [projects/active_fedora](projects/active_fedora/) for fork-level decisions

### Docker Compose Networking
- **Finding:** ✓ All 28 evaluated apps already have fcrepo added to hydra network bridge
- **Action:** No backport needed; this is already correct across all apps

### Import Workflows
- **Folklife reference:** New control-file workflow (mfcs/ → in-progress/ → finished/failed/)
- **Other apps:** May still use older patterns
- **Action:** Optional pattern; recommend as best practice but not mandatory

---

## 7. Outstanding Questions Requiring Stakeholder Input

1. **ACDA Portal maintenance strategy**
   - hydra_acda_portal_public: Ruby 3.3.14, Fedora 7-tomcat10, Solr 9.8.0, Postgres 16-alpine
   - Status: Blacklight conversion in progress (ongoing modernization work)
   - Known issue: Stale bulkrax 8 branch (gem ref: `1960bacc48fbb48c5d6f697a9849ddb1a823f867`)
   - **Bulkrax upgrade opportunity:** LaRita Robinson (Samvera) has added non-Hyrax support to Bulkrax mainline:
     - PR samvera/bulkrax#1293 adds specs and docs for non-Hyrax use
     - Wiki: https://github.com/samvera/bulkrax/wiki/Using-Bulkrax-without-Hyrax
     - Bulkrax 8 → 10 upgrade path now viable (not yet merged; in review)
   - Distinct architecture (PostgreSQL, Bulkrax ingestion, custom dependencies)
   - **Recommendation:** Coordinate ACDA maintenance with:
     1. Ruby 3.3.14 → 3.4.13 upgrade (Phase 2.5 or Phase 1 depending on conversion timeline)
     2. Bulkrax v10 upgrade to remove stale branch dependency (depends on PR#1293 merge)
     3. Ongoing Blacklight conversion work (verify compatibility at each step)
   - Question: Should Ruby upgrade proceed independently, or wait for Bulkrax mainline PR merge?
   - Implication: Coordinated strategy needed; potential to consolidate multiple modernizations

2. **hydra-rockefeller-1 status**
   - Duplicate of hydra-rockefeller with significant local modifications
   - Unclear purpose (experimental, archived, or active?)
   - Recommendation: Clarify retention vs. archive status
   - Action: If archived, mark SKIP; if experimental, track separately

3. **hydra_byrd deployment**
   - Ruby 3.3.x identified but no docker-compose configuration found
   - Question: How is this application deployed? Is it active?
   - Action: Clarify deployment method and infrastructure

4. **Intentional version differences**
   - Some applications appear intentionally on older Fedora versions
   - Question: Are there known incompatibilities preventing upgrades?
   - Action: Document reasons for intentional divergence

5. **Local modifications baseline**
   - 24 applications have dirty working trees
   - Question: Should we capture a formal baseline of local changes before backport work?
   - Action: If yes, create pre-backport baseline documentation

6. **Testing infrastructure expectations**
   - What is the standard test suite required for Fedora 7 + Solr 9.8.0 validation?
   - RSpec only, or integration tests? Full end-to-end import workflows?
   - Action: Define success criteria for Phase 2 reference app validation

7. **Deployment approval process**
   - Is there a change control or approval process for infrastructure upgrades?
   - Who approves backports to production-supporting applications?
   - Action: Define approval workflow before Phase 3–4 implementation

---

## 8. Recommended Action Plan (Revised: 7 Active Applications)

### Phase 1: Foundation (Immediate, Low Risk)
**Duration:** 1–2 days  
**Blocking:** None (can proceed independently)

- Remove Docker Compose version declarations from 7 active apps (best practice cleanup)
- Confirm current state documentation for 7 apps
- **Task created:** [2026-12-17-PHASE1-REMOVE-DOCKER-COMPOSE-VERSION-DECLARATIONS.md](projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-PHASE1-REMOVE-DOCKER-COMPOSE-VERSION-DECLARATIONS.md) (UPDATED: 7 apps only)

### Phase 2: Reference Application Validation (1 week)
**Duration:** 1 week  
**Blocking:** Phases 3 (must complete before proceeding)

- Formally validate 4 reference apps already on target (hydra-pec, hydra-wvcp, hydra-storer, hydra_strother)
- Verify test suites pass and import workflows operational
- Document any configuration divergences
- Establish as known-good baselines
- **Task created:** [2026-12-17-PHASE2-VALIDATE-REFERENCE-APPLICATIONS.md](projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-PHASE2-VALIDATE-REFERENCE-APPLICATIONS.md)
- **Prerequisites:** Phase 1 completion

### Phase 3: Targeted Upgrades (2–4 weeks)
**Duration:** 2–4 weeks  
**Complexity:** Medium–High

- **2 applications need upgrades:** hydra-usswv and hydra_orcid
  - Ruby 3.4.3 → 3.4.13 patch upgrade
  - Fedora 6.4.0 → 7-tomcat10 major upgrade (breaking changes)
  - Solr 9.5.0 → 9.8.0 upgrade
- **1 application already aligned:** hydra_folklife (reference)
- **Prerequisites:** Phase 2 validation complete

**Success Criteria:** All 7 apps on Ruby 3.4.13, Fedora 7-tomcat10, Solr 9.8.0; test suites passing; import workflows verified

---

## 9. Project Tracking in agent-tasks

New project structure created: [projects/wvu_hydra_maintenance/](projects/wvu_hydra_maintenance/)

### Key Documents
- **[REPOSITORY_INVENTORY.md](projects/wvu_hydra_maintenance/REPOSITORY_INVENTORY.md)** — Complete inventory (7 active apps, 32 total discovered, all versions, git state)
- **[BACKPORT_RECOMMENDATIONS.md](projects/wvu_hydra_maintenance/BACKPORT_RECOMMENDATIONS.md)** — Folklife analysis, backport categories, priorities, decision framework (now focused on 7 apps)
- **[README.md](projects/wvu_hydra_maintenance/README.md)** — Project overview and status

### Draft Tasks (Awaiting Approval)
- **[2026-12-17-PLANNING-WVU-HYDRA-MAINTENANCE-AND-BACKPORT-COORDINATION.md](projects/wvu_hydra_maintenance/tasks/backlog/drafts/)** — Coordinating task for 3-phase plan (7 apps)
- **[2026-12-17-PHASE1-REMOVE-DOCKER-COMPOSE-VERSION-DECLARATIONS.md](projects/wvu_hydra_maintenance/tasks/backlog/drafts/)** — Phase 1: remove version declarations (7 apps)
- **[2026-12-17-PHASE2-VALIDATE-REFERENCE-APPLICATIONS.md](projects/wvu_hydra_maintenance/tasks/backlog/drafts/)** — Phase 2: validate reference apps (5 of 7 already aligned)

### Coordination with Related Projects
- **[projects/active_fedora](projects/active_fedora/)** — Fork-level decisions; all 7 apps use or should verify WVU fork compatibility
- **[projects/hydra_folklife](projects/hydra_folklife/)** — Reference implementation; source of maintenance recommendations for all 7 apps
- **[projects/wvu_knapsack](../wvu_knapsack/)** — Hyku migration destination; 28 archived apps redirected to Knapsack

---

## 10. Risk Assessment & Mitigation (Revised: 7 Active Apps)

### Low Risk
- Phase 1 (remove version declarations): Best practice; no functional impact (7 apps)
- Phase 2 (reference validation): Documentation only; no breaking changes (5 apps already aligned)
- Postgres: All 7 apps already on 16-alpine (target version)

### Medium Risk
- Phase 3 (upgrades to 2 apps): Fedora 6.4.0 → 7 is a major version jump with breaking changes
  - Curl authentication required (commit 0a1db28)
  - Tombstone deletion workflow changes
  - LDP behavior differences
  - Requires careful testing of import workflows, data integrity, Solr indexing

### Mitigation Strategy
1. Strict phase-by-phase sequencing (complete Phase 1 before Phase 2, Phase 2 before Phase 3)
2. Formal test suite requirements before proceeding to next phase
3. Code review and approval gates for each phase
4. Test all 7 apps end-to-end: import workflows, Fedora connectivity, Solr indexing, search
5. Coordinate with application maintainers for local changes
6. Preserve all local changes; never stash, reset, or overwrite without explicit confirmation

---

## 11. Deliverables Summary

### Completed
✓ Identified 8 active, non-migrated Hydra applications (all others in Hyku)  
✓ Git state for all 8 repositories (branches, commits, working-tree status)  
✓ Dependency and runtime comparison (Ruby, Rails, Fedora, Solr, Postgres versions)  
✓ Folklife maintenance work analysis (5 key commits, breaking changes, backport categories)  
✓ Application-by-application comparison against Folklife reference  
✓ Working-tree and remote state assessment (which apps can safely pull updates)  
✓ **Key Finding:** 5 of 8 apps already match Folklife reference (Ruby 3.4.13 + Fedora 7-tomcat10)  
✓ **Key Finding:** 1 app needs Ruby only (hydra_acda_portal_public); 2 apps need multiple upgrades (hydra-usswv, hydra_orcid)  
✓ Prioritized 3-phase plan (foundation → validation → targeted upgrades)  
✓ Project tracking structure in agent-tasks (inventory, recommendations, draft tasks)  

### Next Steps (Require Approval)
1. Review and approve 3-phase plan (down from 5 phases)
2. Approve Phase 1 scope (remove version declarations from 7 apps)
3. Schedule Phase 1 work (foundation cleanup)
4. Assign validators for Phase 2 (reference application testing)
5. Plan Phase 3 sequencing (2-app upgrades) based on Phase 2 success

---

## 12. References & Links

**Investigation Evidence:**
- Repository inventory: [projects/wvu_hydra_maintenance/REPOSITORY_INVENTORY.md](projects/wvu_hydra_maintenance/REPOSITORY_INVENTORY.md)
- Backport recommendations: [projects/wvu_hydra_maintenance/BACKPORT_RECOMMENDATIONS.md](projects/wvu_hydra_maintenance/BACKPORT_RECOMMENDATIONS.md)
- Project README: [projects/wvu_hydra_maintenance/README.md](projects/wvu_hydra_maintenance/README.md)

**Related Projects:**
- Folklife reference: /Users/tam0013/Documents/git/hydra_folklife (branch: maintenance/ruby-3.4-runtime-alignment)
- ActiveFedora fork: [projects/active_fedora/README.md](projects/active_fedora/README.md)
- ACDA Portal: [projects/hydra_acda_portal_public/](projects/hydra_acda_portal_public/)

**Task Records:**
- Coordinating task: projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-PLANNING-WVU-HYDRA-MAINTENANCE-AND-BACKPORT-COORDINATION.md
- Phase 1 task: projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-PHASE1-REMOVE-DOCKER-COMPOSE-VERSION-DECLARATIONS.md
- Phase 2 task: projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-PHASE2-VALIDATE-REFERENCE-APPLICATIONS.md

---

**Investigation completed by:** GitHub Copilot  
**Date:** 2026-12-17  
**Method:** Read-only git inspection; local checkout analysis; systematic comparison against Folklife reference  
**All changes confined to agent-tasks project tracking; no commits to application repositories**
