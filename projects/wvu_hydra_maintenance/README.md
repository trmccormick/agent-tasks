# WVU Hydra Maintenance

Shared inventory, cross-application maintenance findings, and reusable operational guidance for WVU's legacy Hydra Head applications and related systems.

## Scope

- Track shared runtime, dependency, infrastructure, security, and operational concerns across the applications.
- Record application-specific differences and exceptions; do not assume identical configurations.
- Keep legacy Hydra work focused on maintenance and migration support for WVU Knapsack (Hyku), rather than broad modernization.
- Include ACDA in the wider maintenance inventory while preserving its distinct architecture (including PostgreSQL).

## Organization

- `reports/` — dated cross-application findings and incident reports.
- `inventory/` — maintained application/runtime inventory as it is established.
- `tasks/` — approved and draft work following the standard task lifecycle.

Application-specific implementation and status remain in each application's project folder. Shared reports should link back to those records rather than duplicate their full task histories.

## Evidence rules

Distinguish repository configuration from deployed runtime state, and distinguish service connectivity from end-to-end operational capability (including import, recovery, and migration workflows). Mark unverified deployment details and test-environment scope explicitly.

## Legacy Hydra repository branch baseline

For WVU legacy Hydra Head applications that must remain supported during migration to Knapsack (Hyku), keep the supported Rails 7/Fedora application baseline on the repository's canonical `main` branch.

When an application repository has an obsolete Rails 5 `main` and a separate branch containing the supported Rails 7 baseline:

1. Inspect local and remote branches, commit SHAs/history, working-tree state, remotes, GitHub's configured default branch, and any CI/deployment references before changing refs.
2. Preserve the Rails 5 baseline under a clearly named legacy branch (use `legacy/rails5` unless the repository's history or existing naming requires a different preservation name).
3. Make the verified Rails 7 baseline the canonical `main` branch.
4. Update the remote refs and repository default-branch setting consistently, then verify branch SHAs and references. Preserve history; do not force-push or discard commits.
5. Do not create a `develop` branch merely to establish this convention.
6. Create each maintenance task's task-specific working branch from the corrected `main`, using the explicit name recorded in that task.

This is a WVU legacy Hydra maintenance convention, not a universal Git rule. A task must identify the observed source branches, the intended preserved legacy name, the Rails 7 branch to promote, and the task-specific working-branch name. Branch normalization must be an explicit, scoped task operation with preflight and verification; it must never happen silently as incidental setup. If local/remote history, working-tree state, repository settings, or deployment/CI references make the operation unsafe or ambiguous, stop and report the evidence before changing refs.
