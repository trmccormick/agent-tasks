---
name: "Implement Generic Large-Craft Construction Pipeline"
priority: HIGH
phase: future-craft-construction
status: draft
type: implementation
---

# Task: Implement the generic large-craft construction pipeline

**Status:** Draft — future work; not approved for dispatch.

## Goal

Complete and generalize the existing orbital shipyard construction capability so a build request can be executed from a craft blueprint reference, a separate operational-data reference, and a selected construction facility/location. Compose existing GalaxyGame services rather than building a second manufacturing system.

The same construction orchestration should be reusable at L1 and, when its facility capabilities are available, on Luna for locally built transport craft. This does not require the two locations to share identical equipment, resources, or manufacturing capability.

## Preconditions

- Task 01 has established and documented the input contract.
- The first target facility and its supported capabilities are available in the game.
- Current blueprint, operational-data, inventory, manufacturing, assembly, and craft-factory interfaces have been rechecked.
- Facility-specific capability and resource inputs are represented by existing or approved data/models.

## Existing code to assess and reuse

- `Construction::OrbitalShipyardService`
- `Manufacturing::CraftFactory`
- Blueprint lookup and dependency services
- Material generation and manufacturing services
- Inventory/logistics delivery
- `UnitModuleAssemblyService` and craft equipment attachment services
- Existing project model and lifecycle
- Any existing Luna facility/manufacturing services identified by Task 01

The current shipyard implementation includes project creation, material delivery, progress updates, completion, and craft spawning, but the class-level creation method is a stub and the instance path does not yet demonstrate a complete separate operational-data input or verified assembly/commissioning workflow. Its existence does not establish equivalent lunar facility support.

## Implementation scope

1. Accept the confirmed build request containing blueprint and operational-data references plus the selected facility/location.
2. Resolve and validate both craft inputs independently.
3. Check that the blueprint is construction-ready and that the operational configuration is compatible.
4. Check selected-facility capabilities against actual requirements; fail clearly when unsupported.
5. Derive and persist the project's required materials from authoritative blueprint data. Initialize delivery tracking consistently and handle missing/invalid BOM entries explicitly.
6. Route material procurement, local production, and delivery through existing market, manufacturing, inventory, and logistics systems as appropriate to the selected facility.
7. Coordinate physical craft creation and equipment/module/rig installation through existing manufacturing, factory, and assembly services.
8. Track meaningful construction stages and state transitions. Do not equate a timer or percentage increment with completed assembly.
9. Verify the resulting craft's identity, installed configuration, and supported required capabilities.
10. Commission the craft only after verification succeeds; retain clear failure states and diagnostic information.

Implement against the first approved facility target, expected to be the L1 shipyard. Keep facility-specific adapters/capability checks separate from craft-name-specific construction logic so the same build orchestration can later be used by Luna. Do not claim lunar support until it has its own verified facility integration and tests.

## Boundaries

- Do not hardcode tug/cycler/Luna-transport material quantities, fit counts, schedules, or craft-specific branches into the generic service.
- Do not create a new parallel inventory, manufacturing, equipment, or craft-factory system.
- Do not assume every blueprint is eligible for every facility.
- Do not fabricate missing blueprint values or use operational data as a substitute for physical specifications.
- Do not broaden into general craft refitting, repair, or upgrades unless the contract audit shows they are necessary for this build lifecycle.
- Keep mission sequencing and mission-specific choices in mission/task data, not in the generic service.
- Do not design Luna's future transport craft as part of this task.

## Tests

Add focused tests for:
- separate blueprint and operational-data resolution;
- selected facility resolution and capability checks;
- invalid/missing/incomplete input rejection;
- incompatible operational fit rejection;
- facility capability rejection;
- BOM derivation and delivery tracking;
- project readiness and material delivery;
- use of existing manufacturing/assembly/factory services;
- actual installed fit on the resulting craft;
- truthful verification and commissioning;
- failures at each stage without false-success completion.

Use the tug and cycler as two distinct data-driven test cases once their source data is construction-ready. Prove that the same generic orchestration handles both without craft-name-specific implementation branches. Add a later Luna facility/transport integration test when the transport design and facility capability data are available; do not block the initial L1 implementation on that future work.

## Acceptance criteria

- [ ] A single generic entry point accepts both craft data references and a selected facility.
- [ ] A valid build request produces a project with a complete, traceable BOM and delivery ledger.
- [ ] The project progresses only when real prerequisites are met.
- [ ] The completed craft is created through the established craft factory/appropriate existing service.
- [ ] Operational equipment is installed/configured from the operational data through existing systems.
- [ ] Completion and commissioning are based on verified resulting state, not log messages or progress metadata alone.
- [ ] Tug and cycler pass the same generic pipeline using their own data.
- [ ] Facility-specific behavior is isolated and does not require craft-specific implementation branches.
- [ ] Focused RSpec coverage passes; broader suite scope is agreed before execution.

## Dependencies

Task 01. Task 03 depends on the service contract and usable pipeline.
