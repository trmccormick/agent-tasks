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
