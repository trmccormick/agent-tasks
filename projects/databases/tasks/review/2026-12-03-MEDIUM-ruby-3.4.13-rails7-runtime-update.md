---
status: backlog
priority: MEDIUM
type: maintenance
system_domain: INFRASTRUCTURE
mvp_alignment: MAINTENANCE
local_worker_safe: true
---

# TASK: Update Ruby runtime to 3.4.13 on the Rails 7 development line

**Created:** 2026-12-03  
**Target branch:** `rails7-circleci-test`  
**Out of scope:** Rails 5 `main`, production runtime changes, and the separate Rails 8 upgrade effort.

## Context

The Databases Dev VM is on `rails7-circleci-test` at HEAD `9af3928` (shown tracking `origin/rails7-circleci-test`). The Dockerfile declares `FROM ruby:3.4.10`; Compose declares MySQL `8.4.10`. The project owner approved moving the Rails 7 line to Ruby `3.4.13`.

Other Ruby declarations have not yet been audited. Do not assume Dockerfile, Dockerfile.dev, Compose, CircleCI, version files, scripts, or lockfile metadata are synchronized.

## Guardrails

- Work only on `rails7-circleci-test`.
- Do not change Rails 5 `main` or production runtime configuration.
- Do not merge or fold the separate Rails 8 effort into this task.
- Inspect Git status before editing and preserve existing working-tree changes.
- Keep MySQL `8.4.10` unchanged absent a demonstrated compatibility issue.
- Do not claim success until the image is rebuilt and the running container version is verified.

## Steps

1. Verify repository, branch, HEAD, upstream, and working-tree state. Stop if unexpected local changes or divergence need owner review.
2. Inventory active Ruby declarations in Dockerfile variants, Compose build settings, CircleCI, version files, scripts, and Gemfile.lock metadata where applicable.
3. Report the inventory and distinguish active declarations from unused/historical files.
4. Update applicable Rails 7 declarations from Ruby 3.4.10 to 3.4.13, aligning relevant build and CI environments.
5. Rebuild the relevant image(s), then verify the running application container reports Ruby 3.4.13.
6. Run bundle checks, asset/build checks, and the established RSpec suite. Record commands and exact results; avoid unrelated dependency upgrades.
7. Review the diff and commit only intended Ruby runtime changes after owner review.

## Acceptance criteria

- [ ] All active Ruby declarations for the Rails 7 line are inventoried.
- [ ] Applicable Rails 7 declarations consistently use Ruby 3.4.13.
- [ ] MySQL remains pinned to 8.4.10.
- [ ] Rails 5 `main` and production runtime files are untouched.
- [ ] Rebuilt image is verified to run Ruby 3.4.13.
- [ ] Bundle/build/asset checks and RSpec results are recorded.
- [ ] Final diff contains only intended maintenance changes.
- [ ] Project status and wiki/runtime documentation are updated after verification.

## Documentation

After implementation is verified, update `projects/databases/status.md` and the canonical project wiki/runtime documentation with the new Rails 7 Ruby baseline. Do not mark the Rails 8 effort complete or infer its runtime version from this task.
