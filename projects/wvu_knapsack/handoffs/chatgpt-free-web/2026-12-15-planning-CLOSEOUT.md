# WVU Knapsack planning handoff — 2026-12-15

## Decisions
- Knapsack documentation and developer onboarding are first-class ongoing work, alongside the Hyku 7.2 upgrade path.
- The wiki should support onboarding a future junior developer and preserve institutional knowledge: architecture, repository boundaries, local development, environments, WVU customizations, data/search, deployment, upgrades, operations, and development practices.
- Treat stale documentation/status as a known operational risk. Verify before reusing historical facts.

## Repository roles to preserve
- wvulibraries/wvu_knapsack: WVU parent application/deployment repository.
- hyrax-webapp: Samvera Hyku submodule pinned by the parent repository; inspect the exact gitlink SHA, not just a branch label.
- notch8/hyku_knapsack: separate public Notch8 implementation. Notch8 works with WVU on updates, so this is an important comparison source for the version/changes they hold. Do not conflate it with the WVU parent or submodule.

## Evidence checked this session
- All three repositories are public and accessible through the connected GitHub integration.
- Notch8 recent commit inspected: 23decbc7f1014678e9286233974bb8d2c1225a09, dated 2026-09-01, merge of Fedora-free Knapsack work. This is a repo commit, not evidence that WVU has deployed or adopted it.
- WVU parent recent commit inspected: ad1613df15886b3ac985c21ac0f7fd502175dd5c, dated 2026-11-17, documenting why Gemfile.lock preservation stabilized hykudev during 7.2 testing. Treat the write-up's causal explanation as a historical investigation, not independently confirmed current state.
- Existing projects/wvu_knapsack/status.md was last updated 2026-11-05. It is stale relative to the current session and must not be used as a current snapshot without reconciliation.

## Next steps
1. Inspect current main/develop branches and exact latest commits for the parent and Notch8 repos.
2. Read the parent repo's current submodule gitlink and resolve the exact hyrax-webapp commit.
3. Compare Notch8's maintained code/version with WVU's parent and submodule; classify upstream, Notch8-specific, WVU-specific, and unmerged changes.
4. Reconcile actual development VM and production/deployed state with repository SHAs, images, and deployment records.
5. Audit existing Knapsack wiki/docs and status records. Mark historical facts, resolve contradictions, and build the onboarding wiki incrementally.
6. Continue upgrade planning toward 7.2.4 and 7.2.5 only after confirming the actual installed/deployed baseline and the 7.2.0 search regression status.

## Guardrails
- Do not infer deployed version from a branch name or repository HEAD.
- Do not copy Notch8 changes into WVU automatically; compare and validate compatibility and WVU customizations.
- No Knapsack application changes or deployment were made in this session.