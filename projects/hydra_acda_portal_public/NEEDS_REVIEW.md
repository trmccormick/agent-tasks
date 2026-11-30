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


### 2026-11-30 — Strategic alternatives: Bulkrax, Blacklight, and JSTOR Seeklight

**What happened**: In the November 18 Notch8 office-hours discussion over Slack, the ACDA/Bulkrax non-Hyrax issue was raised. LaRita Robinson's November 19 message was a direct follow-up. In addition to describing her non-Hyrax specs/documentation and PR #1293 work, she said she believes ACDA may be the only application using Bulkrax this way and advised considering alternatives. She also raised the possibility of turning ACDA into a Seeklight project rather than continuing with the current Blacklight direction.

**What I already checked**:
- JSTOR describes Seeklight as an AI-assisted collections processing/description tool within JSTOR Digital Stewardship Services.
- The broader JSTOR Stewardship offering includes digital asset management, long-term preservation through Portico, and discovery/access through JSTOR.
- Seeklight is not a drop-in replacement for Blacklight. A Seeklight-centered direction would need to be evaluated as a broader workflow/platform strategy, including what happens to ACDA's custom Rails application, public discovery experience, data, files, identifiers, and integrations.
- Bulkrax's upstream non-Hyrax test coverage is limited and does not by itself establish that ACDA's full workflow is supported.

**What needs a second opinion / decision**:
1. Confirm the extent to which ACDA is an exceptional non-Hyrax Bulkrax use case and what upstream support/maintenance can realistically be expected.
2. Compare staying with Bulkrax, building/maintaining a focused ACDA import/export pipeline, and adopting another ingestion or repository platform.
3. Clarify what LaRita meant by an ACDA Seeklight project: participation in JSTOR Seeklight/Digital Stewardship, a pilot/integration, or a broader replacement of the custom application.
4. Determine whether Seeklight's processing capabilities and JSTOR's broader platform meet ACDA's archival description, file management, preservation, access-control, public discovery, OAI-PMH, and partner-contribution requirements.
5. Compare retaining Blacklight, integrating a different discovery front end, and using JSTOR discovery/access. Do not frame Seeklight itself as a Blacklight substitute.
6. Assess data portability, APIs/exports, licensing and service costs, institutional eligibility, governance, roadmap, vendor/platform dependency, migration effort, and long-term staffing.
7. Keep PostgreSQL/ActiveRecord migration findings separate from the platform decision; the migration may improve data portability even if the final platform direction changes.

**Status**: OPEN — strategic research and stakeholder clarification required. No platform replacement, Seeklight adoption, or Bulkrax removal is authorized by this entry. See `tasks/backlog/drafts/2026-11-30-HIGH-ARCHITECTURE-OPTIONS-BULKRAX-BLACKLIGHT-SEEKLIGHT.md`.
