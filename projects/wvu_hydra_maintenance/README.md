# WVU Hydra Maintenance

Shared inventory, cross-application maintenance findings, and reusable operational guidance for WVU's legacy Hydra Head applications and related systems.

## Current Status (2026-12-17)

**Session closeout:** See `handoffs/chatgpt-free-web/2026-12-17-PLANNING-CLOSEOUT.md` for today's cross-application decisions, draft task inventory, sequencing, and next actions.

**Scope Clarified:** 8 active, non-migrated Hydra applications identified (all others have been redirected to Hyku):
- **wvfolklife.lib.wvu.edu** (hydra_folklife) — reference implementation
- **pec.lib.wvu.edu** (hydra-pec)
- **wvcp.lib.wvu.edu / onview** (hydra-wvcp)
- **storercollege.lib.wvu.edu** (hydra-storer)
- **strother.lib.wvu.edu** (hydra_strother)
- **ACDA Portal** (hydra_acda_portal_public) — Blacklight conversion in progress
- **usswv.lib.wvu.edu** (hydra-usswv)
- **openreg.lib.wvu.edu** (hydra_orcid)

**Investigation Complete:** All 8 applications inventoried; Folklife maintenance analyzed; targeted backport plan established.

**Good News:** 5 of 8 apps already match the Folklife reference (Ruby 3.4.13 + Fedora 7-tomcat10 + Solr 9.8.0). 1 app needs Ruby only. Only 2 apps need major upgrades (Fedora 6.4.0 → 7).

**Next Action:** Approve Phase 1–2 work (remove version declarations, validate reference apps).

## Documentation and Tracking Boundaries

This project is the shared WVU Hydra maintenance and setup knowledge base. Keep reusable, cross-application documentation here, including backend setup, Ruby/Rails runtime conventions, shared gems and dependency guidance, Fedora, Solr, Docker/Compose, deployment conventions, and common maintenance procedures.

**Each application retains its own project directory and independent task tracking** under `projects/<repository-name>/`. That application directory owns its `SESSION_GUIDANCE.md`, application-specific wiki and operational knowledge, task lifecycle folders, review history, implementation progress, outstanding issues, and completion records. Do not put an application's individual work queue in this shared project.

Application projects should reference shared setup documentation rather than copy it. Keep application-specific differences, exceptions, and verified configuration in the individual application project.

### Repository and project-folder naming

For WVU Hydra application repositories being renamed, replace underscores with hyphens in the repository name. The matching `agent-tasks` project directory must use **exactly the same name** as the Git repository. For example, repository `hydra_orcid` becomes `hydra-orcid`, and its tracking directory becomes `projects/hydra-orcid/`.

Apply this consistently when each repository is renamed. Update the corresponding project directory and all task paths, indexes, links, and references together; preserve existing task content, review history, and Git history. Do not rename the shared maintenance coordination project merely because its current directory name contains underscores: it is not an application repository being renamed under this convention.

## Scope

- Track shared runtime, dependency, infrastructure, security, and operational concerns across the applications.
- Record application-specific differences and exceptions; do not assume identical configurations.
- Keep legacy Hydra work focused on maintenance and migration support for WVU Knapsack (Hyku), rather than broad modernization.
- **ACDA Portal note:** Included as active Hydra Head (Ruby 3.3.14 → 3.4.13 upgrade needed); coordinate with ongoing Blacklight conversion work. Known dependency issue: stale bulkrax 8 branch. **Upgrade opportunity:** Samvera has added non-Hyrax support to Bulkrax mainline (PR samvera/bulkrax#1293, pending merge), enabling upgrade to Bulkrax 10. Recommend coordinating Ruby upgrade with Bulkrax modernization and Blacklight conversion.

## Key Documents

### Investigation Findings
- **[REPOSITORY_INVENTORY.md](REPOSITORY_INVENTORY.md)** — Complete inventory of all 32 hydra* repositories, git state, dependency versions, working-tree status
- **[BACKPORT_RECOMMENDATIONS.md](BACKPORT_RECOMMENDATIONS.md)** — Folklife maintenance analysis; backport categories, priorities, and 5-phase implementation sequence; outstanding questions

### Project Management
- `tasks/` — Approved and draft work following the standard task lifecycle
  - `backlog/drafts/` — New coordinating and implementation tasks (awaiting review)
  - `backlog/current/` — Approved tasks (ready for assignment)
  - `active/` — In-progress work
  - `completed/` — Finished tasks
- `reports/` — Dated cross-application findings and incident reports

## Maintenance Phases (Revised: 7 Active Apps)

| Phase | Scope | Duration | Complexity | Status |
|---|---|---|---|---|
| **1** | Remove version declarations (7 apps) | 1–2 days | Very Low | DRAFT task created |
| **2** | Validate reference apps (5 of 7 already aligned) | 1 week | Low–Medium | DRAFT task created |
| **3** | Upgrade 2 apps (usswv, orcid): Ruby 3.4.3→13 + Fedora 6.4→7 | 2–4 weeks | Medium–High | Awaiting Phase 2 approval |

## Key Findings (Active Applications)

**Reference State (hydra_folklife maintenance/ruby-3.4-runtime-alignment):**
- Ruby 3.4.13, Rails ~> 7.0.8, Postgres 16-alpine, Fedora 7-tomcat10, Solr 9.8.0

**Application Alignment (7 Active Apps):**
- **5 apps already on target** ✓ (hydra_folklife, hydra-pec, hydra-wvcp, hydra-storer, hydra_strother)
  - Ruby 3.4.13, Fedora 7-tomcat10, Solr 9.8.0
  - Ready for formal validation and testing
- **2 apps need upgrades** ⚠ (hydra-usswv, hydra_orcid)
  - Ruby 3.4.3 → 3.4.13 (patch)
  - Fedora 6.4.0 → 7-tomcat10 (major; breaking changes)
  - Solr 9.5.0 → 9.8.0 (minor)

**Outstanding Questions:**
1. Is hydra_acda_portal a distinct architecture (Bulkrax-based, separate from traditional Hydra Heads)?
2. Status of hydra-rockefeller-1 (experimental branch or archived)?
3. How is hydra_byrd deployed (no docker-compose found)?
4. Why are some apps intentionally not on latest versions?
5. Local modifications in 24 repos: should we capture baseline before attempting backports?

## Evidence Rules

- Distinguish repository configuration from deployed runtime state
- Distinguish service connectivity from end-to-end operational capability (import, recovery, migration)
- Mark unverified deployment details and test-environment scope explicitly
- Record working-tree state: clean checkouts can safely pull; dirty trees require understanding local context first

## Coordination Points

- **ActiveFedora fork** ([projects/active_fedora](../../active_fedora/)) — WVU fork is integrated in Folklife; applications in Phase 3+ must verify fork compatibility
- **Individual application projects** — Application-specific backports should have task records in respective projects; this project tracks cross-application coordination
- **Hyku migration** — Folklife and other Hydra Heads are temporary (migration to WVU Knapsack); backports support maintenance during migration, not long-term modernization

## Application-Specific Projects

Existing application projects in agent-tasks:
- [projects/hydra_folklife](../hydra_folklife/) — Folklife maintenance work (reference)
- [projects/hydra_acda_portal_public](../hydra_acda_portal_public/) — ACDA Portal public instance
- [projects/active_fedora](../active_fedora/) — WVU ActiveFedora fork maintenance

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
Application repositories are in `/Users/tam0013/Documents/git/` (read-only inspection; no commits or pushes).
