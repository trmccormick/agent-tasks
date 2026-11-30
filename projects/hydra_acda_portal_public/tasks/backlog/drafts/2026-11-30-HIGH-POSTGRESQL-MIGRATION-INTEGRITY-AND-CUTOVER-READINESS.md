---
status: draft
priority: HIGH
type: migration-validation
system_domain: POSTGRESQL_ACTIVESTORAGE_DEPLOYMENT
mvp_alignment: POSTGRESQL_MIGRATION
local_worker_safe: false
---

# Draft Task: Validate ACDA PostgreSQL/ActiveStorage Migration Integrity and Cutover Readiness

**Project:** ACDA Portal  
**Created:** 2026-11-30

## Objective

Validate the staged migration path from Fedora/ActiveFedora metadata and files to PostgreSQL/ActiveRecord and ActiveStorage, and establish a safe operational cutover checklist.

## Context

The migration branch introduces a staged checkpoint where legacy Fedora and PostgreSQL coexist to permit metadata and file migration before the final Fedora-free application branch. The code migration does not prove that production/dev data has already been migrated. Treat code readiness and actual environment migration as separate states.

## Work

### Metadata migration
- Review migration tasks and mapping for all required fields and access controls.
- Decide whether original `created_at`/`updated_at` values must be preserved; current task implementation appeared to create new timestamps.
- Confirm idempotency, retry behavior, and duplicate handling.
- Batch large datasets rather than loading the full collection into memory.
- Produce counts/reconciliation reports for source vs destination records and required fields.

### File migration and storage
- Verify every attachment type and file metadata is migrated correctly.
- Avoid reading large media files fully into memory where streaming is feasible.
- Verify ActiveStorage disk/object storage persistence and volume mounts in each environment.
- Define backup/restore coverage for ActiveStorage blobs, attachments, and underlying files.
- Verify orphan detection and retry behavior for failed file transfers.

### Solr and search
- Confirm index rebuild command and supported task for the new model.
- Validate public/admin search, facets, permissions, and record detail display after migration.
- Confirm deletion/reindex behavior does not leave stale Solr documents.

### Deployment and rollback
- Inventory environment-specific services, volumes, secrets, and DB names.
- Validate Docker PostgreSQL healthcheck database target; the reviewed compose healthcheck still referenced `fcrepo` as the database name and requires confirmation.
- Document backups, cutover order, smoke tests, monitoring, and rollback boundary.
- Confirm what data is authoritative at each migration stage.

## Acceptance Criteria

- [ ] Source/destination record counts reconcile.
- [ ] Required metadata and original timestamps are handled according to an explicit decision.
- [ ] All attachment classes and representative large files are verified.
- [ ] ActiveStorage data is persistent and included in backup/restore procedures.
- [ ] Migration is restartable/idempotent or has a documented recovery procedure.
- [ ] Solr rebuild and permission-sensitive search are verified.
- [ ] PostgreSQL healthcheck uses the actual configured database.
- [ ] Cutover and rollback runbooks are reviewed before any production operation.
- [ ] No claim of completed environment migration is made until the actual environment is verified.

## Dependencies

Coordinate with the model/factory, identifier, URL/thumbnail, and Solr synchronization tasks. Do not run production migration or destructive data operations as part of this task without explicit approval.
