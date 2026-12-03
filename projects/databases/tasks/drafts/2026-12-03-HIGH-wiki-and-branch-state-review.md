---
status: draft
priority: HIGH
type: review
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Databases — Wiki and Branch State Review

**Status:** DRAFT — review only; do not dispatch implementation work.

## Purpose

Re-establish an accurate baseline for the Databases application before creating new modernization or frontend tasks. The previous active and backlog tasks have been moved into `tasks/review/` because their current relevance and completion state are uncertain.

## Repositories and branch boundaries

Application: https://github.com/wvulibraries/databases  
Task tracking: https://github.com/trmccormick/agent-tasks/tree/main/projects/databases

Known branches observed 2026-12-03:

- `main`: Rails 5 production line. Do not modify as part of this review.
- `develop`: current Rails 7 development line, head `a958b9b`; includes Ruby 3.4.13 Dockerfile/Gemfile updates and lockfile refresh. User reports the local development setup booted successfully.
- `rails7-circleci-test`: old branch name remains on GitHub at `a5f2941`; local checkout was renamed and pushed as `develop`.
- `rails8-upgrade`: exists and contains seven commits not in `develop`; comparison reports it is one commit behind `develop`. It includes Rails 7.2 and Rails 8.0 upgrade commits and `docs/RAILS8_UPGRADE.md`.
- Other Rails 7 branches also exist (`rails7-upgrade`, `review-rails7`, `gem-updates-rails7`). Establish their relationship and relevance rather than assuming they are obsolete.

## Review scope

### 1. Wiki and documentation review

- Locate and inventory the GitHub Wiki pages and any maintained repository documentation.
- Read the wiki as it exists; do not assume old task notes are authoritative.
- Compare documented application architecture, Rails/Ruby versions, database, Elasticsearch, authentication, assets/frontend, Docker, CI, setup, testing, and deployment against the current code and verified environment state.
- Identify stale, conflicting, missing, or frozen documentation.
- Code and verified runtime behavior take precedence. Preserve historical/frozen documentation and record conflicts rather than silently rewriting history.
- Produce a concise documentation gap/conflict report and recommend which pages need updates.

### 2. Branch and implementation review

- Review `develop` against `main` to establish the Rails 5 to Rails 7 modernization already completed.
- Review `rails8-upgrade` against `develop`, including its handoff document, commit sequence, changed files, CI evidence, and claimed test results.
- Inspect the remaining Rails 7 branches and relevant pull requests/commit history. Determine whether they contain unique work, superseded changes, or unmerged work.
- Confirm the old `rails7-circleci-test` branch is only a stale alias after the rename; do not delete it during this review.
- Verify current frontend implementation from code, including the admin navigation/offcanvas. Existing code observed on `develop` still references Hiraku; do not assume the planned Bootstrap offcanvas replacement was implemented.
- Separate verified implementation, locally tested changes, CI-tested changes, Dev VM state, and production state. Do not conflate them.

### 3. Task reconciliation

- Review every file now under `tasks/review/`.
- Preserve original task content and history. Determine whether each item is completed, superseded, still relevant, or should be retired.
- Resolve duplicate Hiraku replacement records without losing their history.
- Reconcile the Ruby 3.4.13 task with the pushed `develop` commit and pending Dev VM rebuild.
- Do not dispatch implementation tasks during this review.

## Deliverables

1. Wiki/documentation inventory with page-level findings.
2. Branch matrix with branch head, framework/runtime, relationship to `develop`, unique commits, and disposition recommendation.
3. Verified modernization summary for Rails 5 `main`, Rails 7 `develop`, and Rails 8 upgrade work.
4. Frontend/admin navigation state based on code and available browser/Dev VM evidence.
5. Reconciled `tasks/review/` dispositions.
6. Updated project README, concise status, and `NEEDS_REVIEW.md`.
7. A proposed set of fresh, narrowly scoped implementation tasks based only on confirmed gaps.

## Guardrails

- Review only. No application code edits, merges, deployments, branch deletion, or production changes.
- Do not rewrite wiki pages until findings are reviewed.
- Do not assume the Dev VM has been rebuilt onto `develop`; DevOps is coordinating that change.
- Do not mark Rails 8 work complete solely from its handoff document; independently assess the branch and available test/CI evidence.
- Keep new tasks as drafts until explicitly approved for dispatch.

## Initial evidence

- `develop` head: `a958b9b2bdd4b733919bc2db69bc58d74f2effac`.
- `develop` includes Dockerfile and Gemfile Ruby 3.4.13 declarations and lockfile updates; user reports local setup booted successfully.
- `rails8-upgrade` comparison: seven commits ahead and one behind `develop`; includes Rails 7.2/8.0 upgrade sequence and `docs/RAILS8_UPGRADE.md`.
- Current `develop` frontend code still includes `hiraku` in package.json and initializes Hiraku in `off_canvas.js`.
- GitHub Wiki is enabled for the repository, but page inventory/content still needs to be obtained and reviewed.
