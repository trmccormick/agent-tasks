# 2026-12-23 Demonstrator consistency check and manifest 2.12 (summary)

Saved point about one thing: whether the HLT Prototype demonstrator's mission files hold together, and what the live data shows. Written by Claude (review/planning agent) with Tracy on the 2014 laptop. Labels: VERIFIED / REPORTED / CALCULATED / ASSUMPTION / PROPOSED. Nothing in game code was run.

## What was checked
- New read-only script `check_mission_v2.py` (kept in Tracy's home folder next to `check_json.py`; not in any repo). It reads the plan, phases, tasks, manifest and registries and tests: phase links and cycles; `task_ref` against the rake rule (`tasks_v2/<name>.json` becomes `tasks/<name>_v2.json`); every `$placeholder` in a task against the phase parameters; every manifest id, craft chassis and `recommended_fit` id against blueprints and operational data; deploy counts against the manifest; and a cargo mass table.
- REPORTED (Tracy, live run 2026-12-23): 5 phases, 12 manifest items, 374 catalogue ids, 0 errors. `check_json.py`: 502 files, 0 parse errors, nothing unresolved.

## What was fixed
- `surface_power_set_v2.json` v2.2: the radiator task used `$heat_port` but its default existed only as prose, so the phase now gives `heat_port: heat_rejection` (PROPOSED label). Backup under `_to_delete/heatport_1223`.
- `hlt_prototype_manifest_v2.json` v2.12: RS-100 battery pack mass added; known cargo about 19.9 t. Backup under `_to_delete/manifest_212_1223`.
- Earlier the same day: `high_temperature_ceramics` (a non-existent id) was replaced by the `alumina_silica_liner` component (2 per `microwave_sintering_unit_mk1`), made by Tracy and Grok. Its review is in NEEDS_REVIEW.

## Numbers and sources
- Craft `heavy_lift_transport_prototype`: `max_payload_kg` 50,000 and `cargo_capacity_m3` 1,000 (VERIFIED against the live data file).
- Cargo masses from data files: 18,350 kg for 11 items; plus the 480 kg sintering unit, the 750 kg `battery_pack_l_mk1` (VERIFIED, data file, 200 Wh/kg at 150 kWh) and the satellite (about 280 kg, an earlier estimate; its data has no mass) gives about 19.9 t, about 40 percent of the payload (CALCULATED).
- RS-100: 3,200 kg chassis + 480 kg unit + 750 kg pack = 4,430 kg.

## Findings
- GCC Mk1 satellite uses chassis `generic_satellite_mk1` (exists). Its fit ids resolve; `basic_ion_thruster_mk1` and `fuel_tank_s_mk1` have data files but no blueprints (VERIFIED).
- `solar_expansion_frame_mk1` is passive (blueprint only, no data needed, owner).
- Engine (CALCULATED from reading `main`): `connect_units` treats `port1`/`port2` as descriptive labels and uses `internal_unit_ports` for ordinary units, while the radiator and fission unit list only external ports, so that connection would find no port. Recorded in NEEDS_REVIEW.
- Live blueprints hold three draft files named `generic_satellite_mk3/4/5_DRAFT_bp.json`; `check_json.py` does not catch the `_DRAFT_bp` form.

## Still open
- Engine work for the demonstrator (placeholders, new actions, port category): NEEDS_REVIEW, code owner.
- Blueprints for `basic_ion_thruster_mk1` and `fuel_tank_s_mk1`.
- Optional solar frame and panels (is installing the frame a robot task); pad, road and floor sizes; robots in transit beyond Luna.
