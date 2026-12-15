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

**Status:** DRAFT — future capability audit and design reconciliation; not approved for promotion or dispatch.

## Purpose

Establish what GalaxyGame already has, what remains missing, and the smallest coherent implementation plan for progressively characterizing real, hybrid, and procedurally generated celestial bodies through survey operations.

This reusable capability applies to asteroids, moons, and planets. It is a prerequisite to finalizing Phobos and Deimos mining-outpost plans, but is not specific to those moons.

## Design authority

- [Survey, Body Characterization & Resource Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/survey_and_resource_discovery.md) — authoritative design intent and data-flow boundaries.
- [System Blueprints & Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md)
- [Astronomy Shared Services — Integration Boundaries](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/shared_services_integration_boundaries.md)
- [Celestial Body & Sphere Data Model](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/celestial_body_and_sphere_data_model.md)
- [Astronomy and Survey Foundation](README.md)

Do not duplicate the wiki's scientific/design explanation here. Update the wiki when durable decisions or clarified boundaries emerge.

## Coordination and prerequisites

- Current StarSim implementation/stabilization work is underway. Wait for it to settle; do not assign parallel work that changes the same generator paths or shared files. Inspect its resulting code, tests, decisions, and handoff before planning integration.
- Astronomy::BaseTapClient, Astronomy::Result, SIMBAD, and NASA Exoplanet Archive clients exist with isolated specs, but are new/incompletely validated. Live-provider compatibility and consumer integration remain open. Verify them when this work is scheduled; do not assume readiness or recreate the clients.
- The separate shared-package investigation in this group is an option to evaluate, not a prerequisite. Survey work may use an internal shared library if that is the simpler justified design.

## Required audit and reconciliation

Inspect current source, data, tests, completed tasks, and relevant review-folder tasks before proposing new classes, services, or schemas. Produce a concise reuse/gap map with concrete paths and test evidence.

At minimum, reconcile:

- StarSim real-data, hybrid, and procedural generation paths after current work completes.
- Completed astronomy clients and shared-service integration-boundary work.
- Existing celestial-body, sphere/geosphere, geological-feature, terrain, crater/cavity, and spatial models.
- Existing ResourceDeposit model, migration, and specs; review-folder 2026-05-19 deposit decisions, plausibility design (including the 2026-05-29 design marked complete), trigger/equipment-gating, spawner, and task-breakdown designs.
- The review-folder GeosphereInitializer procedural-architecture note: physical-parameter-derived geosphere properties, JSON > computed > nil precedence, an observed/modeled/generated confidence distinction, and no rand()-based derivation. Verify its current validity and implementation after StarSim work settles.
- The completed 2026-08-02 data-driven celestial-body-generation task. It is explicitly marked as reopened because completion claims were false; inspect its NEEDS_REVIEW #7 references and current source rather than treating its completed-folder location as proof of a finished general generation capability.
- The review-folder small-body terrain-generation task, as a separate terrain workstream rather than survey/discovery implementation.
- Existing mapping/resource-positioning services, inventory/extraction/depletion paths, survey/scouting missions, mission execution, and AI Manager planning.
- The separate seismic-survey/asteroid-integrity task: identify reusable generic observation or mission patterns, but do not conflate structural-integrity assessment with resource survey.

Classify each candidate as reusable as-is, reusable with a narrow adapter, incomplete/unverified, unsuitable, superseded, or requiring an owner decision. Preserve useful prior work; do not start greenfield by default. Record which older deposit tasks are absorbed by this audit and which remain separate.

## Design constraints to preserve

- Keep source observations, derived values, generated hidden-world properties, raw survey observations, accepted discoveries/estimates, and authoritative physical inventory distinct.
- Body classifications and physical constraints inform plausible priors; they do not prescribe exact compositions or deposit manifests.
- Survey results progressively refine knowledge and retain appropriate method, coverage, provenance, confidence, uncertainty, and limitations.
- Survey reveals or refines knowledge; it does not create physical resources.
- Distinguish orbital body-level composition characterization from local prospecting that narrows candidate deposit locations and may trigger lazy record materialization. Orbital survey alone must not claim exact mine-ready deposit coordinates.
- Reconcile the older lazy-on-survey deposit-record design with this rule. Lazy materialization is acceptable only if the record deterministically represents a portion of an already-defined hidden physical inventory; do not adopt random resource creation on survey.
- Treat lazy materialization as an early mining dependency: validate it with focused RSpec coverage before Luna PSR ice mines rely on it. See the separate [lazy resource materialization task](2026-12-07-HIGH-IMPL-LAZY-RESOURCE-MATERIALIZATION-AND-RSPEC-COVERAGE.md).
- Extraction consumes authoritative geological inventory.
- The AI Manager reasons from discovered knowledge, not hidden generated truth, and can request further survey when evidence is insufficient.
- Keep the model game-scale; do not build a generalized scientific simulation or provenance platform without demonstrated need.

## Scenario-based completeness check

Use at least the Luna PSR ice-mining workflow and the provisional Phobos/Deimos outpost examples to test the proposed capability/dependency map. These are contrasting consumers: Luna exposes an early dependency on materializing known PSR ice inventory, while the small-body examples expose the need for body-level characterization followed by local prospecting. Include other scenarios only where they reveal a distinct reusable requirement. Do not turn these examples into fixed resource manifests or an implementation sequence.

## Deliverables

1. Reuse/gap map covering source paths, tests, completed work, and relevant review tasks.
2. Explicit reconciliation of older deposit-spawning decisions with current survey and physical-inventory intent, including orbital-versus-local discovery and the RSpec-tested lazy materialization prerequisite.
3. Survey capability/result and persistence boundaries, based on existing mission and data contracts.
4. AI Manager and mission-prerequisite integration path.
5. Conflicts or owner decisions recorded in the appropriate NEEDS_REVIEW.md.
6. Thin, dependency-aware implementation task breakdown and wiki updates, only after the audit is reviewed.

## Scope boundary

Read-only audit and design reconciliation only. No code, schema, dependency, package, blueprint, operational-data, or mission-profile changes are authorized. Do not finalize Phobos/Deimos resource or processing manifests. Any implementation must be split into separately reviewed, bounded tasks after the audit and current StarSim work are complete.

**Handoff summary:** Reuse and reconcile existing work first | survey reveals pre-existing hidden resources | derive bounded implementation tasks from verified gaps
