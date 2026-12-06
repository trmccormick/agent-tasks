# GalaxyGame RSpec Failure Inventory and Triage — 2026-12-06

**Status:** Initial evidence-based triage; not a remediation authorization  
**Latest supplied full-suite result:** 4,963 examples, 146 failures, 53 pending  
**Run duration:** 21 minutes 27 seconds; files took 31.98 seconds to load

## 1. Evidence boundary

The supplied Dec 6 output contains the suite summary and failed-example list. It does **not** include the individual exception messages, backtraces, random seed, or full log. The failure names establish which examples failed; they do not establish every root cause.

A prior coordination snapshot recorded 4,764 examples / 142 failures / 54 pending. The Dec 6 result is the latest supplied run and supersedes that snapshot for current reporting. Because the example count changed, do not treat the four-failure difference as a clean regression comparison without matching commit, environment, and suite composition.

The full failure-detail log (if retained locally) remains the preferred source for grouping by exception and root cause. Do not create one remediation task per failed example.

## 2. Failure inventory

| Cluster | Failed examples | Count | Current disposition |
|---|---|---:|---|
| Terrain tile renderer | `terrain_tile_renderer_spec.rb` | 99 | Existing draft: [Terrain/biome asset-path contract](../tasks/drafts/visual-asset-generation-and-presentation/2026-12-06-HIGH-BUG-FIX-TERRAIN-BIOME-ASSET-PATH-CONTRACT.md) |
| Biome renderer config | `biome_renderer_config_spec.rb` | 14 | Same asset-path contract draft; treat as one shared path-contract investigation |
| AssetRegistry artifact paths | `asset_registry_spec.rb` | 2 | Existing draft: [AssetRegistry path spec isolation](../tasks/drafts/validation-support/2026-12-06-MEDIUM-TEST-FIX-ASSET-REGISTRY-PATH-SPECS.md) |
| Unit/module/rig assembly | `unit_module_assembly_service_spec.rb` | 8 | New bounded draft proposed below; likely inventory-fixture/capacity-contract issue, not yet runtime-reproduced |
| TransitEngine | `mission/transit_engine_spec.rb` | 6 | Existing review item from Sep 29 claims 8 older failures; refresh against current six examples and current topology/dynamic-orbit behavior before promotion |
| Lookup services | CraftLookup 3; MaterialLookup 1 | 4 | No new task yet; inspect actual exceptions and separate filesystem, data-availability, and logging assertions |
| Sabatier/material pricing | `ai_manager/sabatier_reactor_spec.rb` | 3 | Existing review item from Sep 28 covers these same three material-data expectations; reconcile with current material schema and Luna fuel work; do not add a legacy pricing block just to green tests |
| StarSim output contract | `procedural_generator_output_contract_spec.rb` | 4 | Existing SPEC-04 / StarSim workstream. Held until Claude is available; do not overlap or dispatch from this triage |
| Luna operations simulation | `luna_operations_simulation_service_spec.rb` | 2 | Existing Luna fuel-production planning draft already records relevant hardcoded production/feedstock concerns; use the error details to decide whether a separate implementation task is justified |
| Component production integration | `component_production_integration_spec.rb` | 2 | Same two examples were previously traced to insufficient regolith in the component-production path; reconcile against current blueprint/BOM data and the Luna fuel-production draft |
| Item geosphere/regolith | `item_spec.rb` | 1 | A former geosphere safe-navigation task is deprecated as resolved, but this current example is a composition-value mismatch candidate, not proof that the old nil-safety defect returned. Reinspect current assertion and data source |
| GameDataGenerator | `game_data_generator_spec.rb` | 1 | A June task recorded this example passing in isolation. Check order/environment and current exception before reopening completed work |

**Count check:** 99 + 14 + 2 + 8 + 6 + 4 + 3 + 4 + 2 + 2 + 1 + 1 = **146**.

## 3. What the current code review adds

### Terrain and biome assets — shared contract, not 113 independent defects

The current code paths and specs use inconsistent roots/URLs:

- The terrain renderer requests `/api/assets/terrain/...`.
- The API asset controller serves under `GalaxyGame::Paths::ASSETS_PATH`, configured below `JSON_DATA/images`.
- Terrain specs assert paths under `Rails.root/data/images/terrain` and `Rails.root/public/assets/terrain`.
- Biome configuration uses `/assets/biomes/`, while the configured API route is `/api/assets/*path`.
- Biome specs assert `public/assets/biomes`.

The draft correctly requires one canonical source root and URL contract, and asks for the actual external asset mount to be confirmed before code changes. The run's 99 + 14 failures should remain grouped as one path-contract investigation. Do not generate replacement art or change the visual catalog as a test workaround.

### AssetRegistry — fixture isolation candidate

The two failing examples write test files under `Rails.root/app/data/blueprints` and `Rails.root/app/data/operational_data`. The shown setup does not create those directories. The service accepts injected paths, so the existing draft's isolated temporary roots are the appropriate first investigation. The supplied failure list lacks exception details; do not claim the production resolver is defective yet.

### UnitModuleAssemblyService — likely test setup failure before assembly

The eight examples in `unit_module_assembly_service_spec.rb` all depend on five `inventory.add_item` calls in the shared setup. That setup stubs `settlement.surface_storage?` to true but does not create a general-storage unit.

Current `Inventory#add_item` calls `can_store?` first. For non-specialized items, `can_store?` requires `available_general_storage >= amount`; `available_general_storage` sums general storage capacity from attached base units. The inspected test setup appears to provide none. `surface_storage?` is not consulted by `can_store?`, even though `available_capacity` separately returns infinity for surface-storage settlements. This is a credible reason the inventory seed calls may return false before the assembly service is invoked.

This is a source-based diagnosis, not a reproduced runtime result. The service adds another diagnostic complication: `UnitModuleAssemblyService.build_units_and_modules` rescues broad exceptions, logs them, and returns the target; component save failures are also logged and processing continues. The bounded draft must first assert each seed call's return value and verify the item persisted, then inspect the logs and component validation errors. If seeding fails, resolve the correct storage fixture/contract before changing assembly code. Do not reopen the completed July `Inventory#can_store?` test-bypass task; that removed a different blanket RSpec bypass.

The live application path is relevant: `Craft::BaseCraft#build_units_and_modules` delegates to the top-level `UnitModuleAssemblyService`. Do not confuse it with the separate, historically identified `Manufacturing::UnitModuleAssembly` dead-code duplicate.

### TransitEngine — stale task context

The current failure list names six examples. The older review task describes eight failures and assumes specific hardcoded-vs-dynamic calculation behavior. Current service code first applies a topology-containment guard, then uses dynamic orbital calculations when data is present and fallback values when it is absent. Re-read the current six failure traces and test fixtures before reusing or revising that task. Do not alter the orbital model simply to match old constants.

### Sabatier, Luna simulation, and component production

The three Sabatier failures are the same `pricing.lunar_production` assertions covered by the existing Sep 28 review item. Existing review evidence says the current material data uses a different `local_production` shape and that pricing fields have consumers. This needs a deliberate schema/economic disposition, not a speculative JSON patch.

The two Luna simulation and two component-production failures are also recurring from the Sep 29 investigation. Earlier evidence reported a zero I-beam production result and an import-gate expectation mismatch; component-production integration examples raised insufficient-regolith errors. The Dec 6 names alone do not prove the same exceptions remain. Reconcile current blueprint/BOM data and production code before drafting fixes.

### StarSim remains held

Four StarSim output-contract examples appear in this suite. StarSim work is paused until Claude is available. Record the failures as current evidence for SPEC-04, but do not dispatch, rewrite, or parallelize that work now.

## 4. Recommended order

1. Keep the existing terrain/biome and AssetRegistry drafts as the two active asset-related planning items. Do not split the 113 terrain/biome examples into per-file tasks.
2. Add the bounded UnitModuleAssembly/inventory-seeding investigation draft, because it is both a recurring eight-example cluster and a dependency of real craft assembly.
3. Refresh the old TransitEngine and Sabatier review items against the Dec 6 traces; do not create duplicate task files.
4. Reconcile Luna simulation and component-production failures with the existing Luna fuel-production planning work. Keep code implementation separate from that broad capability map.
5. Investigate the four Lookup failures and the single GameDataGenerator failure from full exception output before creating tasks.
6. Revisit the Item composition mismatch as a new symptom only after confirming it is distinct from the deprecated safe-navigation issue.
7. Leave the four StarSim failures held for Claude. Do not overlap Qwen's current `missions_v2` demonstration-mission work.

## 5. Guardrails

- No application code, RSpec specs, wiki pages, local JSON, or mission data were changed during this triage.
- The remote GitHub checkout cannot reveal gitignored local JSON or uncommitted working-copy changes.
- The Dec 6 failure list is an inventory, not a root-cause report.
- A test passing because of mocks, stubs, absent external assets, or silent failure is not evidence that the real game operation works.
- Keep new work in draft until reviewed and approved. No task in this report is dispatch authorization.
