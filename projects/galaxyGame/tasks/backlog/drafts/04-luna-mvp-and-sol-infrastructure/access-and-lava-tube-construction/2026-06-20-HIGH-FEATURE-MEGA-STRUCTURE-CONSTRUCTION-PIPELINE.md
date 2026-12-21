---
status: draft
priority: HIGH
type: feature
system_domain: AI_MANAGER | STRUCTURES | MANUFACTURING
mvp_alignment: LUNA_LAVA_TUBE_CONSTRUCTION
local_worker_safe: false
created: 2026-06-20
updated: 2026-12-21
---

# TASK: Complete the Worldhouse Construction Pipeline for Luna Lava-Tube Development

**Task filename:** `2026-06-20-HIGH-FEATURE-MEGA-STRUCTURE-CONSTRUCTION-PIPELINE.md`

**Status:** Consolidated final task specification in the AccessPoint and lava-tube construction workstream. It is not awaiting another independent draft-review round. Implementation remains subject to Tracy's dispatch authorization.

## Objective

Complete the reusable construction pipeline needed to develop the Marius Hills lava tube as a gas-retaining Worldhouse. Reconcile the existing Worldhouse/segment, construction-job, covering, structure, manufacturing, and TaskExecutionEngineV2 systems rather than creating a parallel mega-structure architecture.

The natural lava-tube geology supplies the primary enclosing volume. Construction focuses on surveyed openings, skylights, entrances, penetrations, interfaces, defects, and any demonstrated reinforcement needs. Sealing is established design intent, not an optional feature. The tube does not need to be sealed or human-rated before the first crew arrives: initial crew occupancy remains in independently life-supported habitat modules while robotic Worldhouse construction proceeds under appropriate access and work-zone controls.

## Architecture dependencies

1. Complete the AccessPoint migration defined by `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md` before implementing construction consumers that still depend on `Structures::AccessPoint`.
2. Use `CelestialBodies::Features::AccessPoint` to represent the natural geological opening. Represent engineered closure, airlocks, hangars, connector tunnels, seals, supports, and other built hardware as structures and/or construction outputs associated with the feature.
3. Do not revive the legacy `conversion_status` enum as the new lifecycle. Use the approved feature lifecycle and explicit construction/structure state appropriate to each responsibility.
4. There is no persisted production-data conversion workstream for this development-stage migration. Inspect source references, schema, factories, fixtures, seeds, and gitignored development JSON/operational data for stale references; update or remove only the development artifacts actually found. Do not invent a backfill or production-data migration.
5. Preserve the distinction between enclosure construction, seal-integrity validation, low-positive-pressure operation, and later atmospheric development. Do not invent pressures, gas quantities, leak rates, dimensions, or schedules.

## Work

### 1. Audit and reuse the current implementation

Inspect, with the actual `upgrade/rails-8.2` checkout as the baseline:

- `Worldhouse`, `WorldhouseSegment`, `Coverable`, `Enclosable`, `MegaProject`, and geological feature models.
- Segment-covering and construction services/jobs, material and manufacturing flows, and existing unit/blueprint/operational-data templates.
- Existing task_v2 templates, mission task definitions, effect handlers, and TaskExecutionEngineV2 wiring.
- LavaTube openings, AccessPoint associations, and the completed AccessPoint migration result.
- Current Luna base-establishment and NPC deployment profiles, distinguishing active referenced phases from unreferenced historical variants.

Classify each capability as implemented and reusable, partially implemented, missing, or obsolete. Do not infer implementation from a blueprint or JSON file existing.

### 2. Define the reusable construction sequence

Model the work as capability-driven tasks with real prerequisites, allowing independent preparation to proceed in parallel:

1. Survey and characterize the tube, natural openings, skylights, entrances, access routes, hazards, and construction zones.
2. Prepare site access, power, logistics, work areas, and any support/reinforcement demonstrated necessary by survey.
3. Fabricate, transport, and install the required structural members and selected enclosure components.
4. Close and seal the relevant openings, joints, geological interfaces, penetrations, and service connections; provide controlled access/airlock interfaces where required.
5. Inspect and validate enclosure integrity, introduce available test gas, and perform pressure-based retention checks at a structurally appropriate, resource-supported test condition.
6. Isolate, repair, and retest failed sections; continue monitoring and revalidate after expansion, repair, or pressure increases.
7. Treat the later second transparent layer and inter-layer air gap as a separate upgrade for selected transparent sections, not a prerequisite for all sealing work.
8. Hand off an accepted gas-retaining enclosure to the separate atmospheric-development/operations program.

Use the natural geological boundary wherever it is sound. Do not design a complete artificial shell around the tube by default.

### 3. Keep manufacturing paths distinct

- Regolith printers may produce basic regolith panels, I-beams, and other supported components when their actual feedstock and technology prerequisites exist.
- Transparent glazing requires its own glass/metal production, fabrication, assembly, transport, and installation chain; it is not a regolith-printer output.
- Do not make all enclosure preparation wait for transparent-panel capability. Only sections whose selected design requires transparent glazing depend on that chain.
- Photovoltaic electricity generation and passive daylight collection/redirection are separate functions. Do not conflate either with transparent enclosure panels.
- Reuse the shared optical-distribution concept for collected daylight and artificial lighting where supported, without making lighting a hard prerequisite for enclosure construction.

### 4. Implement and wire only demonstrated capabilities

Create or revise generic task_v2 definitions only where existing task definitions do not already cover the work. Wire effects through TaskExecutionEngineV2 using explicit, testable handlers. The separate task `2026-06-26-MEDIUM-FEATURE-IMPLEMENT-CONSTRUCT_STRUCTURE_EFFECT.md` owns the bounded structure-construction effect handler; coordinate its contract here rather than duplicating its implementation.

The older task's proposed nine-file pipeline, unified atmosphere service, and fixed effect list are not requirements. Confirm each gap against current code before adding tasks or consolidating services. Do not consolidate atmosphere models unless the current implementation demonstrates a real duplicate responsibility and a separately approved scope.

## Acceptance criteria

- [ ] All AccessPoint construction consumers use the completed feature/structure boundary; no live construction path depends on `Structures::AccessPoint` or `conversion_status`.
- [ ] The construction pipeline reuses current Worldhouse, segment, construction-job, structure, unit, blueprint, material, and operational-data abstractions where they fit.
- [ ] Each proposed task/effect is tied to a verified capability gap; existing task_v2 definitions are reused where possible.
- [ ] Natural geology remains the primary host boundary; engineered work targets openings, interfaces, defects, and demonstrated support needs.
- [ ] Tube sealing is treated as established intent and is not required before initial crew arrival.
- [ ] Starter habitats retain independent pressure/life-support boundaries while robotic construction proceeds with defined access and work-zone controls.
- [ ] Construction, sealing, pressure-based integrity validation, low-positive-pressure operation, and later atmospheric conditioning remain distinct stages.
- [ ] The pipeline supports inspection, isolation, repair, retest, monitoring, and revalidation.
- [ ] Transparent glass/metal panels, regolith panels/I-beams, photovoltaic assemblies, and daylight collection are represented as distinct capabilities.
- [ ] No unsupported numeric pressure, gas, leak, quantity, dimension, or schedule assumptions are introduced.
- [ ] Docker-based RSpec/Rake verification is run only after implementation, using the repository's supported Compose workflow.
- [ ] No task creates a persisted-data conversion/backfill requirement; only verified development fixtures/seeds/JSON references are reconciled.

## Boundaries

- Do not implement a competing universal enclosure schema.
- Do not duplicate the AccessPoint migration or the `construct_structure_from_effect` handler task.
- Do not make the tube breathable or habitat-pressure as a prerequisite for gas-retention commissioning.
- Do not copy Mars canyon-scale construction, pressure values, or quantities into the Luna plan.
- Do not change unrelated AI Manager, settlement deployment, failure-analysis, maintenance, TTR, CraterDome, or general ConstructionManager work.
- No commit or push without separate explicit authorization.

## Dependencies

**Prerequisite:** `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md` — complete the intended legacy-to-feature/structure migration first.

**Coordinated task:** `2026-06-26-MEDIUM-FEATURE-IMPLEMENT-CONSTRUCT_STRUCTURE_EFFECT.md`.

**Related durable intent:** `docs/wiki/infrastructure/worldhouse_engineering.md`.

## Closeout

Record the verified reusable capabilities, actual gaps, task_v2/effect changes, test results, and any follow-up boundaries. Do not create additional tasks for work already covered here or by the coordinated effect-handler task.
