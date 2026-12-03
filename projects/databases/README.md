# WVU Libraries Databases — Domain Context Guide
**Last reviewed:** 2026-12-03

## Application and branch boundaries

Repository: `https://github.com/wvulibraries/databases`.

| Branch / effort | Framework | Guardrail |
|---|---|---|
| `main` | Rails 5 | Production line; do not apply Rails 7 runtime changes here |
| `rails7-circleci-test` | Rails 7 | Development/modernization line currently being reviewed on Databases Dev VM |
| Rails 8 upgrade effort | Reported, not located or verified | Former junior developer reportedly worked on this; find actual branch/PR/commits and assess before resuming |

Dev VM observations from 2026-12-03: HEAD `9af3928 Update _public.html.erb` on `rails7-circleci-test`, shown tracking `origin/rails7-circleci-test`; remote `https://github.com/wvulibraries/databases.git`; Compose database declaration `mysql:8.4.10`; Dockerfile declaration `FROM ruby:3.4.10`.

The proposed Ruby baseline is `3.4.13` for the Rails 7 line only. It has not yet been implemented or tested. Audit Dockerfile and Dockerfile.dev, Compose build configuration, CircleCI, version files, scripts, and Gemfile.lock Ruby/Bundler metadata as applicable. Do not assume every environment currently shares one declaration.

## Technology and application context

A Ruby on Rails application for WVU Libraries resource discovery and catalog indexing. Historical notes identify MySQL, Docker Compose, RSpec/ShouldaMatchers, YARD, CAS authentication, Google reCAPTCHA v2, and the `search_index:database` rake task. Verify these details against current code before relying on them.

## Runtime maintenance rules

1. Scope Ruby 3.4.13 changes to `rails7-circleci-test`.
2. Keep MySQL 8.4.10 alignment intact while auditing Docker/CI configuration.
3. Inspect all runtime declarations before editing; do not assume Dockerfile, Dockerfile.dev, Compose, and CI are synchronized.
4. Rebuild the relevant image and verify the actual running container version.
5. Run established build/test checks and record exact results.
6. Do not alter Rails 5 `main` or production runtime configuration.
7. Keep the Rails 8 effort separate until its actual repository/branch/state is established. Do not confuse it with unrelated Rails 8 projects in `agent-tasks`.

## Repository structure and documentation

The Rails app has historically been nested under `databases/databases/` within the repository; verify paths before editing because older tasks contain inconsistent assumptions. CI is CircleCI and Docker setup includes Dockerfiles, Compose files, and startup/setup scripts; verify current filenames and configuration.

The project wiki likely needs reconciliation after implementation states are verified. Keep the branch/framework matrix explicit; document Ruby/MySQL versions by environment and reconcile Docker, CI, setup, tests, and deployment instructions. Code wins over stale docs. Preserve frozen/historical documents and record conflicts rather than silently rewriting history.

## Testing

Historical task notes use `RAILS_ENV=test bundle exec rspec`; confirm the current test command and baseline from the Rails 7 branch before running or changing it.

## Historical reference

- `summaries/MYSQL-8-UPGRADE-2026-07-28.md` records MySQL 8.4.10 upgrade work and original branch/test notes.
- `status.md` is the living project status.
- `NEEDS_REVIEW.md` records unresolved questions and discovery items.
- Task files are proposals or historical work records; check their status against code before dispatch.
