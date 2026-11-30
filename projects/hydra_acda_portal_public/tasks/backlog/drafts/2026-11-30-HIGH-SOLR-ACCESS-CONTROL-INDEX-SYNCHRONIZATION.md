---
status: draft
priority: HIGH
type: indexing-correctness
system_domain: SOLR_PERMISSIONS
mvp_alignment: POSTGRESQL_MIGRATION
local_worker_safe: false
---

# Draft Task: Keep Solr Access-Control Fields Synchronized with ActiveRecord Permissions

**Project:** ACDA Portal  
**Created:** 2026-11-30

## Objective

Ensure changes to an access-control row reliably update the parent CongressionalRecord's Solr document, especially fields controlling visibility and access.

## Finding to verify

The new `CongressionalRecord#to_solr` reads permission values from associated AccessControl records. The record's own `after_commit` callback enqueues indexing on record create/update, but changing only a child AccessControl row may not trigger that parent callback. Verify the actual association callbacks and job flow before implementing.

## Work

1. Trace all permission mutation paths: model setters, admin UI, Bulkrax imports, direct AccessControl updates, and destroy.
2. Determine which operations can change access-control data without touching the parent record.
3. Add a reliable parent reindex mechanism for create/update/destroy of access-control rows.
4. Avoid duplicate or recursive indexing jobs.
5. Ensure destroy and reassignment of access-control rows also reindex the affected parent(s).
6. Test visibility values and access group/person fields in Solr.

## Acceptance Criteria

- [ ] All permission write paths are identified.
- [ ] Parent record is reindexed after any effective access-control change.
- [ ] Removing/reassigning permissions also reindexes affected records.
- [ ] Tests prove Solr fields change for permission-only updates.
- [ ] Search visibility behavior is verified at public and restricted levels.
- [ ] No indexing callback loop or unbounded duplicate jobs is introduced.
