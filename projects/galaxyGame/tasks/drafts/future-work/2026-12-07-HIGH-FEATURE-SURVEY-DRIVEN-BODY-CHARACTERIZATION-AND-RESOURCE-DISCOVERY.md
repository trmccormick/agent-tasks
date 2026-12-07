---
status: draft
resume: false
priority: HIGH
type: feature
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: false
---

# TASK: Survey-Driven Body Characterization and Resource Discovery

**Status:** DRAFT — future capability; not approved for promotion or dispatch  
**Priority:** Foundational, but deferred from the current StarSim stabilization sequence  
**Type:** Capability audit, design reconciliation, and eventual vertical-slice implementation planning

## Purpose

Establish the reusable system that lets GalaxyGame progressively characterize celestial bodies and reveal probable compositions and resource deposits when real astronomical data is incomplete or unavailable.

This capability is a prerequisite to finalizing Phobos and Deimos mining-outpost plans. Those plans must be based on what surveys discover, not on compositions assigned in advance.

This is a general capability for asteroids and other small bodies, moons, planets, and real, hybrid, and procedurally generated systems. It is not a Phobos/Deimos-specific system.

## Design authority

- [Survey, Body Characterization & Resource Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/survey_and_resource_discovery.md) — primary design.
- [System Blueprints & Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md)
- [Astronomy Shared Services — Integration Boundaries](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/shared_services_integration_boundaries.md)
- [Celestial Body & Sphere Data Model](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/celestial_body_and_sphere_data_model.md)
- [Sphere Models & Interactions](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/sphere_models_and_interactions.md)
- [Mission Profiles, Templates, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [Admin Dashboard and AI Manager](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/03_admin_and_ai_manager.md)

The wiki records design intent. Inspect current source, tests, and data to establish actual implementation. Do not assume a documented feature or legacy class name proves the complete runtime behavior exists.

## Required design principles

1. Separate known source observations, derived properties, generated hidden world properties, raw survey observations, accepted discoveries/estimates, and authoritative physical inventory.
2. Use body classifications and known physical constraints as priors, not fixed resource manifests. A rubble-pile classification can inform probable internal structure, porosity, voids, and material arrangement; it does not determine exact composition, grade, deposit location, depth, or accessible quantity.
3. For real-data bodies, preserve supplied evidence. For hybrid bodies, preserve source fields and generate only missing values. For procedural bodies, create a plausible reproducible underlying model even without real measurements.
4. Survey missions progressively reveal estimates from the underlying model. Results carry coverage, method/instrument, provenance, confidence, uncertainty, and appropriate limits.
5. Survey reveals or refines knowledge; it does not create physical resources. Extraction debits the authoritative geological inventory.
6. The AI Manager plans from discovered knowledge, not hidden generated truth. It can request additional surveys when the target is insufficiently characterized.
7. Keep the model game-scale and useful. Do not overbuild a scientific simulation or generalized probabilistic framework beyond demonstrated gameplay needs.

## Work sequence

### 1. Read-only audit of existing assets and behavior

Inspect the current code/data/tests before proposing new classes, services, or schemas. Produce a reuse map with concrete paths and evidence.

At minimum, inspect:

- StarSim generation: `StarSim::SystemGeneratorService`, `StarSim::ProceduralGenerator`, `StarSim::SystemBuilderService`, and the optional accretion path.
- Shared astronomy integration: `Astronomy::BaseTapClient`, `Astronomy::Result`, `Astronomy::SimbadClient`, and `Astronomy::NasaExoplanetArchiveClient`. The clients exist with isolated specs, but live-provider validation and StarSim consumer integration are documented as open. These are possible sources of real observations, not an in-game survey engine.
- Celestial-body, sphere, geosphere, geological-feature, crater/cavity, terrain, deposit, and material models.
- Material lookup, inventory transfer, extraction, and depletion accounting.
- Survey/scouting mission profiles, instruments/assets, task execution, observation/result persistence, and any existing discovery behavior.
- AI Manager prerequisite detection, mission planning, and follow-on operation selection.
- Mapping/resource-positioning work such as `PlanetaryMapGenerator`, `ResourcePositioningService`, and the Earth-specific map workflow. Treat these as candidates to evaluate, not automatically reusable components.
- Relevant specs, factories, fixtures, rake scripts, and mission/demo paths.

#### Existing work that must be reconciled before designing replacements

- Completed `Astronomy::BaseTapClient` / `Astronomy::Result` task (`tasks/completed/2026-11-25-HIGH-FEATURE-ASTRONOMY-SHARED-TAP-BASE-CLIENT.md`), completed SIMBAD and NASA Exoplanet Archive client tasks, and completed shared-services integration-boundaries documentation. The code and isolated specs exist. Provider query/response compatibility and consumer integration remain unverified; `BaseTapClient` is new and must not be treated as fully validated merely because unit specs exist. Reuse and validate it; do not recreate it.
- The review-folder resource-deposit cluster includes `tasks/review/phase07-depot-building/2026-05-18-DESIGN-Resource-Deposit-Model-And-Persistence.md`, `2026-05-18-DESIGN-Deposit-Plausibility-Engine.md`, `2026-05-18-DESIGN-Deposit-Trigger-System-And-Equipment-Gating.md`, `2026-05-18-IMPL-Create-DepositSpawner-Service.md`, and `2026-05-18-OVERVIEW-Resource-Spawning-Task-Breakdown.md`. The `ResourceDeposit` model is now present in source. Older decisions that survey creates deposit records / deposits are not represented until survey conflict with current wiki intent that survey reveals or refines knowledge of already-defined physical inventory and does not create resources. Inspect current services, data, and tests; reconcile explicitly rather than silently adopting either description. Determine whether lazy record materialization can represent a deterministic portion of pre-existing hidden inventory.
- `tasks/review/phase09-mars/2026-07-15-HIGH-FEATURE-SEISMIC-SURVEY-MODE.md` concerns asteroid structural-integrity classification for relocation/hollowing/station conversion. It is not the general mineral/resource survey capability. Inspect for reusable mission/result patterns only; do not conflate survey purposes.
- Existing `ResourcePositioningService` and `PlanetaryMapGenerator` perform map/resource-placement work. Do not assume they implement persistent geological deposits, survey observations, or discovery knowledge; establish responsibilities from source and tests.

Current StarSim implementation/stabilization work is already underway. Do not assign parallel work that edits the same generator paths. Keep survey work deferred until that work settles, then inspect its resulting implementation and build on it. Do not hardcode an agent/model name or make this a competing StarSim implementation.

Classify each candidate as reusable as-is, reusable with a small adapter, unsuitable, incomplete/unverified, or requiring an owner decision. Preserve useful existing work; do not start greenfield by default.

### 2. Reconcile the generation and discovery ownership

Resolve how the underlying physical model, resource distribution, observations, discoveries, and inventory relate.

In particular, reconcile existing notes that discuss both initial resource-distribution generation and survey-triggered discovery/materialization. Decide whether undiscovered deposits are represented from generation or deterministically materialized when discovered. Either way, survey must not mint resources, and extraction must consume the same authoritative inventory.

Preserve the difference between:
- source-observed values;
- values derived from measurements/constraints;
- generated fallback values;
- raw survey observations;
- current accepted estimates/discoveries; and
- physical inventory available for extraction.

Retain enough provenance and uncertainty to understand why an estimate exists and how later surveys refine or contradict it. Do not introduce a large provenance/cache framework without a concrete consumer requirement.

### 3. Define survey capabilities and outputs

Map existing or planned survey assets and methods to the information they can reasonably provide. Candidate categories include remote optical/spectral observations, thermal observations, shape/rotation and close-range mapping, radar/geophysical measurements, surface sampling/lab analysis, and subsurface sampling where suitable equipment exists.

For each supported capability, document coverage, resolution, depth sensitivity, limitations, costs/operational constraints, and result fields. A survey may be partial, inconclusive, or contradictory. Do not claim surface measurements establish deep interior composition or that one sample characterizes an entire body.

### 4. Define AI Manager and mission integration

Determine how the existing mission framework can express:
- an unknown or insufficiently characterized target;
- survey prerequisites and suitable asset selection;
- persistent observations and discoveries;
- dependent mining/construction operations gated on required findings;
- follow-up surveys when more information is valuable; and
- selection of extraction, processing, fabrication, and site development from discovered conditions.

Reuse existing mission orchestration and AI Manager services where possible; do not create a separate scheduler without evidence that the existing framework cannot support the workflow.

### 5. Implement a bounded end-to-end vertical slice after design review

Once the audit and ownership decisions are reviewed, derive implementation tasks. The minimum proof should show:

- a body with incomplete real data or procedural-only inputs receives a plausible reproducible hidden characterization;
- a survey operation records observations with method, scope, and provenance;
- survey evidence creates/refines persistent probable composition/resource discoveries with uncertainty;
- repeated surveys refine the appropriate discovery without duplicate records or loss of evidence history;
- AI Manager/mission prerequisites can recognize findings and gate a dependent operation; and
- extraction consumes the corresponding authoritative geological inventory.

Keep generation, observation/discovery, AI orchestration, and extraction accounting separated enough to test their contracts.

## Dependencies and sequencing

- This is future work, not part of the current SPEC-04 or immediate StarSim generator-correction sequence.
- Current StarSim implementation/stabilization work is already underway. Wait for it to settle before auditing or changing overlapping generator paths; inspect its results and tests as the starting point.
- A separate future investigation may evaluate extracting stable, genuinely shared astronomy/planetary-science code from StarSim and existing astronomy services into a managed package. See [Shared Astronomy and Planetary-Science Package Investigation](2026-12-07-MEDIUM-ARCHITECTURE-SHARED-ASTRONOMY-PLANETARY-SCIENCE-PACKAGE-INVESTIGATION.md). Do not assume extraction is required or make survey implementation depend on a package existing; first determine whether shared APIs inside the current application are sufficient.
- It may reuse and extend the existing StarSim generation paths and shared astronomy clients after their documented integration/validation boundaries are respected.
- It must be completed sufficiently for survey results to inform body/site development before Phobos and Deimos outpost architecture is finalized.
- The Phobos/Deimos mining-outpost draft remains a downstream planning option. Do not assign either moon a fixed composition or finalize its extraction/processing manifest before the survey capability is available.
- The task is not approved for promotion or dispatch. No application code, data, or mission profiles are authorized to change under this planning draft.

## Acceptance criteria for the audit/design stage

- [ ] Current implementation is mapped with concrete source/test/data references; implemented, partial, legacy, and absent behavior are distinguished.
- [ ] A shared-asset reuse map identifies existing StarSim, astronomy, body/sphere, geological, material/inventory, mission, mapping, and AI Manager components and their suitability, including completed work and relevant review-folder tasks.
- [ ] The potential shared-package boundary is considered against existing code; the task records whether extraction is justified, unnecessary, or should be deferred, without assuming a separate package is mandatory.
- [ ] The boundary between generated hidden world state, survey observations, accepted discoveries, and physical inventory is explicit.
- [ ] Resource-generation versus survey-discovery/materialization ownership is reconciled or escalated as a specific owner decision.
- [ ] Survey methods are mapped to supported observations, coverage, uncertainty, and limitations without unsupported precision.
- [ ] The AI Manager and mission prerequisite integration path is identified.
- [ ] A minimal vertical slice and bounded implementation task breakdown are proposed; no broad refactor is assumed.
- [ ] Any conflict between current code and wiki intent is documented in `NEEDS_REVIEW.md` rather than silently resolved.
- [ ] No implementation or mission/data edits are made during the audit/design stage.

## Completion boundary

This draft records future work and its design constraints. It is not dispatch-ready and does not authorize implementation. After the current StarSim priorities are complete and this capability is prioritized, review the draft against current code/wiki status, then split implementation into bounded tasks if needed.

**Handoff summary:** Survey-driven characterization and resource discovery | audit shared assets before new design | future prerequisite for Phobos/Deimos outpost planning
