---
status: draft
priority: HIGH
type: data-integrity
system_domain: IDENTIFIERS_POSTGRESQL
mvp_alignment: POSTGRESQL_MIGRATION
local_worker_safe: false
---

# Draft Task: Make CongressionalRecord Identifier Assignment Safe and Unique

**Project:** ACDA Portal  
**Created:** 2026-11-30

## Objective

Prevent blank, invalid, or colliding identifiers from becoming PostgreSQL primary keys during import or record creation.

## Finding to verify

The reviewed replacement's `assign_id` path can return an empty string when the source identifier is nil or contains only stripped special characters. PostgreSQL accepts an empty string as a text primary key, but only one row can own it. Different source identifiers may also normalize to the same ID. Verify exact current code and database constraints before changing behavior.

## Work

1. Define canonical identifier normalization and the relationship between source identifier and primary key.
2. Decide how missing/invalid identifiers are handled: reject with actionable import error or use a documented stable identifier strategy.
3. Detect normalization collisions before persistence.
4. Add database-level uniqueness/nonblank constraints where compatible with existing records.
5. Provide a preflight report for current data that would violate the rules.
6. Ensure Bulkrax re-imports resolve the same record deterministically.
7. Ensure identifier changes cannot silently orphan ActiveStorage associations or Solr documents.

## Guardrails

- Do not silently generate arbitrary IDs without preserving source identifier traceability.
- Do not change existing IDs without a migration plan.
- Do not use legacy Fedora-specific identifier repair rake tasks as-is.
- Do not assume that changing metadata identifier and changing primary key are interchangeable.

## Acceptance Criteria

- [ ] Canonicalization rules are documented.
- [ ] Blank and invalid identifiers fail safely with actionable errors.
- [ ] Collision detection is tested.
- [ ] Database constraints enforce the agreed invariants.
- [ ] Bulkrax create/update/re-import behavior is tested.
- [ ] Existing data preflight results are documented before any data rewrite.
