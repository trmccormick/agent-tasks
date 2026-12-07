---
date: 2026-12-07
status: draft
priority: MEDIUM
type: planning
project: GalaxyGame
---

# Plan the Lunar Construction and Service Facility

**Status:** Draft — future work; not approved for promotion or dispatch.

## Objective

Plan a lunar construction-facility buildout that establishes the capability needed to build Luna's future locally produced transport craft. The facility is a prerequisite to those transport builds and must be constructed and commissioned first.

The facility will likely have a second role: servicing HLT craft operating from or returning to Luna. Treat HLT servicing as an important capability to evaluate in the facility design, not as an already-defined or guaranteed feature.

This is a separate infrastructure buildout from the generic craft-construction system. The generic construction workflow is intended to be reusable at L1 and, later, at Luna; this task plans the lunar facility that will make the latter possible.

## Planning direction

- Luna's facility is expected to be smaller and more limited than the L1 shipyards. Do not reproduce an orbital shipyard at lunar scale by assumption.
- Separate the reusable construction process from the capabilities of the facility selected to perform the work.
- Determine which manufacturing, assembly, handling, power, thermal, storage, logistics, and support capabilities are actually needed on Luna.
- Evaluate whether construction and HLT servicing can share one facility, require distinct bays or equipment, or should be staged as separate capability additions.
- The facility should support future Luna-built transport craft once their physical blueprints and operational-data configurations are available.
- Assess servicing needs for HLT craft using their actual craft definitions, operational data, equipment fits, and expected Luna operating pattern. Potential servicing may include inspection, maintenance, repair, refit, equipment replacement, and other demonstrated requirements; do not assume every service is required or supported.
- Use the existing `structure_blueprint_v1` and `structure_operational_data_v1` templates as the established schemas for facility definitions. Do not create a separate generic facility-shell schema merely because multiple draft facilities share values.
- Treat the Metal Smelter Facility and Nuclear Fuel Reprocessing Facility files as draft examples of how the existing templates are populated. Their matching dimensions, masses, slot layouts, and connection arrangements are not requirements to copy into the lunar construction/service facility.
- Evaluate how the lunar construction/service facility should populate the existing templates, identifying where its needs differ: craft assembly/handling, large component movement, docking or work interfaces, construction equipment, maintenance access, power/thermal distribution, and HLT servicing. Do not assume processing-facility dimensions or slot layouts are suitable for craft construction.
- Compare blueprint and operational-data responsibilities using the actual template fields and implementation contracts. The blueprint template describes physical properties, materials, construction requirements, power requirements, hazard level, and safety requirements. Operational data describes status, unit/module/rig slots, physical properties, connection systems, external connections, structural systems, and recommended fit. Verify how facilities are connected, supplied, commissioned, and validated. Preserve unresolved discrepancies; do not select a value merely because it appears in one file.
- Identify genuine gaps in the existing templates only when the planned facility requirements and implementation evidence demonstrate that the current fields cannot represent them. Distinguish a schema gap from a missing value, unsupported unit/module, or absent runtime service.
- Apply the established Luna structure model without making the smelter a prerequisite for early regolith use. Existing PVE/TEU capabilities already cover regolith handling and oxygen production. Early regolith uses include site leveling/preparation and suitable feedstock for 3D printers. Treat these as existing early capabilities to audit and scale, not as a new general mining system.
- Plan later material recovery and manufacturing expansion around the smelter and the wider PVE/TEU processing chain. Identify which additional useful materials and feedstocks are actually needed for structural components, panels, reinforcement, and facility expansion; verify the required separation/refining steps rather than assuming a complete refinery or every material is available.
- Consider production-capacity improvements as independent capability investments driven by demand, bottlenecks, resource availability, and economic value. Do not force them into a single fixed deployment sequence. The mission dependency that the lunar construction facility must be commissioned before Luna transport construction remains explicit, but it does not dictate when every production expansion must occur.
- Plan a staged buildout rather than assuming the complete facility arrives from Earth. Identify the minimum imported equipment, specialized components, and initial infrastructure needed to unlock local production, then determine which facility structures and expansions can be manufactured on Luna.
- Treat raw regolith as locally available feedstock, not as a zero-cost finished building material. Account for extraction, processing, power, manufacturing equipment, maintenance, and movement to the build site when evaluating local production.
- Do not assume the facility can build itself from nothing. Establish the initial delivered/available capability needed to produce its own later structural elements, and what existing lunar construction capability can assemble and commission those elements.

## Work required

1. **Audit current lunar infrastructure and capabilities.** Review the active Luna wiki, mission plan/profile, existing tasks, construction and manufacturing services, structure/equipment data, and relevant Rake/spec coverage. Distinguish implemented and tested capability from data declarations, estimates, stubs, and mission-specific orchestration.
2. **Establish the facility's users and requirements.** Use the best available transport and HLT blueprint/operational-data references. Record missing or evolving designs as dependencies; do not invent dimensions, masses, throughput, equipment counts, costs, or schedules.
3. **Compare candidate facility shells.** Inspect the draft Metal Smelter and Nuclear Fuel Reprocessing Facility blueprint/operational-data pairs alongside current structure definitions and services. Determine which properties are genuinely reusable shell concerns and which are specialized to resource processing. Treat repeated dimensions, masses, slot layouts, and connection fields as clues for investigation, not finalized specifications. Record discrepancies between blueprint and operational data rather than silently reconciling them.
4. **Define a minimum useful facility.** Identify the smallest credible initial buildout that can support the planned transport construction workflow. Separately identify which HLT servicing capabilities are justified by current craft data and operations, and which can be deferred.
5. **Resolve the staged, structure-model buildout path.** Determine which enabling equipment and specialized components must arrive from Earth, which initial structures can be assembled with existing capability, and which later beams, panels, reinforcement, and other structural elements can be manufactured locally. Trace the required feedstock, processing, power, manufacturing, transport, assembly, and commissioning capabilities. Explicitly distinguish early PVE/TEU regolith handling, site leveling, and 3D-printing feedstock from later smelter-enabled material recovery. Identify production bottlenecks and candidate capacity expansions, but do not impose a single fixed deployment sequence on those expansions. Reuse existing generic mission tasks and supported construction services where appropriate; identify genuine missing capabilities without creating duplicate generic tasks.
6. **Define commissioning and capability checks.** Specify evidence that the facility can accept a craft build request, validate blueprint and operational-data references, meet the craft's physical requirements, and perform the supported assembly/configuration workflow. Define separate checks for any HLT service capabilities included in the initial facility.
7. **Plan the mission integration.** Place the facility buildout before Luna transport construction in the mission dependency structure. Keep the mission/profile thin: select the facility buildout and pass references to reusable tasks rather than duplicating generic construction logic.

## Dependencies and sequencing

- This is future planning work, not part of the immediate L1 generic construction implementation.
- The generic craft-construction contract and L1 implementation should establish the reusable build-request pattern first. Lunar facility-specific capability checks and integration can follow.
- The facility must be built and commissioned before any Luna transport craft construction mission can use it.
- Transport blueprints and operational-data definitions are required to finalize transport-specific facility requirements. Do not block the initial facility audit on designs that are still evolving; mark unresolved requirements explicitly.
- HLT craft data and the Luna operating plan should inform the servicing assessment. Do not claim HLT service readiness from the facility's construction capability alone.
- Coordinate with the existing Luna mission/capability map and lunar transport/cislunar infrastructure planning. Preserve the current mission sequence and identify dependencies rather than imposing a fully serial build schedule.

## Deliverables

- Evidence-based inventory of existing lunar construction, manufacturing, assembly, maintenance, and service capabilities.
- Facility-shell comparison identifying reusable structure/utility properties and construction-specific differences.
- Evidence-based determination of whether a common facility-shell model exists in implementation or needs a separate future proposal.
- Facility requirements matrix separating transport construction from HLT servicing, with each capability marked verified, partial, missing, proposed, or unresolved.
- Proposed minimum facility configuration and a staged expansion path that applies the Luna structure model: imported enabling equipment followed by locally manufactured structural expansion where supported, without unsupported engineering values.
- Clear dependency and capacity assessment for early PVE/TEU regolith use versus later smelter-enabled material recovery, including independent production-expansion opportunities not locked to the mission deployment order.
- A local-versus-imported component assessment that distinguishes raw lunar feedstock, processed/manufactured structural products, and specialized equipment or components that still require delivery.
- Buildout and commissioning plan showing how the facility itself is established on Luna.
- Mission dependency update placing facility construction and commissioning before Luna transport construction.
- Active-wiki updates for durable facility intent and capability boundaries; record unresolved conflicts in GalaxyGame `NEEDS_REVIEW.md`.
- Candidate implementation tasks only for gaps confirmed by the audit. Keep this planning task separate from the generic construction pipeline and avoid duplicating its tasks.

## Acceptance criteria

- [ ] The lunar facility is treated as a distinct, smaller installation, not an assumed copy of the L1 shipyards.
- [ ] Candidate processing-facility shells are used only as draft comparisons; matching values are not treated as approved lunar construction-facility requirements.
- [ ] Reusable shell concerns are distinguished from craft construction, handling, assembly, and HLT servicing requirements.
- [ ] Blueprint/operational-data responsibilities and discrepancies are documented from implementation evidence.
- [ ] The facility buildout is an explicit prerequisite to Luna transport construction.
- [ ] The plan explains a staged structure-model buildout: imported enabling equipment and initial capability, followed by locally manufactured structural components where supported; it does not assume the facility builds itself from nothing.
- [ ] Early regolith leveling and suitable 3D-printing uses are distinguished from later smelter-enabled material recovery; existing PVE/TEU capabilities are not duplicated as a new mining system.
- [ ] Production-capacity improvements are evaluated as demand- and bottleneck-driven capabilities, not forced into a fixed deployment sequence.
- [ ] Local material use is grounded in actual extraction, processing, power, manufacturing, and logistics capability; regolith is not treated as a cost-free finished component.
- [ ] Transport construction requirements are grounded in available craft blueprints and operational data, with unresolved design inputs identified.
- [ ] HLT servicing is evaluated as a likely additional use, with supported and unsupported service capabilities clearly distinguished.
- [ ] Construction and HLT servicing are assessed separately even if they share the same facility.
- [ ] The design uses the reusable construction workflow where supported and models lunar facility limitations separately.
- [ ] No unsupported dimensions, capacities, production rates, material quantities, costs, crew counts, or dates are invented.
- [ ] No transport-specific construction engine or duplicate generic mission tasks are introduced.
- [ ] No application code, blueprints, operational data, or mission JSON is changed as part of this planning task.

## Out of scope

- Designing the Luna transports or finalizing their blueprints and operational-data fits.
- Implementing the generic L1 craft-construction pipeline.
- Building or implementing the lunar facility now.
- Assuming every HLT variant can be serviced by the initial facility.
- Treating Atlas or other future large craft as a current lunar facility requirement.
- Replacing the L1 shipyard buildout or making L1 and Luna facilities identical.
