# ACDA Portal — Planning Closeout (2026-12-17)

## Scope
ACDA-specific modernization and maintenance coordination for `hydra_acda_portal_public`. ACDA also belongs to the shared eight-app WVU Hydra infrastructure scope; see `projects/wvu_hydra_maintenance/handoffs/chatgpt-free-web/2026-12-17-PLANNING-CLOSEOUT.md` for cross-application decisions.

## Current workstreams
- ACDA application repository: `wvulibraries/hydra_acda_portal_public`.
- The PostgreSQL migration branch `feature/postgres-migration` contains substantial prior work, including ActiveFedora removal, Fedora decoupling, and PostgreSQL schema changes while still on Rails 7. Audit this branch before proceeding with Bulkrax upgrades or Rails 8 planning. Establish the actual deployment-baseline branch and compare against it; do not assume the branch is ready to merge.
- Ruby alignment from 3.3.14 to 3.4.13 and Blacklight conversion are separate but coordinated workstreams. Avoid duplicating VM-side Ruby changes already performed by DevOps.
- Bulkrax remains a decision point, not a settled upgrade choice. Options discussed include coordinating a Bulkrax 10 path, LaRita's version 11 work, or a replacement. Do not choose prematurely.
- Bulkrax PR `samvera/bulkrax#1293` was merged upstream, but the first published release containing it must be established. Bulkrax 10.0.1 predates that merge; do not assume it includes the PR's non-Hyrax support. Verify tags/commits and published versions before selecting a dependency.
- Keep the Rails 7 security audit, migration-branch audit, Blacklight conversion, Ruby alignment, and Bulkrax upgrade as distinct tasks with explicit dependencies.
- ACDA is included in the common Compose cleanup requirement; coordinate removal of any obsolete top-level Compose `version:` field with the shared Hydra Phase 1 work rather than creating duplicate competing changes.

## Security / task context
- ACDA's status records two high-severity Dependabot alerts from a prior push notification. Advisory IDs, affected packages, dependency paths, and fixed versions still require direct inspection; the notification alone does not identify the vulnerabilities.
- A Rails 7 gem security audit task was promoted to `tasks/backlog/current/` on 2026-12-16; promotion is not implementation authorization.
- The 2026-12-17 ACDA Ruby 3.4.13 / Blacklight conversion task is a draft. It remains in drafts pending independent review and the human readiness gate.
- No ACDA application implementation, dependency change, VM change, or deployment is claimed for this planning closeout.

## Commits / changes
- No ACDA application-repository commit was made by this planning session.
- Planning/task records were updated in `agent-tasks`; inspect the task/status records and current branch state before dispatch. Existing local changes reported in earlier sessions must be preserved; do not assume they are absent.

## Next actions
1. Establish the ACDA deployment-baseline branch and perform a full read-only audit of `feature/postgres-migration` before any integration or further upgrade decisions.
2. Inspect the two actual Dependabot alerts and record advisory IDs, dependency paths, and fixed versions.
3. Continue Ruby 3.3.14 → 3.4.13 coordination with DevOps; verify the actual production baseline rather than repeating VM work.
4. Continue Blacklight conversion independently.
5. Determine the first published Bulkrax release containing PR #1293 before deciding whether to use v10, coordinate with v11, or replace Bulkrax.
6. Coordinate Compose `version:` cleanup with shared Hydra Phase 1.

## Blockers / limits
The migration-branch audit and alert inspection are prerequisites for downstream decisions. This handoff is planning evidence, not a claim that the branch was merged, security alerts remediated, or application work deployed.
