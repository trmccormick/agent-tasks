---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

# TASK: Shared Astronomy and Planetary-Science Package Investigation

**Status:** DRAFT — future read-only architectural investigation; not approved for promotion or dispatch.

## Purpose

Determine whether stable code already used by StarSim and likely to be shared with survey operations should be extracted into one managed package, or whether a simpler internal library is sufficient.

This is an option to evaluate, not a decision to create a gem, package, or separate repository. Start from prior work and actual consumers; do not redesign or duplicate existing capabilities.

## Design authority and prior work

- [Astronomy Shared Services — Integration Boundaries](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/shared_services_integration_boundaries.md)
- [System Blueprints & Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md)
- [Survey, Body Characterization & Resource Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/survey_and_resource_discovery.md)
- [Astronomy and Survey Foundation](README.md)
- Completed tasks: TAP base client/Result, SIMBAD client, NASA Exoplanet Archive client, and shared-services integration-boundary documentation.
- Current StarSim work: [StarSim stabilization drafts](../../01-starsim-stabilization/README.md).
- The 2026-08-02 data-driven celestial-body-generation task is stored under completed but explicitly records false completion claims and a reopen; inspect its NEEDS_REVIEW #7 evidence before treating any candidate generator logic as reusable or complete.

The existing astronomy clients and isolated specs are real prior work, but are new/incompletely validated: live-provider query/response compatibility and consumer integration remain open. Reuse and validate them; do not recreate their transport implementation.

## Coordination constraint

Wait until current StarSim implementation/stabilization work settles. Do not dispatch competing changes to its generator paths or shared files. Afterward, inspect the resulting implementation, tests, decisions, and handoff before recommending any package boundary. Keep the task model-agnostic.

## Investigation

Trace candidate shared code to actual source files, tests, and callers. Consider only capabilities StarSim and survey (or another real consumer) genuinely need in common, such as provider transport/adapters, neutral astronomy representations, coordinate/unit utilities, physical calculations, or reusable scientific data structures.

Keep consumer ownership explicit:

- StarSim owns system creation, procedural generation, seed completion, and generation orchestration.
- Survey/gameplay owns instruments, mission execution, observation collection, coverage, and discovery flow.
- GalaxyGame owns game-specific persistence, player/faction knowledge, physical resource inventory, extraction/depletion, AI Manager decisions, and mission orchestration.
- A shared library may own stable scientific/domain logic and neutral contracts only where multiple consumers demonstrably share them.

Compare the smallest viable choices: retain internal shared services; create a bounded in-repository package; or extract a separately versioned managed package/gem. Recommend the least complex option that gives real reuse, clear ownership, testability, and manageable versioning. Do not move code or rewrite consumers during the investigation.

## Deliverables

1. Reuse map with actual callers, tests, completion status, and validation gaps.
2. Clear shared-versus-consumer-owned boundary and exclusions.
3. Comparison of internal library, in-repository package, and separately versioned package.
4. Recommendation: extract now, defer, or keep internal; include a staged migration outline only if justified.
5. Required follow-up decisions recorded in the wiki or NEEDS_REVIEW.md.

## Scope boundary

Read-only investigation only. No package creation, code movement, dependency changes, API redesign, consumer rewrites, or dispatch is authorized. This investigation is related to but does not block the survey audit; any extraction proposal requires separate review.

**Handoff summary:** Trace actual reuse before extracting | preserve StarSim and game ownership | recommend the simplest managed boundary
