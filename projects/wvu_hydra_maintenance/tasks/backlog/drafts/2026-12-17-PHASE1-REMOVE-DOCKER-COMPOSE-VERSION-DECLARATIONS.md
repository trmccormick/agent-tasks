# Phase 1: Remove Docker Compose Version Declarations (8 Active Apps)

**Status:** DRAFT (awaiting Phase 1 approval)  
**Type:** Implementation Task  
**Created:** 2026-12-17  
**Priority:** HIGH  
**Complexity:** Very Low  
**Estimated Duration:** 1–2 days  
**Blocking:** None (can proceed independently)

## Objective

Remove deprecated `version:` field from docker-compose files across the 8 active, non-migrated WVU Hydra applications. This aligns with Docker Compose 2.0+ best practices and matches hydra_folklife reference configuration.

## Coordination Note: ACDA Portal

**ACDA Portal (hydra_acda_portal_public)** is part of this Phase 1 scope. However, ACDA has its own active modernization work (Rails 7 security audit, Bulkrax upgrade, PostgreSQL migration). 

**Two options:**
1. **Coordinate with ACDA's work:** ACDA's docker-compose cleanup can be bundled into ACDA's feature branches (Sequence 2+) rather than done as a separate Phase 1 task. This avoids competing PRs and keeps related infrastructure changes together.
2. **Do separately:** If ACDA work is deferred or running in parallel, Phase 1 can include ACDA's docker-compose cleanup independently.

**Default recommendation:** Bundle ACDA's docker-compose cleanup with Sequence 2 (Rails 7 audit) or Sequence 3 (branch reconciliation) to minimize churn and PR conflicts.

## Scope: 8 Active Applications

**Applications to update:**
1. hydra_folklife (wvfolklife.lib.wvu.edu)
2. hydra-pec (pec.lib.wvu.edu)
3. hydra-wvcp (wvcp.lib.wvu.edu / onview)
4. hydra-storer (storercollege.lib.wvu.edu)
5. hydra_strother (strother.lib.wvu.edu)
6. hydra_acda_portal_public (ACDA Portal — Blacklight conversion in progress)
7. hydra-usswv (usswv.lib.wvu.edu)
8. hydra_orcid (openreg.lib.wvu.edu)

## Background

Docker Compose 2.0 (now standard) ignores version declarations and treats all files as version 3–compatible. Keeping version declarations is deprecated and clutters configuration files.

**Reference:** hydra_folklife commit 35eb8b8 — "removal of the version that is depricated from compose files"

## Scope

**Files affected per application:**
- `docker-compose.dev.local.yml` (remove `version: "3.8"` or similar from top)
- `docker-compose.prod.local.yml` (if present)
- Any other compose files with version declarations

**Applications affected:** 25+ (most have version: "3.8")

**Expected removal:** Single line per compose file
```yaml
# BEFORE
version: "3.8"
services:
  hydra:
    ...

# AFTER
services:
  hydra:
    ...
```

## Implementation Steps

1. For each application, identify compose files with version declarations
2. Remove `version:` line entirely (not just comment it out)
3. Verify syntax: `docker-compose config` runs without errors
4. Verify no functional changes: `docker-compose up --dry-run` syntax check
5. Record application processed in task checklist

## Testing

Each application's compose file should validate:
```bash
cd <app>
docker-compose config > /dev/null && echo "VALID" || echo "INVALID"
```

No functional testing needed (this is configuration cleanup only).

## Checklist

### 8 Active Applications

- [ ] hydra_folklife
- [ ] hydra-pec
- [ ] hydra-wvcp
- [ ] hydra-storer
- [ ] hydra_strother
- [ ] hydra_acda_portal_public
- [ ] hydra-usswv
- [ ] hydra_orcid

## Notes

- This is a low-risk, infrastructure-only change
- Safe to implement in parallel across applications
- No code logic changes, no test suite required
- Can proceed before Phase 2 approval
- Should be completed before proceeding to Phase 2–3 upgrades

## Success Criteria

- [ ] All 28 application docker-compose files verified (version declarations removed or confirmed absent)
- [ ] All `docker-compose config` checks pass
- [ ] Checklist above is complete
- [ ] Changes committed to agent-tasks (this project tracking)
