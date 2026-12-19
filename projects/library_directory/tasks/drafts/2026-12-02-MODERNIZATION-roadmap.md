---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: library_directory modernization
mvp_alignment: Long-term planning only
local_worker_safe: false
target_branch: develop
---

# Modernization Roadmap: Library Directory

**Created:** 2026-12-02  
**Reconciled:** 2026-12-18  
**Application:** `wvulibraries/library_directory`  
**Reference:** [WVU Moonshot](https://github.com/wvulibraries/wvu-moonshot)

## Purpose and decision status

This is a long-term planning document, not an approved implementation plan. The Rails 7 application remains the current baseline. Rails 8 modernization is assessment-only until the owner has discussed direction with DevOps and explicitly approves a specific approach.

Do not interpret the target architecture below as a commitment to migrate every component. Rails, database, frontend, and search decisions should be evaluated separately where practical.

## Verified current checkpoint

- Rails: `7.0.10` resolved in the application lockfile at the December 3 checkpoint.
- Ruby: `3.3.14`, committed and pushed to application `develop` as `68dedd3`.
- Database: MySQL 8; the owner reported DevOps applied MySQL `8.4.13.1` to development and production VMs.
- The owner also reported the Ruby runtime update was applied to both VMs.
- Local Docker startup and basic page smoke tests passed for the Ruby 3.3.14 checkpoint. This was not evidence of a full RSpec/feature suite pass.
- The lockfile in commit `68dedd3` includes dependency changes beyond the Ruby version metadata and now lists `x86_64-linux` only. Review platform portability and the full diff before further dependency work.
- Dockerfiles record `RAILS_VERSION=7.0.8` while the lockfile resolves Rails `7.0.10`; whether the variable is consumed remains an open question.
- GitHub's historical 110-alert notice referred to the repository default branch, not a verified alert count for `develop`.

Treat the owner-reported VM rollout as confirmed by the owner, but do not claim independently captured live version output or deployment image identifiers unless those are collected.

## Long-term reference direction (not approved)

WVU Moonshot has been used as an architectural reference. Prior notes identify Rails 8.1.3, PostgreSQL 16, Tailwind CSS 4, Stimulus/Turbo, and Importmaps; verify its current source before using exact versions or implementation details.

Potential areas to evaluate:
- Rails 8, with a Ruby version supported by the selected Rails release and all required gems.
- Whether to retain MySQL or plan a separately justified PostgreSQL migration.
- Whether Tailwind CSS 4 and Hotwire provide a maintainable path from the current frontend.
- Whether the existing asset pipeline can be retained during a Rails upgrade or should be modernized independently.
- Whether Elasticsearch remains necessary for the directory's actual search requirements.
- Reduction of dependency and operational complexity without losing current functionality.

These are investigation topics, not mandatory target-state requirements.

## Work phases and current disposition

### Phase 1 — Stabilize and understand the Rails 7 baseline

**Disposition:** Runtime patch checkpoint complete; dependency/security assessment remains unverified and must be based on the current application checkout.

Completed checkpoint:
- Ruby 3.3.14 Bookworm runtime change committed to `develop` as `68dedd3`.
- Owner-reported Ruby and MySQL VM rollout completed.

Remaining assessment:
- Reconcile the current Rails 7 dependency baseline and complete lockfile diff.
- Resolve the Docker `RAILS_VERSION` declaration discrepancy and Linux platform coverage.
- Assess advisory-backed gem updates against the actual branch-specific resolved versions.
- Separate ordinary compatible updates from Gemfile constraint changes and major migrations.
- Establish reliable test-suite/CI evidence.

Do not carry forward the earlier proposed Ruby 3.3.5 → 3.4.13 task as an approved next step. Ruby 3.4 is not part of the completed runtime checkpoint and requires a separate decision after the current baseline and Rails 8 target are assessed.

### Phase 2 — Frontend and asset modernization (decision pending)

Potential work includes evaluating Tailwind, Stimulus/Turbo, jQuery/Slick usage, SCSS, and the existing asset pipeline. Determine whether any frontend work is a prerequisite for Rails 8 or can remain independent. Do not assume this phase must precede Rails 8.

### Phase 3 — Rails 8 upgrade (assessment pending)

The first step is the read-only Rails 8 modernization assessment draft:
`2026-12-18-rails8-modernization-assessment.md`.

That assessment must inventory existing branches/PRs (including the previously noted `upgrade/rails-8`, `upgrade/frontend-assets`, and `rails_7_upgrade` names if they still exist), compare the actual application with Moonshot, and recommend sequencing. Branch names are leads, not evidence that branches currently exist.

No Rails 8 implementation task should be created or dispatched until the owner reviews the assessment, discusses the direction with DevOps, and explicitly approves a scope.

### Phase 4 — Database and search decisions (independent decision points)

- MySQL → PostgreSQL is a potentially substantial data migration, not an automatic Rails 8 prerequisite. Assess schema/data compatibility, operational support, backup/restore, migration validation, and rollback separately.
- Elasticsearch simplification or replacement requires evidence from actual search features, query behavior, indexing, performance, and operational requirements. Do not assume PostgreSQL full-text search is an adequate replacement.

## Existing task documents

The draft task sequence is tracked in `tasks/drafts/README.md`. Existing Rails 7 baseline, security investigation, constraint assessment, vulnerability documentation, runtime rollout, and production planning drafts should be reconciled and reused where applicable. Do not create duplicate tasks for completed Ruby/MySQL runtime work or the already-created project wiki.

## Guardrails

- Planning and read-only assessment only until explicit owner approval.
- No implementation, dependency changes, branch changes, commits, pushes, merges, or deployments under this roadmap.
- Do not infer application branch state or deployment state from historical notes.
- Keep Rails 7 as the current baseline until an approved migration is completed.
- Avoid combining Rails, database, frontend, and search migrations without evidence that coupling is necessary.
- Update this roadmap when verified findings or owner decisions change the plan.

## Related references

- [Library Directory project wiki](../../../docs/wiki/README.md)
- [Rails 8 modernization assessment](2026-12-18-rails8-modernization-assessment.md)
- [Rails 7 dependency baseline](2026-12-02-rails7-dependency-baseline.md)
- [Draft task sequence](README.md)
