# Review: all twelve current HLT variant data files

Date: 2026-12-08
Reviewer: planning/review agent (read only, nothing changed in data or code)
Scope: the 12 `heavy_lift_transport_*_data.json` files Tracy attached on 2026-12-08.
Labels: VERIFIED (read in the file), CALCULATED (worked out from file numbers), REPORTED (real-world value from memory or an earlier source), ASSUMPTION, PROPOSED.

## 1. The twelve at a glance (VERIFIED from the files)

| Variant | Group | Power kW | Heat kW | Human rated | Engine id | Modules in fit | Template |
|---|---|---|---|---|---|---|---|
| base | core transport | 120 | 200 | yes | raptor_engine | base_control | 1.7 |
| cargo | core transport | 120 | 200 | no | raptor_engine | autonomous_control, cargo_management | 1.7 |
| tanker | core transport | 180 | 280 | no | methane_engine | autonomous_control, cargo_management x2, automated_navigation | 1.7 |
| prototype | landing family | 130 | 210 | no | methane_engine | landing_control, landing_gear_system, cargo_management | 1.7 |
| landing | landing family | 130 | 210 | yes | raptor_engine | landing_control, landing_gear_system | 1.7 |
| lunar | landing family | 125 | 205 | yes | raptor_engine | lunar_control, lunar_surface_system | 1.7 |
| landing cargo | landing family | 135 | none | not set | methane_engine | landing_control, cargo_management | 1.7 (thin) |
| Mars harvester | harvester | 140 | 210 | no | methane_engine | harvester_control, atmospheric_harvester_system, co2_splitter x2, solar_array x8 | 1.7 |
| Venus harvester | harvester | 1470 | 822 | no | methane_engine | same, solar_array x6 | 2.1 (claims 1.8) |
| Titan harvester | harvester | 235 | 235 | no | methane_engine | harvester_control, atmospheric_harvester_system, gas_separator x2 | 2.1 (claims 1.8) |
| icy lander | specialist | 180 | none | yes | methane_engine | landing_control, isru_management, cargo_management | none |
| interplanetary crew | specialist | 140 | none | yes | methane_engine | crew_control, advanced_life_support | 1.7 (thin) |

## 2. Which ones look like the same idea twice (CALCULATED by comparing fields)

- **Prototype vs landing**: identical numbers (130 kW, 210 kW heat, 210/110 kg/hr propellant, 320 exhaust, same fuel reserve and strategy). Differences: prototype adds `cargo_management_system`, uses `methane_engine`, is not human rated, lists only earth_surface and lunar_surface. Landing lists Mars too. Prototype is effectively "landing + cargo handling, uncrewed".
- **Base vs cargo**: identical numbers (120 / 200). Differences: control module, cargo module, 4 `cargo_bay` units, human rated flag.
- **Lunar vs landing**: same shape, small number changes (125 vs 130), different control and surface modules, lunar locations only.
- **Landing cargo vs cargo vs prototype**: three cargo-capable concepts. Landing cargo has no inputs, outputs, waste or deployment block, so it is a stub.
- Not duplicates: tanker, the three harvesters, icy lander and crew each have a distinct job.

## 3. What exists today for the fits (VERIFIED from file listings earlier; units partly unchecked)

- **Modules with a file**: harvester_control_module, atmospheric_harvester_system, co2_splitter, gas_separator, solar_array. Only co2_splitter has both blueprint and data; the other four have blueprints only.
- **Modules with no file found**: landing_control_module (4 variants), landing_gear_system (2), cargo_management_system (5), autonomous_control_module (2), base_control_module, lunar_control_module, lunar_surface_system, crew_control_module, isru_management_system, advanced_life_support, automated_navigation_module.
- **Prototype**: all three of its modules are in the "no file" list. This is the biggest gap for the demonstrator.
- **Units found**: navigation_unit (blueprint), power_distribution_unit (blueprint), methane_engine (blueprint + data), retractable_landing_legs (blueprint + data), lox_tank (blueprint), methane_tank (blueprint). The eight files for these are still not received, so I have not read them.
- **Units not yet checked**: raptor_engine, cargo_bay, harvester_unit, cryogenic_storage_unit, multi_purpose_cryogenic_storage_tank_mk2, rtg_power_unit, lox_tank_large, methane_tank_large, thermal_ice_drill, water_electrolysis_unit, ammonia_scrubber, nuclear_thermal_generator, crew_cabin, radiation_shielding_unit, byproduct_intake_valve.
- Note: the prototype fit lists `retractable_landing_legs` nowhere. It lists the module `landing_gear_system` instead. Whether that module is meant to hold the legs unit is not written anywhere I have seen.

## 4. Inconsistencies across the set (VERIFIED / CALCULATED)

1. **Two engine ids**: `raptor_engine` (base, cargo, landing, lunar) vs `methane_engine` (the other eight). The Titan description says "Sovereign methane propulsion" and the Venus one "updated Sovereign engine fit", so `methane_engine` looks like the newer name. ASSUMPTION.
2. **Waste heat rule**: the owner rule is all electrical power becomes heat. Only Titan matches (235 / 235). The others carry more heat than power (120 -> 200, 130 -> 210, 180 -> 280). The extra 80 to 100 kW looks like a flat engine/system allowance, but no file says so. Venus is the other way round (1470 power, 822 heat). Three variants have no heat at all.
3. **Propellant mass balance**: base and cargo take in 300 kg/hr and exhaust 290; tanker 375 in and 370 out; landing, prototype and lunar balance exactly. CALCULATED. Small, but it is not conserved in the first two.
4. **Propellant rates look tiny for six engines**. ASSUMPTION that these are gameplay average rates, not burn rates. REPORTED (my recollection, not checked this session): real Raptor engines burn hundreds of kg per second each while firing.
5. **Titan RTG**: one `rtg_power_unit` is listed against 235 kW. REPORTED (recollection): a real flight RTG gives about 110 W electric. This only works if the unit is a gameplay stand-in for a much larger reactor. Flag for the Titan work, not the demonstrator.
6. **Gas names**: Mars uses old names (oxygen, nitrogen, carbon_monoxide); Venus and Titan use new ones (O2, N2, CO, CH4). Mars outputs sum to 735.8 against 800 in. Titan (1000 in, 1000 out) and Venus (1000 in, 1000 out) balance. CALCULATED.
7. **Venus**: 6 solar arrays, 613.4 kg/hr "exhaust_gases", CO2 only under `process`. Planned CO2 delivery to Luna has no matching output.
8. **Template and metadata**: Titan and Venus say version 2.1 / v1.8 (and carry a `connection_schema`); the rest say 1.7; icy lander has no metadata; crew and landing cargo have a short metadata block with no `type`.
9. **Missing blocks**: icy lander has no `waste` or `research_required`; crew has no inputs, outputs, waste, deployment or `research_required`; landing cargo has no flags, inputs, outputs, waste, deployment or `research_required`.
10. **Deployment lists**: names mix styles (`earth_orbit`, `lunar_orbit`, `l1_depot`, `leo_depot`). The prototype lists no orbit at all.
11. **Human rated vs autonomous**: crew is the only non-autonomous one. Icy lander is both autonomous and human rated. Base is human rated but has only one control module.
12. **Chassis link**: none of the 12 has `chassis_blueprint_id` yet except the two renamed drafts (Venus Mk2, Titan Mk3). Mars stays on Mk1 by design.
13. **Code**: all 12 subcategories map to plain `BaseCraft` (CALCULATED from the factory patterns, not run).

## 5. Concept view (PROPOSED, not decided)

- **Keep as distinct concepts**: tanker, Venus, Titan, Mars (all supply roles), crew, icy lander (later phases).
- **Candidates to merge or drop**: landing + prototype + lunar + landing cargo are four takes on "lands, carries cargo". Base + cargo are two takes on "plain hauler".
- **Needed for the demonstrator**: only the prototype. It is the one flagged by the wiki doc and mission.

## 6. New repo content read after this review was first written (VERIFIED, pulled 2026-12-08)

galaxygame (wiki) and agent-tasks both moved (agent-tasks 20 commits, galaxygame many). The relevant items:

- `docs/wiki/engineering/hlt_mk1_early_variant_reference.md` (new, commits `ee9e6ca`, `b1b8797`): the owner says "Starship" was the early working name for the operational HLT Mk1. Five early records: Standard, Landing, Lunar, Cargo, Landing Cargo. These are the original concepts, and they map onto five of our twelve (base, landing, lunar, cargo, landing cargo). The wiki says: compare before replacing, carry forward useful requirements, do not copy blindly, and record gaps instead of inventing replacements.
- Early records vs current variants (CALCULATED from the wiki page, not from the original JSON, which I have not seen):
  - All five early records: 6 Raptor engines, 1 LOX tank, 1 methane tank, max fuel 1,200,000 kg. Dry mass 85 to 120 t; payload 95 to 150 t; cargo volume 1,400 to 1,600 m3 for the two cargo ones.
  - Early Landing adds landing guidance, retractable landing legs and landing radar. The current `landing` variant has `landing_control_module` and `landing_gear_system` only, so radar, guidance and legs are not named separately.
  - Early Lunar lists CO2 venting, emergency power, water recycling, waste management, CO2/oxygen production, airlock, fire suppression, habitat unit. The current `lunar` variant lists none of these. The wiki says not to lose them.
  - Early Landing Cargo lists 3 cargo bays, 2 leg units, landing radar, landing guidance, autonomous control and cargo management, navigation and power distribution. The current `landing_cargo` stub has no bays, no legs, no radar or nav.
  - Early Cargo (4 cargo bays, autonomous control, cargo management, navigation, PDU) matches the current `cargo` variant.
  - Early Standard (habitat, life support, scrubber, filtration, fire suppression, airlock) is thinner in the current `base` variant (one control module only).
- Wiki rule: early records are for operational Mk1, NOT for the Prototype. The Prototype stays a separate demonstrator.
- `hlt_prototype_demonstration.md` (commit `94866f3`) now lists the working manifest `hlt_prototype_manifest_v2` v2.1: Mk1 GCC sat x1, CAR-300 x2, surface preparation unit Mk1, surface comms relay, robot charging port Mk1, RTG x1, planetary umbilical hub, solar expansion rig (mounted on the HLT external rig port, not on the hub). It also flags stale labels in that manifest ("Phase 0", craft id `hlt_prototype_mk1`, an 800 kg payload figure that must be checked against the blueprint). SMR-500 and HRV-400 are deliberately not on it.
- agent-tasks `2026-12-08-CHATGPT-MISSION-PLANNING-COORDINATION.md`: ChatGPT stays on mission/task planning and defers to my blueprint and operational-data lane; Demonstrator power package (RTG, umbilical, solar assembly) is discussion only, RTG capacity and loads not established, and the solar assembly is meant to be generic for any compatible craft with a rig port, carried in the bay during launch and landing.
- Impact on this review: the prototype fit I read does not list the RTG, hub, solar assembly, relay, charger, robots or satellite. Those are cargo or attached equipment, not fit items; the wiki says to validate them against the Prototype's actual ports. Fit and payload need to be checked separately.

## 7. Early Starship records compared with the current Prototype fit (VERIFIED from the six files Tracy attached)

Files read: `starship.json` (base), `starship_standard`, `_landing`, `_lunar`, `_cargo`, `_landing_cargo`.

**Early ids used (all marked `required: true`)**
- Modules: autonomous_control_module, cargo_management_system, landing_guidance_system, life_support_module, co2_scrubber_module, co2_venting_system, air_filtration_system, fire_suppression_system, airlock_module, emergency_power_backup.
- Units: raptor_engine x6, lox_tank, methane_tank, cargo_bay (4 on Cargo, 3 on Landing Cargo), navigation_unit, power_distribution_unit, retractable_landing_legs (1 on Landing and Lunar, 2 on Landing Cargo), landing_radar (Landing and Landing Cargo), starship_habitat_unit, storage_unit, waste_management_unit, co2_oxygen_production_unit, water_recycling_unit.

**Closest early record to the Prototype is Landing Cargo** (uncrewed, autonomous, planetary landing, cargo). Side by side:

| Need | Early Landing Cargo | Current Prototype fit |
|---|---|---|
| Control | autonomous_control_module | landing_control_module (name not in the early set) |
| Landing | landing_guidance_system (module) + retractable_landing_legs x2 + landing_radar (units) | landing_gear_system (module, name not in the early set); no legs unit, no radar |
| Cargo | cargo_management_system + cargo_bay x3 | cargo_management_system; no cargo_bay |
| Engines/tanks | raptor_engine x6, LOX, methane | methane_engine x6, LOX, methane |
| Nav / power | navigation_unit, power_distribution_unit | same |

CALCULATED: the Prototype fit has dropped the cargo bays, the legs, the radar and the guidance module, and replaced them with two new module names. In the early set, legs and radar were units, not part of a module.

**Other findings**
- The `required: true` flag on every early item is lost in all 12 current variants. Current files say "recommended" only.
- Early records carry `port_configuration` (for example Landing Cargo: 10 internal, 5 external module ports, 8 unit ports, 3 external ports, 6 propulsion ports; Cargo: 12 / 4 / 6 / 2 / 6 with 8 storage ports). Current variants do not; the ports live on the hull blueprints. I have not yet compared the two sets.
- Early payload: Landing Cargo 130,000 kg, Cargo 150,000 kg, Landing 95,000 kg. The Prototype hull says `max_payload_kg` 50,000, and the manifest still carries a stale 800 kg figure. Early dry mass was 85,000 to 120,000 kg against the 163,000 kg HLT Mk1 hull figure. I do not know whether 163 t means dry mass or loaded mass. ASSUMPTION until confirmed.
- Early `max_fuel_mass_kg` is 1,200,000 for all five. The base `starship.json` says methane capacity 100,000 kg and oxygen 200,000 kg. These disagree, and no current variant states a propellant capacity.
- Base `starship.json` waste heat: generation 1,000 kW, dissipation 800 kW. This is a different scale from the 200 kW in the current variants.
- Early Lunar record has legs but no landing guidance or radar. The early Lunar record also has no `human_rated` entry. Both are gaps in the originals, not something introduced later.
- The current `landing_cargo` variant lost almost everything from its early record: autonomous control, guidance, cargo bays, legs, radar, navigation and PDU. It gained `byproduct_intake_valve` and `cryogenic_storage_unit` x2.
- Current `lunar` lost the whole crew-support set (life support, scrubber, CO2 venting, filtration, fire suppression, airlock, emergency power, habitat, waste, CO2/O2 production, water recycling). Current `base` lost the same set apart from one control module. Per the wiki, those must not be dropped silently.
- Existence of early ids not yet checked: landing_guidance_system, landing_radar, cargo_bay, starship_habitat_unit, storage_unit, waste_management_unit, co2_oxygen_production_unit, water_recycling_unit, life_support_module and the rest of the crew modules.

**PROPOSED (not decided)**
1. Treat early Landing Cargo as the base for the Prototype fit, with the Prototype's uncrewed, limited-cargo purpose on top.
2. Prefer the early ids (autonomous_control_module, landing_guidance_system, retractable_landing_legs, landing_radar, cargo_bay) over the three newer names, unless there is a reason the new names are better. `retractable_landing_legs` already has a blueprint and operational data.
3. Restore the early fit items to the current landing_cargo, lunar and base variants later, as a separate piece of work.

## 8. Open questions for Tracy (one to be answered next)

- Q-NEXT: should the Prototype fit start from early Landing Cargo using the original ids (so the three "missing" modules mostly become existing or early-named items), rather than creating `landing_control_module` and `landing_gear_system`?
- Later: engine id (`raptor_engine` vs `methane_engine`), heat rule for the HLT family, which overlapping variants to retire, Mars gas names, what 163 t means, propellant capacity, comparing early ports with the hull ports.
- Later: engine id (`raptor_engine` vs `methane_engine`), heat rule for the HLT family, which of the overlapping variants to retire, Mars gas names.
