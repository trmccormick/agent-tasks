# Review: Mk1 satellite chassis, the Mk2 to Mk5 chassis drafts, and the three variants

**Task:** 2026-12-04-MEDIUM-ARCHITECTURE-MK1-GCC-SATELLITE-DATA-REVIEW
**Date:** 2026-12-06 · **Reviewer:** Claude (review/planning) · **Status:** drafts for Tracy's decision. Nothing applied, nothing sent to Qwen. All files are drafts on the separate JSON working copy.
**Labels:** VERIFIED (seen in a file or code this session) · REPORTED (handoff or earlier notes, not re-checked) · CALCULATED · ASSUMPTION · PROPOSED.

## Summary

The demonstrator mission needs a small satellite. The existing satellite is large (2500 kg), so a new small chassis was drafted, the existing chassis was renamed Mk2, and the satellite designs fitted to each chassis are separate craft operational data files ("variants"). Nothing here is live and no code reads the new fields yet.

## 1. Chassis drafts

| Chassis | File | Status | Dry mass | Notes |
|---|---|---|---|---|
| `generic_satellite_mk1` | `generic_satellite_mk1_bp.json` | New draft | 56 kg structure | 1.5 x 1.0 x 1.0 m (ASSUMPTION) |
| `generic_satellite_mk2` | `generic_satellite_mk2_bp.json` | Original `generic_satellite` renamed, content kept | 2500 kg (VERIFIED, original file) | Baseline status. Lists `solar_panels` but the fits use `solar_panel` (VERIFIED) |
| `generic_satellite_mk3` | `..._mk3_DRAFT_bp.json` | Concept, mostly TBD | 0 | Wormhole observation |
| `generic_satellite_mk4` | `..._mk4_DRAFT_bp.json` | Concept, mostly TBD | 0 | Wormhole stabilization |
| `generic_satellite_mk5` | `..._mk5_DRAFT_bp.json` | Concept, mostly TBD | 0 | Wormhole EM harvesting |

The Mk3 to Mk5 files came from Tracy's earlier drafts (REPORTED: Grok and Qwen) and were renumbered. Their ports, mass and sizes are blank. Their equipment lists now name `basic_ion_thruster_mk2` and `fuel_tank_s_mk2`.

### Mk1 chassis numbers

- **Structure 56 kg.** CALCULATED as 0.25 x 223.8 kg of equipment (spacecraft structure is typically about 20 percent of dry mass; SMAD, via University of Hawaii EPET 302 notes, REPORTED). Equipment is the computer 12.8, radiator 34, solar array 133, battery 20, radio 3.0, two thrusters 16 and tank 5.0 kg.
- **Dry mass about 280 kg** (CALCULATED). The 20 kg of xenon is propellant and is not counted.
- **Volume.** Internal equipment is about 0.14 m3 in a 1.5 m3 body (CALCULATED). The solar array and radiator are external.
- **BOM.** advanced_alloy 40.3, advanced_electronics 9.0, thermal_shielding 4.5, structural_framework 2.2 kg (sums to 56). The ids and 72/16/8/4 percent split are copied from the original and are unverified.
- **Ports (ASSUMPTION).** 3 internal and 2 external unit ports, 2 propulsion, 1 internal fuel-storage, 2 internal module ports, 1 umbilical. No rig ports.
- **Cost, repair and assembly time** are null.

## 2. Variants (craft operational data, draft template v1.9)

| Variant id | Chassis | Role | Source |
|---|---|---|---|
| `gcc_mining_comms_satellite_mk1` | `generic_satellite_mk1` | GCC mining plus communications; the demonstrator satellite | New draft |
| `gcc_mining_satellite_mk2` | `generic_satellite_mk2` | Large GCC miner | Original `crypto_mining_satellite`, renamed |
| `wormhole_stabilization_satellite_mk2` | `generic_satellite_mk2` | Wormhole stabilization | Original `wormhole_stabilization_satellite`, renamed |

Each variant carries `chassis_blueprint_id` (new in draft v1.9). Variant ids are a proposal and are not confirmed by Tracy.

### Mk1 variant (`gcc_mining_comms_satellite_mk1`)

- **Fit (VERIFIED in the draft):** `basic_computer_mk1`, `solar_panel_mk1`, `satellite_battery_mk1`, `radiator_panel_mk1`, `communication_module_mk1`, 2 x `basic_ion_thruster_mk1`, 1 x `fuel_tank_s_mk1`, modules `basic_sensor` and `power_controller`.
- **Load 4.0 kW** (ASSUMPTION): computer 3.4 + radio 0.1 + 0.5 for modules and housekeeping.
- **GCC output 0.44 per hour** (ASSUMPTION: the advanced computer's 4.5 per hour is itself unsourced, scaled by 3.4/35).
- **Waste heat 3.4 kW**, which equals the computer's heat and the radiator's rating.
- `base_mining_rate_gcc_per_hour` is null because the old value (1000) came from a four-computer fit.

### Mk2 variants

Content is unchanged from the originals except the id, `chassis_blueprint_id`, the `_mk2` thruster and tank ids and the changelog.
- **`gcc_mining_satellite_mk2`:** 4 x `advanced_computer`, 250 kW load, 1000 GCC per hour, waste heat 100 kW.
- **`wormhole_stabilization_satellite_mk2`:** 125 kW load, waste heat 95 kW.
- **Heat rule not met.** Under the owner's rule that all electrical power becomes heat, waste heat should equal the load (250 and 125 kW). These files do not, and they are left as they were (CALCULATED from the files).
- **Old unit ids.** Both still name `solar_panel`, `satellite_battery` and `advanced_computer`. Those older units are not corrected here.

## 3. Runtime findings (VERIFIED by reading, not run)

- `CraftFactory.build_from_blueprint` checks only that the blueprint id exists. Craft data comes from `CraftLookupService.find_craft(variant id)`.
- `BaseSatellite#default_blueprint_id` is hard-coded to `generic_satellite`, which drives mass, ports and construction costs.
- The code does not read `chassis_blueprint_id`. Renaming or fitting to Mk1 therefore has no effect until the code is adjusted (NEEDS_REVIEW, chassis identification entry).
- The mining scheduler finds a computer by `unit_type` `advanced_computer` or `basic_computer`. The Mk1 computer uses `computer`. It may not be found.

## 4. Gaps and risks

1. **Power.** With both thrusters firing the load is 5.2 kW against about 4 kW of solar (CALCULATED). The battery covers it. One thruster may be enough.
2. **Heat.** The radiator is 3.4 kW, sized for the computer alone. The radio adds 0.1 kW and housekeeping adds more (CALCULATED).
3. **Mass floor.** Modules `basic_sensor` and `power_controller` were not read, so their mass is not in the 223.8 kg.
4. **Deployment location.** `earth_l1_orbit` is not a recognised location and is ambiguous (Sun-Earth or Earth-Moon L1). The variant carries the old `orbital` and `planetary_orbit`.
5. **Satellite ids.** The same satellite has several ids across files (`generic_satellite`, `crypto_mining_satellite`, `gcc_mining_satellite`, `gcc_satellite_mk1`). The precursor Rake task looks for `gcc_mining_satellite`.
6. **Unverified material ids.** The BOM ids in these files are not verified against live data.
7. **Stale draft.** `chassis/generic_satellite_mk1_data.json` predates the variant rename; ignore it.
8. **Mk3 to Mk5** have no sizes, ports or costs; they are not usable.

## 5. Proposed next steps (not applied)

1. Keep the old `generic_satellite` file and the old variant ids until code and manifests stop using them.
2. When the code is adjusted, read `chassis_blueprint_id`, then point the manifests at the Mk1 variant.
3. Resolve the satellite id question (item 5) before the demonstrator manifest uses a hardware id.
4. Read `basic_sensor` and `power_controller` and update the mass floor.

## 6. Owner decisions

1. Confirm the variant id pattern: function plus `_mk1` or `_mk2`.
2. One or two thrusters on the Mk1.
3. Whether to correct the heat rule on the Mk2 variants now or leave the originals' values.
4. Which L1 location the demonstrator uses, so the deployment location can be set.
