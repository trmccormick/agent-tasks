---
status: draft
priority: HIGH
type: branch-reconciliation
system_domain: GIT_WORKFLOW
mvp_alignment: POSTGRESQL_MIGRATION
local_worker_safe: false
---

# Draft Task: Reconcile ACDA PostgreSQL Migration Branch with the Current Supported Baseline

**Project:** ACDA Portal  
**Created:** 2026-11-30

## Objective

Reconcile `feature/postgres-migration` with the current supported ACDA application baseline after a fresh audit. For the immediate maintenance sequence, `develop` is the active branch. Compare `develop`, `main`, and `feature/postgres-migration`; do not assume `main` is the correct integration target. Preserve intended migration work and establish current divergence before proposing a reconciliation.

## Context

The previous branch-reconciliation task targeted `fix/bundler-git-gem-caching`, which is obsolete and unrelated to the current migration branch. Do not reuse its commands or assumptions.

Earlier divergence figures are historical only and must not be reused. The immediate Ruby 3.3.14 and Rails 7 dependency maintenance is being performed on `develop`. Re-fetch remote branch tips and record exact SHAs for `develop`, `main`, and `feature/postgres-migration` before choosing an integration target.

## Work

1. Fetch current refs and record exact SHAs for `develop`, `main`, and `feature/postgres-migration`.
2. Compare `feature/postgres-migration` against both `develop` and `main`; review commits unique to each branch and changed files.
3. Identify changes on `develop` since the migration branch diverged, including the Ruby runtime and subsequent Rails 7 dependency work. Determine the appropriate integration target and whether any changes conflict with migration work.
4. Audit Gemfile/lockfile, Docker Compose, model/factory, jobs, routes/controllers, specs, and migration tasks.
   - **Docker Compose note (Hydra Phase 1 coordination):** When auditing `docker-compose.yml`, confirm it contains deprecated `version:` field and note it for removal. This aligns with WVU Hydra maintenance Phase 1 work (all 8 apps). Can be included in reconciliation PR or handled separately in Sequence 2 audit task.
5. Propose a reconciliation plan for Tracy's approval. Do not execute the merge/rebase as part of the audit task.
6. Run targeted tests and boot checks after reconciliation.
7. Report any behavior regressions and unresolved conflicts.

## Guardrails

- Do not force-push.
- Do not discard commits or delete branches without explicit approval.
- Do not merge Knapsack changes or copy Knapsack-specific configuration into ACDA.
- Do not treat the old `fix/bundler-git-gem-caching` branch task as applicable.
- Keep branch reconciliation separate from the data migration/cutover.

## Acceptance Criteria

- [ ] Current SHAs and branch divergence are documented.
- [ ] All unique commits are reviewed.
- [ ] Reconciliation strategy is justified and approved where destructive/history-rewriting.
- [ ] Migration implementation remains intact.
- [ ] Targeted tests and application boot pass.
- [ ] Final branch state and any outstanding conflicts are recorded.
