---
status: draft
priority: HIGH
type: test-coverage-and-correctness
system_domain: DATA_MODEL_BULKRAX
mvp_alignment: POSTGRESQL_MIGRATION
local_worker_safe: false
---

# Draft Task: Establish Direct Tests for CongressionalRecord and the Bulkrax Factory

**Project:** ACDA Portal — standalone Rails application  
**Created:** 2026-11-30

## Objective

Replace the missing ActiveFedora-era model coverage with direct tests for the new ActiveRecord domain model and its Bulkrax object factory.

## Background

The PostgreSQL migration replaces `Acda < ActiveFedora::Base` with `CongressionalRecord < ApplicationRecord`, PostgreSQL persistence, ActiveStorage attachments, and a custom Bulkrax factory. The reviewed branch did not contain a replacement model spec or a dedicated factory spec. A passing broad suite is not sufficient evidence for this core replacement.

## Required review and test areas

### CongressionalRecord
- Creation, update, destroy, and identifier assignment.
- Required/optional metadata and empty-field normalization.
- All ActiveStorage attachments: image, thumbnail, PDF, audio, video.
- Permission/access-control associations and visibility mapping.
- Solr document serialization: metadata, model field, file-presence fields, access groups/users.
- Callback behavior and job enqueueing.
- Invalid/missing/duplicate identifiers and database constraints.
- Existing records and legacy data compatibility.

### Bulkrax factory
- Build/create/update/find behavior using the configured system identifier.
- Attribute filtering and type conversion for PostgreSQL columns.
- Identifier and ID behavior, including re-imports.
- Parent/child relationships and repeat import behavior.
- Multi-valued metadata handling.
- Visibility and access-control mapping.
- Missing parent and malformed row errors.
- Attachment/file handling with the actual repository implementation.

## Guardrails

- Do not restore ActiveFedora as an application dependency.
- Do not add Hyrax as a dependency.
- Keep tests aligned with ACDA's standalone Rails application.
- Do not make assumptions from Knapsack's configuration.
- Avoid broad test rewrites unrelated to this migration.

## Acceptance Criteria

- [ ] A focused `CongressionalRecord` model spec exists and covers the behaviors above.
- [ ] A focused Bulkrax factory spec exists.
- [ ] Tests cover create, update, re-import, relationship, permission, and attachment paths.
- [ ] Database constraints are tested, not just model validations.
- [ ] Solr callbacks are asserted using test doubles or the project's supported Solr test setup.
- [ ] Test suite runs in the ACDA-supported container/environment.
- [ ] Missing coverage and unresolved design decisions are listed explicitly.

## Dependencies

Coordinate with the Bulkrax upgrade task and Solr permission-index synchronization task. This task should establish baseline tests before those changes are merged where practical.
