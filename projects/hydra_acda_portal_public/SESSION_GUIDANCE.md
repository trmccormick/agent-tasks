# ACDA Portal — Session Guidance

**Scope:** This guidance applies only to `projects/hydra_acda_portal_public/` and work in the `hydra_acda_portal_public` application repository. Read it before planning, reviewing, or implementing ACDA work.

## Current architecture — authoritative operating constraint

ACDA Portal is **currently a standalone Hydra Head application**. It has not yet completed its planned conversion to a Blacklight-only application.

ACDA is also **operationally self-contained**: it has its own PostgreSQL database, Solr search service, and Fedora repository. It does not share those backend instances with the other WVU Hydra Head applications.

These are two distinct facts and both matter:
- **Application architecture today:** standalone Hydra Head.
- **Infrastructure topology:** independent PostgreSQL, Solr, and Fedora services belonging to ACDA.

Do not describe ACDA as already being a Blacklight-only application. Do not treat it as part of the shared-backend Hydra Head cohort, and do not assume it uses the shared PostgreSQL, Solr, or Fedora services used by other WVU collections.

## Planned transition

A conversion from the current Hydra Head application to a **Blacklight-only application is planned**. Treat that as future architecture, not as a completed migration.

For any task touching Hydra/ActiveFedora, Fedora, Solr, PostgreSQL, Bulkrax, Blacklight, or deployment configuration:
1. Establish which architecture and services are actually present on the target branch and deployed environment.
2. Distinguish current production behavior from the intended post-conversion design.
3. Avoid changes that unnecessarily deepen the current Hydra Head architecture or conflict with the planned Blacklight-only conversion.
4. Do not prematurely remove or assume away a current service or dependency merely because it may not exist after conversion.
5. Keep ACDA-specific infrastructure and operational checks independent from the shared-backend WVU Hydra applications.

## Evidence and documentation discipline

The project README and older wiki material contain historical and transition-era descriptions that may conflict or describe different stages of modernization. Do not resolve such conflicts by silently choosing one description. Verify against the relevant application branch, configuration, deployment evidence, and current project decisions; record uncertainty explicitly and ask the owner when a decision is needed.

When updating project documentation or tasks, preserve the distinction between:
- current standalone Hydra Head architecture;
- ACDA's independently operated PostgreSQL, Solr, and Fedora services; and
- the planned Blacklight-only target architecture.

This guidance is project-specific. Do not move these ACDA details into global guardrails or apply them to other WVU Hydra applications.
