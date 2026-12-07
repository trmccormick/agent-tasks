---
name: "L1 Large-Craft Construction Contract and Capability Audit"
priority: MEDIUM
phase: future-l1-shipyards
status: draft
type: architecture
---

# Task: Define the generic large-craft construction contract

**Status:** Draft — future work; not approved for dispatch.

## Goal

Define the reusable input contract and responsibility boundaries for constructing large craft at the L1 shipyards. The construction request must identify both the physical blueprint and the operational-data configuration. It must not be a tug-specific or cycler-specific API.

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

The existing shipyard service has a project lifecycle, but its class-level project-creation method is stubbed. Its instance method takes a blueprint ID only; current craft creation reads operational data from within the blueprint. Confirm the current state and tests before designing changes.

## Required decisions

1. Define how the build request references a craft blueprint and a separate operational-data file. Follow existing naming, lookup, and file conventions; do not invent a new schema if a supported convention already exists.
2. Define which requirements belong to the physical blueprint versus the operational configuration.
3. Define the validation performed before a project is accepted:
   - both references resolve;
   - blueprint is complete enough for construction;
   - operational configuration is compatible with the blueprint;
   - required equipment and interfaces are supported;
   - the selected shipyard can meet structural, handling, manufacturing, power, and other explicitly modeled requirements.
4. Define how blueprint material requirements become a project bill of materials and how missing/incomplete values are reported.
5. Define how operational fit items are resolved, procured/delivered, installed, and verified using existing inventory and assembly services.
6. Define the boundary between generic mission tasks and service implementation.
7. Define truthful completion and commissioning evidence. Progress metadata alone is not sufficient.

## Deliverables

- A concise active-wiki section describing the generic build-request contract and responsibility split.
- A code-backed inventory of existing reusable services and the exact gaps.
- A small data-flow description from mission input references through project creation, materials, assembly, configuration, verification, and commissioning.
- A list of unresolved decisions with evidence and recommended options.

## Acceptance criteria

- [ ] The contract accepts separate blueprint and operational-data references.
- [ ] It does not embed craft-specific material/equipment quantities in generic mission tasks.
- [ ] Missing blueprint specifications cannot be supplied implicitly from operational data.
- [ ] Shipyard capability checks are explicit and grounded in available data/code.
- [ ] Existing lookup, manufacturing, assembly, and craft-factory services are reused where appropriate.
- [ ] Current implementation is distinguished from target behavior.
- [ ] Tug and cycler are identified as examples, not separate architecture branches.
- [ ] Atlas is mentioned only as a future consumer, not included as current scope.
- [ ] The active wiki is updated; no runtime code or mission JSON is changed by this design task.

## Dependencies

None within this package. Tasks 02 and 03 depend on the approved contract produced here.
