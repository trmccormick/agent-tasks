# Phase 1: Remove Docker Compose Version Declarations (All 28 Apps)

**Status:** DRAFT (awaiting Phase 1 approval)  
**Type:** Implementation Task  
**Created:** 2026-12-17  
**Priority:** HIGH  
**Complexity:** Very Low  
**Estimated Duration:** 1–2 days  
**Blocking:** None (can proceed independently)

## Objective

Remove deprecated `version:` field from docker-compose files across all 28 WVU Hydra applications. This aligns with Docker Compose 2.0+ best practices and matches hydra_folklife reference configuration.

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

### Group A: hydra-* apps
- [ ] hydra-archmoore
- [ ] hydra-clarysville
- [ ] hydra-gbe
- [ ] hydra-holt
- [ ] hydra-iai
- [ ] hydra-jerrywest
- [ ] hydra-pec
- [ ] hydra-pec-1
- [ ] hydra-ptp
- [ ] hydra-rahall
- [ ] hydra-rockcards
- [ ] hydra-rockefeller
- [ ] hydra-rockefeller-1
- [ ] hydra-storer
- [ ] hydra-usswv
- [ ] hydra-wvcp

### Group B: hydra_* apps
- [ ] hydra_acda_portal
- [ ] hydra_acda_portal_public
- [ ] hydra_acda_portal_public.old
- [ ] hydra_byrd
- [ ] hydra_fsoc
- [ ] hydra_mcppc
- [ ] hydra_mspl
- [ ] hydra_orcid
- [ ] hydra_rockefeller_ssci
- [ ] hydra_strother
- [ ] wvu_hydra_template

### Group C: Skip (no docker-compose or excluded)
- [ ] hydra-conversion-scripts (not an application)
- [ ] hydra_rails_6_test_setup (EOL)
- [ ] hydra-wvcp-1 (not a git repo)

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
