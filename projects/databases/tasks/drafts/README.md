# Databases — Draft Tasks

Draft tasks are proposals for review and approval. Nothing in this directory is authorized for dispatch until explicitly approved.

## Current drafts

| Priority | Draft | Purpose |
|---|---|---|
| HIGH | [December Modernization and Maintenance Review](2026-12-03-HIGH-wiki-and-branch-state-review.md) | Review existing junior-developer work, wiki/documentation, branches, and maintenance needs. Prioritize the production system and active development line; assess inactive branches afterward. |
| HIGH | [Deployment and Release Plan](2026-12-03-HIGH-deployment-and-release-plan.md) | Establish production and Dev VM baselines, plan the Dev VM transition, define Rails 7 release-readiness gates, and document promotion, backup, verification, rollback, and operational ownership. |

## Ordering and guardrails

1. Establish what is actually running in production and on the Dev VM; verify runtime state rather than inferring it from branch names.
2. Prioritize focused maintenance patches for the running application.
3. Confirm and validate the Dev VM transition to `develop`.
4. Prepare a staged deployment/release plan for the Rails 7 development line, with explicit acceptance criteria and rollback procedures.
5. Treat Rails 8 and other inactive/experimental branches as secondary review items, not the default deployment target.

These drafts are for review and task planning only. No application changes, merges, branch changes, deployments, production commands, or infrastructure operations are authorized by their presence here.
