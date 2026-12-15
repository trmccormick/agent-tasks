---
status: draft
resume: false
priority: MEDIUM
type: refactor
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-11
---

# Code touchpoints for the HLT Prototype id renames

> **Status note 2026-12-13 (Claude review): HOLD.** Line numbers were read at an older commit; the Rails 8 branch may have moved them. Re-check after it merges. New ids to add to the search: `craft_solar_wing_mk1`, `hull_solar_band_mk1`, `fission_power_unit_mk1`, `cryocooler_mk1`, `deployable_radiator_array_mk1`, `multi_purpose_cryogenic_storage_tank_mk2` and `_mk3`.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Tracy must review and approve before dispatch. The game is in development (not live); the JSON data is being renamed first and this task brings the code and specs in line.

## Objective

The HLT Prototype data review (2026-12-09 to 2026-12-11) renamed or replaced several ids in the JSON data. Find every code, rake and spec reference to the old ids and update them, or make the code read the data instead of hardcoded ids.

## Findings (read only, not run; claude review session 2026-12-11; app, lib, config, db and spec searched; JSON data is not in git and was not searched)

1. `app/services/unit_module_assembly_service.rb` line 277: `if item_id == 'landing_gear' || item_id == 'retractable_landing_legs'` routes to `process_landing_gear`. The data id is becoming singular `retractable_landing_leg` (one unit = one leg).
2. `spec/models/craft/base_craft_spec.rb` lines 53 and 168 use `retractable_landing_legs` (plural) as an id and `unit_type`.
3. `lib/tasks/luna_mission.rake` line 344 lists `solar_expansion_rig` in the preflight deploy inventory keys. The data replaces it with the passive component `solar_expansion_frame_mk1`, which is not a rig.
4. The same list names `planetary_umbilical_hub`; the data id is `planetary_umbilical_hub_mk1`. `TaskExecutionEngineV2` (lines 385 and 589) matches by substring (`%planetary_umbilical_hub%`), so it still works; the rake key may not.
5. `spec/models/structures/base_structure_spec.rb` lines 197 and 204 use `compact_solar_panel`; the data id is `compact_solar_panel_mk1` (the old id is kept as an alias in the data).
6. `unit_module_assembly_service.rb` (around lines 281 to 285) decides by substring: an id containing `module` is processed as a module and an id containing `rig` as a rig. Owner decision 2026-12-11: communication devices are modules (`communication_module_mk1`, a module blueprint), and the generic `charging_port_mk1` is a module without `module` in its id. Check how each reaches the right path.
7. No code or spec references were found for `robot_charging_port`, `charging_ports_module`, `rte_generator_mk1`, `rtg_power_unit`, `regolith_bucket_loader` or the exact id `communication_module`.
8. Related, tracked separately: robot and craft battery units, `mobility_type` location, kW versus day time handling (see `2026-12-11-MEDIUM-ROBOT-AND-CRAFT-BATTERY-UNIT-SUPPORT.md`).

## Scope

1. Confirm each finding in the local workspace and search the JSON data folder and the mission, task and manifest JSON for the same old ids.
2. Update code, rake and specs to the new ids, or replace hardcoded ids with data lookups where that is smaller.
3. Decide how the assembly service identifies modules, rigs and units without relying on id substrings, if the current check misroutes the new ids.
4. Run the affected specs and report.

## Boundaries

- Code and spec changes only after owner approval. Do not edit JSON data in this task.
- Do not redesign the unit, module or rig models; a unit/module/rig definition is a separate owner decision.

## Acceptance criteria

- No remaining reference to the old ids in code, rake or specs, or each remaining reference is explained.
- The affected specs pass; any that could not run are listed.
- A summary in `projects/galaxyGame/summaries/` lists the changes and the findings confirmed or corrected.

## Related

- NEEDS_REVIEW entry "2026-12-11 — HLT Prototype power, batteries, robots and template alignment".
