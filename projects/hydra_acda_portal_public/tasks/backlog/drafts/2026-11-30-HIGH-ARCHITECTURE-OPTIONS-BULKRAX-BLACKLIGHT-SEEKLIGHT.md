---
status: draft
priority: HIGH
type: architecture-research-and-options-analysis
system_domain: APPLICATION_ARCHITECTURE
mvp_alignment: LONG_TERM_PLATFORM_SUSTAINABILITY
local_worker_safe: false
---

# Draft Task: Evaluate ACDA Architecture Alternatives for Bulkrax, Blacklight, and Spotlight

**Project:** ACDA Portal — `hydra_acda_portal_public`  
**Created:** 2026-11-30  
**Status:** Draft — research and stakeholder clarification only. Do not implement a platform migration under this task.

> **Scope update — 2026-12-03:** The platform-direction decision is settled: ACDA remains a standalone Blacklight discovery application. Do not repeat a generic Blacklight-versus-Spotlight platform evaluation or treat Spotlight as an active alternative. This draft is retained only for the remaining source/hosting responsibility map and a separate, longer-term assessment of Bulkrax maintenance options. The required Bulkrax upgrade remains its own implementation task and must not wait for this research. Seeklight should be investigated only if LaRita confirms that was the product she meant.

## Objective

Evaluate whether Spotlight would add value to ACDA's existing Blacklight discovery experience and assess the long-term maintainability of ACDA's non-Hyrax Bulkrax integration. **The Bulkrax upgrade is required regardless of this strategic research** and is tracked separately; this task must not delay it or treat replacing Bulkrax as a prerequisite. Evaluate Spotlight as an extension to Blacklight, not a replacement. Confirm with LaRita whether Spotlight was the product she had in mind; JSTOR Seeklight is a separate, conditional possibility only if she confirms that name.

## Background

The ACDA/Bulkrax non-Hyrax issue was discussed during Notch8 office hours over Slack on November 18, 2026. LaRita's November 19 message was a direct follow-up. Along with explaining her work on Bulkrax PR #1293 (non-Hyrax specs, documentation, and commits brought forward from the older branch), she said she believes ACDA may be the only application using Bulkrax in this particular way and recommended considering alternatives. A possible alternative name was initially recalled as Seeklight; Tracy now believes the product meant was Project Blacklight's Spotlight. Confirm this with LaRita rather than treating the identification as certain.

**ACDA's actual role (clarified by Tracy, 2026-11-30):** ACDA is primarily a search/discovery portal that aggregates descriptive data from multiple sources. One important source is WVU Libraries pages: ACDA pulls data from those pages, which WVU Libraries hosts. That is not the only source; ACDA also hosts some of the data/pages involved. The source of metadata, location of ACDA's public-facing page, and location of the underlying digital object may differ from record to record. ACDA is not intended to be its own comprehensive preservation system, but it is inaccurate to assume all content is externally hosted. Evaluate discovery, metadata aggregation/normalization, local data management, and links to source content. Map actual file/object responsibilities before assuming ACDA must preserve source masters.

References:
- Bulkrax PR #1293: https://github.com/samvera/bulkrax/pull/1293
- Bulkrax non-Hyrax guide: https://github.com/samvera/bulkrax/wiki/Using-Bulkrax-without-Hyrax
- JSTOR Seeklight / Digital Stewardship overview: https://about.jstor.org/news/stony-brook-joins-jstor-digital-stewardship-services-charter-program/
- JSTOR Seeklight program context: https://about.jstor.org/news/brandeis-becomes-50th-jstor-stewardship-charter-institution/

**Spotlight distinction:** Project Blacklight's Spotlight is a Ruby on Rails engine that extends Blacklight. It adds curated exhibits, exhibit pages, and collection-presentation tools; it is not a replacement for Blacklight and is not a preservation repository. Official project: https://github.com/projectblacklight/spotlight. Compare plain Blacklight with Blacklight+Spotlight for ACDA's discovery use case.

**Seeklight distinction:** JSTOR Seeklight is a separate AI-assisted archival processing/description product within JSTOR Digital Stewardship Services. It is not Spotlight and is not a Blacklight replacement. Keep it out of the primary evaluation unless LaRita confirms she meant Seeklight.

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

### 2. Blacklight and Spotlight discovery fit

- Document what ACDA currently relies on Blacklight for: Solr-backed search, facets, advanced search, result presentation, item pages, exports, and custom WVU interface components.
- Compare retaining the existing Blacklight application with adding Spotlight as an engine. Spotlight is additive: assess its exhibit authoring, curated pages, collection landing pages, and storytelling features against actual ACDA needs.
- Establish whether ACDA needs curated exhibits and editorial collection presentation, or primarily a searchable catalog aggregating multiple metadata sources with a mix of locally hosted pages/data and links to source content. Do not assume Spotlight is necessary for core search/facets.
- Check Spotlight releases for compatibility with ACDA's Rails, Ruby, Blacklight, and Solr versions. Assess upgrade constraints and customization burden.
- Identify whether ACDA needs a standalone public discovery portal even if metadata processing or source content hosting changes.

### 3. Ownership, source, and hosting boundaries

- Map all significant data sources, including the WVU Libraries pages from which ACDA pulls data, and identify other sources rather than treating WVU as the only source.
- For each source, distinguish: where source metadata originates; what ACDA harvests or receives; what ACDA normalizes and stores; what ACDA indexes in Solr; which public-facing pages ACDA hosts; and where the underlying digital object is hosted and preserved.
- Account for the mixed model: some data/pages are hosted by ACDA, some source pages/content are hosted by WVU Libraries, and other records may point to other external systems. Do not classify every record as an outbound link or every item as externally hosted.
- Identify what ACDA actually stores locally (for example descriptive metadata, access-control records, page content, thumbnails/derivatives, interface assets, or temporary import files) and the purpose/retention expectations for each.
- Do not treat ActiveStorage adoption as evidence that ACDA is becoming a preservation repository. Do not assume preservation-master storage, fixity, format migration, or archival storage workflows are ACDA requirements unless stakeholders confirm them.
- Verify outbound URL stability, link validation/repair expectations, source attribution, and behavior when partner content moves or becomes unavailable.

### 4. Conditional Seeklight clarification

- Ask LaRita whether she meant Project Blacklight Spotlight or JSTOR Seeklight.
- Only if she confirms JSTOR Seeklight, evaluate whether an AI-assisted archival processing tool or broader JSTOR Digital Stewardship relationship addresses an ACDA requirement. Keep it distinct from public discovery and from Spotlight.

### 5. Data and migration implications

- Assess how ACDA-owned PostgreSQL/ActiveRecord metadata, identifiers, access-control data, Solr index, OAI-PMH output, and existing outbound URLs could be retained or migrated under each option. Distinguish these from source content and preservation masters hosted elsewhere. Determine what ActiveStorage files actually represent.
- Treat the current PostgreSQL migration work as potentially useful decoupling and data-portability work, not as proof that the custom Rails application must remain the final platform.
- Identify reversible decisions and avoid irreversible migration work until the preferred direction is approved.

## Deliverables

1. A comparison matrix covering Bulkrax, a focused custom ingestion pipeline, and credible alternative platforms/tools.
2. A Blacklight versus Blacklight+Spotlight discovery fit assessment.
3. A source-and-hosting map distinguishing harvested metadata, ACDA-managed metadata/indexes/pages, WVU Libraries-hosted pages, other source systems, and the location of underlying digital objects.
4. A conditional Seeklight/JSTOR assessment only if LaRita confirms that product was intended.
5. A capability map showing which ACDA requirements each option covers, partially covers, or does not cover.
6. An effort/risk/operational-cost assessment, including institutional and vendor dependencies.
7. A list of questions for LaRita, ACDA stakeholders, and WVU Libraries leadership (and JSTOR only if Seeklight is confirmed).
8. A recommendation with assumptions, evidence, unresolved questions, and a staged/reversible path.

## Guardrails

- ACDA is a standalone Rails application, not Knapsack.
- Do not conflate Bulkrax, Blacklight, Spotlight, JSTOR Seeklight, and JSTOR Digital Stewardship; they serve different roles.
- Spotlight extends Blacklight; it does not replace it.
- Do not assume ACDA needs to become a preservation repository; verify the actual data and file responsibilities. Equally, do not assume ACDA is only a directory of externally hosted content: it aggregates multiple sources and hosts some of its own data/pages.
- Do not assume JSTOR participation or product access is available to ACDA; investigate only if Seeklight is confirmed.
- Do not remove Bulkrax, Blacklight, Solr, or the custom Rails application as part of this research task.
- Do not add Hyrax solely to preserve Bulkrax compatibility.
- The Bulkrax upgrade is a required, separate workstream and must not be delayed by this Spotlight/architecture exploration. This task may inform longer-term maintenance planning but does not cancel or replace the upgrade.
- No production data migration, platform procurement, contract, or irreversible cutover without explicit approval.

## Acceptance Criteria

- [ ] LaRita's concern about ACDA's unusual non-Hyrax Bulkrax use is documented accurately.
- [ ] LaRita confirms whether she meant Spotlight or JSTOR Seeklight.
- [ ] Long-term Bulkrax maintenance considerations are documented separately from the required immediate upgrade.
- [ ] Blacklight alone is compared with Blacklight+Spotlight against ACDA's actual discovery needs.
- [ ] The multiple source systems and mixed local/external hosting pattern are mapped, including WVU Libraries pages, ACDA-hosted data/pages, and underlying digital-object locations.
- [ ] Data portability and migration implications are assessed.
- [ ] Recommendation distinguishes confirmed capabilities from assumptions and requires stakeholder approval before implementation.

## Dependencies

Coordinate with the Bulkrax non-Hyrax upgrade/validation draft and the PostgreSQL migration reconciliation work. This task informs their strategic priority; it does not replace their code-level findings.


## Decision update — 2026-12-01

Tracy has now confirmed the preferred direction: ACDA remains a standalone Blacklight discovery application. The existing Blacklight work reviewed is the best fit for ACDA's role aggregating metadata about materials held across multiple sites, including WVU Knapsack and other partner repositories. ACDA is not being migrated into Knapsack. Spotlight is not an active competing platform option; revisit only if a specific need for curated exhibits/collection storytelling is demonstrated. Do not spend further effort producing a generic Blacklight-versus-Spotlight recommendation. The remaining useful research in this draft is the source/hosting map and longer-term Bulkrax sustainability, both separate from the required Bulkrax upgrade task. This decision supersedes the earlier open-ended platform comparison in this draft; retain the original text as historical context.
