# Hydra ORCID — Project Status

**Last updated:** 2026-12-18  
**Application:** ORCID Hydra Head — openreg.lib.wvu.edu  
**Intended repository name:** `hydra-orcid`  
**Tracking repository:** `trmccormick/agent-tasks`

## Purpose and scope

ORCID is a legacy WVU Hydra Head maintained as needed for service continuity and migration support to WVU Knapsack (Hyku). Preserve its hybrid metadata-and-media architecture and existing JSON/media behavior. Avoid broad modernization.

## Current state

- **Project tracking workspace:** Created at `projects/hydra-orcid/`.
- **Application repository rename:** Not completed or verified. The connected GitHub integration could not retrieve `trmccormick/hydra_orcid`; repository administration/rename is not available through the current connected actions.
- **Application documentation:** The ORCID application's own `docs/wiki/` is separate and must be preserved and completed in the application repository.
- **Runtime-alignment task:** `2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md` is currently recorded as `status: active` under `projects/wvu_hydra_maintenance/tasks/active/`. Its dispatch block still contains stale approved-backlog wording and a previous source path. Preserve its active owner/session; do not create a duplicate or move it until the active work is safely handed off and the task's canonical paths/references can be migrated together.
- **Primary technical reference:** Folklife's completed runtime-alignment implementation, inspected directly by the implementation agent as required by the task. Use only verified, ORCID-applicable changes.

## Next actions

1. Complete the safe handoff/migration of the existing active ORCID task into this project's `tasks/active/`, preserving the single canonical task file, review history, owner/session continuity, and all path references.
2. Inspect and complete the ORCID application's own documentation/wiki without overwriting its existing content.
3. Rename the application GitHub repository from `hydra_orcid` to `hydra-orcid`, then update local checkout name, remotes, CI/deployment/Compose/docs references, and verify the result.
4. Continue the scoped Ruby/Fedora 7 work only under the existing task's authorization and guardrails.

## Shared setup

Reusable WVU Hydra runtime and infrastructure knowledge is maintained in [WVU Hydra Maintenance](../wvu_hydra_maintenance/README.md). Keep ORCID-specific findings here and link to shared guidance.
