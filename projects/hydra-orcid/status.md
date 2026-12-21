# Hydra ORCID — Project Status

**Last updated:** 2026-12-18  
**Application:** ORCID Hydra Head — openreg.lib.wvu.edu  
**GitHub repository name:** `hydra_orcid` (rename to `hydra-orcid` deferred)  
**Tracking repository:** `trmccormick/agent-tasks`

## Purpose and scope

ORCID is a legacy WVU Hydra Head maintained as needed for service continuity and migration support to WVU Knapsack (Hyku). ORCID is metadata-only. Preserve its existing JSON metadata behavior; media and binary-file workflows are outside the application's scope. Avoid broad modernization.

## Current state

- **Project tracking workspace:** Created at `projects/hydra-orcid/`.
- **Application repository rename:** Deferred. The proposed GitHub rename from `hydra_orcid` to `hydra-orcid` is not required to keep the application running and should wait until the current application updates have been tested and Tracy explicitly approves the rename. After approval, update and verify VM `origin` URLs and any deployment automation that embeds the old URL; the repository rename itself does not change a running checkout or process.
- **Application documentation:** The ORCID application's own `docs/wiki/` is separate and must be preserved and completed in the application repository.
- **Runtime-alignment task:** `2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md` is currently recorded as `status: active` under the shared project's `projects/wvu_hydra_maintenance/tasks/active/`. This is the wrong long-term tracking location for an ORCID-only task. Do not duplicate it or disrupt its active owner/session. Once the active work is safely handed off, migrate the existing task into this project's `tasks/active/` using a history-preserving Git move, and update its dispatch paths/references together.
- **Primary technical reference:** Folklife's completed runtime-alignment implementation, inspected directly by the implementation agent as required by the task. Use only verified, ORCID-applicable changes.

## Next actions

1. Complete the safe handoff/migration of the existing active ORCID task into this project's `tasks/active/`, preserving the single canonical task file, review history, owner/session continuity, and all path references.
2. Inspect and complete the ORCID application's own documentation/wiki without overwriting its existing content.
3. After the current application updates are tested, decide whether to approve the GitHub repository rename. If approved, coordinate VM `origin` URL and deployment-automation updates; do not treat the administrative rename as an application deployment.
4. Continue the scoped Ruby/Fedora 7 work only under the existing task's authorization and guardrails.

## Shared setup

Reusable WVU Hydra runtime and infrastructure knowledge is maintained in [WVU Hydra Maintenance](../wvu_hydra_maintenance/README.md). Keep ORCID-specific findings here and link to shared guidance.
