# Needs Review

Short-list of items flagged for Claude (planning review) or human decision.

---

## Entry template

### [DATE] — [task name or file]
**What happened**: 
**What I already checked**: 
**What needs a second opinion**: 
**Status**: OPEN / RESOLVED (date + how)

---

## Current entries

### 2026-11-19 — Bulkrax PR #1293: non-Hyrax path docs and fixes

**What happened (contemporaneous Slack notice, 2026-11-19)**: The message was a direct follow-up to the ACDA/Bulkrax issue discussed during Notch8 office hours over Slack on November 18, the previous day. At 1:03 PM on November 19, LaRita Robinson told Tracy that she had added specs for Bulkrax's non-Hyrax path, documentation for that path, and commits that had existed only on the older branch to make moving to Bulkrax 10 more feasible. She explicitly said the PR was **not merged yet** and described the work as coming soon. At 1:09 PM she supplied PR [#1293](https://github.com/samvera/bulkrax/pull/1293) and the guide [Using Bulkrax without Hyrax](https://github.com/samvera/bulkrax/wiki/Using-Bulkrax-without-Hyrax). This is the historical state of the announcement, not the PR's current state.

**Current verification (2026-11-30)**:
- PR #1293 was subsequently merged into Bulkrax `main` on November 19, 2026 (merge commit `6041819e0ef2c34f04c7a831f1b291343503a012`). This is later than LaRita's 1:03 PM announcement that it was not yet merged. The PR records later same-day review fixes as well.
- The upstream README documents non-Hyrax CSV import/export specs for a minimal Rails app using a stand-in object factory.
- Upstream explicitly notes that this coverage is limited: it does not cover every parser, collections, file sets, or a repository-backed Fedora/Solr workflow.
- ACDA's reviewed migration branch pins commit `1960bacc48fbb48c5d6f697a9849ddb1a823f867` from `hydra-rails-7-support`. Confirm the actual target branch Gemfile/lockfile before changing it.
- LaRita's message anticipated Bulkrax 10.1. Do not treat that as a released version without checking RubyGems/tags at implementation time; the release history checked for this review showed 10.0.1 as the latest published version.

**What needs follow-up**:
1. Map PR #1293 changes and the non-Hyrax guide to ACDA's custom object factory/configuration.
2. Select a published version containing the changes, or document why a commit pin is temporarily required.
3. Test ACDA-specific CSV import/export, parent/child relations, re-imports, multi-value fields, permissions, and file attachment behavior.
4. Keep this separate from the ActiveFedora removal work, while verifying the two workstreams together.

**Status**: RESOLVED as an upstream-waiting item (2026-11-30): PR #1293 was subsequently merged into upstream main; this does not change the historical fact that it was still open when LaRita messaged at 1:03 PM. OPEN as an ACDA implementation/upgrade task; see `tasks/backlog/drafts/2026-11-30-HIGH-BULKRAX-NON-HYRAX-UPGRADE-AND-VALIDATION.md`.


### 2026-11-30 — Strategic alternatives: Bulkrax, Blacklight, and Spotlight

**What happened**: In the November 18 Notch8 office-hours discussion over Slack, the ACDA/Bulkrax non-Hyrax issue was raised. LaRita Robinson's November 19 message was a direct follow-up. In addition to describing her non-Hyrax specs/documentation and PR #1293 work, she said she believes ACDA may be the only application using Bulkrax this way and advised considering alternatives. The possible alternative name was initially recalled as “Seeklight,” but Tracy now believes the product meant was **Spotlight**, the Project Blacklight Rails engine. This identification is plausible but should be confirmed with LaRita before treating it as her exact recommendation.

**ACDA's role clarified by Tracy (2026-11-30)**: ACDA is primarily a search/discovery portal aggregating descriptive data from multiple sources. One important source is WVU Libraries pages: ACDA pulls data from those pages, which WVU Libraries hosts. That is not the only source; ACDA also hosts some of the data/pages involved. The source of metadata, location of ACDA's public-facing page, and location of the underlying digital object can vary. ACDA is not intended to be its own comprehensive preservation system, but it is also inaccurate to characterize all of its data or pages as externally hosted. Map local versus external data and object locations before drawing storage or preservation conclusions.

**What I already checked**:
- Project Blacklight Spotlight is a Rails engine that extends Blacklight. It adds exhibit/curation and collection-presentation capabilities; it is not a replacement for Blacklight and is not a preservation repository.
- Because ACDA aggregates descriptive data from multiple sources—including WVU Libraries pages—and has a mix of locally hosted data/pages and externally hosted content, compare the current Blacklight discovery layer with Blacklight plus Spotlight. Spotlight may be useful for curated exhibits, thematic collection pages, and partner-facing presentation, but it should not be assumed necessary for ordinary search, facets, or links to source content.
- JSTOR Seeklight is a separate product: an AI-assisted archival processing/description tool within JSTOR Digital Stewardship Services. Do not conflate it with Spotlight. Reopen Seeklight research only if LaRita confirms that was the product she meant.
- Bulkrax's upstream non-Hyrax test coverage is limited and does not by itself establish that ACDA's full workflow is supported.

**What needs a second opinion / decision**:
1. Confirm the extent to which ACDA is an exceptional non-Hyrax Bulkrax use case and what upstream support/maintenance can realistically be expected.
2. Compare staying with Bulkrax against a focused ACDA-owned CSV/import/export pipeline and other ingestion approaches, without assuming ACDA needs a preservation repository.
3. Confirm with LaRita whether she meant Project Blacklight Spotlight or JSTOR Seeklight.
4. Compare current Blacklight with Blacklight+Spotlight against ACDA's actual discovery needs: search, facets, result/item pages, external content links, partner/collection landing pages, and curated exhibits.
5. Establish whether ACDA needs curated exhibit authoring and collection storytelling, or primarily a searchable catalog with outbound links. Do not assume Spotlight is needed simply because it is available.
6. Map the multiple data sources and hosting boundaries: which metadata is harvested from WVU Libraries pages and other sources, which records/pages/data ACDA hosts itself, and where each underlying digital object is hosted and preserved. Distinguish source metadata, ACDA's normalized/indexed representation, ACDA public pages, local files/derivatives, and linked objects. Do not assume a single hosting pattern or design a preservation workflow for ACDA unless requirements say one is needed.
7. Assess Spotlight version compatibility with ACDA's Rails/Ruby versions, Solr/Blacklight configuration, upgrade burden, and customization effort.
8. Keep JSTOR Seeklight as a distinct, conditional alternative only if confirmed; it is not the same product as Spotlight.
9. Keep PostgreSQL/ActiveRecord migration findings separate from the platform decision; the migration may improve data portability even if the final discovery direction changes.

**Status**: OPEN — strategic research and stakeholder clarification required. No platform replacement, Seeklight adoption, or Bulkrax removal is authorized by this entry. See `tasks/backlog/drafts/2026-11-30-HIGH-ARCHITECTURE-OPTIONS-BULKRAX-BLACKLIGHT-SEEKLIGHT.md` (filename retained; scope now centers on Spotlight).
