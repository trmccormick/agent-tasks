# Retired ACDA Task Tracking — 2026-11-30

The previous active task files were stale and have been removed from `tasks/active/`. They were not completed; they were superseded by the PostgreSQL/ActiveRecord migration and the current review.

## Removed from active

- `tasks/active/bulkrax-thumbnail-resize.md` — old Fedora/ActiveFedora-oriented implementation assumptions and obsolete task context. Reassess thumbnail sizing only after the new ActiveStorage thumbnail behavior is restored.
- `tasks/active/2026-08-12-MEDIUM-BUG-THUMBNAIL-SIZING-SEARCH-RESULTS.md` — duplicate/older search-results CSS task; do not dispatch as-is. Existing visual sizing work is distinct from thumbnail generation and data migration.

## Superseded backlog items

The following backlog tasks are also stale and must not be dispatched without rewriting for the current model:
- `2026-07-15-HIGH-RESEARCH-BRANCH-MERGE-RECONCILIATION.md` — targeted obsolete `fix/bundler-git-gem-caching`; replaced by the current feature-branch reconciliation draft.
- `2026-09-29-HIGH-FEATURE-IDENTIFIER-FIX-RAKE-TASKS.md` — uses `Acda`, Fedora, Solr eradication, and destructive deletion assumptions; replaced by identifier integrity/preflight work.
- `2026-09-29-HIGH-FEATURE-THUMBNAIL-REGENERATION-RAKE-TASKS.md` — uses Fedora attachment APIs and old model names; replaced by URL/preview/thumbnail behavior parity work.

These are retired from dispatch, not evidence that the underlying user-facing concerns have all been resolved. Preserve the historic files in Git history.
