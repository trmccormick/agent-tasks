# Claude review/planning summary: JSON data cleanup, power units and umbilical hubs (2026-12-16 to 2026-12-18)

Author: Claude (review/planning). Written for ChatGPT and Qwen to update task files and NEEDS_REVIEW.
Scope: JSON data only. Nothing in either repo was written by Claude. The live data folder is
`~/Documents/git/galaxyGame/data/json-data` and is gitignored, so none of the changes below are in git.
Everything removed or edited was copied to `_to_delete/<same relative path>` inside that folder.

Labels: VERIFIED / REPORTED / CALCULATED / ASSUMPTION / PROPOSED.

## 1. State of the data folder (final check on 2026-12-18)

- 494 files scanned, 0 do not parse, 0 duplicate ids, 0 leftover `_DRAFT` files.
- 27 blueprint `operational_data_reference.file` links still resolve nowhere (listed in section 5).

## 2. Cleanup done (by Tracy, with commands from Claude)

**12 duplicate-id groups resolved** (VERIFIED by check script):
`solar_panel_mk1`, `power_controller`, `planetary_power_management_unit`, `comms_equipment`,
`planetary_volatiles_extractor_mk1`, `planetary_umbilical_hub_mk1`, `heavy_lift_transport`,
`3d_printed_ibeam_mk1`, `smart_composites_bp`, `distributed_computing_cluster`,
`quantum_computing_array`, plus the solar panel data copy.
Decisions worth keeping:
- `power_controller` stays the MODULE (used under `compatible_modules` by the Prototype and the satellite). The unit-sized one was renamed `power_controller_unit` (files `power_controller_unit_bp.json` / `_data.json` in `units/power`). Owner rule: a module and a unit are different sized things.
- `comms_equipment` (infrastructure, whole base) and the electronics one (plugged into something else) both stay; the second was renamed `comms_equipment_compact` and has no data file yet.
- `planetary_power_management_unit`: the `infrastructure` version (400 kg, built from components) was kept.
- The structure-sized `planetary_umbilical_hub_mk1` data was moved out; the unit pair was kept.

**10 parse failures fixed:** three `regolith_shell_printer_mk1/2/3_data.json` (stray older v1.1 tail removed, v1.3 kept);
`robot_charging_port_data.json` (a `//` comment removed); `power_distribution_hub_bp.json`,
`planetary_staging_hub_mk1_data.json`, `nuclear_fuel_reprocessing_facility_data.json`,
`metal_smelter_facility_data.json`, `orbital_depot_mk1_bp.json`, `orbital_depot_mk1_data.json` (all `//` comments stripped).
Cause in all cases: JSON does not allow comments or a second object appended to the file.

**25 broken links fixed** by script (backups in `_to_delete`).

**Code fact (VERIFIED, galaxygame main 24bc606; Tracy confirmed the Rails 8 branch did not change loading):**
`Lookup::BlueprintLookupService` loads every blueprint folder into one flat list and matches by `id` (or `unit_id`), then `name`, with an optional `category` filter. Folder names do not matter; unique ids and the `category` field do. With duplicate ids the first loaded wins (this was a real bug: `units` loads before `modules`). `ItemLookupService` reads a separate top-level `items/` data folder, different from `blueprints/items`.

## 3. New or changed JSON (all placed in the live folder)

| Item | Where | Key values |
|---|---|---|
| `small_fission_power_unit_mk1` (blueprint + data) | `units/power` | Kilopower-class: 10 kWe, 43.3 kWth, 1,500 kg, efficiency 0.23. VERIFIED Kilopower figures (Wikipedia stored copy 2026-11-23); 5.6 m3 size is ASSUMPTION |
| `planetary_umbilical_hub_mk1` data | `operational_data/units/infrastructure` | Small landing-site hub: 300 kg, 4 slots, 2 charging slots at 12 kW or more, 1.5 kW draw, capacity 50 kW (ASSUMPTION); blueprint link set |
| `planetary_umbilical_hub_mk2` (blueprint + data) | `units/infrastructure` and `operational_data/units/infrastructure` | Settlement hub, a UNIT (an earlier structure-format version was retired): 6 x 6 x 4 m, 12,000 kg, 500 kW, 12 ports (4 charging, 2 craft umbilical, 4 power input, 2 base link), 15 kW draw. Mass, size, BOM split and port split are ASSUMPTION/PROPOSED |
| `heavy_lift_transport_prototype_data` | `operational_data/crafts/space/spacecraft` | RTG (`radioisotope_thermoelectric_generator_mk1`) added to the fit as craft backup power; new `landed_power_kw` 3.0 (PROPOSED, no source). Placement NOT confirmed by Tracy |

Surface power plan (owner intent): the RTG belongs to the craft as backup power. Surface power is the small fission unit carried as cargo, connected with the craft and the charging port to the hub, forming a small shared grid.

## 4. Power check for the Prototype (CALCULATED)

- Robots: CAR-300 25 kW work, 10 kW charge; RH-100 30 kW average (60 kW peak), charge at least 12 kW (ASSUMPTION). SMR-500 data not seen. Three robots need about 22.9 kW average.
- Fixed loads on the shared grid: craft 3 kW (PROPOSED) + hub 1.5 kW = 4.5 kW.
- Day, fission unit plus hull band lit: robots get about 20.5 kW (90% pace). Night, fission unit only: 5.5 kW (24%); a second 10 kW unit would give about 68% at night. The small hub's 2 charging slots cap useful robot power near 22 kW.
- The solar frame is optional if a second fission unit is carried; whether installing the frame is a robot mission task is an unanswered owner question.
- Known cargo mass is about 4.4 t of the 50 t payload limit (RH-100, SMR-500, frame and satellite masses not seen).

## 5. Open items (for NEEDS_REVIEW and tasks)

1. Confirm `heavy_lift_transport_prototype_data` update was placed.
2. Prototype hull blueprint: add `radioisotope_thermoelectric_generator_mk1` to compatible units (empty mass 163 t may need about +45 kg). Needs owner approval.
3. Cargo manifest in `hlt_prototype_demonstration_profile_v2.json` (not seen): add the small fission unit, Mk1 hub, charging port(s), about 66 m2 of `deployable_radiator_array_mk1`, optional solar frame.
4. SMR-500 data needed to finish the robot power check.
5. Hub Mk1 vs Mk2 relationship is undefined. Charging port id is spelled `robot_charging_port`, `charging_ports_module` and `robot_charging_port_mk1`; settle one.
6. `comms_equipment_compact` needs a data file.
7. 27 blueprints with no matching data file (old concepts): volatile_systems_integrator_v1, aero_fab_cnc_module_mk1, slag_propulsion_engine_v1, precision_orbit_control_v1.1, nuclear_thermal_rocket_engine, geyser_monitor / cryovolcanic_probe / orbital_mapper / geyser_sampler `_blueprint`, structural_integrity_scanner_v1, navigation_computer_l1_v1, inflatable_habitat_unit_blueprint, cryogenic_slag_storage_v1, cryogenic_habitat_blueprint, drone_bay_heavy_v1, slag_collection_system_v1, construction_drone_v1, carbon_extraction_rig_v1, asteroid_attachment_clamp_v1, emergency_separation_system_v1, atmospheric_collector / nitrogen_processor / nitrogen_harvester / cryogenic_extractor `_blueprint`, standard_industrial_port_v1, `nuclear_micro_reactor_v1` (points to power_specs.json, belongs to the reactor review), generic `solar_panel` (Prototype hull entry).
8. Staging hub BOM asks for 50 `power_controller` units: module or unit is unclear. `power_controller` module data has odd values (5,000 kWh battery, 100 L helium).
9. Value problems for later review: volatiles extractor Mk1 (heat 30 kW vs 120 kW draw, 4,500 h build, 12,000 GCC); regolith shell printer Mk1 (40 kW draw vs 12 kW heat); staging hub (25,000 kW vs 10,000 kW heat); ibeam v1.4 volume 0.12 m3 (about 575 kg/m3) and dropped `optional_alternative`; Prototype hull lists `raptor_engine` / `power_distribution_unit` that do not match; `solar_panel` / `life_support` ids on hull; `charging_ports_module` id vs filename.
10. Stale `base_cost_eap` and `usd_import_fee` fields remain in older files (for example `quantum_computing_array` data); the EAP task is to retire them.
11. `blueprints/items` leftovers (battery_cells_bp, mechanical_components_bp, consumables/power/battery_pack_bp) left in place; `advanced_composites_bp.json` exists in both `components/materials` and `components/structural` (ids not compared).
12. Existing open reviews unchanged: energy/power cleanup Qwen task review, nuclear/radioisotope ladder (NMR-25 issues), RTG file clean-ups, EAP code task owner decisions.

## 6. Sources

- Kilopower: Wikipedia stored copy 2026-11-23 (VERIFIED: 1 to 10 kWe, 4.3 to 43.3 kWth, 10 kWe unit about 1,500 kg).
- NASA 40 kW Fission Surface Power, NETS 2022, NTRS 20220007008 (REPORTED: electrical power control systems 733.4 kg and cable and spool 357.0 kg, about 18 kg per kW CALCULATED).
- Radiator basis: 501 W/m2 and 5 kg/m2 from `radiator_panel_mk1` (CALCULATED).
