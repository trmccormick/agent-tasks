---
status: draft
priority: HIGH
type: planning
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Databases — Deployment and Release Plan

**Status:** DRAFT — planning and evidence review only; no deployment or production operations authorized.

## Purpose

Create a practical, evidence-based deployment plan for the Databases application. The plan must respect the current operating environments and the user's direction to patch what is running first.

The application currently has a Rails 5 production line on `main` and a Rails 7 development line on `develop`. DevOps is coordinating a Dev VM rebuild/transition; do not assume it has happened. The plan must distinguish production, the current Dev VM, local development, and any future release candidate.

This is a deployment-planning task, not authorization to deploy, merge, alter branches, run production commands, or change application code.

## Planning priorities

1. **Establish the actual production baseline.** Document the deployed commit/branch, Ruby and Rails versions, runtime/container image, database and service versions, configuration, scheduled jobs, integrations, and current operational dependencies. Confirm these from DevOps/runtime evidence rather than assuming that the GitHub `main` branch exactly matches production.
2. **Establish the actual development baseline.** Confirm the Dev VM's current commit, branch, runtime, services, data state, and rebuild/transition status. Identify what DevOps plans to change and what remains outstanding.
3. **Plan safe maintenance patches for the running system first.** Identify urgent production-facing fixes separately from changes that can only be validated on `develop`. Avoid bundling unrelated modernization into a maintenance release.
4. **Define the Rails 7 deployment path.** Treat `develop` as the current modernization candidate, not as production-ready merely because local setup works. Define the validation and acceptance gates required before it can be considered for a production release.
5. **Keep Rails 8 and inactive/experimental branches out of the immediate release path** unless the review establishes a specific, approved reason to include them.

## Required investigation

- Confirm the production deployment mechanism, ownership, approvals, maintenance window expectations, and current rollback procedure.
- Confirm the Dev VM rebuild/transition plan with DevOps, including target branch/commit and environment configuration.
- Inventory differences between production and development: Ruby/Rails, gems, Node/frontend tooling, database engine/version, Elasticsearch or other services, OS/container images, environment variables, secrets handling, storage, mail, authentication, and scheduled/background work.
- Review database schema and migration history for compatibility, data-loss risk, long-running operations, and whether migrations are safe across the intended release sequence.
- Identify required backups, backup verification, restore procedure, and any data migration or reindexing requirements.
- Confirm CI and test evidence required for each release candidate, including relevant RSpec, integration/system checks, asset build, dependency/security checks, and deployment smoke tests.
- Identify external integrations and operational checks that must be verified after deployment.
- Record who owns each operational step; do not assume the task reviewer or application developer has production access or deployment responsibility.

## Deployment plan deliverables

Produce a written, staged plan with:

### A. Environment and release baseline
A concise matrix for production, Dev VM, local development, and release candidate, showing verified branch/commit, Ruby/Rails, database/services, deployment mechanism, and outstanding unknowns. Mark unverified details explicitly.

### B. Immediate maintenance patch procedure
Define how a narrowly scoped fix for the currently running production system would be prepared, reviewed, tested, approved, released, smoke-tested, and rolled back. Keep this distinct from the Rails 7 modernization release. Do not prescribe a production change until a concrete finding justifies it.

### C. Dev VM transition procedure
Document the expected Dev VM rebuild/branch transition, pre-change checks, configuration and data preservation, post-rebuild validation, and acceptance criteria. Coordinate the plan with DevOps; do not execute it.

### D. Rails 7 release-readiness gates
Specify the evidence required before promoting `develop` beyond the Dev VM, including:
- reproducible setup and successful CI/test results;
- verified Ruby 3.4.13 runtime and dependency compatibility;
- frontend build and admin navigation behavior;
- database migration and existing-data validation;
- authentication/authorization and integration checks;
- operational configuration, secrets, storage, and background/scheduled work;
- documented known issues and explicit sign-off.

### E. Production release and rollback runbook
Describe the proposed promotion path, release artifact/commit identification, approvals, backup and restore checkpoints, migration sequencing, deployment verification, smoke tests, monitoring/observation period, rollback decision points, and named operational owners. Include a rollback approach for both application code and database changes; identify migrations that cannot safely be reversed and require a forward-fix or restore strategy.

### F. Risks, decisions, and follow-up tasks
List blockers, assumptions, unknowns, environment dependencies, responsible owners, and decision points. Create separate focused draft implementation/operations tasks only where the plan identifies concrete work. Keep all tasks in draft until explicitly approved.

## Guardrails

- Planning and evidence review only. No application code edits, branch changes, merges, deployments, production commands, data changes, or infrastructure changes.
- Do not treat the Rails 5 `main` branch as definitive proof of the currently deployed production commit; verify the live baseline with DevOps.
- Do not assume the Dev VM rebuild has completed.
- Do not promote `develop` based only on local boot success or a handoff document.
- Do not combine urgent production maintenance with broad Rails modernization.
- Do not make Rails 8 the target release path by default.
- Preserve existing task history and record conflicting or missing evidence in `NEEDS_REVIEW.md`.
- Keep this plan and any resulting execution tasks as drafts pending user approval.
