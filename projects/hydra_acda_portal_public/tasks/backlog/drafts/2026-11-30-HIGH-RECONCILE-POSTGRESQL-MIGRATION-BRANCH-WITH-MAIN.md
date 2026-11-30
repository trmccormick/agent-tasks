---
status: draft
priority: HIGH
type: branch-reconciliation
system_domain: GIT_WORKFLOW
mvp_alignment: POSTGRESQL_MIGRATION
local_worker_safe: false
---

# Draft Task: Reconcile ACDA PostgreSQL Migration Branch with Current Main

**Project:** ACDA Portal  
**Created:** 2026-11-30

## Objective

Reconcile `feature/postgres-migration` with the current ACDA `main` branch after a fresh audit, preserving intended migration work and resolving the branch's reported three-commit lag.

## Context

The previous branch-reconciliation task targeted `fix/bundler-git-gem-caching`, which is obsolete and unrelated to the current migration branch. Do not reuse its commands or assumptions.

The reviewed `feature/postgres-migration` branch was 45 commits ahead of main and 3 commits behind at review time. Recheck current branch tips before taking action.

## Work

1. Fetch current refs and record exact SHAs for main and feature/postgres-migration.
2. Review commits unique to each branch and changed files.
3. Identify whether the 3 main commits are safe to merge/rebase and whether any files conflict with migration work.
4. Audit Gemfile/lockfile, Docker Compose, model/factory, jobs, routes/controllers, specs, and migration tasks.
5. Reconcile without discarding migration work.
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
