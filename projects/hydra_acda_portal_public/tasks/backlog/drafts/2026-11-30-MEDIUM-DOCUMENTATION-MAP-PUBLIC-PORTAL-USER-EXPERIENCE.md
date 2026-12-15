---
status: draft
resume: false
priority: MEDIUM
type: documentation
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# Draft Task: Document ACDA's Public Portal and User Experience

**Project:** ACDA Portal — `hydra_acda_portal_public`  
**Created:** 2026-11-30  
**Status:** Draft — documentation only; do not dispatch until reviewed and approved.

## Objective

Document what a visitor can actually do on the public ACDA portal, how users discover congressional archival material, and how records and available media are presented. Explain the educational use cases without assuming that every public feature is designed only for students.

## Wiki destination

- Update `wiki/what-the-portal-does.md`.
- Add a focused page for search, browsing, record pages, or media/viewers only if the inspected behavior warrants separate pages.
- Update `wiki/README.md` navigation for any new page.

## Sources to inspect

- Live public portal and its navigation.
- Public educational-resource pages and representative linked activities.
- Application routes, controllers, Blacklight configuration, search builders, presenters, views, and viewer-related code on the relevant repository branches.
- Existing project wiki pages and any reliable project documentation.

## Scope

1. Map the main visitor journeys: entering the portal, searching/browsing, narrowing results, opening a record, and following source or digital-object links.
2. Verify search fields, facets, filters, sorting, result display, and record-page metadata from the actual implementation and live site.
3. Document media/viewer behavior only where supported by code or observable public behavior (PDF, image, audio, video, downloads, external links, etc.).
4. Explain how educational resources connect users to archival sources and inquiry/learning activities.
5. Distinguish portal-provided content and functionality from features supplied by partner systems or external hosts.
6. Note accessibility, usability, or broken-link observations only as evidence-backed findings; do not turn this into a redesign task.
7. Identify discrepancies between public behavior and repository implementation for Tracy's review.

## Guardrails

- Do not invent functionality based on generic Blacklight capabilities.
- Do not claim a route, facet, viewer, or media type works merely because a class or template exists; verify the user-facing path.
- Do not modify application code, routes, Solr schema, or configuration.
- Do not treat ACDA as merely a directory of outbound links or as a comprehensive preservation repository.
- Keep historical or future/planned features separate from current public behavior.
- The wiki in `agent-tasks` is the only write destination; do not attempt to write to the WVU Libraries application repository.

## Acceptance Criteria

- [ ] Main public user journeys are described from observed behavior and repository evidence.
- [ ] Search, browse, result, record, and media behavior is documented at the level actually verified.
- [ ] Educational use is connected to the real resources and visitor flows.
- [ ] External partner-hosted content is distinguished from ACDA-hosted pages and assets.
- [ ] Current behavior, planned behavior, and uncertain behavior are clearly separated.
- [ ] Wiki navigation and internal links resolve.
- [ ] Evidence and unresolved discrepancies are summarized in an ACDA summary report.

## Dependencies

Build on the verified project-purpose and educational-mission pages. Do not broaden this task into technical modernization or redesign.
