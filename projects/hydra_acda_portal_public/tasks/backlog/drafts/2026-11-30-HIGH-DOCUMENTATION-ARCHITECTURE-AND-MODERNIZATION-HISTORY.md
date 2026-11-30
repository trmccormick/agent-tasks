---
status: draft
resume: false
priority: HIGH
type: documentation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Draft Task: Document ACDA's Application Architecture and Modernization History

**Project:** ACDA Portal — `hydra_acda_portal_public`  
**Created:** 2026-11-30  
**Status:** Draft — documentation only; do not dispatch until reviewed and approved.

## Objective

Document the application architecture and its evolution using repository evidence. Separate the architecture currently deployed/represented on the default branch, the in-progress PostgreSQL/ActiveRecord migration branch, and the intended future architecture. Preserve why the modernization is happening without presenting unfinished work as complete.

## Wiki destination

- Add or update focused pages under `wiki/` for application architecture, search/indexing, data/storage, and modernization history as supported by the evidence.
- Update `wiki/README.md` navigation.
- Keep `status.md` as a concise project-status summary; do not copy the full architecture into task files.

## Scope

1. Inspect current default branch and `feature/postgres-migration`; verify branch tips and actual file contents before describing state.
2. Map the Rails application, database, record model, file/asset storage, background processing, Solr, Blacklight, Bulkrax, and relevant external services.
3. Explain the historical ActiveFedora/Fedora architecture as historical context, not current intent.
4. Explain the goal of removing ActiveFedora as an ACDA application dependency and moving record metadata to PostgreSQL/ActiveRecord, with ActiveStorage for ACDA-managed files, while retaining Solr/Blacklight discovery.
5. Document the staged migration approach only to the extent verified by branch code and migration scripts. Distinguish code readiness from actual environment migration, data validation, production cutover, backup, and restore.
6. Explain the relationship between record metadata in PostgreSQL, file attachments in ActiveStorage, Solr search documents, and access-control data.
7. Record the required Bulkrax non-Hyrax upgrade as a coordinated but distinct workstream; include LaRita's PR #1293 context and verify upstream references where needed.
8. Identify architecture discrepancies between README, code, branches, and current wiki. Preserve unresolved decisions/questions in `NEEDS_REVIEW.md`.

## Guardrails

- ACDA is a standalone application, not Knapsack.
- Do not infer current production architecture solely from `feature/postgres-migration`.
- Do not claim the migration or production cutover is complete without environment/data evidence.
- Do not reintroduce ActiveFedora or add Hyrax as a dependency by assumption.
- Do not treat the older application README as current architecture without verification.
- Do not implement code, merge branches, run migrations, reindex Solr, or alter production data.
- Write only to the ACDA wiki in `agent-tasks`; do not attempt to modify the WVU Libraries application repository.

## Acceptance Criteria

- [ ] Default-branch and migration-branch states are distinguished with verified branch/commit references.
- [ ] Historical, current, transitioning, and intended architecture are clearly labeled.
- [ ] Data, file storage, indexing/search, import, and background processing responsibilities are explained.
- [ ] PostgreSQL migration progress is not conflated with actual data migration or production cutover.
- [ ] Bulkrax upgrade is recorded as required continuation work, separate from the broader architecture evaluation.
- [ ] Conflicts and unverified operational assumptions are listed in `NEEDS_REVIEW.md`.
- [ ] Wiki index and internal links resolve.
- [ ] A concise architecture evidence report is saved under the ACDA summaries folder.

## Dependencies

Complete after the project-history and ingestion-pipeline pages have been reviewed, or explicitly mark any source uncertainty that blocks a definitive description.
