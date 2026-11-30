# ACDA Portal — Project Status & Task Tracking
**Last Updated:** 2026-11-30  
**Repository:** https://github.com/wvulibraries/hydra_acda_portal_public  
**Current review branch:** `feature/postgres-migration`

## Project identity and boundaries

ACDA Portal is a standalone Rails application and the non-Hyrax Bulkrax consumer discussed in LaRita Robinson's Slack message. It is **not** Knapsack and must not inherit Knapsack-specific paths, dependency overrides, deployment instructions, or application configuration.

The modernization goal is to remove ActiveFedora as an ACDA application dependency and move ACDA's own record/indexing metadata to PostgreSQL/ActiveRecord, while retaining the existing Solr/Blacklight discovery experience. ACDA is primarily a discovery portal/search engine that aggregates and indexes descriptive data from multiple sources. One important source is WVU Libraries pages, whose data ACDA pulls in; those pages/content are hosted by WVU Libraries. That is not the only source, and ACDA also hosts some of the data/pages involved. The location and ownership of the descriptive record, ACDA's public page, and the underlying digital object may differ by source. ACDA is not intended to be a comprehensive preservation repository, but do not assume that every object or page is external. Classify local records, pages, files, and ActiveStorage attachments by their actual role before making storage or preservation assumptions. Bulkrax's non-Hyrax support is a related upstream ingestion dependency, but it is distinct from the ActiveFedora removal.

## Current implementation reviewed

The reviewed `feature/postgres-migration` branch:
- Replaces the old `Acda < ActiveFedora::Base` model with `CongressionalRecord < ApplicationRecord`.
- Adds PostgreSQL-backed record metadata, AccessControl rows, and ActiveStorage attachments.
- Adds a custom Bulkrax factory for the ActiveRecord model.
- Removes Fedora service/dependency configuration from the final application branch.
- Retains Solr/Blacklight indexing and discovery.
- Includes a staged migration checkpoint where Fedora and PostgreSQL coexist to transfer metadata and files before the final Fedora-free application state.

At review time this branch was 45 commits ahead of `main` and 3 commits behind. Recheck current SHAs and divergence before reconciliation. No actual environment data migration or production cutover has been verified by this review.

## Architecture decision now required

LaRita's November 19 follow-up also raised a strategic concern: she believes ACDA may be the only application using Bulkrax in this particular non-Hyrax way and advised considering alternatives. The November 18 Notch8 office-hours discussion is the origin of this concern; the November 19 Slack note and PR #1293 were a direct follow-up, not a generic upstream announcement.

Do not treat upgrading Bulkrax as an automatic decision. Before committing to it, compare the long-term cost and supportability of:
- Continuing with Bulkrax's non-Hyrax path and ACDA's custom ActiveRecord object factory.
- Replacing Bulkrax with a narrower ACDA-owned CSV/import-export pipeline or another supported ingestion approach.
- Adopting or integrating another metadata aggregation, discovery, or collection-presentation approach where that better fits ACDA's requirements.

Also assess the likely suggestion of exploring Project Blacklight's Spotlight. Spotlight is a Rails engine built on Blacklight, not a replacement for Blacklight or a preservation repository. Determine whether its curated exhibits, collection landing pages, and presentation tools add value to ACDA's existing Solr/Blacklight discovery portal, given that ACDA aggregates data from multiple sources, including WVU Libraries pages, and has a mix of locally hosted data/pages and links to content hosted elsewhere. Compare retaining plain Blacklight with adding Spotlight; do not assume a migration is needed. The user initially recalled the name as Seeklight but now believes Spotlight was intended. Keep JSTOR Seeklight separate and only investigate it if stakeholders confirm that was the product meant.

The Bulkrax upgrade draft remains useful as a technical compatibility work package, but its implementation should be informed by this architecture review. No platform migration or replacement is authorized by this research task.

## Review findings requiring work

1. **Bulkrax non-Hyrax integration:** This work follows the ACDA/Bulkrax issue raised during Notch8 office hours over Slack on November 18, 2026; LaRita's November 19 message was a direct follow-up to that discussion. ACDA pins an older commit from `hydra-rails-7-support`. LaRita's November 19, 1:03 PM Slack message said PR #1293 was not merged yet; it was subsequently merged into Bulkrax `main` later on November 19 (merge commit `6041819e0ef2c34f04c7a831f1b291343503a012`). Review the non-Hyrax guide and select a real released version only after checking release contents. Do not assume the anticipated 10.1 release exists.
2. **Model/factory tests:** No direct replacement `CongressionalRecord` model spec or dedicated Bulkrax factory spec was found in the reviewed branch.
3. **Legacy behavior parity:** Old `Acda` URL formatting, preview derivation, and automatic thumbnail generation behavior are not clearly restored in the ActiveRecord model/jobs.
4. **Solr permissions:** Verify that changes to AccessControl rows reindex the parent record; parent callbacks alone may not cover permission-only changes.
5. **Identifier integrity:** Verify blank/invalid identifiers and collisions before relying on normalized identifiers as PostgreSQL primary keys.
6. **Migration integrity:** Decide whether timestamps must be preserved; use batching/streaming for large records and files; validate ActiveStorage persistence and backups.
7. **Operational configuration:** Verify Docker PostgreSQL healthcheck database name and the actual Solr reindex procedure for the new model.
8. **Branch reconciliation:** Audit current `main` and `feature/postgres-migration` tips before integrating the three missing main commits.

These are review findings and work items, not proof that all are confirmed production defects. Each draft task requires implementation-time verification.

## Task tracking

- There are **no active implementation tasks** after retiring the stale task files on 2026-11-30.
- New work is staged as drafts under `tasks/backlog/drafts/`.
- Do not dispatch a draft until the current branch and file paths have been rechecked and the task is approved.
- Retired legacy tasks and the reasons they were retired are recorded in `tasks/retired/2026-11-30-RETIRED-STALE-LEGACY-TASKS.md`.
- Existing historic task files in backlog should not be treated as current merely because they remain in Git history or folders.

## Draft work packages

1. Bulkrax non-Hyrax upgrade and validation.
2. ActiveRecord model and Bulkrax factory test coverage.
3. Restore legacy URL, preview, and thumbnail behavior.
4. Solr access-control index synchronization.
5. Identifier assignment and uniqueness.
6. PostgreSQL/ActiveStorage migration integrity and cutover readiness.
7. Reconcile the PostgreSQL migration branch with current main.
8. Evaluate Bulkrax alternatives and the longer-term Blacklight versus Blacklight+Spotlight direction before treating the Bulkrax upgrade as the default path. Model ACDA as a multi-source metadata aggregation and discovery portal with mixed local and external hosting, not as an exclusively outbound-link directory.

## Required project guardrails

- ACDA is standalone; do not conflate it with `wvu_knapsack`.
- No reintroduction of ActiveFedora as an application dependency.
- No Hyrax dependency added to make Bulkrax work.
- Code wins over stale docs; record discrepancies rather than silently rewriting history.
- Separate code implementation from actual data migration and production cutover.
- No destructive data operation, force-push, or production migration without explicit approval.
