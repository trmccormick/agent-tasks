# WVU Hydra Maintenance — Planning Closeout (2026-12-17)

## Scope
Cross-application maintenance planning, inventory, and sequencing for the remaining WVU legacy Hydra Heads. This is the umbrella handoff; Folklife, ACDA, and USSWV also have project-specific handoffs.

## Findings / current cohort
- The 2026-12-17 maintenance inventory covers the local `hydra*` repository set and narrows the active maintenance cohort to eight applications, including ACDA. Other applications have been redirected to Hyku or are outside the current maintenance scope.
- Current comparison recorded in the maintenance findings: five apps match the Folklife reference baseline; ACDA needs Ruby alignment; USSWV and ORCID need Fedora 6.4-to-7 migration work. Treat inventory details and local checkout states as dated evidence; refresh before implementation.
- Folklife is the reference implementation. Do not treat all Hydra applications as identical; validate actual application-specific runtime, Compose, Solr, Fedora, and dependency state.
- The shared maintenance effort is intentionally limited to the migration/retirement horizon. Avoid new architecture and broad modernization.

## Work products / task records
- Findings report: `HYDRA_MAINTENANCE_FINDINGS_2026-12-17.md`.
- Project inventory: `projects/wvu_hydra_maintenance/REPOSITORY_INVENTORY.md`.
- Backport guidance: `projects/wvu_hydra_maintenance/BACKPORT_RECOMMENDATIONS.md`.
- Phase 1 draft: `projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-PHASE1-REMOVE-DOCKER-COMPOSE-VERSION-DECLARATIONS.md` — remove obsolete Compose top-level `version:` declarations across the eight-app scope; remains draft pending approval.
- Phase 2 draft: `projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-PHASE2-VALIDATE-REFERENCE-APPLICATIONS.md` — validate reference alignment; remains a draft.
- Cross-collection audit draft: `projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md` — audit before Storer Compose remediation; remains a draft.
- Storer follow-ups: `2026-12-17-MEDIUM-MAINTENANCE-STORER-FCREPO-HEALTHCHECK-ALIGNMENT.md`, `2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md`, and `2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md` under this project's `tasks/backlog/drafts/`.
- ORCID Ruby/Fedora 7 alignment task is in `tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md` (project task lifecycle; preserve the active task's owner/session).
- USSWV Ruby/Fedora 7 alignment remains a draft under `tasks/backlog/drafts/`; see the separate USSWV handoff for its GitHub branch-normalization work and DevOps follow-up.

## Sequencing / decisions
- Phase 1 Compose cleanup and Phase 2 reference validation are distinct from app-specific runtime/Fedora changes.
- Remove the obsolete Compose `version:` field where present; coordinate ACDA's change with its own work to avoid duplicate/conflicting edits.
- Fedora 7 is the drop-in replacement for the old Fedora 6 baseline; do not create a generic Fedora 7 compatibility investigation.
- Compare Solr classpath and runtime setup with a working sibling before changing config. For plugin/class failures, inspect actual image, startup scripts, modules/classpath, loaded configset/schema, core creation, environment, mounts, and persistent-volume state.
- Storer Compose remediation is gated on the cross-collection audit; do not patch it before the audit resolves the persistence/Solr/Fedora findings.
- Backports should be categorized and justified; do not bulk-copy Folklife changes without per-app evidence.
- ACDA is dual-scope: included in shared infrastructure maintenance, but its Blacklight/PostgreSQL/Bulkrax modernization remains its own project sequence.

## Commits / records
- The inventory/finding set was recorded in commit `a09421202b986497b23b95c53eaf5ede98503dd2`.
- The maintenance scope and sequencing were refined in later commits including `d6a0fbe`, `aa5439b`, `e5e45c7`, `47da9f2`, and `7a40d1a`.
- These are planning-document commits in `agent-tasks`, not application implementation commits.
- No deployment or cross-app application changes are claimed by this handoff.

## Next actions
1. Tracy reviews and authorizes the Phase 1/Phase 2 scope before promotion or dispatch.
2. Complete the cross-collection audit before Storer Compose remediation.
3. Continue ORCID only through its existing active task and preserve the task/session's ownership.
4. Coordinate USSWV with DevOps separately; do not conflate GitHub branch normalization with VM deployment.
5. Keep ACDA app-specific work in its own project and handoff.

## Limits
The planning session did not inspect every application checkout or perform builds/deployments. The inventory is a dated planning baseline, not a fresh verification of all working trees.
