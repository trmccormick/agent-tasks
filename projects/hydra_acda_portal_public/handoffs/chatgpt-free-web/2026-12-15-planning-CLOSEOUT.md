# ACDA planning handoff — 2026-12-15

## Documentation decision
ACDA is an exception to the retiring Hydra Head sites: retain and update its existing project documentation because it has its own architecture, maintenance, and migration decisions. Do not create a new generic wiki for every retiring Hydra Head site.

## Current/proposed architecture distinction
- Treat the current ACDA application branch and the feature/postgres-migration branch as separate realities.
- Do not describe the PostgreSQL migration or standalone Blacklight conversion as adopted/deployed unless current branch, deployment, and data evidence confirms it.
- The existing status.md says current maintenance branch develop and records Ruby 3.3.14 VM updates, but it is dated 2026-12-03 and does not include exact deployed commit/image identifiers. Reverify branch/deployment facts before relying on it.

## Evidence checked this session
- Public repository wvulibraries/hydra_acda_portal_public is accessible.
- Recent commit inspected: 407f71d8d2f2aa753f32ef6dcafc3a6818a781f8, dated 2026-12-14, changing Puma worker/preload behavior and robots.txt. This establishes recent repository activity, not successful production rollout.
- Existing projects/hydra_acda_portal_public/status.md is dated 2026-12-03 and therefore stale for current status.

## Next steps
1. Verify current branch heads and recent history; resolve whether main or develop is the active maintenance baseline.
2. Reconcile current repository state with development and production deployments; capture exact SHAs/image identifiers.
3. Review existing docs and NEEDS_REVIEW.md before rewriting or duplicating architecture notes.
4. Independently review feature/postgres-migration against current main: migration completeness, records/metadata, permissions, attachments/ActiveStorage, search/reindex, identifiers, timestamps, backups, stale Fedora references, and validation evidence.
5. Revisit Bulkrax: current Notch8-only Bulkrax 8 branch, collaboration path toward version 10, expected Bulkrax 11, and replacement import-service options. Confirm current upstream facts before deciding.
6. Include ACDA's current Hydra baseline in the separate cross-site maintenance inventory, but keep migration work separate.

## Guardrails
- Historical status entries and prior branch comparisons are leads, not current truth.
- Keep proposed migration architecture distinct from deployed behavior.
- No ACDA application changes, merges, or deployments were made in this session.