# WVU Hydra Application Repository Inventory

**Last Updated:** 2026-12-17  
**Inventory Method:** Read-only git inspection (HEAD commit, current branch, remote tracking)  
**Reference State:** hydra_folklife on `maintenance/ruby-3.4-runtime-alignment` (HEAD: 0a1db28)

## Naming and Tracking Convention

This inventory records application repository names and observed checkout state; it does not replace each application's independent project tracking.

For WVU Hydra application repositories undergoing underscore-to-hyphen renaming:
- Replace underscores with hyphens in the Git repository name.
- Use that exact repository name for its `agent-tasks` project directory: `projects/<repository-name>/`.
- Keep each application's tasks, review history, status, session guidance, and application-specific documentation in that individual directory.
- Keep reusable backend/setup guidance (Ruby/Rails, gems, Fedora, Solr, Docker/Compose, deployment conventions, and common procedures) in the shared `wvu_hydra_maintenance` project and reference it from individual projects.
- When a repository is renamed, update its matching project directory and all task paths, inventory entries, indexes, and links in a coordinated change. Preserve existing task content and review history; do not create duplicate tasks.

The shared `wvu_hydra_maintenance` directory is a coordination/documentation project, not an application repository subject to this application-name matching rule.

## Standard branch intent and reconciliation status

All applicable active WVU Hydra application repositories are intended to use this workflow:

- `main`: stable, release-ready Rails 7 baseline.
- `develop`: ongoing integration/development; task-specific feature branches start from its verified tip.
- `rails5-deprecated`: preserved Rails 5 history, not an active development target.
- Reviewed feature branches merge into `develop`; test the integrated state on `develop`; merge `develop` into `main` only when tested and release-ready.

This is the intended end state, not a claim that every repository has already been normalized. Before changing any repository, inspect its actual branch names, SHAs/ancestry, working tree, upstreams, GitHub default branch/protection, and CI/deployment references. Preserve existing history and stop if the safe mapping is unclear. Record per-repository branch intent and observed state in that repository's own developer documentation and project guidance.

ORCID's specifically agreed pending mapping is: existing `main` → `rails5-deprecated`; `rails7_upgrade` → `main`; `feature/orcid-ruby-and-fedora7-alignment` → `develop`. Do not treat this mapping as executed.

## Discovery Summary

- **Total repositories found:** 32 directories matching `hydra*` or `wvu_hydra_template`
- **Git repositories:** 31 (hydra-wvcp-1 is not a git repo)
- **Applications:** 28 active Hydra Head applications
- **Test/template repos:** 2 (hydra_rails_6_test_setup, wvu_hydra_template)
- **Deployment/tooling:** 1 (hydra-conversion-scripts)

## Repository Inventory by Category

### **High Priority (Match Folklife Reference or Close)**

| Repository | Remote | Branch | HEAD | Dirty | Status |
|---|---|---|---|---|---|
| **hydra-pec** | github.com:wvulibraries/hydra-pec.git | rails7-upgrade | 3da7191 | ✓ clean | Matches reference; remote update available (3da7191→66ead91) |
| **hydra-wvcp** | github.com:wvulibraries/hydra-wvcp.git | rails_7_fcrepo_6_solr_9 | 3c16bde | 4 files | Matches reference; local changes present |
| **hydra-storer** | github.com:wvulibraries/hydra-storer.git | update/pec-sync-2026-12-08 | d86b79f | ✓ clean | Matches reference; feature branch (PEC sync) |
| **hydra_strother** | github.com:wvulibraries/hydra_strother.git | rails_7_fcrepo-6_solr_9 | 89918e3 | 9 files | Matches reference; local changes present |

### **Secondary (High Backport Potential)**

| Repository | Remote | Branch | HEAD | Dirty | Status |
|---|---|---|---|---|---|
| **hydra-gbe** | github.com:wvulibraries/hydra-gbe.git | rails7-update | c89c042 | 2 files | Ruby 3.3.x→3.4.3; Fedora 6.4.0; remote update available |
| **hydra-holt** | https://github.com/wvulibraries/hydra-holt.git | rails7-update | b60f258 | 4 files | Ruby 3.3.x→3.4.3; Fedora 6.4.0; local changes present |
| **hydra-ptp** | https://github.com/wvulibraries/hydra-ptp.git | rails7-upgrade | 4384559 | ✓ clean | Ruby 3.3.x→3.4.3; Fedora 6.4.0; remote update available (4384559→eb9ef7a) |
| **hydra-rahall** | https://github.com/wvulibraries/hydra-rahall.git | rails7-upgrade | ce6018d | ✓ clean | Ruby 3.3.x→3.4.3; Fedora 6.4.0 |

### **Medium Priority (Fedora 6.4.0, Ruby 3.3-3.4)**

| Repository | Remote | Branch | HEAD | Dirty | Status |
|---|---|---|---|---|---|
| **hydra-archmoore** | github.com:wvulibraries/hydra-archmoore.git | rails-7-template-generated | a4cced3 | 3 files | Rails 7 test/template branch; needs status review |
| **hydra-clarysville** | github.com:wvulibraries/hydra-clarysville.git | rails_7_fcrepo_6_solr_9 | 540410c | 4 files | Ruby 3.3.x; Fedora 6.4.0; Solr 9.5.0; remote update available |
| **hydra-iai** | https://github.com/wvulibraries/hydra-iai.git | rails7-upgrade | 194bdfe | 6 files | Ruby 3.3.x; Fedora 6.4.0; Solr 9.5.0 |
| **hydra-jerrywest** | github.com:wvulibraries/hydra-jerrywest.git | rails_7_fcrepo_6_solr_9 | 94c8c39 | 1 file | Ruby 3.4.3; Fedora 6.4.0; Solr 9.5.0 |
| **hydra-pec-1** | https://github.com/wvulibraries/hydra-pec.git | rails7-upgrade | 0b44fa4 | 16 files | Duplicate/experiment of hydra-pec; heavily modified locally |
| **hydra-rockcards** | github.com:wvulibraries/hydra-rockcards.git | rails-7-fcrepo-6-solr-9 | 1b72641 | 3 files | Ruby 3.3.x; Fedora 6.4.0; Solr 9.5.0 |
| **hydra-rockefeller** | github.com:wvulibraries/hydra-rockefeller.git | rails_7_fcrepo_6_solr_9 | c1dd889 | 5 files | Ruby 3.3.x; Fedora 6.4.0; Solr 9.5.0 |
| **hydra-usswv** | github.com:wvulibraries/hydra-usswv.git | rails_7_fcrepo_6_solr_9 | f32cd69 | ✓ clean | Ruby 3.4.3; Fedora 6.4.0; Solr 9.5.0 |

### **Lower Priority or Special Cases**

| Repository | Remote | Branch | HEAD | Dirty | Status |
|---|---|---|---|---|---|
| **hydra_acda_portal** | github.com:wvulibraries/hydra_acda_portal.git | main | 32e7f03 | 3 files | Ruby 3.7 (unusual); Rails 7; custom dependencies (Bulkrax, etc.); **INVESTIGATE** |
| **hydra_acda_portal_public** | github.com:wvulibraries/hydra_acda_portal_public.git | develop | b6ef65e | 5 files | Ruby 3.3.x; Fedora 6.4.0; Rails 7; likely shares ACDA infrastructure |
| **hydra_acda_portal_public.old** | github.com:wvulibraries/hydra_acda_portal_public.git | softserv-dev | 976aec0 | 1 file | Obsolete branch; skip |
| **hydra_byrd** | https://github.com/wvulibraries/hydra_byrd.git | main | 81d017e | ✓ clean | Ruby 3.3.x; no docker config found; Rails 7; unknown deployment state |
| **hydra_fsoc** | github.com:wvulibraries/hydra_fsoc.git | main | 31439bb | 6 files | Ruby 3.3.x; Fedora 6.4.0; Solr 9.5.0 |
| **hydra_mcppc** | https://github.com/wvulibraries/hydra_mcppc.git | main | 38e9072 | 11 files | Ruby 3.3.x; Fedora 6.4.0; Solr 9.5.0; heavy local modifications |
| **hydra_mspl** | github.com:wvulibraries/hydra_mspl.git | main | 698055d | 1 file | Ruby 3.4.3; partial docker config; **INCOMPLETE DATA** |
| **hydra_orcid** | github.com:wvulibraries/hydra_orcid.git | rails7_upgrade | 2973813 | 1 file | Ruby 3.4.3; Fedora 6.4.0; Solr 9.5.0; ORCID integration testing |
| **hydra_rockefeller_ssci** | github.com:wvulibraries/hydra_rockefeller_ssci.git | main | 5af1e70 | 5 files | Ruby 3.3.x; Fedora 6.4.0; Solr 9.5.0; **INCOMPLETE DATA** |
| **hydra-rockefeller-1** | github.com:wvulibraries/hydra-rockefeller.git | main | f94da7b | 8 files | Duplicate/experiment of hydra-rockefeller; heavily modified locally; **UNCLEAR STATUS** |

### **End-of-Life or Archive (Skip)**

| Repository | Remote | Branch | HEAD | Dirty | Status |
|---|---|---|---|---|---|
| **hydra_rails_6_test_setup** | github.com:wvulibraries/wvu_hydra_template.git | heads/origin/update_to_rails_5.2.6 | cad6ee7 | 260 files | Rails 5.2 test/archive; EOL; skip |
| **wvu_hydra_template** | github.com:wvulibraries/wvu_hydra_template.git | rails_7_fcrepo_6_solr_9 | 2f6d906 | 112 files | Rails 7 template base; heavily modified for local testing; skip active maintenance |
| **hydra-conversion-scripts** | github.com:wvulibraries/hydra-conversion-scripts.git | master | c42b3ee | 1 file | Utility/tooling; not an application; skip |
| **hydra-wvcp-1** | — | — | — | — | Not a git repository; skip |

## State Summary

### Ruby Version Distribution

| Version | Count | Applications | Reference |
|---|---|---|---|
| 3.4.13 | 4 | hydra-pec, hydra-wvcp, hydra-storer, hydra_strother | ✓ Target |
| 3.4.3 | 8 | hydra-gbe, hydra-holt, hydra-ptp, hydra-rahall, hydra-jerrywest, hydra-usswv, hydra_mspl, hydra_orcid | ⚠ Patch upgrade available |
| 3.3.x | 10 | hydra-archmoore, hydra-clarysville, hydra-iai, hydra-rockcards, hydra-rockefeller, hydra_acda_portal_public, hydra_byrd, hydra_fsoc, hydra_mcppc, hydra_rockefeller_ssci | ⚠ Minor upgrade needed |
| 3.7.x | 1 | hydra_acda_portal | ⚠ Non-standard (investigate) |
| 2.6.8 or older | 3 | hydra_rails_6_test_setup, wvu_hydra_template, hydra-pec-1 (partial) | ✗ EOL (skip) |
| Unknown | 2 | hydra_byrd, hydra-rockefeller-1 (incomplete data) | ? Needs review |

### Fedora Version Distribution

| Version | Count | Applications | Reference |
|---|---|---|---|
| 7-tomcat10 | 4 | hydra-pec, hydra-wvcp, hydra-storer, hydra_strother | ✓ Target |
| 6.5.1 | 4 | hydra-gbe, hydra-holt, hydra-ptp, hydra-rahall | ⚠ Patch update available |
| 6.4.0 | 13 | hydra-archmoore, hydra-clarysville, hydra-iai, hydra-jerrywest, hydra-rockcards, hydra-rockefeller, hydra_acda_portal_public, hydra_fsoc, hydra_mcppc, hydra_mspl, hydra_orcid, hydra_rockefeller_ssci, hydra-usswv | ⚠ Major upgrade needed |
| 4.7.6-SNAPSHOT2 | 1 | wvu_hydra_template | ✗ Obsolete |
| Unknown | 10 | hydra_acda_portal, hydra_byrd, hydra-rockefeller-1, hydra-pec-1, etc. (incomplete data) | ? Needs review |

### Postgres Version Distribution

| Version | Count | Applications | Reference |
|---|---|---|---|
| 16-alpine | 21 | Most apps | ✓ Target |
| 15-alpine | 2 | Older configs | ⚠ Upgrade available |
| Unknown | 7 | Incomplete data, no docker-compose | ? Needs review |

### Solr Version Distribution

| Version | Count | Applications | Reference |
|---|---|---|---|
| 9.8.0 | 4 | hydra-pec, hydra-wvcp, hydra-storer, hydra_strother | ✓ Target |
| 9.5.0 | 16 | Most medium/lower priority apps | ⚠ Patch update available |
| 8.11.1 | 1 | hydra_folklife (older branch) | ⚠ Outdated |
| Unknown | 11 | Incomplete data | ? Needs review |

## Working-Tree State Summary

**Clean working trees (can safely pull remote updates):** 7 repos
- hydra-pec (3da7191), hydra-storer (d86b79f), hydra-ptp (4384559), hydra-rahall (ce6018d), hydra-usswv (f32cd69), hydra_byrd (81d017e)
- Plus: hydra_rails_6_test_setup, wvu_hydra_template (but marked skip)

**Dirty working trees (local changes, cannot safely pull):** 24 repos
- Ranges from 1 file (hydra-jerrywest, hydra_mspl, hydra_acda_portal_public.old) to 260 files (hydra_rails_6_test_setup)

## Remote State Summary

**Remote updates available** (confirmed by recent `git fetch`):
- hydra-pec: 3da7191 → 66ead91 (can pull; working tree clean)
- hydra-gbe: c89c042 → b3e1987 (cannot pull; dirty)
- hydra-ptp: 4384559 → eb9ef7a (can pull; working tree clean)
- hydra-clarysville: 540410c → 6d69640 (cannot pull; dirty)

**All others:** Already tracking remote or no tracking branch configured.

## Next Steps

1. **Stage 1 (Immediate):** Verify Stage 1 reference apps are ready for formal tracking and testing.
2. **Stage 2 (2-3 weeks):** Plan Ruby 3.4.3→3.4.13 patch and Fedora 6.5.1→7-tomcat10 upgrades for 4 apps.
3. **Stage 3 (4-6 weeks):** Plan Ruby 3.3.x→3.4 and Fedora 6.4.0→7 upgrades for 10+ apps; requires Gemfile.lock audit.
4. **Investigation:** Clarify hydra_acda_portal (Ruby 3.7), hydra-rockefeller-1, and incomplete-data apps.
5. **Archive:** Skip hydra_rails_6_test_setup, wvu_hydra_template, hydra-pec-1, hydra-rockefeller-1 from active maintenance.

---

**Data Quality Note:** This inventory represents the state of local checkouts as of 2026-12-17. Remote repositories may have been updated since last local fetch. Applications marked as "INCOMPLETE DATA" lack clear docker-compose or Gemfile configuration; manual review is needed.
