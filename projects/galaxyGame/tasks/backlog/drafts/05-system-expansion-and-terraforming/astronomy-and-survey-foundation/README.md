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
3. [Lazy resource materialization and RSpec coverage](2026-12-07-HIGH-IMPL-LAZY-RESOURCE-MATERIALIZATION-AND-RSPEC-COVERAGE.md) — validate and, if needed, implement the shared resource/deposit spawning and deterministic lazy materialization capability required by both Luna PSR ice mining and ore mining.

The first two items are read-only planning investigations and should wait until current StarSim work settles. The third is a separate implementation candidate, still an unapproved draft; it can be scheduled once its source-level contract is reconciled. It must be completed and its RSpec coverage passing before Luna PSR ice mines rely on lazy materialization. The package investigation is an architectural option, not a prerequisite to survey implementation: use the least complex shared-code arrangement that meets demonstrated needs.

## Scenario-driven design discovery

Mission profiles, settlement examples, mining-outpost concepts, and infrastructure scenarios are also design probes. Work through realistic examples to discover missing capabilities, dependencies, shared systems, and previously recorded ideas before deciding what to build. A scenario is not automatically an implementation commitment.

When a discussion reveals a dependency outside the immediate scenario, capture it in the relevant draft group and link the groups; do not leave it only in chat or force it into the current phase. Check the wiki, source, tests, completed work, and review tasks before proposing something new. Preserve the idea and its rationale in the wiki, then keep draft tasks thin and focused on the bounded gap, dependency, and evidence.

The Phobos/Deimos composition discussion is an example: it exposed the need to distinguish orbital characterization from local prospecting and to validate deterministic lazy deposit materialization. That same capability is needed earlier for Luna PSR ice mining, so the dependency belongs in the shared foundation rather than being deferred to the later moon-outpost plan.

See [Scenario-Driven Capability Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/design/scenario_driven_capability_discovery.md).

## Cleanup and deployment workflow

- First migrate and reconcile the related older tasks in this group. This is intentionally gradual; do not rush to make every draft dispatch-ready.
- Put durable design decisions and technical detail in the wiki. Keep task drafts thin and linked to the relevant wiki pages.
- When a task is genuinely ready for deployment, update it to the current task template and dispatch standard. Do not retrofit the full deployment template prematurely.

## Sequence and coordination

- Before Luna PSR ice mines depend on lazy deposit materialization, complete the focused materialization/RSpec task (or document that the behavior already exists and is adequately tested). This is an earlier dependency than Phobos/Deimos outpost implementation.

- Wait for current StarSim implementation/stabilization work to settle. Do not create parallel work on the same generator paths or shared files. Inspect its completed code, tests, decisions, and handoff before planning downstream changes.
- Astronomy::BaseTapClient, Astronomy::Result, and provider clients exist with isolated specs, but are new/incompletely validated. Live-provider compatibility and consumer integration must be verified; do not describe them as production-ready or recreate them.
- Audit completed work and current source before redesigning. Reuse completed astronomy clients and integration-boundary documentation, the existing ResourceDeposit model, and suitable geological, mapping, mission, and AI Manager capabilities.
- Reconcile the older resource-deposit design carefully. Lazy creation of a discovery/deposit record may be acceptable only when it deterministically represents part of an already-defined hidden physical inventory. Survey must reveal/refine knowledge, not randomly create physical resources. Extraction consumes authoritative inventory.
- Keep asteroid structural-integrity/seismic assessment distinct from mineral/resource survey. Reuse generic observation or mission patterns only where source and tests support it.
- After the audits, update the wiki with durable decisions and conflicts. Then derive thin, bounded implementation tasks from verified gaps. These drafts do not authorize implementation, data changes, package extraction, or mission edits.

## Prior work to reconcile

This folder is the working home for the related resource-generation, deposit, spawning, prospecting, and survey planning. Tasks moved here from `review` were moved for cleanup and reconciliation, not permanent archival. Review their original intent, retain useful decisions, correct stale assumptions, and thin the resulting tasks. The wiki is the durable home for design content; task files should point to it rather than repeat it. Preserve useful implementation history and completion evidence, but do not leave unfinished planning scattered in the old review locations.

- Completed TAP base client, Result object, SIMBAD client, NASA Exoplanet Archive client, and shared-service integration-boundary documentation.
- Completed ResourceDeposit model/migration/spec work.
- Review-folder resource-deposit model, plausibility, trigger/equipment-gating, spawner, and task-breakdown designs.
- Review-folder seismic survey mode and companion asteroid-integrity work.
- Existing StarSim, body/sphere/geology, mapping/resource-positioning, inventory, mission, and AI Manager code and tests.

## Prior-work dispositions

| Existing task/work | What it contributes | Current treatment |
|---|---|---|
| ResourceDeposit model source and May 2026 task record | The ResourceDeposit model, migration, factory, and specs exist in GalaxyGame source. The task file is stored under completed but its frontmatter still says ready-for-implementation. | Reuse and inspect the existing persistence layer, but verify current specs and task history rather than trusting folder placement/status alone; do not recreate the model. |
| Review-folder ResourceDeposit model/persistence design | Earlier schema, geological-parent, status, and depletion questions. | Superseded as a schema-creation task by the completed model. Retain as historical design evidence; verify the current model contract. |
| Review-folder plausibility-engine design and 2026-05-28 implementation task, including the 2026-05-29 “complete” design | Geological constraints, source-property bounds, clustering, and generated-world fallback. | The implementation task remains in review/backlog and current source search did not find a PlausibilityEngine implementation. The 2026-05-29 file marks the design complete, not the service implementation. Verify at audit time; old random spawn examples are not authoritative. |
| Review-folder 2026-05-19 resource-deposit decisions | Survey as the canonical MVP trigger, lazy record creation, geological-parent association, and ownership on extraction structures. | Reconcile with current wiki intent. Lazy record materialization is acceptable only when deterministic and tied to pre-existing hidden inventory; survey must not create physical resources. |
| Review-folder DepositSpawner and game-event integration tasks | Proposed survey hooks, idempotency, equipment visibility, and persistence integration. | Absorbed as prior design input into the survey audit. The old implementation plan is not dispatchable as written; it includes random creation and extra triggers not established as current intent. |
| Completed 2026-08-02 data-driven celestial-body-generation task | Earlier work on separating body data from generation code. | Inspect carefully: the task is marked completed but explicitly says its completion claims were false and it was reopened. Do not treat it as proof that general generation is complete; reconcile against GalaxyGame NEEDS_REVIEW #7 and current StarSim code. |
| Review-folder GeosphereInitializer procedural-architecture note | Physics-derived geosphere properties, JSON > computed > nil precedence, and an observed/modeled/generated confidence distinction; explicitly rejects rand()-based derivation. | Directly relevant prior design. Audit the actual initializer and StarSim consumers after current StarSim work settles; verify whether these requirements remain valid and are implemented. Harvest any still-valid contract into the wiki; do not create a competing initializer task. |
| Review-folder seismic-survey mode and asteroid-integrity gate | Structural integrity/thermal-risk observations for relocation and hollowing. | Separate capability, not the general mineral/resource survey. Reuse only generic mission/result patterns supported by code/tests. |
| Review-folder small-body terrain-generation task | Asteroid/KBO terrain and surface-feature generation. | Separate terrain capability. Do not fold it into survey discovery or create a second terrain pipeline; reassess after current StarSim work if a concrete need remains. |

Reconcile each related source task into this group. Do not assume its old status, folder, or implementation instructions are still authoritative. Keep completed implementation evidence where appropriate, but make the current disposition and any replacement task discoverable from this group. Do not treat moving a task into drafts as approval for dispatch.

## Scenario coverage and cross-group dependencies

Use concrete scenarios to test whether the capability plan is complete, not to lock in a single build sequence. At minimum, retain the Luna PSR ice-mining use case as an early consumer of resource materialization and Phobos/Deimos as later survey-driven small-body consumers. Record newly discovered shared prerequisites in their owning foundation group and link downstream drafts to them.

## Downstream relationship

The Phobos/Deimos outpost draft remains downstream and provisional. It must use survey findings rather than assumed compositions. Do not finalize either moon's extraction or processing manifest until the shared survey capability is sufficiently implemented and its findings can inform AI Manager planning.
