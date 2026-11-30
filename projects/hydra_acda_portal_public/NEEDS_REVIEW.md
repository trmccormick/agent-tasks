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

**What happened**: LaRita Robinson announced PR [#1293](https://github.com/samvera/bulkrax/pull/1293) for the non-Hyrax Bulkrax path used by ACDA. It adds non-Hyrax specs/documentation and ports fixes previously maintained on the `hydra-rails-7-support` branch. The accompanying guide is [Using Bulkrax without Hyrax](https://github.com/samvera/bulkrax/wiki/Using-Bulkrax-without-Hyrax).

**Current verification (2026-11-30)**:
- PR #1293 is now present in Bulkrax `main`; the upstream repository history shows the merge commit.
- The upstream README documents non-Hyrax CSV import/export specs for a minimal Rails app using a stand-in object factory.
- Upstream explicitly notes that this coverage is limited: it does not cover every parser, collections, file sets, or a repository-backed Fedora/Solr workflow.
- ACDA's reviewed migration branch pins commit `1960bacc48fbb48c5d6f697a9849ddb1a823f867` from `hydra-rails-7-support`. Confirm the actual target branch Gemfile/lockfile before changing it.
- LaRita's message anticipated Bulkrax 10.1. Do not treat that as a released version without checking RubyGems/tags at implementation time; the release history checked for this review showed 10.0.1 as the latest published version.

**What needs follow-up**:
1. Map PR #1293 changes and the non-Hyrax guide to ACDA's custom object factory/configuration.
2. Select a published version containing the changes, or document why a commit pin is temporarily required.
3. Test ACDA-specific CSV import/export, parent/child relations, re-imports, multi-value fields, permissions, and file attachment behavior.
4. Keep this separate from the ActiveFedora removal work, while verifying the two workstreams together.

**Status**: RESOLVED as an upstream-waiting item (2026-11-30): PR #1293 is in upstream main. OPEN as an ACDA implementation/upgrade task; see `tasks/backlog/drafts/2026-11-30-HIGH-BULKRAX-NON-HYRAX-UPGRADE-AND-VALIDATION.md`.
