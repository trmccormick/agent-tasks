---
status: draft
priority: HIGH
type: background-processing-reliability
system_domain: IMPORT_PIPELINE_JOBS
mvp_alignment: ACDA_IMPORT_EXPORT_RELIABILITY
local_worker_safe: false
---

# Draft Task: Verify ACDA's Post-Import Processing and Background Job Reliability

**Project:** ACDA Portal — `hydra_acda_portal_public`  
**Created:** 2026-12-03  
**Status:** Draft — do not dispatch until the current branch and migration state are confirmed.

## Objective

Verify that successful CSV/Bulkrax imports trigger the correct ACDA-specific downstream processing, and that media retrieval, preview/thumbnail generation, retries, and failures are observable and recoverable. A successful Bulkrax import alone must not be treated as proof that the complete ingestion pipeline succeeded.

## Prerequisites

- Confirm the current application branch and whether this work is being evaluated on the existing Rails 7 branch or the PostgreSQL/ActiveRecord modernization branch.
- Read the ACDA wiki data-source and content-responsibility pages and the partner CSV/asset-processing documentation draft.
- Inspect current job classes, callbacks, service objects, queue configuration, and tests before proposing code changes.
- Coordinate with the URL/preview/thumbnail behavior task; avoid duplicating its media behavior scope.

## Scope

1. Trace the complete path from CSV upload and Bulkrax import through ACDA-specific post-import processing.
2. Identify which events or callbacks enqueue each job and whether imports can complete without required downstream work being scheduled.
3. Map partner-specific processing paths, including supplied preview/thumbnail reuse, PDF retrieval, preview extraction, image generation, and local asset persistence where applicable.
4. Verify queue adapter, worker process configuration, retry/discard behavior, idempotency, and failure visibility.
5. Determine how operators identify records whose import succeeded but whose downstream processing failed or never ran.
6. Add or update focused tests for job enqueueing, successful processing, retryable failures, permanent failures, and safe reprocessing.
7. Recommend operational recovery/reporting steps; do not run bulk repair or reprocessing against production data.

## Out of scope

- Replacing Bulkrax or changing the preferred standalone Blacklight architecture.
- Broad rewrite of all partner ingestion logic.
- Production data repair, bulk reprocessing, or deployment.
- PostgreSQL cutover or destructive migration operations.
- UI redesign beyond a separately approved, bounded frontend task.

## Acceptance criteria

- [ ] The import-to-processing flow is documented from code, including partner-specific branches.
- [ ] Every required downstream job has a verified enqueue trigger and worker/queue path.
- [ ] Failure, retry, idempotency, and operator visibility behavior are described and tested.
- [ ] Missing or orphaned processing states can be identified safely.
- [ ] Focused tests pass, or gaps and blockers are documented.
- [ ] Findings are reconciled with the URL/preview/thumbnail task and project wiki.
- [ ] No production bulk processing or data modification is performed.

## Ownership

Tracy owns backend job, queue, and integration changes. A frontend developer may receive a separate, narrowly scoped presentation task only if the audit identifies a concrete operator-facing or public UI need. Confirm capacity before assignment.
