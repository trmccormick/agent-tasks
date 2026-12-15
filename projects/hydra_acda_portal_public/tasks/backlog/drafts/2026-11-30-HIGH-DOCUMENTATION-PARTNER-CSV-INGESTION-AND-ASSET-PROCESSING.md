---
status: draft
resume: false
priority: HIGH
type: documentation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Draft Task: Document ACDA's Partner CSV Ingestion and Asset-Processing Pipeline

**Project:** ACDA Portal — `hydra_acda_portal_public`  
**Created:** 2026-11-30  
**Status:** Draft — documentation only; do not dispatch until reviewed and approved.

## Objective

Create an accurate end-to-end account of how partner metadata and content enter ACDA, how imported records are processed, and how assets become available to the public portal. This is a core part of ACDA's identity and must not be reduced to “Bulkrax imports CSVs.”

## Wiki destination

- Update `wiki/data-sources-and-content.md`.
- Add a dedicated `wiki/partner-ingestion-and-processing.md` page if the detail is too large for the existing page.
- Update `wiki/README.md` navigation when adding a page.

## Confirmed workflow context to preserve

Sarah Almond generally receives CSV files from the institutions or systems hosting the data; those source systems are expected to provide the CSVs. Sarah uploads the CSV to ACDA. Bulkrax participates in importing records into ACDA's database, but it is only one stage of the larger workflow. ACDA's custom jobs/processors then perform partner-specific processing and retrieval.

Depending on what each source provides, ACDA may reuse a supplied thumbnail, retrieve a PDF, extract its first page, generate a full-size image and thumbnail, retrieve other media, and store assets needed for ACDA presentation. Different partners and systems expose different metadata, URLs, thumbnails, and file formats.

Treat this as project-staff-provided workflow context and verify implementation details against the code. Do not imply Sarah personally performs downstream processing.

## Scope

1. Document partner/source responsibilities and the CSV handoff contract at the level currently known.
2. Trace the actual import path from CSV upload through Bulkrax, record creation/update, and ACDA-specific post-import processing.
3. Identify custom jobs, callbacks, processors, rake tasks, and admin/manual triggers involved after import.
4. Map supported source/asset cases: partner-supplied thumbnail, preview image, PDF-to-first-page image, generated full-size image/thumbnail, audio/video, and any locally hosted content.
5. Distinguish original source URLs, partner-supplied thumbnails, retrieved source files, generated derivatives, and ACDA-hosted pages/data.
6. Explain that partner behavior varies; do not assume every source provides the same columns, URLs, or media.
7. Identify where the PostgreSQL/ActiveStorage migration changes or may change this lifecycle, and mark parity questions for verification rather than claiming defects.
8. Record failure/retry behavior and manual intervention paths only where code or operational evidence confirms them.

## Guardrails

- Do not describe Bulkrax as the complete ingestion/processing system.
- Do not assume all digital objects are hosted externally or that all assets are preservation masters.
- Do not assume all source systems supply thumbnails or PDFs.
- Do not label an unverified trigger or missing callback a confirmed defect; record it as a question to test.
- Do not change application code or partner data.
- Preserve the distinction between staff-reported workflow and code-verified implementation.
- Write only to the ACDA wiki in `agent-tasks`, not the WVU Libraries application repository.

## Acceptance Criteria

- [ ] End-to-end CSV-to-record-to-custom-processing lifecycle is documented.
- [ ] Sarah's CSV upload role and partner/source responsibility are accurately represented.
- [ ] Bulkrax and ACDA-specific downstream processing are clearly distinguished.
- [ ] Partner-specific variation and asset/derivative distinctions are explicit.
- [ ] Current implementation is supported by file/class/job references and reported workflow is labeled as such.
- [ ] Unknown triggers, edge cases, and migration parity questions are added to `NEEDS_REVIEW.md`.
- [ ] Wiki navigation and cross-links resolve.
- [ ] A concise evidence/change report is saved under the ACDA summaries folder.

## Dependencies

Coordinate with the public portal behavior documentation, but do not wait for modernization implementation. This task documents the current and transitioning pipeline.
