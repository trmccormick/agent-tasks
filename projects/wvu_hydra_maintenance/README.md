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

This project is the **shared WVU Hydra maintenance reference and cross-application coordination project**. Keep reusable guidance and findings here: common backend setup, Ruby/Rails runtime conventions, shared gems and dependency guidance, Fedora, Solr, Docker/Compose, deployment conventions, and maintenance procedures that apply across multiple applications.

**Every Hydra Head application is also an independent project.** Each application has its own directory under `projects/<application-project-name>/` and owns its project guidance, canonical application-specific documentation/wiki, task lifecycle folders (drafts, approved backlog, active, completed), review history, decisions, handoffs, implementation progress, outstanding issues, and completion records. This shared project must not be used as the task tracker for an individual application's work.

An application project may and should link to relevant material in this shared folder. Shared guidance is a reference that individual projects consume; it does not replace their project identity, application-specific guidance, decisions, or task tracking. Do not copy shared technical material into each application project; document only application-specific differences and link back here.

The shared project's own `tasks/` folder is reserved for genuinely cross-application work (for example, inventory, comparative analysis, or coordination affecting multiple applications). If a task's implementation and acceptance criteria belong to one application, it belongs in that application's project even when it references shared findings.

### Repository and project-folder naming

Use hyphenated names for WVU Hydra application project directories (for example, ORCID is tracked in `projects/hydra-orcid/`). Project-directory naming is an `agent-tasks` organization convention and is independent of the GitHub repository's current name. A project directory may therefore use `hydra-orcid` while the application repository remains `hydra_orcid`.

A GitHub repository rename is a separate administrative decision. Do not infer approval to rename a repository from the project-directory name. Before and after any approved repository rename, verify local remotes, VM `origin` URLs, CI/deployment automation, webhooks, and other references. The rename itself does not modify a checked-out VM working tree or interrupt a running application. Preserve project/task history when changing project paths. Do not rename the shared maintenance coordination project merely because its directory name contains underscores.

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
`tasks/` — Only cross-application coordination tasks, following the standard task lifecycle. Application-specific tasks remain in the corresponding application's project directory.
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

Application-specific tracking lives in each application's own project directory (for example, [Hydra ORCID](../hydra-orcid/)). Each application's README and session guidance define its project-specific documentation, task tracking, and links to shared references. The WVU ActiveFedora fork remains a separate technical project; it is not a substitute for tracking work in the consuming applications.

Distinguish repository configuration from deployed runtime state, and distinguish service connectivity from end-to-end operational capability (including import, recovery, and migration workflows). Mark unverified deployment details and test-environment scope explicitly.

## WVU Hydra application branch workflow

This is the intended development and release workflow for **all applicable active WVU Hydra application repositories**. It is a shared project convention, not an automatic instruction to rename branches without a repository-specific preflight.

### Standard branch roles

- **`main`** — canonical, stable, release-ready Rails 7 application baseline. It receives changes from `develop` only after the integrated changes have been tested and are ready for release.
- **`develop`** — ongoing integration and development branch. Completed task-specific feature branches are reviewed and merged here; integrated changes are tested here before promotion.
- **`rails5-deprecated`** — preserved Rails 5 baseline/history. It is retained for reference and is not an ongoing development or release target.

### Development and promotion flow

1. Create a task-specific feature branch from the current `develop` tip; record and verify the base commit.
2. Implement and validate the bounded task on that feature branch.
3. Review and merge the completed feature branch into `develop`.
4. Run the required integration/regression validation on `develop`.
5. When the integrated state is tested and release-ready, merge `develop` into `main`.
6. Keep `rails5-deprecated` unchanged except for explicitly authorized archival/reference work.

Do not develop directly on `main`, `develop`, or `rails5-deprecated`. Do not promote untested changes from `develop` to `main`.

### Repository-specific normalization and safeguards

The intended roles above apply across the applicable WVU Hydra application repositories, but branch names and histories must be inspected individually. Some repositories may already have equivalent branches, specialized upgrade branches, unusual release arrangements, or incomplete Rails 7 migrations.

Before normalizing any repository, inspect local and remote refs, commit SHAs and ancestry, working-tree state, remotes/upstreams, GitHub default branch, protection rules, CI/deployment references, and active task branches. Preserve history; do not force-push, discard commits, or silently repurpose a branch. Rename/promote refs and change the GitHub default branch only through an explicit, scoped, authorized task with a preflight and post-change verification. If the intended Rails 7 baseline or safe mapping is ambiguous, stop and report the evidence.

For ORCID, the explicitly agreed mapping is:
- existing `main` (Rails 5) → `rails5-deprecated`
- existing `rails7_upgrade` (Rails 7 baseline) → `main`
- existing `feature/orcid-ruby-and-fedora7-alignment` → `develop`

These are intended renames of the existing branches, preserving their histories; they are not instructions to create replacement branches. ORCID's proposed GitHub repository rename from `hydra_orcid` to `hydra-orcid` is deferred until current application updates have been tested and Tracy explicitly approves it.

This convention applies to the WVU Hydra application workstream only; it does not impose a release model on unrelated repositories or the `agent-tasks` repository. Application repositories are locally checked out under `/Users/tam0013/Documents/git/`; inspect and follow the applicable project's authorization and local-worktree safety rules before changing them.
