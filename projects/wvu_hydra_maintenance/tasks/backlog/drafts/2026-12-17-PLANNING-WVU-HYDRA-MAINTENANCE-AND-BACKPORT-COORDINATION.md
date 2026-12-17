# WVU Hydra Maintenance Planning & Coordination

**Status:** DRAFT (awaiting review)  
**Type:** Coordinating Task  
**Created:** 2026-12-17  
**Priority:** HIGH

## Objective

Establish and maintain a sustainable cross-application maintenance plan for WVU's Hydra Head applications, based on the Folklife maintenance work (Ruby 3.4 + Fedora 7 alignment). Coordinate backport recommendations, track implementation, and prevent divergence.

## Context

The hydra_folklife project recently completed a significant maintenance pass on `maintenance/ruby-3.4-runtime-alignment` branch, upgrading:
- Ruby 3.3.5 → 3.4.13
- Fedora 6.4.0 → 7-tomcat10
- Solr 9.5.0 → 9.8.0
- Postgres 15/16-alpine
- Supporting infrastructure (jemalloc, ImageMagick, docker-compose config)

**Key finding:** 28 WVU Hydra applications are on varying versions of these dependencies. A systematic backport plan is needed to prevent security/compatibility gaps and to establish a sustainable maintenance rhythm.

## Deliverables from Investigation

1. ✓ **Repository Inventory** ([REPOSITORY_INVENTORY.md](../REPOSITORY_INVENTORY.md))
   - All 32 hydra* repositories catalogued
   - Git state (branches, commits, working-tree status)
   - Dependency/runtime versions for all apps
   - Remote state and safe update opportunities identified

2. ✓ **Backport Recommendations** ([BACKPORT_RECOMMENDATIONS.md](../BACKPORT_RECOMMENDATIONS.md))
   - Folklife maintenance commits analyzed
   - Backport categories and priorities established
   - 5-phase implementation sequence
   - Per-application decision framework

3. ✓ **Outstanding Questions** (embedded in BACKPORT_RECOMMENDATIONS.md)
   - ACDA Portal independence
   - hydra-rockefeller-1 status
   - hydra_byrd deployment
   - Others requiring stakeholder input

## Plan: 5-Phase Backport Sequence

### Phase 1: Foundation (Immediate, Low Risk)
- Remove Docker Compose version declarations (all 28 apps)
- Establish baseline documentation
- **Duration:** 1–2 days
- **Complexity:** Very Low

### Phase 2: Reference Application Validation (1–2 weeks)
- Verify 4 apps match Folklife reference (hydra-pec, hydra-wvcp, hydra-storer, hydra_strother)
- Establish them as known-good baselines
- Document any divergences
- **Duration:** 1 week
- **Complexity:** Low–Medium

### Phase 3: Patch Upgrades (2–3 weeks)
- Ruby 3.4.3 → 3.4.13 and Fedora 6.5.1 → 7 for 4 apps
- **Duration:** 2–3 weeks
- **Complexity:** Medium

### Phase 4: Minor Upgrades (4–6 weeks)
- Ruby 3.3.x → 3.4.13 and Fedora 6.4.0 → 7 for 10+ apps
- Requires Gemfile.lock audit
- **Duration:** 4–6 weeks
- **Complexity:** High

### Phase 5: Investigation & Special Cases (Varies)
- ACDA Portal architecture review
- hydra-rockefeller-1 status clarification
- Incomplete-data apps reviewed
- **Duration:** 1–2 weeks
- **Complexity:** Varies

## Coordination Points

1. **ActiveFedora Fork** (projects/active_fedora)
   - WVU fork is already integrated in hydra_folklife
   - Applications in Phase 3+ need to verify fork compatibility
   - Link to [projects/active_fedora](../../active_fedora/README.md) for fork-level decisions

2. **Hyku Migration** (broader WVU context)
   - Folklife and other Hydra Heads are temporary (migration to WVU Knapsack)
   - Backport focus is on maintenance support during migration, not long-term modernization
   - Avoid scope creep on "nice-to-have" updates; stick to critical maintenance

3. **Application-Specific Projects**
   - Each application may have its own project tracking (e.g., hydra_acda_portal_public tasks)
   - This WVU Hydra Maintenance project is for cross-application findings and coordination
   - Application-specific implementation tasks should live in those projects' task folders

4. **Approval & Review**
   - Backport recommendations are DRAFT and require review before proceeding
   - Outstanding questions (above) must be answered before Phase 2–3 begin
   - Track approvals in this task's progress section

## Success Criteria

- [ ] All 28 applications have documented current state (inventory)
- [ ] All 28 applications have backport recommendations (categorized)
- [ ] Outstanding questions answered by stakeholders
- [ ] 4 reference applications formally validated and documented
- [ ] Phase 1 (foundation) completed on all 28 apps
- [ ] Phase 2–3 backports scheduled and tracked
- [ ] Phase 4 backports audited and sequenced
- [ ] Special cases (ACDA, rockefeller-1) resolved

## Risk Assessment

**Low Risk:**
- Phase 1 (remove version declarations): Best practice, no functional changes
- Phase 2 (reference validation): Documentation only, no breaking changes

**Medium Risk:**
- Phase 3 (patch upgrades): Low-impact version bumps; existing test suites should pass
- Phase 4 minor upgrades: Fedora 7 has breaking changes (auth, tombstone deletion); requires careful testing

**High Risk:**
- Attempting all phases simultaneously without testing
- Modifying applications with heavy local modifications without understanding context
- Skipping test suites or integration testing

**Mitigation:**
- Strict phase-by-phase sequencing
- Formal test suite requirements before proceeding to next phase
- Coordinate with application maintainers for applications with local changes
- Document any deviations from Folklife reference as they are discovered

## Notes

- This task coordinates across all 28 applications; individual application backports should have their own task records once approved.
- Do not assume all applications are identical; some (like ACDA Portal) may require distinct handling.
- Keep local changes intact; never stash, reset, or discard working-tree modifications without explicit confirmation.
- Prioritize upstream adoption of WVU ActiveFedora fork (see active_fedora project).

## Next Steps

1. **Review outstanding questions** with stakeholders
2. **Obtain approval** for Phase 1–2 scope
3. **Schedule Phase 1** (foundation cleanup)
4. **Formalize Phase 2 reference applications** (validation)
5. **Plan Phase 3–4 sequencing** after Phase 2 passes
