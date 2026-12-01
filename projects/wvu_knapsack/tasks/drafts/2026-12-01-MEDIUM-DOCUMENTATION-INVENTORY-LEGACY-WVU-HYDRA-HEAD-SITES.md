---
status: draft
resume: false
priority: MEDIUM
type: documentation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

# Draft Task: Inventory Remaining WVU Hydra Head Sites and Build Project Wikis

**Created:** 2026-12-01  
**Status:** Draft — future documentation work only. Do not dispatch until access, scope, and owner coordination are confirmed.

## Objective

Identify the WVU applications that still use the shared Hydra Head template or closely related legacy Hydra Head/Samvera setup, then build a separate, evidence-based project wiki for each site. Document how each application is used, what it does, its current architecture, operational dependencies, maintenance needs, and whether/how its data or functionality is expected to move to WVU Knapsack.

This is a cross-site inventory and documentation task. It must not assume that every application has the same purpose or migration destination. ACDA is a separate discovery application and is not part of the Knapsack migration.

## Access and prerequisites

Direct repository access may not be available to the documentation worker. Before execution:

1. Confirm the list of sites and their responsible owners/contacts with Tracy.
2. Request repository access where appropriate. Do not attempt to bypass permissions.
3. If a repository is inaccessible, collect owner-provided documentation, handoff notes, deployment manifests/configuration excerpts, architecture diagrams, and relevant task history.
4. Record the evidence source and date for each finding. Mark inaccessible or unverified areas as OPEN in the site's `NEEDS_REVIEW.md`.
5. Do not infer a site's purpose or implementation from its use of the shared Hydra Head template alone.

## Scope

1. Build an inventory of the WVU sites still using the shared Hydra Head template or a related legacy Hydra Head/Samvera stack.
2. For each site, identify:
   - Public purpose and user audience.
   - Business/application owner and technical contact, where known.
   - Repository, branch, deployment environment, and current runtime/framework versions.
   - Hydra Head/Samvera components and template-derived customizations.
   - Databases, Fedora/solr or other persistence/index services, storage, background jobs, and integrations.
   - Data types, import/export workflows, and external dependencies.
   - Current maintenance/security needs and operational constraints.
   - Whether data, functionality, or both are candidates for migration to WVU Knapsack.
   - Any use-case differences that require the site to remain standalone or follow a different modernization path.
3. Create a separate wiki foundation for each site using the shared structure below, adapting it to the actual application:
   - Overview, purpose, audience, and history.
   - Current architecture and deployment.
   - Data/content model and source-of-truth boundaries.
   - Ingestion, processing, indexing, and public user workflows.
   - Integrations and operational dependencies.
   - Maintenance/security status.
   - Migration assessment and unresolved decisions.
4. Create a concise status file and `NEEDS_REVIEW.md` for each site.
5. Cross-link the site wikis from a small inventory/index page so the shared Hydra Head lineage and migration relationships are visible without conflating the applications.
6. Reconcile findings against existing project notes and owner handoffs. Recent owner-confirmed information should be reviewed before older historical descriptions; record unresolved conflicts rather than silently choosing one.

## Guardrails

- Documentation only. Do not modify application code, deployments, production data, repository configuration, or migration scripts.
- Do not assume access to repositories that have not been granted.
- Do not treat the shared Hydra Head template as proof that all sites have identical architecture or requirements.
- Do not assume every site should migrate to WVU Knapsack.
- ACDA is a distinct multi-source discovery application; its preferred direction is standalone Blacklight. It is not a legacy site being absorbed into Knapsack.
- WVU Knapsack is a target platform for applicable repository/data migrations, not a universal destination for every WVU application.
- Preserve existing filenames and project conventions. Versioning belongs in file metadata, not filenames.
- Keep tasks lightweight; durable purpose, architecture, and decisions belong in each site's wiki.

## Acceptance Criteria

- [ ] A verified inventory of the relevant WVU Hydra Head sites exists, with unknown sites clearly marked.
- [ ] Each identified site has a separate wiki foundation and project status/needs-review files.
- [ ] Each wiki distinguishes verified current implementation, owner-reported intent, historical context, and assumptions.
- [ ] Shared template lineage and site-specific customizations are documented.
- [ ] Migration suitability is assessed per site; no universal Knapsack migration assumption is made.
- [ ] ACDA is explicitly kept outside the Knapsack migration scope.
- [ ] Repository access gaps and owner questions are recorded for follow-up.
- [ ] A cross-site index links all completed wiki foundations.

## Dependencies

Requires Tracy's confirmation of the site list and permission/access arrangements, or owner-provided evidence for sites whose repositories cannot be accessed. Coordinate with the relevant site owners and the WVU Knapsack migration planning; do not block current Knapsack recovery/testing or ACDA's Ruby security update.
