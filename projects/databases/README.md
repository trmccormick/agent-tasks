# WVU Libraries Databases — Domain Context Guide
**Last reviewed:** 2026-12-03

## Application and branch boundaries

Repository: https://github.com/wvulibraries/databases

| Branch / effort | Known state | Guardrail |
|---|---|---|
| `main` | Rails 5 production line | Do not apply Rails 7/8 modernization changes here |
| `develop` | Current Rails 7 development line; head `a958b9b` | Current maintenance/review target |
| `rails7-circleci-test` | Old remote branch remains at `a5f2941`; local checkout was renamed and pushed as `develop` | Treat as legacy alias; do not delete until Dev VM transition is confirmed |
| `rails8-upgrade` | Exists; seven commits ahead and one behind `develop` | Review independently before deciding whether to continue or integrate |
| `rails7-upgrade`, `review-rails7`, `gem-updates-rails7` | Additional historical branches exist | Compare and disposition during branch review |

The user renamed the local Rails 7 branch to `develop` and successfully pushed it. DevOps will update/rebuild the Dev VM to use `develop`; that rebuild has not yet been confirmed.

## Current verified observations (2026-12-03)

- On `develop`, Dockerfile and Gemfile declare Ruby `3.4.13`; Gemfile.lock was refreshed. The user reports the local development setup booted normally.
- Local `scripts/setup.sh` created development and test databases and seeded 56 subjects. It reported zero database-subject associations; assess whether that is expected from seed data.
- The recent local Git status showed an untracked `notes.txt`; it was not changed.
- Earlier Dev VM evidence was from the old `rails7-circleci-test` checkout. DevOps is coordinating the branch switch and rebuild.
- MySQL 8.4.10 is declared in the existing Compose/CI configuration according to prior inspection; verify exact active files and environments during review.
- `rails8-upgrade` contains a handoff document claiming Rails 8.0.5.2, 466 RSpec examples with no failures, and green CircleCI. These are claims to verify against commit and workflow history, not yet independently accepted as current results.

## Technology and application context

A Ruby on Rails application for WVU Libraries resource discovery and catalog indexing. Historical notes identify MySQL, Elasticsearch, Docker Compose, CircleCI, RSpec/ShouldaMatchers, YARD, CAS authentication, Google reCAPTCHA, and the `search_index:database` rake task. Verify details against current code and runtime before relying on them.

## Documentation and task governance

- GitHub Wiki is enabled for the repository; page inventory and content review remain outstanding.
- Code and verified runtime behavior win over stale documentation. Preserve frozen/historical documents and record conflicts rather than silently rewriting history.
- `status.md` is the concise current project snapshot; `NEEDS_REVIEW.md` records unresolved questions.
- Existing Databases active/backlog tasks have been moved intact into `tasks/review/`. They are not approved for dispatch.
- The new wiki/branch review is a draft at `tasks/drafts/2026-12-03-HIGH-wiki-and-branch-state-review.md`. Keep new implementation work as drafts until explicitly approved.

## Historical references

- `summaries/MYSQL-8-UPGRADE-2026-07-28.md`
- Older offcanvas investigations and completion notes in `summaries/`
- Older handoffs in `handoffs/`

Use these as historical evidence, not as substitutes for current code, branch, CI, or Dev VM verification.


## Environment scope clarification — 2026-12-03

The owner-confirmed DevOps updates to both development and production VMs discussed for Library Directory and ACDA do **not** establish that the separate `wvulibraries/databases` application or `databasesdev` VM received the same updates. Keep these projects separate:
- Library Directory: Ruby `3.3.14` and MySQL target `8.4.13.1` are owner-reported deployed to its Dev and production VMs.
- ACDA: Ruby `3.3.14` is owner-reported deployed to its Dev and production VMs; ACDA uses PostgreSQL, not MySQL.
- Databases: the historical MySQL upgrade record documents MySQL `8.4.10` on the Rails 7 development branch/configuration. Its current Dev VM and production runtime still require their own confirmation from DevOps. Do not infer either deployment from the other applications' rollout.
