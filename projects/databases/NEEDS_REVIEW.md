# Databases — Needs Review
**Last updated:** 2026-12-03

## 1. Wiki and repository documentation review
**State:** OPEN — first review task

The GitHub Wiki is enabled, but its page inventory and current content have not yet been reviewed. Compare wiki and repository documentation with current code and verified environment state. Record stale statements, missing documentation, and conflicts. Preserve frozen/historical pages; do not rewrite them silently.

Review task: `tasks/drafts/2026-12-03-HIGH-wiki-and-branch-state-review.md`.

## 2. Branch and modernization review
**State:** OPEN — discovery underway

Known branch facts:
- `main` is the Rails 5 production line.
- `develop` is the current Rails 7 development line at `a958b9b`.
- `rails7-circleci-test` remains on GitHub at `a5f2941`; the local branch was renamed and pushed as `develop`.
- `rails8-upgrade` exists and compares as seven commits ahead and one behind `develop`. Its commits move Rails 7.1 → 7.2 → 8.0 and add `docs/RAILS8_UPGRADE.md`.
- Other branches include `rails7-upgrade`, `review-rails7`, and `gem-updates-rails7`; their unique work and disposition remain to be assessed.

The Rails 8 handoff claims Rails 8.0.5.2, 466 RSpec examples with no failures, and green CircleCI. Verify these claims using actual workflow runs and code before treating the branch as ready.

## 3. Dev VM transition and rebuild
**State:** OPEN — DevOps action pending

DevOps has been informed that the Dev VM should move to `develop` and be rebuilt. Confirm the resulting branch, commit, image/runtime versions, setup, and application behavior after the rebuild. Do not independently change the VM or delete the old remote branch.

## 4. Ruby 3.4.13 Rails 7 update
**State:** LOCAL DEVELOPMENT VERIFIED — environment verification pending

On `develop`, Dockerfile and Gemfile now declare Ruby 3.4.13 and Gemfile.lock was refreshed. User reports the local development setup booted normally. Local setup created development/test databases and seeded 56 subjects; zero database-subject associations were reported and should be assessed for expected seed behavior.

Still verify all active Ruby declarations, CircleCI, version files, Dev VM image, and actual runtime after rebuild. Keep Rails 5 `main` unchanged.

## 5. Existing tasks moved to review
**State:** OPEN — disposition after branch/wiki review

All former active and backlog records were moved intact to `tasks/review/`:
- Hiraku-to-Bootstrap admin offcanvas replacement (two duplicate records retained for review)
- Overlay viewport coverage
- Overlay viewport fix plan
- Bootstrap offcanvas visual seam investigation
- Ruby 3.4.13 Rails 7 runtime update
- Flash message styling refinement

Do not dispatch these records as written. Compare each with current code and verified behavior, then mark completed, superseded, retain/revise, or retire. Current `develop` code still uses Hiraku; the Bootstrap replacement is not present in the files inspected so far.

## 6. Local working-tree note
**State:** PRESERVE

The local checkout showed an untracked `notes.txt`. Do not remove or overwrite it without the user's direction.


## 7. Cross-application rollout boundary — 2026-12-03

The owner reports that DevOps updated Library Directory and ACDA on both their development and production VMs. This is not confirmation of any runtime or database update on the separate Databases application or `databasesdev` VM. The historical Databases MySQL record targets `8.4.10` on the Rails 7 development branch/configuration; actual deployed Dev and production versions remain to be confirmed independently. Do not transfer Library Directory's MySQL `8.4.13.1` or ACDA's Ruby `3.3.14` status to this project without direct evidence.
