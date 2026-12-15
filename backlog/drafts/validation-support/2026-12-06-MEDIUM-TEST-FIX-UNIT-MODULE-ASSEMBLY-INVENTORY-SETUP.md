---
status: draft
priority: MEDIUM
type: test-fix
system_domain: INVENTORY | CRAFT_ASSEMBLY
mvp_alignment: HLT_PROTOTYPE
local_worker_safe: true
---

# UnitModuleAssemblyService inventory-seeding and storage-fixture diagnosis

## Status and authority

**DRAFT ONLY — NOT APPROVED FOR BACKLOG PROMOTION OR DISPATCH.**

This draft was created from the Dec 6, 2026 full RSpec failure inventory and read-only source inspection. It does not authorize application-code changes, data edits, commits, or changes to the HLT mission profile.

## Context

The Dec 6 full RSpec run reports all eight examples in `spec/services/unit_module_assembly_service_spec.rb` as failures. This is a recurring cluster: the Sep 29 RSpec investigation also recorded 8/8 failures with the common symptom that no units/modules/rigs were built.

The current spec setup creates a settlement, stubs `settlement.surface_storage?` to return true, and then seeds five inventory items with `inventory.add_item`. The `:base_settlement` factory does not create storage by default; it has a separate `:with_storage` trait. The `:base_unit` factory also defines a `:storage_unit` factory/trait. The failing spec uses the plain settlement factory and does not opt into either storage setup. The current `Inventory#add_item` path first calls `can_store?`; for general materials, `can_store?` requires `available_general_storage >= amount`, and that method sums capacity from attached general-storage units. The inspected setup therefore appears to provide no capacity for its five seed calls.

There is therefore a credible possibility that the inventory seed calls return false and the assembly service receives an empty inventory. This has not yet been reproduced with a targeted run and explicit assertions. A second diagnostic concern is that `UnitModuleAssemblyService.build_units_and_modules` rescues broad exceptions, logs them, and returns the target; individual component-save failures are also logged and processing continues. This can leave the spec with zero created components without surfacing the original cause as an RSpec exception. The test's surface-storage stub, the inventory capacity contract, and the expected fixture should be reconciled before changing the assembly service.

The top-level `UnitModuleAssemblyService` is the live service called by `Craft::BaseCraft#build_units_and_modules`. Do not confuse it with the separate `Manufacturing::UnitModuleAssembly` class historically identified as unused/dead code.

## Objective

Determine why the UnitModuleAssemblyService examples fail, establish whether the cause is an invalid test storage fixture, an Inventory capacity/surface-storage contract defect, or a genuine assembly defect, then make the smallest approved correction with regression coverage.

## Required investigation

1. Read the complete current `unit_module_assembly_service_spec.rb`, `unit_module_assembly_service.rb`, `Inventory`, `BaseSettlement`, storage models/concerns, relevant factories, and the active inventory/blueprint wiki guidance.
2. Reproduce the targeted spec using the project's required Docker RSpec wrapper and correct test database environment.
3. Before invoking assembly, explicitly capture the return value of every setup `inventory.add_item` call and verify the expected item rows and amounts are persisted. Do not assume setup succeeded because no exception was raised.
4. Trace `add_item → can_store? → available_general_storage / specialized storage → capacity handling`. Compare the plain settlement factory with its `:with_storage` trait and the `:storage_unit` factory. Reconcile the use of `surface_storage?` in `can_store?`, `available_capacity`, and `capacity_exceeded?`. Verify whether the current path is consistent with the intended storage model; do not infer that surface storage should bypass every compatibility/capacity rule.
5. If the test fixture is invalid, update it to use the correct real storage configuration or supported surface-storage setup. Do not weaken production capacity checks merely to satisfy the test.
6. Only if a reproducible production defect is demonstrated, make the smallest change to the authoritative Inventory/storage path and add a focused regression spec. Keep any unrelated surface-pile/schema issue separate unless it is a direct prerequisite.
7. Once inventory seeding is proven, inspect assembly behavior: item lookup, unit/module/rig record creation, attachment to the craft, port assignment, owner assignment, inventory decrement, and failure reporting.
8. Re-run the complete UnitModuleAssemblyService spec and the directly affected Inventory/storage specs. Record exact commands and results.

## Scope

- Primary test: `galaxy_game/spec/services/unit_module_assembly_service_spec.rb`
- Primary service: `galaxy_game/app/services/unit_module_assembly_service.rb`
- Inventory/storage paths only where required to establish the real setup contract.
- The HLT Prototype needs reliable use of existing inventory and craft-assembly paths, so the result should identify whether this is a genuine demonstrator prerequisite.

## Out of scope

- Replacing `UnitModuleAssemblyService` or introducing a new assembly framework.
- Reworking all inventory/storage behavior.
- Changing blueprints, operational data, materials, or mission JSON.
- Modifying the HLT Prototype mission profile or `missions_v2` tasks.
- Reopening the completed July 2026 `Inventory#can_store?` RSpec-bypass task; that removed a different blanket test-environment bypass.
- Editing the dead `Manufacturing::UnitModuleAssembly` duplicate.
- Broad refactoring of the assembly service's error handling unless a confirmed failure requires it and the scope is separately approved.

## Acceptance criteria

- [ ] Each test setup inventory seed call has an explicit success assertion and the expected persisted item/amount is verified before assembly.
- [ ] The fixture represents a valid, supported storage configuration; no test-only capacity bypass is introduced.
- [ ] The root cause is classified as fixture/setup, Inventory/storage contract, lookup, assembly persistence/validation, or another evidenced cause.
- [ ] If a production change is needed, a focused regression test fails before the change and passes after it.
- [ ] The expected units, modules, and rigs are persisted and attached to the craft with correct port metadata.
- [ ] Inventory is consumed only for successfully created components and exactly once.
- [ ] Failures are visible and not converted into a misleading success result.
- [ ] The full UnitModuleAssemblyService spec and relevant Inventory/storage specs pass in the supported Docker environment.
- [ ] The report distinguishes what was proven from what remains blocked or unverified.

## Existing evidence to reconcile

- `projects/galaxyGame/summaries/rspec-investigation-2026-09-29.md` — previously recorded 8/8 assembly examples failing with zero components created.
- `projects/galaxyGame/handoffs/grok-free-web/2026-09-27-inventory-add-item-investigation.md` — earlier unresolved investigation into silent `Inventory#add_item` rejection.
- `projects/galaxyGame/tasks/completed/2026-08/2026-07-29-HIGH-BUGFIX-INVENTORY-CAN-STORE-TEST-BYPASS.md` — completed removal of a separate RSpec bypass; do not duplicate or revert it.
- `projects/galaxyGame/summaries/2026-08-04-DIAGNOSIS-MANUFACTURING-CURRENT-STATE-VS-DOCS.md` — identifies the top-level service as the live craft-assembly path.

## Progress / Resume

- **Read-only review completed:** Current spec setup, service, Inventory capacity methods, live BaseCraft caller, and historical task/report references were inspected remotely.
- **Current hypothesis:** The spec's inventory seeding may be rejected because it stubs surface storage but supplies no general-storage capacity. This is a hypothesis from code/setup inspection, not a reproduced test result.
- **Next step:** Human review. If approved, reproduce the seed calls and targeted spec in the local working checkout before deciding whether the fixture or production code needs correction.
