# WVU Libraries Databases — Project Status & Task Tracking
**Last reviewed:** 2026-12-03

## Current branch and runtime boundaries

| Line | Known state | Guardrail |
|---|---|---|
| `main` | Rails 5 production | Leave unchanged; no Ruby 3.4 runtime update |
| `rails7-circleci-test` | Rails 7 development; Dev VM at `9af3928` (`Update _public.html.erb`), tracking `origin/rails7-circleci-test` | Current maintenance target |
| Rails 8 effort | Former junior developer reportedly worked on an upgrade; exact branch/PR/state not yet located | Discover and assess separately before continuing |

## Rails 7 Dev VM observations (2026-12-03)
- Remote: `https://github.com/wvulibraries/databases.git`
- Compose database declaration: `mysql:8.4.10`
- Dockerfile declaration: `FROM ruby:3.4.10`
- Proposed next runtime update: Ruby `3.4.13` on `rails7-circleci-test` only. Not yet implemented or tested.
- `git status --short` and `git branch -vv` output are still needed to confirm local changes and complete upstream status.

The MySQL 8.4.10 work is recorded in `summaries/MYSQL-8-UPGRADE-2026-07-28.md`. Treat its branch and deployment notes as historical until reconciled with current Git/VM evidence.

## Next work
1. Audit all Ruby declarations used by the Rails 7 build and CI paths (Dockerfile variants, Compose, CircleCI, version files, scripts, and lockfile metadata as applicable); update the active declarations to 3.4.13 and verify a rebuilt container.
2. Keep MySQL 8.4.10 intact unless a concrete compatibility issue is found.
3. Do not change Rails 5 `main` or production runtime configuration.
4. Locate the former junior developer's Rails 8 branch, PR, commits, worktree, tasks, and handoffs. Confirm this is the Databases app, not another Rails 8 project, then assess completed and unfinished work before proposing continuation.
5. Reconcile the project wiki and operational docs against verified Rails 5 / Rails 7 / possible Rails 8 states, including Ruby/MySQL versions, Docker, CI, setup, tests, and deployment boundaries.
6. Reconcile stale/duplicate offcanvas task records against actual code and Dev VM browser verification.

## Historical notes (not independently re-verified on 2026-12-03)
- Rails 7 modernization, admin navigation repair, and Bootstrap 5 offcanvas work were tracked on `rails7-circleci-test`.
- CircleCI 2.1, Node.js 20, 97.38% RSpec coverage, subject deletion fix, and flash-message styling repair were reported in 2026-08 notes.
- October 2026 offcanvas notes recorded a remaining left-edge shading seam.
- Existing task files contain stale `projects/wvulibraries_databases/` paths and contradictory status/dispatch instructions. Preserve historical records and reconcile current docs rather than silently rewriting history.
