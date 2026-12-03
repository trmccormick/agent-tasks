---
status: draft
priority: HIGH
type: review
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Databases — December Modernization and Maintenance Review

**Status:** DRAFT — review and task planning only; do not dispatch implementation work.

## Purpose

Perform a focused review of the Databases application's existing modernization work and current maintenance needs. The previous junior developer is no longer working on the application, and December is a suitable window to assess the work left behind and prepare a practical patch backlog.

The objective is not to restart modernization or take over application development. Establish what is already complete, what remains unfinished, what is safe to patch, and what needs a developer or environment decision. Avoid duplicating work already present in the repository.

The previous active and backlog tasks have been moved into `tasks/review/` because their current relevance and completion state are uncertain.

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

### 1. Modernization and maintenance inventory

Review the current application and relevant branch history for:

- Ruby and Rails versions, upgrade state, and supported runtime dependencies.
- Gem dependencies, lockfile changes, known security advisories, and routine patch opportunities.
- Frontend packages and build tooling.
- Docker images, development/test setup, and environment configuration.
- Database configuration, migrations, and test database setup.
- CI workflows, test coverage/results, and build failures.
- Authentication, authorization, and other application components where dependency or framework changes may affect maintenance risk.

Distinguish confirmed vulnerabilities or breakages from routine updates and speculative modernization ideas. Do not recommend broad upgrades without identifying the affected component, evidence, and likely risk.

### 2. Wiki and documentation review

- Locate and inventory the GitHub Wiki pages and maintained repository documentation.
- Read the wiki as it exists; do not assume old task notes are authoritative.
- Compare documentation with the current code and verified environment state, including architecture, Rails/Ruby versions, database, Elasticsearch, authentication, frontend, Docker, CI, setup, testing, and deployment.
- Identify stale, conflicting, missing, or frozen documentation.
- Code and verified runtime behavior take precedence. Preserve historical/frozen documentation and record conflicts rather than silently rewriting history.
- Produce a concise documentation gap/conflict report and recommend only necessary updates.

### 3. Branch and implementation review

- Review `develop` against `main` to establish the Rails 5 to Rails 7 modernization already completed.
- Review `rails8-upgrade` against `develop`, including its handoff document, commit sequence, changed files, CI evidence, and claimed test results. Treat it as existing work to assess, not an instruction to continue the Rails 8 upgrade.
- Inspect the remaining Rails 7 branches and relevant pull requests/commit history. Determine whether they contain unique work, superseded changes, or unmerged work.
- Confirm the old `rails7-circleci-test` branch is only a stale alias after the rename; do not delete it during this review.
- Verify current frontend implementation from code, including the admin navigation/offcanvas. Existing code observed on `develop` still references Hiraku; do not assume the planned Bootstrap offcanvas replacement was implemented.
- Separate verified implementation, locally tested changes, CI-tested changes, Dev VM state, and production state. Do not conflate them.

### 4. Task reconciliation

- Review every file now under `tasks/review/`.
- Preserve original task content and history. Determine whether each item is completed, superseded, still relevant, or should be retired.
- Resolve duplicate Hiraku replacement records without losing their history.
- Reconcile the Ruby 3.4.13 task with the pushed `develop` commit and pending Dev VM rebuild.
- Do not dispatch implementation tasks during this review.

## Deliverables

1. Wiki/documentation inventory with page-level findings.
2. Branch matrix with branch head, framework/runtime, relationship to `develop`, unique commits, and disposition recommendation.
3. Verified modernization summary for Rails 5 `main`, Rails 7 `develop`, and existing Rails 8 upgrade work.
4. Maintenance findings grouped by urgency: security/build blockers, necessary compatibility patches, routine dependency patches, and optional cleanup.
5. Frontend/admin navigation state based on code and available browser/Dev VM evidence.
6. Reconciled `tasks/review/` dispositions.
7. Updated project README, concise status, and `NEEDS_REVIEW.md`.
8. A small, prioritized December patch backlog consisting only of focused draft tasks supported by evidence. Separate patch-ready items from items needing more investigation or an environment decision.

## Guardrails

- Review and task planning only. No application code edits, merges, deployments, branch deletion, or production changes.
- Do not rewrite wiki pages until findings are reviewed.
- Do not assume the Dev VM has been rebuilt onto `develop`; DevOps is coordinating that change.
- Do not mark Rails 8 work complete solely from its handoff document; independently assess the branch and available test/CI evidence.
- Do not turn this review into a broad Rails 8 migration or frontend redesign project. Record those as separate considerations only if evidence and priorities justify them.
- Keep all resulting implementation tasks as drafts until explicitly approved for dispatch.

## Initial evidence

- `develop` head: `a958b9b2bdd4b733919bc2db69bc58d74f2effac`.
- `develop` includes Dockerfile and Gemfile Ruby 3.4.13 declarations and lockfile updates; user reports local setup booted successfully.
- `rails8-upgrade` comparison: seven commits ahead and one behind `develop`; includes Rails 7.2/8.0 upgrade sequence and `docs/RAILS8_UPGRADE.md`.
- Current `develop` frontend code still includes `hiraku` in package.json and initializes Hiraku in `off_canvas.js`.
- GitHub Wiki is enabled for the repository, but page inventory/content still needs to be obtained and reviewed.
