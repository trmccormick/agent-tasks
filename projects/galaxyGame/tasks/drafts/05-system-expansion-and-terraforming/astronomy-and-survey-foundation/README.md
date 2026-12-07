# Astronomy and Survey Foundation

**Status:** Future capability group; draft planning only, not approved for promotion or dispatch.

This group contains the shared, system-independent body-characterization and survey foundation needed before later small-body mining plans—especially Phobos and Deimos—can be finalized. It is part of broader system-expansion work, but is not a Phobos/Deimos-specific implementation.

## Design authority

- [Survey, Body Characterization & Resource Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/survey_and_resource_discovery.md)
- [System Blueprints & Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md)
- [Astronomy Shared Services — Integration Boundaries](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/shared_services_integration_boundaries.md)
- [Celestial Body & Sphere Data Model](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/celestial_body_and_sphere_data_model.md)
- [Phobos and Deimos Starter Mining Outposts](../mars-settlement-provisional-review/02-phobos-deimos-mining-outposts.md)

The wiki holds durable design detail. Task files identify bounded reviews, dependencies, evidence, and decisions; do not duplicate the full design in each task.

## Work items

1. [Survey-driven body characterization and resource discovery](2026-12-07-HIGH-FEATURE-SURVEY-DRIVEN-BODY-CHARACTERIZATION-AND-RESOURCE-DISCOVERY.md) — audit and reconcile existing generation, deposit, survey, inventory, mission, and AI Manager capabilities; derive a bounded implementation plan.
2. [Shared astronomy and planetary-science package investigation](2026-12-07-MEDIUM-ARCHITECTURE-SHARED-ASTRONOMY-PLANETARY-SCIENCE-PACKAGE-INVESTIGATION.md) — determine whether genuinely shared StarSim/scientific code warrants a managed package or should remain an internal library.

These are read-only planning investigations. They may proceed together after current StarSim work settles. The package investigation is an architectural option, not a prerequisite to survey implementation: use the least complex shared-code arrangement that meets demonstrated needs.

## Sequence and coordination

- Wait for current StarSim implementation/stabilization work to settle. Do not create parallel work on the same generator paths or shared files. Inspect its completed code, tests, decisions, and handoff before planning downstream changes.
- Astronomy::BaseTapClient, Astronomy::Result, and provider clients exist with isolated specs, but are new/incompletely validated. Live-provider compatibility and consumer integration must be verified; do not describe them as production-ready or recreate them.
- Audit completed work and current source before redesigning. Reuse completed astronomy clients and integration-boundary documentation, the existing ResourceDeposit model, and suitable geological, mapping, mission, and AI Manager capabilities.
- Reconcile the older resource-deposit design carefully. Lazy creation of a discovery/deposit record may be acceptable only when it deterministically represents part of an already-defined hidden physical inventory. Survey must reveal/refine knowledge, not randomly create physical resources. Extraction consumes authoritative inventory.
- Keep asteroid structural-integrity/seismic assessment distinct from mineral/resource survey. Reuse generic observation or mission patterns only where source and tests support it.
- After the audits, update the wiki with durable decisions and conflicts. Then derive thin, bounded implementation tasks from verified gaps. These drafts do not authorize implementation, data changes, package extraction, or mission edits.

## Prior work to inspect

Keep original completed/review/deprecated records in their current locations as historical evidence. Consolidate applicable requirements here rather than silently rewriting their status.

- Completed TAP base client, Result object, SIMBAD client, NASA Exoplanet Archive client, and shared-service integration-boundary documentation.
- Completed ResourceDeposit model/migration/spec work.
- Review-folder resource-deposit model, plausibility, trigger/equipment-gating, spawner, and task-breakdown designs.
- Review-folder seismic survey mode and companion asteroid-integrity work.
- Existing StarSim, body/sphere/geology, mapping/resource-positioning, inventory, mission, and AI Manager code and tests.

## Downstream relationship

The Phobos/Deimos outpost draft remains downstream and provisional. It must use survey findings rather than assumed compositions. Do not finalize either moon's extraction or processing manifest until the shared survey capability is sufficiently implemented and its findings can inform AI Manager planning.
