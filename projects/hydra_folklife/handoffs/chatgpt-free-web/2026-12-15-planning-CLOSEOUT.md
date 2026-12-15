# Hydra Folklife / retiring Hydra Head maintenance handoff — 2026-12-15

## Scope decision
Hydra Head sites being retired do not need new project wikis. Keep documentation limited to practical operational maintenance and migration support: shared dependency/security baseline, site-specific exceptions, update order, deployment notes, outstanding vulnerabilities, and functional validation.

## Automation project direction
- The recurring maintenance automation effort is a separate project to scope with the owner.
- Use the two recently updated Hydra Head applications as precedents and include ACDA's current Hydra baseline in the inventory.
- Compare Ruby/Rails/Samvera/Blacklight and Git-sourced gems, lockfiles, Docker/base images/system packages, Fedora/Solr/PostgreSQL/cache/background-job dependencies, vulnerabilities, deployment differences, site customizations, dependency ordering, and operational checks.
- Build a site-aware reusable inventory/workflow. Do not blindly apply the same change to every application.

## Folklife task context carried forward (historical; reverify)
- A read-only investigation task was reported under an older drafts path and Copilot returned GO WITH REQUIRED CHANGES.
- Required changes reported: canonical dispatch interface, process-level jemalloc check via /proc/<PID>/maps, constrained lockfile diff, functional Fedora/Solr/Blacklight checks, and Haiku verification of repo-specific facts.
- The older path conflicts with the newer convention that project task drafts belong under tasks/backlog/drafts/. Do not move or promote anything without inspecting current repo state and following the task lifecycle.
- No implementation was authorized by this planning closeout.

## Tomorrow
1. Verify the Folklife task's actual current path, content, review state, and any Qwen revision before taking action.
2. Keep the task read-only and limited to the specific security/setup comparison; do not expand into broad modernization.
3. Begin read-only inventory across similar sites, recording exact repository/branch/commit and deployment evidence separately.
4. Keep ACDA's migration and documentation work in its own project handoff.