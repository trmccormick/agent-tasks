---
status: draft
priority: HIGH
type: architecture-research-and-options-analysis
system_domain: APPLICATION_ARCHITECTURE
mvp_alignment: LONG_TERM_PLATFORM_SUSTAINABILITY
local_worker_safe: false
---

# Draft Task: Evaluate ACDA Architecture Alternatives for Bulkrax, Blacklight, and JSTOR Seeklight

**Project:** ACDA Portal — `hydra_acda_portal_public`  
**Created:** 2026-11-30  
**Status:** Draft — research and stakeholder clarification only. Do not implement a platform migration under this task.

## Objective

Determine whether ACDA should continue as a custom Rails application using Bulkrax's non-Hyrax integration and Blacklight, or whether a different ingestion and/or stewardship/discovery direction would be more sustainable. Explicitly evaluate the Seeklight possibility raised by LaRita Robinson, without assuming Seeklight is a drop-in Blacklight replacement.

## Background

The ACDA/Bulkrax non-Hyrax issue was discussed during Notch8 office hours over Slack on November 18, 2026. LaRita's November 19 message was a direct follow-up. Along with explaining her work on Bulkrax PR #1293 (non-Hyrax specs, documentation, and commits brought forward from the older branch), she said she believes ACDA may be the only application using Bulkrax in this particular way and recommended considering alternatives. She also raised the possibility of turning ACDA into a Seeklight project rather than continuing with Blacklight.

References:
- Bulkrax PR #1293: https://github.com/samvera/bulkrax/pull/1293
- Bulkrax non-Hyrax guide: https://github.com/samvera/bulkrax/wiki/Using-Bulkrax-without-Hyrax
- JSTOR Seeklight / Digital Stewardship overview: https://about.jstor.org/news/stony-brook-joins-jstor-digital-stewardship-services-charter-program/
- JSTOR Seeklight program context: https://about.jstor.org/news/brandeis-becomes-50th-jstor-stewardship-charter-institution/

Important product distinction: JSTOR Seeklight is an AI-assisted archival processing and description tool within JSTOR Digital Stewardship Services. The broader service includes digital asset management, long-term preservation through Portico, and discovery/access through JSTOR. Seeklight itself is not a direct replacement for Blacklight. The phrase “make ACDA a Seeklight project” must be clarified with LaRita and relevant JSTOR/WVU stakeholders before assigning a concrete target architecture.

## Questions to answer

### 1. Bulkrax sustainability and alternatives

- Is ACDA in fact the only, or one of very few, active applications using Bulkrax outside Hyrax in this manner?
- What does upstream PR #1293 and the non-Hyrax guide actually support today, and what remains ACDA-specific?
- What ongoing maintenance burden follows from depending on a non-Hyrax path with a custom ActiveRecord factory?
- Compare:
  1. Keep Bulkrax and upgrade to a verified release containing PR #1293.
  2. Replace Bulkrax with a focused ACDA-owned CSV import/export pipeline.
  3. Use another maintained ingestion tool or repository platform.
- Compare parser/mapping support, validation, job orchestration, retries, error reporting, re-import/idempotency, parent/child relationships, attachments, permissions, export, staff UI, testability, and maintenance ownership.
- Identify whether Bulkrax is providing substantial functionality ACDA needs or whether ACDA only uses a small subset that could be implemented more simply.

### 2. Seeklight / JSTOR Digital Stewardship fit

- Clarify what a “Seeklight project” would mean in practice: a pilot, a partnership/charter project, integration with ACDA, migration into JSTOR Digital Stewardship, or replacement of some/all ACDA functions.
- Verify current program eligibility, participation requirements, costs/funding, service terms, data ownership, APIs, export/portability, and roadmap directly with JSTOR and WVU stakeholders.
- Determine whether Seeklight supports ACDA's actual archival description and processing workflows, including human review and metadata export.
- Evaluate the broader JSTOR Digital Stewardship platform separately from Seeklight: digital asset management, preservation, public discovery/access, and interoperability.
- Identify which current ACDA capabilities would remain custom responsibilities: partner submissions, CSV validation, metadata normalization, identifiers, access restrictions, OAI-PMH, public item pages, media viewers, and institutional branding.

### 3. Blacklight and public discovery direction

- Document what ACDA currently relies on Blacklight for: Solr-backed search, facets, advanced search, result presentation, item pages, exports, and custom WVU interface components.
- Compare retaining Blacklight with using JSTOR discovery/access or another discovery interface as part of a wider platform strategy.
- Do not describe Seeklight itself as a search/discovery framework or a drop-in Blacklight replacement.
- Identify whether ACDA needs a standalone public discovery portal even if processing or stewardship moves elsewhere.

### 4. Data and migration implications

- Assess how the PostgreSQL/ActiveRecord model, ActiveStorage files, identifiers, access-control data, Solr index, OAI-PMH output, and existing URLs could be retained or migrated under each option.
- Treat the current PostgreSQL migration work as potentially useful decoupling and data-portability work, not as proof that the custom Rails application must remain the final platform.
- Identify reversible decisions and avoid irreversible migration work until the preferred direction is approved.

## Deliverables

1. A comparison matrix covering Bulkrax, a focused custom ingestion pipeline, and credible alternative platforms/tools.
2. A separate Seeklight/JSTOR Digital Stewardship fit assessment.
3. A Blacklight/public discovery options assessment.
4. A capability map showing which ACDA requirements each option covers, partially covers, or does not cover.
5. An effort/risk/operational-cost assessment, including institutional and vendor dependencies.
6. A list of questions for LaRita, JSTOR, ACDA stakeholders, and WVU Libraries leadership.
7. A recommendation with assumptions, evidence, unresolved questions, and a staged/reversible path.

## Guardrails

- ACDA is a standalone Rails application, not Knapsack.
- Do not conflate Bulkrax, Blacklight, Seeklight, and JSTOR Digital Stewardship; they serve different roles.
- Do not assume Seeklight replaces Blacklight.
- Do not assume JSTOR participation or product access is available to ACDA; verify it.
- Do not remove Bulkrax, Blacklight, Solr, or the custom Rails application as part of this research task.
- Do not add Hyrax solely to preserve Bulkrax compatibility.
- Do not treat the Bulkrax upgrade draft as an approved strategic decision. Its technical findings remain useful, but its implementation priority depends on this assessment.
- No production data migration, platform procurement, contract, or irreversible cutover without explicit approval.

## Acceptance Criteria

- [ ] LaRita's concern about ACDA's unusual non-Hyrax Bulkrax use is documented accurately.
- [ ] Stakeholders clarify what a Seeklight project would entail.
- [ ] Bulkrax continuation and credible alternatives are compared against ACDA's real requirements.
- [ ] Seeklight and the broader JSTOR Digital Stewardship platform are evaluated as distinct but related offerings.
- [ ] Blacklight's role is compared with actual discovery/access alternatives.
- [ ] Data portability and migration implications are assessed.
- [ ] Recommendation distinguishes confirmed capabilities from assumptions and requires stakeholder approval before implementation.

## Dependencies

Coordinate with the Bulkrax non-Hyrax upgrade/validation draft and the PostgreSQL migration reconciliation work. This task informs their strategic priority; it does not replace their code-level findings.
