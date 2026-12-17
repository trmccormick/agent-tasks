# WVU Hydra Maintenance Planning & Coordination (7 Active Applications)

**Status:** DRAFT (awaiting review)  
**Type:** Coordinating Task  
**Created:** 2026-12-17  
**Priority:** HIGH

## Objective

Establish and maintain a sustainable maintenance plan for the 7 active, non-migrated WVU Hydra Head applications, based on the Folklife maintenance work (Ruby 3.4 + Fedora 7 alignment). Coordinate backport recommendations, track implementation, and ensure consistent infrastructure across all applications.

## Scope: 8 Active Applications

**Applications in this maintenance plan:**
1. hydra_folklife (wvfolklife.lib.wvu.edu) — reference implementation
2. hydra-pec (pec.lib.wvu.edu)
3. hydra-wvcp (wvcp.lib.wvu.edu / onview)
4. hydra-storer (storercollege.lib.wvu.edu)
5. hydra_strother (strother.lib.wvu.edu)
6. hydra_acda_portal_public (ACDA Portal — Blacklight conversion in progress)
7. hydra-usswv (usswv.lib.wvu.edu)
8. hydra_orcid (openreg.lib.wvu.edu)

**Other 24+ applications:** Archived or migrated to Hyku (not in scope)

## Deliverables from Investigation

1. ✓ **Repository Inventory** ([REPOSITORY_INVENTORY.md](../REPOSITORY_INVENTORY.md))
   - All 32 hydra* repositories catalogued; 7 active, non-migrated applications identified
   - Git state (branches, commits, working-tree status)
   - Dependency/runtime versions for all apps
   - Remote state and safe update opportunities identified
   - **Key finding:** 5 of 7 apps already match Folklife reference

2. ✓ **Backport Recommendations** ([BACKPORT_RECOMMENDATIONS.md](../BACKPORT_RECOMMENDATIONS.md))
   - Folklife maintenance commits analyzed
   - Backport categories and priorities established (now focused on 7 apps)
   - Simplified 3-phase implementation sequence
   - Per-application decision framework

## Plan: 3-Phase Backport Sequence (Revised)

### Phase 1: Foundation (Immediate, Low Risk)
- Remove Docker Compose version declarations (all 7 apps)
- Establish baseline documentation
- **Duration:** 1–2 days
- **Complexity:** Very Low

### Phase 2: Reference Application Validation (1–2 weeks)
- Verify 5 apps already match Folklife reference (hydra_folklife, hydra-pec, hydra-wvcp, hydra-storer, hydra_strother)
- Establish them as known-good baselines
- Document any divergences
- **Duration:** 1 week
- **Complexity:** Low–Medium

### Phase 3: Targeted Upgrades (2–4 weeks)
- Upgrade 2 apps (hydra-usswv, hydra_orcid): Ruby 3.4.3 → 3.4.13 and Fedora 6.4.0 → 7-tomcat10
- Requires Gemfile.lock audit and comprehensive testing
- **Duration:** 2–4 weeks
- **Complexity:** Medium–High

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
