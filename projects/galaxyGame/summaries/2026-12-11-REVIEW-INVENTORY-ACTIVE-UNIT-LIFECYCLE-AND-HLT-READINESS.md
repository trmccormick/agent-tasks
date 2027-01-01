# Review: Inventory-to-Active-Unit Lifecycle and HLT Demonstrator Readiness

**Date:** 2026-12-11  
**Scope:** Wiki intent, unit/inventory service paths, existing Rake and integration examples, related agent-tasks.  
**Code evidence:** GalaxyGame default-branch source snapshot reviewed in this session. No application code, operational JSON, templates, mission data, or Rake files were changed.

## 1. Durable intent documented

GalaxyGame wiki page: [Inventory Items and Active-Unit Lifecycle](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md).

Owner-confirmed lifecycle:
1. Finished robot/equipment is stored as an inventory item.
2. Deployment/installation consumes the inventory quantity.
3. A separate active unit record is created in code.
4. The active record is attached to its host or deployed at its operating location.
5. Runtime behavior operates on the active unit, not the consumed inventory row.

Robots and battery packs are units. A recommended fit is a recipe, not free equipment. Battery packs remain separate installable units; their charge/lifecycle data must not be silently replaced by a host's embedded default battery.

The new page is indexed from the Engineering README and cross-linked from Unit & Manufacturing Blueprints. The JSON workstream README and HLT Prototype Launch README now point to the lifecycle page.

## 2. Code paths and discrepancies

| Path | What it does | Lifecycle gap |
|---|---|---|
| `UnitModuleAssemblyService.process_units` | Consumes/decrements an inventory item and creates an attached `Units::BaseUnit`; spec asserts inventory removal. | Creates only skeletal operational data (`port`), not full operational data. Service broadly rescues and logs errors. |
| `FittingService.fit!` | Checks inventory, loads unit operational data, creates a unit (battery IDs use `Units::Battery`), attaches it. | Inspected code never decrements/removes the item; spec does not assert consumption. |
| `TaskExecutionEngineV2#deploy_unit_from_effect` | Transactionally consumes a settlement inventory item and creates an active `Units::BaseUnit`. | Uses blueprint `physical_properties` as active operational data rather than `UnitLookupService` operational data; if blueprint lookup fails, it still creates a minimal unit. Expects inventory metadata `unit_type`. |
| `HasUnits#add_unit` | Directly creates/attaches BaseUnit from unit lookup. | Does not consume inventory. |
| `HasUnits#install_unit` | Attaches an already-created BaseUnit. | Does not create/consume equipment. |
| `Manufacturing::UnitDeployment.deploy_from_inventory` | Attempts item consumption, operational-data lookup, and location deployment. | Removes item before confirming lookup success; no focused service spec or caller was found in reviewed code search. |
| `EscalationService.create_automated_harvester` | Directly creates `Units::Robot` from looked-up HRV-400 operational data. | Bypasses inventory. Historical March task said direct creation was appropriate for Earth-delivered MVP equipment; reconcile that old assumption with current owner-confirmed item lifecycle before reusing/generalizing it. |
| `missions_v2:demonstrator` | Directly creates manifest `installed_units` and separately seeds cargo inventory. | Installed units bypass inventory consumption; cargo item metadata uses `hardware_type`, not the `unit_type` expected by V2 deployment effects. |

## 3. Runtime and Rake blockers

### High-confidence blockers from source inspection

1. **Robot class dispatch is unresolved.** Host associations use `Units::BaseUnit`; BaseUnit disables STI. Several paths create BaseUnit records even for robot unit types. `Units::Robot` contains task/mobility/battery methods, but its isolated model spec does not prove inventory-created BaseUnit records invoke them.
2. **V2 deployment initializes the wrong data.** `TaskExecutionEngineV2#deploy_unit_from_effect` loads blueprint physical properties, not the unit operational-data record. A deployed robot therefore may not receive the mobility, power, battery, task, or other operating properties its runtime needs.
3. **Inventory metadata contract differs.** V2 deployment looks for `metadata['unit_type']`; `missions_v2:demonstrator` writes `metadata['hardware_type']` on required-hardware cargo items. The engine will not find those items through its current lookup.
4. **The existing missions_v2 demonstrator Rake invokes V2 incorrectly.** It calls `TaskExecutionEngineV2.new(mission_id)`, but the class constructor expects a target body and optional manifest/path. It then calls `execute_next_task`, which does not exist on the inspected V2 class. The Rake rescues the exception and continues to a completion report. Its “Demonstrator Mission Complete” output is therefore not proof that mission tasks executed.
5. **No robot task action in V2 effect dispatcher.** The inspected dispatcher supports generic deployment/state/connection/resource actions but no robot-specific task execution. Unknown actions are logged as skipped and return success. `Units::Robot#execute_current_task` is not shown connected to this engine.
6. **Battery behavior is not shared.** `Units::Robot` uses embedded `operational_data['battery']` with a default 100/100 state; `Units::Battery` owns a separate battery hash; satellite tick special-cases the first `satellite_battery`. There is no demonstrated generic host-to-installed-pack contract or real charger energy transfer.
7. **Tests do not enforce lifecycle end-to-end.** `FittingService` spec verifies fitting but not item decrement. `TaskExecutionEngineV2` spec has no deploy/inventory examples. `UnitModuleAssemblyService` spec covers item removal but has a separate draft diagnosing storage fixture/seed failures. No HLT Prototype integration spec was found in the reviewed tree.

### Additional risk

`Manufacturing::UnitDeployment.deploy_from_inventory` is not safe as written if lookup fails after item removal. If retained, it needs atomicity and regression coverage.

These are source-inspection findings, not runtime test results. The HLT Prototype integrated Rake is not complete; local gitignored mission/blueprint/operational-data files were not available for this review.

## 4. Existing task review — keep separate

- **Keep** `2026-12-11-MEDIUM-ROBOT-AND-CRAFT-BATTERY-UNIT-SUPPORT.md`, now narrowed to battery runtime contract, local pack-file review, and demonstrator acceptance. It points to the lifecycle wiki rather than repeating service architecture.
- **Keep separate** `2026-12-06-MEDIUM-TEST-FIX-UNIT-MODULE-ASSEMBLY-INVENTORY-SETUP.md`. It concerns storage fixture/seed correctness and recurring assembly spec failures; it is not the battery contract.
- **Keep separate** `2026-12-11-MEDIUM-HLT-PROTOTYPE-ID-RENAMES-CODE-TOUCHPOINTS.md`. It covers identifier/category code references and needs coordination, not consolidation.
- **Keep separate** `2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md`. It owns manifest and physical fit, not runtime battery/robot behavior.
- **Retain as historical evidence** the completed September GCC satellite power/battery discrepancy. Its conclusions are satellite-specific, not a generic battery architecture.
- **Do not treat as runtime proof** the July robot logistics/site-hardening task. It created/updated mission task JSON for charging/state transitions, but that does not demonstrate real pack-to-host energy transfer.
- **Reconcile before reuse** the March EscalationService direct-create task. Its old “Earth-delivered means direct create” assumption conflicts with the currently confirmed item-to-active-unit lifecycle unless an explicit exception is approved.

No task consolidation is recommended at this stage. The tasks address distinct defects and decision boundaries; link them to the wiki and coordinate dependencies instead of merging.

## 5. Recommended review order (not dispatch authorization)

1. Confirm current local JSON/blueprint/operational-data files and exact HLT manifest/profile with Tracy when supplied.
2. Identify the intended active unit creation path for surface deployment and craft fitting; compare it against `UnitModuleAssemblyService`, `FittingService`, and V2 `deploy_unit_from_effect`.
3. Establish robot behavior dispatch on active unit records.
4. Define the installed battery-unit contract and charging behavior using actual pack drafts.
5. Repair/verify the inventory assembly test fixture separately.
6. Only then define the HLT Rake around the selected, real lifecycle path, with failure propagation and observable state assertions.

**No implementation, task promotion, or dispatch is authorized by this review.**


## Current implementation recheck — 2026-12-31

This is a read-only update against GalaxyGame `develop`; no tests were run and no code, operational JSON, or mission data was changed.

- Inside the intended `AIManager::Manager` instance path, `StrategySelector#execute_via_task_engine` can call `TaskExecutionEngineV2.execute_resource_task` for resource acquisition/imports. However, no production Manager instance construction/caller was found, so this internal chain is dormant, not active production behavior; it is not mission-plan execution or active-unit deployment. `TaskExecutionEngineV2#run_next_task` has no call site; `settle` still uses `execute_tasks`, which lacks a truthful aggregate result and stop-on-first-failure behavior. The aggregate-results task is current and undispatched.
- Unsupported effects return `false`. However, `deploy_unit_from_effect` returns `true` when no settlement is loaded, matches inventory by metadata `unit_type` while demonstrator cargo uses `hardware_type`, uses blueprint physical properties rather than full `UnitLookupService` operational data, and can fall back to a minimal `BaseUnit` when blueprint lookup fails.
- `missions_v2:demonstrator` now reports exceptions to stderr, exits nonzero, and rejects zero-task runs. It remains incompatible with the current engine: it passes a mission ID as the target-body constructor argument and calls nonexistent `execute_next_task` instead of `run_next_task`. It is a separate demonstrator harness; `hlt_prototype_bootstrap.rake` remains a scaffold with BUILD placeholders.
- `AIManager::Manager` does not run a robot task queue. `Units::Robot#execute_current_task` has no call site; `Game#process_units` calls `unit.operate`. `Units::BaseUnit` disables STI, and the main deployment paths create `BaseUnit` records rather than `Units::Robot` instances.
- The competing unit paths remain as previously described: `UnitModuleAssemblyService` consumes inventory but creates only minimal port operational data; `FittingService.fit!` does not decrement inventory; `Manufacturing::UnitDeployment` removes inventory before lookup and has no current caller/focused spec; `EscalationService.create_automated_harvester` directly creates a Robot and bypasses inventory.
- Frozen `/docs` archaeology does not establish a confirmed owner exception for the direct harvester path. `RESUPPLY_AND_ESCALATION_ARCHITECTURE.md` establishes Earth as supplier of last resort and describes the initial mission as a seed pattern; `TASK_OVERVIEW.md` records the water-escalation task as pending precursor-mission architecture review; `CURRENT_STATUS.md` reports automated deployment as implemented. The current code comment “Earth-delivered for MVP” is implementation rationale, not owner approval to bypass the now-confirmed inventory-item lifecycle.

**Current conclusion:** the canonical inventory-item → active-unit → host/location → ongoing Manager/robot behavior path is still not established end to end. The earlier summary remains useful as a dated baseline; the active wiki page now includes this recheck.
