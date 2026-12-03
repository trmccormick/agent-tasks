# Databases — Needs Review
**Last updated:** 2026-12-03

## 1. Locate and assess the prior Rails 8 upgrade work
**State:** OPEN — discovery required

The former junior developer was reportedly working on a Rails 8 upgrade for the Databases application. The branch, PR, commits, worktree, and completion state have not yet been identified.

- Search Databases branches, PRs, commits, tags, local worktrees, task files, and handoffs.
- Confirm repository identity; do not confuse this with unrelated Rails 8 projects in this task repository.
- Establish actual Rails/Ruby versions, dependency state, database adapter, assets, Docker/CI configuration, and test baseline.
- Identify completed, unfinished, conflicting, and uncommitted work.
- Recommend resume/revise/retire after review. Do not merge or deploy as part of discovery.

## 2. Ruby 3.4.13 update for Rails 7
**State:** PROPOSED — implementation not started

Dev VM observation: `rails7-circleci-test` at `9af3928`; Dockerfile declares `FROM ruby:3.4.10`; Compose declares `mysql:8.4.10`. Owner approved considering Ruby `3.4.13` for the Rails 7 line.

- Audit Dockerfile, Dockerfile.dev, Compose, CircleCI, version files, scripts, and lockfile metadata.
- Update only active Rails 7 declarations; keep relevant build/CI environments aligned.
- Rebuild and verify the actual app container runs Ruby 3.4.13.
- Run bundle/build/asset checks and RSpec; record exact results.
- Keep MySQL 8.4.10; do not change Rails 5 `main` or production runtime.

## 3. Wiki and current documentation reconciliation
**State:** OPEN — likely required

Existing task files contain stale paths, contradictory status fields, duplicate records, and historical runtime information. Identify canonical wiki pages and compare them with actual code/environment evidence. Reconcile branch/framework matrix, Ruby/MySQL versions, Docker/Compose, CI, setup, tests, deployment, and offcanvas state. Preserve frozen/historical docs; record conflicts. Do not document Rails 8 as completed until verified.

## 4. Rails 7 Dev VM Git status
**State:** OPEN — awaiting terminal evidence

HEAD was shown tracking `origin/rails7-circleci-test`, but `git status --short` and `git branch -vv` output have not yet been reviewed. Confirm local changes and ahead/behind state before pulling, switching branches, or editing.

## 5. Existing offcanvas task records
**State:** OPEN — documentation cleanup

The 2026-10-06 status and older active/backlog tasks disagree about whether Hiraku replacement and overlay viewport work remain active. Some files reference obsolete `projects/wvulibraries_databases/` paths. Compare actual code and Dev VM browser behavior, then reconcile duplicates/stale records. Do not infer completion from old task text alone.
