---
name: "Generic Large-Craft Construction Contract and Capability Audit"
priority: MEDIUM
phase: future-craft-construction
status: draft
type: architecture
---

# Task: Define the generic large-craft construction contract

**Status:** Draft — future work; not approved for dispatch.

## Goal

Define the reusable input contract and responsibility boundaries for constructing large craft at an appropriate construction facility. The build request must identify the physical blueprint, separate operational-data configuration, and selected construction facility/location. It must not be an L1-only, tug-specific, or cycler-specific API.

L1 shipyards are the first planned application. Luna will need the same generic capability to build locally produced transport craft once those designs are ready. The contract must support both without assuming the facilities have identical capabilities.

## Starting evidence to recheck

- `galaxy_game/app/services/construction/orbital_shipyard_service.rb`
- `galaxy_game/spec/services/construction/orbital_shipyard_service_spec.rb`
- `galaxy_game/spec/integration/tug_construction_integration_spec.rb`
- `galaxy_game/app/services/manufacturing/craft_factory.rb`
- `galaxy_game/app/services/unit_module_assembly_service.rb`
- `galaxy_game/app/services/lookup/blueprint_lookup_service.rb`
- `galaxy_game/app/services/blueprint_services/material_generator.rb`
- `docs/wiki/engineering/unit_and_manufacturing_blueprints.md`
- The active mission V2 authoring/execution wiki and current `missions_v2` templates.
- Existing Luna construction/manufacturing capabilities and data, when relevant to determining the facility-neutral contract.

The existing shipyard service has a project lifecycle, but its class-level project-creation method is stubbed. Its instance method takes a blueprint ID only; current craft creation reads operational data from within the blueprint. Confirm the current state and tests before designing changes. Do not infer that this orbital shipyard service already supports lunar surface construction.

## Required decisions

1. Define how the build request references a craft blueprint, a separate operational-data file, and a selected construction facility/location. Follow existing naming, lookup, and file conventions; do not invent a new schema if a supported convention already exists.
2. Define which requirements belong to the physical blueprint versus the operational configuration.
3. Define facility capability data and how the selected facility reports/supports structural assembly, handling, manufacturing, power, material sourcing, and logistics. Reuse existing facility models/capabilities where possible.
4. Define the validation performed before a project is accepted:
   - both craft data references resolve;
   - blueprint is complete enough for construction;
   - operational configuration is compatible with the blueprint;
   - required equipment and interfaces are supported;
   - selected facility can meet the craft's explicitly modeled requirements.
5. Define how blueprint material requirements become a project bill of materials and how missing/incomplete values are reported.
6. Define how operational fit items are resolved, procured/delivered, installed, and verified using existing inventory and assembly services.
7. Define the boundary between generic mission tasks and service implementation.
8. Define truthful completion and commissioning evidence. Progress metadata alone is not sufficient.
9. Identify which existing Luna production/manufacturing capabilities could supply or construct transport craft components, without expanding this task into designing the future transports.

## Deliverables

- A concise active-wiki section describing the generic build-request contract and responsibility split.
- A code-backed inventory of existing reusable services and the exact gaps, distinguishing orbital shipyard support from lunar facility support.
- A small data-flow description from mission input references and facility selection through project creation, materials, assembly, configuration, verification, and commissioning.
- A list of unresolved decisions with evidence and recommended options.

## Acceptance criteria

- [ ] The contract accepts separate blueprint and operational-data references plus a facility/location reference.
- [ ] It does not embed craft-specific material/equipment quantities in generic mission tasks.
- [ ] Missing blueprint specifications cannot be supplied implicitly from operational data.
- [ ] Facility capability checks are explicit and grounded in available data/code.
- [ ] L1 and Luna facility capabilities are not assumed to be identical.
- [ ] Existing lookup, manufacturing, assembly, and craft-factory services are reused where appropriate.
- [ ] Current implementation is distinguished from target behavior.
- [ ] Tug and cycler are identified as initial examples; Luna-built transports are a later use case once designed.
- [ ] Atlas is mentioned only as a future consumer, not included as current scope.
- [ ] The active wiki is updated; no runtime code or mission JSON is changed by this design task.

## Dependencies

None within this package. Tasks 02 and 03 depend on the approved contract produced here.
