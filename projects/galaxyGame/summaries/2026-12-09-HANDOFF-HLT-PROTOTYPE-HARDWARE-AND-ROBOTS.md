# Handoff: HLT Prototype hull, robots and demonstrator hardware

Date: 2026-12-09
From: planning/review agent (Claude), session of 2026-12-06 to 2026-12-09
To: next planning/review session, Tracy, ChatGPT (mission planning), Qwen (implementation)
Status: working handoff. No code, live JSON, mission file or manifest has been changed by this session. Drafts below are on Tracy's side, not in git.

Labels: VERIFIED (read in a file or code), REPORTED (stated by Tracy, a wiki page or a published source), CALCULATED (worked out from numbers), ASSUMPTION, PROPOSED.

## 1. Standing rules (unchanged)

- Review agent never writes to the repos. Tracy commits and pushes. Verify each push on the clones at `/home/claude/trmccormick/agent-tasks` and `/home/claude/trmccormick/galaxygame`.
- Qwen implements, from prompts with full absolute paths, only after discussion. Tracy's agent-tasks path: `/Users/tracymccormick/Documents/git/agent-tasks`.
- One question at a time. No changing command until the previous diff or status has been seen.
- Plain language, simplified real-world examples. Gameplay is simplified but based in reality: inputs + power = heat + outputs. Owner rule: all electrical power becomes heat.
- Today's scope (owner, 2026-12-09): JSON data only. Template changes are fine for the demonstrator. Code changes are out of scope; record them in NEEDS_REVIEW.md, a summary or a draft task for later, and do not interfere with testing the next Rake task.
- NEEDS_REVIEW entries need a `###` heading and a `**Status**` line.

## 2. Repo state at handoff (VERIFIED by pull)

- agent-tasks main at `4264f5e` (2026-12-09). Newest commits are StarSim/TerraSim planning and a suggested dispatch sequence. None of this session's HLT, hull or robot drafts is in the repo yet.
- galaxygame main at `3946d24` (2026-12-09). Earlier this session the wiki gained `docs/wiki/engineering/hlt_mk1_early_variant_reference.md`, an updated `hlt_prototype_demonstration.md`, `engineering/robots.md` (robot catalogue) and `technical/generic_settlement_deployment.md`.
- ChatGPT's coordination note: `projects/galaxyGame/summaries/2026-12-08-CHATGPT-MISSION-PLANNING-COORDINATION.md`. ChatGPT stays on mission/task planning and defers to the blueprint and operational-data lane. It cannot plan hardware without current blueprints. The reviewer cannot plan without the mission profile and hardware expectations. This handoff and the hardware status sheet in section 9 are meant to close that gap.

## 3. Decisions made (REPORTED, Tracy)

1. Solar expansion and landing legs are **units**, not rigs. Rigs are small additions or adjustments. What matters is the port the hardware connects to, and the hull needs mount points and ports for it.
2. The Prototype uses **3 landing legs** (one `retractable_landing_legs` unit is one leg).
3. Robots stay **units** (code and intent note agree: `Units::Robot < BaseUnit`). Fix the data. Do not refactor code today.
4. The early "Starship" records are the original HLT Mk1 concepts. HLT values were meant to start from real Starship values and may have been adjusted. Comparing with published values is fine if needed.
5. The wiki manifest's robot list (2 CAR-300 and others) is **not** the real planned setup. The real demonstrator hardware list is still unknown to the reviewer.
6. The "terms" (rig, unit, module) matter less than the port a piece connects to.

## 4. Deliverables from this session (on Tracy's side, not in git)

| File | What it is | State |
|---|---|---|
| `2026-12-08-REVIEW-HLT-VARIANT-DATA-ALL-TWELVE.md` | Review of all 12 HLT variants, new repo content, early Starship comparison | Delivered; sections 1 to 8. Predates the port, solar, robot decisions; this handoff supersedes where they differ |
| `heavy_lift_transport_prototype_bp.json` | Draft Prototype hull: `external_unit_ports` 1 to 5; compatible units gain legs, radar, navigation_unit, power_distribution_unit; `external_equipment_mounts` added | Draft. Keeps id, template v1.6 |
| `robot_operational_data_v1.2.json` | Draft robot template: physical_properties restored, `transport` block, `heat_generation_kw`, `charge_interface`, no comments | Draft |
| `car_300_deployment_robot_mk1_data.json` | Draft CAR-300 data v1.2 (mobility_type `wheels`, battery 100 kWh, 10 kW charge rate, heat 25 kW) | Draft; battery is copied from HRV-400 (ASSUMPTION) |
| `heavy_lift_transport_harvester_venus_mk2_data.json`, `..._titan_mk3_data.json` | Earlier renames onto Mk2 and Mk3 hulls | Saved by Tracy earlier |
| Mk1 satellite drafts (`communication_module_mk1`, `basic_ion_thruster_mk1`, `fuel_tank_s_mk1`, `generic_satellite_mk1_bp`, `gcc_mining_comms_satellite_mk1_data`, Mk2 renames) | See earlier review notes in `summaries/` | Pushed notes: commits `4411c59`, `890fd2a`, `6d0a70d`, `4e7faae`, `880c09a`, NEEDS_REVIEW `3210f41` |

## 5. Findings: HLT hull and variants

**Twelve variants (VERIFIED from files).** Groups: plain transports (base, cargo, tanker), landing family (prototype, landing, lunar, landing cargo), harvesters (Mars, Venus, Titan), specialists (icy lander, interplanetary crew).
- Prototype and landing have identical numbers (130 kW, 210 kW heat, 210/110 kg/hr propellant). Prototype adds `cargo_management_system`, uses `methane_engine`, not human rated, earth_surface and lunar_surface only.
- Engine ids split: `raptor_engine` (base, cargo, landing, lunar) vs `methane_engine` (the other eight).
- Only Titan has heat equal to power. Others carry more heat than power (120 to 200, 130 to 210, 180 to 280); crew, icy lander and landing cargo have no heat. Owner rule says heat equals power.
- Titan lists one `rtg_power_unit` against 235 kW. REPORTED real flight RTG is about 110 W electric. Only works as a gameplay stand-in.
- Mars gas names are old style and Mars outputs sum to 735.8 kg/hr against 800 in. Venus and Titan balance (1000 in, 1000 out) (CALCULATED).
- All 12 map to plain `BaseCraft` in the code (CALCULATED from the factory patterns, not run).
- No module files found for: landing_control_module, landing_gear_system, cargo_management_system, autonomous_control_module, base_control_module, lunar_control_module, lunar_surface_system, crew_control_module, isru_management_system, advanced_life_support, automated_navigation_module. Module files exist for harvester_control_module, atmospheric_harvester_system, co2_splitter, gas_separator, solar_array (only co2_splitter has both blueprint and data).

**Early Starship records vs current variants (VERIFIED from the six starship_*.json files).**
- Early Landing Cargo is the closest match to the Prototype: autonomous_control_module, cargo_management_system, landing_guidance_system; raptor_engine x6, LOX, methane, cargo_bay x3, navigation_unit, power_distribution_unit, retractable_landing_legs x2, landing_radar x1. Every item was `required: true`; the current variants dropped the flag.
- Current Prototype fit has dropped the cargo bays, legs, radar and guidance module, and uses two new module names (`landing_control_module`, `landing_gear_system`).
- Current `lunar` and `base` lost the early crew-support set (life support, scrubber, CO2 venting, filtration, fire suppression, airlock, emergency power, habitat, waste, CO2/O2 production, water recycling). The wiki says not to drop them silently.
- Current `landing_cargo` lost most of its early record.
- Early specs: dry mass 85 to 120 t, payload 95 to 150 t, max fuel 1,200,000 kg, cargo volume 1,400 to 1,600 m3 (cargo variants), 6 Raptors. Base `starship.json` says methane 100,000 kg and oxygen 200,000 kg capacity and waste heat 1,000 kW generation, 800 dissipation.

**Published values (REPORTED, Wikipedia Starship page, stored copy dated 2026-12-07).** Ship: dry mass 85 t (Block 2); propellant 1,500 t (1,170 t oxygen, 330 t methane) on Block 2, 1,600 t on Block 3; 6 Raptors (3 sea-level, 3 vacuum) on Blocks 1 to 3; payload volume 614 m3; reusable payload baseline estimate 100 to 150 t.

**Hull blueprints (VERIFIED).**
- `empty_mass_kg` 163,000 on both the Mk1 and Prototype hulls (dry mass). The listed build materials sum to 193,000 kg (CALCULATED).
- Mk1: payload 150,000 kg, 100 crew, 1,000 m3 cargo, 10 internal and 3 external module ports, 6 propulsion, 4 storage. Compatible modules `heavy_lift_habitat_module` and `retractable_landing_legs`.
- Prototype (before draft): payload 50,000 kg, 4 internal and 1 external module ports, 2 internal and 1 external unit ports, 2 storage, 6 propulsion, 0 rig ports, 0 umbilical ports. Compatible units lack navigation_unit and power_distribution_unit. The wiki manifest still carries a stale 800 kg payload, "Phase 0" labels and craft id `hlt_prototype_mk1`.
- Duplicate hull id: `heavy_lift_transport_bp.json` and `heavy_lift_transport_mk1_bp.json` both carry `id: heavy_lift_transport`.
- Mk3 has no `cooling_ports`; Mk2 has 2.

## 6. Findings: Prototype hardware

**Landing legs unit blueprint (VERIFIED).** One unit = one leg. `port_type` external. 5,500 kg, 12 x 2 x 3 m, 25 kW draw, rated 1,500,000 kg, deploy 45 s, retract 60 s. Build: 3,500 kg titanium alloy, 1,500 kg carbon fiber, 300 kg electronics, 200 L hydraulic fluid. Three legs is 16.5 t and 75 kW (CALCULATED). Unknown whether the 163 t empty mass includes them. Operational data file not yet received.

**Port plan (PROPOSED, drafted in the hull file).** 3 legs + 1 radar + 1 solar expansion = 5 external unit ports. `landing_radar` has no blueprint found (Tracy checking). Code does not read `mounting_points` (VERIFIED by search); ports are numeric counts, or a v1.9 `connection_schema` with named mounting slots (used in the Venus and Titan drafts).

**Solar expansion rig files (VERIFIED).** `solar_expansion_rig` is a frame only: 100 kg aluminum_alloy + 30 kg structural_support_beam + 20 kg wiring_harness = 150 kg; 4 external mounts for `standard_solar_panel` or `advanced_solar_panel`; deployment targets `starship` and `harvester`; no mass, dimensions or port type. Template `rig_blueprint` v1.0.
- Compact solar panel: 5 x 2 x 0.08 m, 150 kg, 150 kW, 3 kW heat, BOM only 33 kg. Existing `solar_panel`: 35 m2, 500 kW. Both are about 14 to 15 kW/m2 against about 1.36 kW/m2 sunlight (REPORTED) and about 0.4 kW/m2 real cells: roughly 38 times too high (CALCULATED).
- Four compact panels on the frame: 750 kg and 600 kW at game scale (CALCULATED). Mk1 panel draft: 133 kg, 4 kW, real basis NASA SST-SOA. Notes say the solar expansion should use the compact panel (REPORTED, Tracy).
- Open: game-scale 150 kW or real-scale 4 kW per panel. Frame plus 4 panels as one unit or separate units. Modular intent: generic for any craft with a compatible external port, carried in the bay for launch and landing, mounted after landing by robots, operated directly by the craft, not routed through the umbilical hub.

## 7. Findings: robots (VERIFIED from 13 blueprints, 14 data files, the intent note and code)

- 13 robot designs: CAR-300, SMR-500, ACR-100, ACR-200, ECR-300, HRV-400, RPR-200, MRR-100/200/300, HAR-100/200/300, LTR-100.
- All 13 blueprints are template `unit_blueprint`. Category is `robots`, `robot` or `resource`; port type is `robot_module` or `module`. Data files: 8 use `robot_operational_data`, 5 use `unit_operational_data`; the MRR-300 data file is actually a `unit_blueprint`.
- Robot template v1.1 dropped `physical_properties`, so ACR-200 and HRV-400 have no mass or size. v1.0 and v1.1 template files differ; v1.0 contains `//` comments and is not valid JSON.
- Only 5 of 14 data files contain `mobility_type` (HAR-200, HAR-300, LTR-100, MRR-100, MRR-200). `Units::Robot` fails validation without it.
- Masses read: CAR-300 1,200 kg; SMR-500 180; HAR-100 25; HAR-200 75; HAR-300 450; LTR-100 350; MRR-100 250; MRR-200 450; MRR-300 600; RPR-200 400; ECR-300 1,600; ACR-100 200 (blueprint only). ACR-200 and HRV-400 have none.
- CAR-300: data 1,200 kg, 2.1 x 1.2 x 2.0 m (5.04 m3), 25 kW active, battery 0 kWh. The wiki says 4,500 kg, 500 kg payload, 40 kW; not found in the files (40 kW is the blueprint's production-facility power). Id mismatch: data `car_300_deployment_robot_mk1`; blueprint `car_300_lunar_deployment_robot_mk1`, which also points at a `_lunar_` data file name. Build list is 2,900 kg of solids plus counted items against 1,200 kg. Unit string error: "25 kilowatt_hour" for a rate.
- HRV-400: 100 kWh battery, 10 h recharge, 25 kW active.
- Intent note `robots.md`: robot is a crated item (manifest or inventory) until unpacked into a live unit; carried as cargo, not mounted in a hull port.
- Charging module data (`charging_ports_module`, template `module_operational_data` v1.1): 4 power-output ports, 0.1 kW overhead, all charge rates 0, invalid JSON (comment on line 10). The manifest calls it "robot charging port Mk1"; ids differ.

## 8. Code observations (not authorized; for NEEDS_REVIEW and later tasks)

- `Units::Robot` requires `operational_data['mobility_type']`; `battery_drain` knows only `wheels` and `legs`; only `move` and `scan` tasks.
- Charging docks live on `Craft::Transport::HeavyLander` (`charging_ports` in operational data, `dock_robot_for_charge`). The Prototype maps to `BaseCraft`, so it has no dock today.
- `LegacyPortAdapter` category list covers internal and external unit ports, propulsion, rig and storage ports; module ports are not in it. How module ports are enforced is untraced.
- `mounting_points` on hull blueprints is not read by Ruby code.
- `HasRigs#add_rig` caps at internal plus external rig ports and applies boost effects only (processing and mining). It is not a power or mounted-hardware path.
- Earlier findings still stand: HLT variants map to `BaseCraft`; `BaseSatellite#deploy` accepts only listed locations; nothing releases a satellite from a carrier; unit lookup by id (e.g. `satellite_battery`, `advanced_computer`).

## 9. Hardware status sheet (what the next session should fill in)

Real planned list is unknown. Use this as the starting table.

| Item | Blueprint | Operational data | Key numbers | Blocker |
|---|---|---|---|---|
| Prototype hull | live v1.6, draft v1.6 with 5 external unit ports | n/a | 163 t empty, 50 t payload | landing_radar, solar unit ids; modules decision |
| retractable_landing_legs x3 | live (v1.2) | file not yet received | 5.5 t, 25 kW each | confirm in hull compat list |
| landing_radar | not found | not found | none | Tracy checking existence |
| landing_control_module, landing_gear_system, cargo_management_system | not found | not found | none | reuse early ids (autonomous_control, landing_guidance_system) or create |
| navigation_unit, power_distribution_unit | live blueprint | not received | none | files not read |
| methane_engine, lox_tank, methane_tank | live blueprint (data for engine) | partial | none | files not read |
| Solar expansion (frame plus panels) | live frame (rig template) | live frame | 150 kg frame; panels 150 kg and 150 kW each (game scale) | unit vs rig, scale, port type |
| CAR-300 | live | live, draft v1.2 | 1,200 kg, 25 kW | id, battery, count |
| Charging port | n/a | invalid JSON | 4 ports, 0.1 kW | rate, id, valid JSON |
| Mk1 GCC/comms satellite | draft (chassis plus fit) | draft | about 280 kg, 4 kW | release location, thrusters, solar margin |
| RTG, umbilical hub, relay, surface preparation unit | not examined | not examined | none | not read |

For ChatGPT or Tracy to fill: which items the demonstrator really needs, quantities, and expected power load for each.

## 10. Open decisions (owner)

1. Real demonstrator hardware list and robot counts.
2. Prototype fit: start from early Landing Cargo using original ids, or keep the new module names.
3. Compact panel scale: 150 kW game scale or real scale.
4. Solar expansion: one unit (frame plus 4 panels) or separate units.
5. CAR-300 id (keep `car_300_deployment_robot_mk1`?), mass (1,200 vs 4,500 kg), payload, battery.
6. Whether 163 t includes the legs; propellant capacity (1,200 t early vs 1,500 t published); cargo volume.
7. Engine id (`raptor_engine` vs `methane_engine`) and the HLT heat rule.
8. Mk1 satellite: one or two thrusters, solar margin, id pattern, release location (Earth-Moon L1 assumed).
9. HLT duplicate hull id.
10. Which overlapping HLT variants to retire (prototype/landing/lunar/landing cargo; base/cargo).

## 11. Files still needed

`navigation_unit_bp.json`, `power_distribution_unit_bp.json`, `methane_engine_bp.json` and `_data.json`, `retractable_landing_legs_data.json`, `lox_tank_bp.json`, `methane_tank_bp.json`, any RTG, umbilical hub, relay and surface preparation unit files, `initial_hlt_landings_v2.json`, `task_initialize_starship_landing.json`, `missions/tasks/gcc_sat_mining_deployment/` files, `lunar_precursor_manifest_v2.json`, `luna_precursor_mission_plan_v2.json`, and whatever answers whether `landing_radar` exists.

## 12. Suggested order for the next session (PROPOSED)

1. Tracy states the real demonstrator hardware list, or ChatGPT's notes are read.
2. Settle the Prototype fit and port plan (decisions 2 and 4 above), then finish the hull draft.
3. Draft the solar expansion unit, landing radar and any missing module data.
4. Robot data: settle template v1.2, then CAR-300 and the charging module, then the other robots the demonstrator needs.
5. Fold the final numbers into the hardware status sheet and a NEEDS_REVIEW update.
6. Later: HLT variant clean-up (restore early crew-support items, engine ids, heat rule), Mk1 satellite open items, task-proposal comparison, Qwen demonstrator review.
