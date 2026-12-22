# Summary: HLT demonstrator mission files, navigation unit and communication renames

Date: 2026-12-21
From: planning/review agent (Claude, free web)
Scope: a saved point about one thing, the Phase 03 HLT Prototype demonstrator mission files and the data changes made around them on 2026-12-20 and 2026-12-21. This is a summary, not a session close.
Labels: VERIFIED (read in a file or code), REPORTED (stated by Tracy), CALCULATED, ASSUMPTION, PROPOSED.
Where the data lives: the 2014 MacBook, `~/Documents/git/galaxyGame/data/json-data` (gitignored, not on GitHub). Nothing below is in a repo except this note.

## 1. Owner decisions (REPORTED, Tracy)

- The demonstrator is a one-way trip. The craft does not return to Earth. The craft, its robots (2 CAR-300) and the charging ports stay on Luna and become the starting equipment of the precursor mission.
- Because of that, the precursor mission must be reworked later: it no longer carries those robots, it has two crafts, and its tank farm changes because there are different storage options. Do not rebuild it the same as before.
- Mission tasks are always generic. There are no `hlt_prototype_*` tasks. The existing `missions_v2/tasks` are the first conversion from the v1 missions, are not finished as generic tasks, and are untested.
- The engine (TaskExecutionEngineV2) is expected to be updated to match the JSON. The JSON is rebuilt first and the code adjusted afterwards, in isolation on the 2018 laptop. New JSON is copied from the 2014 laptop to the 2018 laptop when the code that reads it is ready.
- One satellite, released by the HLT in lunar orbit on arrival, carries both GCC mining and the Luna-surface-to-Earth data link. A single lunar-orbit satellite gives windows of contact. Continuous coverage needs an L1 relay or L1 stations (planned).
- Naming: an item with no Mk number becomes Mk1 on rename, unless it was oversized (as with the satellite), in which case it becomes Mk2. The word "module" is kept for real modules only. Unit folders are organised by function, not by "electronics". Navigation computers go in `computers`.
- `navigation_unit` is the HLT's navigation system, a craft-fit item. It was planned in the early starship records.
- The lava-tube relay: owner had no plan, so the reviewer chose to use the existing `comms_equipment_compact` (PROPOSED by the reviewer; the owner had no plan of her own and has not objected; its data file is still to be written).

## 2. Placed on the 2014 laptop (all checks clean, final count 496 files, 0 parse errors, 0 duplicate ids)

- `missions_v2/profiles/hlt_prototype_demonstration_profile_v2.json`: Phase 03 wording in name, description, `phase_scope` and notes; craft id `heavy_lift_transport_prototype`; payload 50,000 kg; satellite released in lunar orbit. `profile_id` and `pattern_class` left unchanged.
- `missions_v2/manifests/hlt_prototype_manifest_v2.json` v2.9: satellite note changed to lunar-orbit release.
- Seven new files in `missions_v2` (PROPOSED, generic, `$placeholder` style): `mission_plans/hlt_prototype_mission_plan_v2.json`; `phases/satellite_release_v2.json`, `phases/surface_power_set_v2.json`; `tasks/task_deploy_unit_v2.json`, `task_deploy_power_source_v2.json`, `task_deploy_radiator_v2.json`, `task_release_satellite_v2.json`.
- `navigation_unit`: blueprint converted from `component_blueprint` to `unit_blueprint` v1.5 (id unchanged) and a new `navigation_unit_data.json` (0.3 kW, 100 kg, 0.5 m3; power, cost, repair and failure rate are ASSUMPTIONS; star tracker power range VERIFIED from the NASA Small Spacecraft State-of-the-Art GNC chapter, Table 5-5).
- Communication: `communication_module_mk2` renamed `long_range_comms_unit_mk2` (blueprint and data); old base `communication_module` retired; nine files that pointed at the old id repointed (six probe data files, generic probe blueprint, facility controller data, cost sheet); the Mk1 module data file moved to `operational_data/modules/communication`. Backups in `_to_delete/comms_1221`, `nav_1221`, `demo_batch_1221`.
- Folder changes by the owner: `units/electronics` renamed `units/navigation`; `navigation_computer_l1_v1_bp.json` moved to `units/computers`; `comms_equipment_compact_bp.json` moved to `units/communication`.
- Fission unit ids checked: `small_fission_power_unit_mk1` (10 kW, the demonstrator's) and `fission_power_unit_mk1` (40 kW, for later craft) are two different units. Nothing to retire.

## 3. Still open

- Batch 2 of the demonstrator mission files: robots, surface prep unit, charging ports (modules installed in hub slots, so an install-module task is needed), surface relay, regolith rover, survey and lava-tube exploration, optional solar frame and panels; the two registries (`phase_registry.json`, `task_index/all_tasks.json`).
- `surface_prep_unit_mk1` has no blueprint or data file under any name. `comms_equipment_compact` has no data file. The manifest relay line should be changed from `comms_relay_mk1` (no files) to `comms_equipment_compact`.
- The precursor mission rework (robots inherited, two crafts, tank farm and storage).
- Manifest v2.3 and the old `hlt_prototype_*` plan and tasks still exist on the 2018 laptop. They describe the old design and are not to be copied forward.
- `templates/missions/v2/luna_precursor_mission_plan/` holds another copy of tasks, not reviewed.
- Findings and code needs: see the NEEDS_REVIEW addendum of the same date.
