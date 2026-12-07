---
name: "Implement Generic L1 Shipyard Large-Craft Build Pipeline"
priority: HIGH
phase: future-l1-shipyards
status: draft
type: implementation
---

# Task: Implement the generic L1 shipyard build pipeline

**Status:** Draft — future work; not approved for dispatch.

## Goal

Complete the existing orbital shipyard construction capability so a build request can be executed from a craft blueprint reference plus a separate operational-data reference. Compose existing GalaxyGame services rather than building a second manufacturing system.

## Preconditions

- Task 01 has established and documented the input contract.
- L1 shipyard facilities and their supported capabilities are available in the game.
- Current blueprint, operational-data, inventory, manufacturing, assembly, and craft-factory interfaces have been rechecked.

## Existing code to assess and reuse

- `Construction::OrbitalShipyardService`
- `Manufacturing::CraftFactory`
- Blueprint lookup and dependency services
- Material generation and manufacturing services
- Inventory/logistics delivery
- `UnitModuleAssemblyService` and craft equipment attachment services
- Existing project model and lifecycle

The current shipyard implementation includes project creation, material delivery, progress updates, completion, and craft spawning, but the class-level creation method is a stub and the instance path does not yet demonstrate a complete separate operational-data input or verified assembly/commissioning workflow.

## Implementation scope

1. Accept the confirmed build request containing blueprint and operational-data references plus the selected shipyard/location.
2. Resolve and validate both inputs independently.
3. Check that the blueprint is construction-ready and that the operational configuration is compatible.
4. Check shipyard capability against the actual requirements; fail clearly when unsupported.
5. Derive and persist the project's required materials from the authoritative blueprint data. Initialize delivery tracking consistently and handle missing/invalid BOM entries explicitly.
6. Route material procurement and delivery through existing market, logistics, and inventory systems.
7. Coordinate physical craft creation and equipment/module/rig installation through existing manufacturing, factory, and assembly services.
8. Track meaningful construction stages and state transitions. Do not equate a timer or percentage increment with completed assembly.
9. Verify the resulting craft's identity, installed configuration, and supported required capabilities.
10. Commission the craft only after verification succeeds; retain clear failure states and diagnostic information.

## Boundaries

- Do not hardcode tug/cycler material quantities, fit counts, schedules, or craft-specific branches into the generic service.
- Do not create a new parallel inventory, manufacturing, equipment, or craft-factory system.
- Do not assume every blueprint is eligible for every shipyard.
- Do not fabricate missing blueprint values or use operational data as a substitute for physical specifications.
- Do not broaden into general craft refitting, repair, or upgrades unless the contract audit shows they are necessary for this build lifecycle.
- Keep mission sequencing and mission-specific choices in mission/task data, not in the generic service.

## Tests

Add focused tests for:
- separate blueprint and operational-data resolution;
- invalid/missing/incomplete input rejection;
- incompatible operational fit rejection;
- shipyard capability rejection;
- BOM derivation and delivery tracking;
- project readiness and material delivery;
- use of existing manufacturing/assembly/factory services;
- actual installed fit on the resulting craft;
- truthful verification and commissioning;
- failures at each stage without false-success completion.

Use the tug and cycler as two distinct data-driven test cases once their source data is construction-ready. Tests must prove that the same generic pipeline handles both without craft-name-specific implementation branches.

## Acceptance criteria

- [ ] A single generic entry point accepts both data references.
- [ ] A valid build request produces a project with a complete, traceable BOM and delivery ledger.
- [ ] The project progresses only when real prerequisites are met.
- [ ] The completed craft is created through the established craft factory/appropriate existing service.
- [ ] Operational equipment is installed/configured from the operational data through existing systems.
- [ ] Completion and commissioning are based on verified resulting state, not log messages or progress metadata alone.
- [ ] Tug and cycler pass the same generic pipeline using their own data.
- [ ] Focused RSpec coverage passes; broader suite scope is agreed before execution.

## Dependencies

Task 01. Task 03 depends on the service contract and usable pipeline.
