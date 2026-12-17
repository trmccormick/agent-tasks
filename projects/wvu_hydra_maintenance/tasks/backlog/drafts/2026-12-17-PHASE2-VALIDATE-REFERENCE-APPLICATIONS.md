# Phase 2: Validate Reference Applications (5 of 8 Already Aligned)

**Status:** DRAFT (awaiting Phase 1 + stakeholder approval)  
**Type:** Validation & Documentation Task  
**Created:** 2026-12-17  
**Priority:** HIGH  
**Complexity:** Low–Medium  
**Estimated Duration:** 1 week  
**Blocking:** Phase 3 (must complete before upgrades to 2 remaining apps)

## Objective

Formally validate that 5 of the 8 active WVU Hydra applications match or exceed the reference hydra_folklife maintenance baseline, establish them as known-good implementations, and document any divergences.

## Context

Five applications are confirmed to be on (or very close to) the hydra_folklife reference state:
- **hydra_folklife** (branch: maintenance/ruby-3.4-runtime-alignment, HEAD: 0a1db28) — reference implementation
- **hydra-pec** (branch: rails7-upgrade, HEAD: 3da7191)
- **hydra-wvcp** (branch: rails_7_fcrepo_6_solr_9, HEAD: 3c16bde)
- **hydra-storer** (branch: update/pec-sync-2026-12-08, HEAD: d86b79f)
- **hydra_strother** (branch: rails_7_fcrepo-6_solr_9, HEAD: 89918e3)

**Two applications need upgrades (Phase 3):**
- **hydra-usswv** (Ruby 3.4.3 → 3.4.13, Fedora 6.4.0 → 7-tomcat10)
- **hydra_orcid** (Ruby 3.4.3 → 3.4.13, Fedora 6.4.0 → 7-tomcat10)

**One application needs Ruby only (potential Phase 2.5):**
- **hydra_acda_portal_public** (Ruby 3.3.14 → 3.4.13; Fedora 7-tomcat10✓, Solr 9.8.0✓, Postgres 16-alpine✓)

## Validation Checklist

For each application, verify:

### Ruby & Gemfile
- [ ] Ruby version: 3.4.13 (or document version)
- [ ] Dockerfile uses `FROM ruby:3.4.13`
- [ ] Gemfile includes: `mutex_m`, `base64`, `fiddle` (Ruby 3.4+)
- [ ] Rails version: ~> 7.0.8
- [ ] Jemalloc configuration: dynamic path detection (not x86_64-specific)
- [ ] ImageMagick: dynamic policy discovery configured
- [ ] Puma: 3+ threads per worker

### Infrastructure & Networking
- [ ] Docker Compose: fcrepo added to hydra network bridge ✓ (all apps OK)
- [ ] Docker Compose: NO version declarations (Phase 1 prerequisite)
- [ ] Docker Compose: service definitions are consistent

### Fedora & Tomcat
- [ ] Fedora image: `fcrepo/fcrepo:7-tomcat10`
- [ ] Tomcat version: 10 (implicit in 7-tomcat10)
- [ ] Fedora HTTP port: 8080
- [ ] Fedora data volume mounted and persistent

### Solr
- [ ] Solr image: `solr:9.8.0`
- [ ] Solr core/collection: properly initialized
- [ ] Module loading: extraction + analysis-extras modules loaded
- [ ] Solr port: 8983
- [ ] Solr data volume mounted and persistent

### Postgres
- [ ] Postgres image: `postgres:16-alpine`
- [ ] Database name: matches Fedora configuration
- [ ] Credentials: configured via environment file

### ActiveFedora & Dependencies
- [ ] ActiveFedora: points to WVU fork (`https://github.com/wvulibraries/active_fedora.git`)
- [ ] ActiveFedora ref: documented commit SHA
- [ ] Blacklight version: compatible with Rails 7.0
- [ ] Other key gems: speedy-af, rsolr, etc.

### Runtime Behavior
- [ ] Application starts without errors: `bin/rails server`
- [ ] RSpec test suite runs: `rspec` (or `bundle exec rake ci`)
- [ ] Fedora connectivity test passes (can list objects)
- [ ] Solr connectivity test passes (can search)
- [ ] ActiveFedora integration works (can CRUD test objects)
- [ ] Import workflows complete without errors (control file → Fedora → Solr)
- [ ] No jemalloc or ImageMagick runtime errors

## Deliverable per Application

For each app, create a summary document:

```markdown
# hydra-pec Validation Summary

**Date:** 2026-12-17  
**Validating branch:** rails7-upgrade (HEAD: 3da7191)  
**Reference:** hydra_folklife maintenance/ruby-3.4-runtime-alignment (HEAD: 0a1db28)

## Configuration Verification
- ✓ Ruby 3.4.13
- ✓ Rails ~> 7.0.8
- ✓ Fedora 7-tomcat10
- ✓ Solr 9.8.0
- ... (etc.)

## Runtime Tests
- ✓ Application starts
- ✓ RSpec suite passes (N tests)
- ✓ Fedora connectivity OK
- ✓ Solr indexing OK
- ... (etc.)

## Divergences from Reference
- Minor: [description]
- ... (or "None found")

## Approval Sign-Off
- [ ] Code review complete
- [ ] All runtime tests pass
- [ ] Ready for reference status
```

## Applications & Assigned Validation

Assign one validator per application (or pair if complex):

| Application | Validator | Expected Validation Date | Status |
|---|---|---|---|
| hydra_folklife (reference) | — | — | PENDING |
| hydra-pec | — | — | PENDING |
| hydra-wvcp | — | — | PENDING |
| hydra-storer | — | — | PENDING |
| hydra_strother | — | — | PENDING |

## Success Criteria

- [x] All 4 apps have documented current state (from repository inventory)
- [ ] All 4 apps pass configuration verification checklist above
- [ ] All 4 apps pass runtime tests (application startup, RSpec suite, integration tests)
- [ ] All 4 apps have summary document with divergence notes (if any)
- [ ] All 4 apps formally approved as "known-good" baselines
- [ ] Baselines documented in this project's inventory

## Notes

- If an application does NOT match the reference state, document the divergence and assess impact.
- Do not attempt to "fix" divergences during this validation; focus on documentation and understanding.
- If significant issues are found (e.g., broken tests), escalate to application maintainers.
- Once all 4 are validated, they become the standard for recommending backports to other apps.

## Blockers & Dependencies

- **Phase 1 must complete first** (remove version declarations from 7 apps)
- **Outstanding questions answered** (now simplified: just need to know which 2 apps need upgrades)
- Testing infrastructure standards agreed upon (what constitutes "passing" for each app)

## Next Steps (After Validation)

1. Use validated 5 apps as reference for Phase 3 upgrades (2 remaining apps: usswv, orcid)
2. Any divergences discovered should be documented and assessed for impact
3. Update project tracking with baseline test results for all 8 apps
4. Prepare Phase 3 upgrade plan for 2 apps that need Fedora 6.4→7 migration
5. **ACDA Portal coordination:** Assess Ruby 3.3.14 → 3.4.13 upgrade alongside Blacklight conversion and pending Bulkrax mainline PR (samvera/bulkrax#1293). See Outstanding Questions #1 in HYDRA_MAINTENANCE_FINDINGS_2026-12-17.md for strategy options.
