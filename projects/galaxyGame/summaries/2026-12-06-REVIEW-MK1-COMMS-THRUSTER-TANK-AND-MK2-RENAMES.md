# Review: Mk1 communication module, thruster and fuel tank, and Mk2 renames

**Date:** 2026-12-06 · **Reviewer:** Claude (review/planning) · **Status:** drafts for Tracy's decision. Nothing applied, nothing sent to Qwen. All files are drafts.
**Labels:** VERIFIED · REPORTED · CALCULATED · ASSUMPTION · PROPOSED.

## Why
The existing units were read (VERIFIED, attached by Tracy) and are sized for a large craft. Tracy decided: rename the existing files to Mk2 and make small Mk1 replacements.

| Unit | Existing (kept as Mk2) | New Mk1 |
|---|---|---|
| Communication module | 40 kg, 5 kW, 0.072 m3, 1000 Mbps | 3.0 kg, 0.1 kW, 0.003 m3, 1.84 Mbps |
| Ion thruster | 300 kg, 50 kW, 15 kW waste heat, 2.0 m3 | 8.0 kg, 0.6 kW, 0.31 kW waste heat, 0.012 m3 |
| Fuel tank | 120 kg, 1000 L, hydrazine/hydrogen/methane, 5.6 m3 | 5.0 kg, 20 L, xenon only, 0.043 m3 |

Old fit on the Mk1 would have been about 960 kg of equipment, 8.4 kW for radio plus computer against about 4 kW of solar, and two thrusters at 50 kW each (CALCULATED).

## Real basis
- **Thruster (REPORTED, NASA NTRS 20190032488):** NASA-H64M-LM Hall thruster, 600 W, 41 mN, 1517 s Isp, 49% total efficiency; system mass target 10 kg or less. Xenon flow CALCULATED 0.0099 kg/h; waste heat CALCULATED 0.31 kW.
- **Radio (REPORTED, NASA SST-SOA table 9-3):** S-band radio 1.84 Mbps, 0.575 kg; X-band 206 Mbps, 0.555 kg. The page gives no power figures.
- **ASSUMPTIONS:** radio 0.1 kW and 3.0 kg; thruster 8 kg; tank 20 L, 5 kg dry, 20 kg xenon, 1.5 kg/L density (general knowledge, not looked up); all dimensions; all BOM splits.

## Mk2 renames (content unchanged except id, name, file reference, changelog)
`communication_module_mk2`, `basic_ion_thruster_mk2`, `fuel_tank_s_mk2` (six files). Fits in the large-chassis drafts and Mk3 to Mk5 concept files now name the _mk2 ids. Code and live manifests still use the old ids; the old files stay until nothing references them.

## Knock-on changes to earlier drafts
- Mk1 chassis structure 50 kg to 56 kg (0.25 x 223.8 kg equipment). Dry mass about 280 kg (CALCULATED). Equipment fits inside 1.5 m3 (about 0.14 m3, CALCULATED).
- Mk1 variant fit now includes the radio (it had none) and the Mk1 thruster and tank.

## Findings on the existing files (VERIFIED by reading)
- Tank stores hydrazine, hydrogen or methane; the thruster burns xenon.
- Thruster says 85% efficient but gives 15 kW waste heat from 50 kW (85% would be 7.5 kW).
- Thruster data uses the craft template while its blueprint is a unit blueprint.
- Tank blueprint has size and mass only under `operational_data_reference`.
- Existing BOMs list unit-count items (`assembly_hardware`, `circuit_boards`) that cannot be reconciled to mass.

## Open items
1. Power: both thrusters firing puts the load at 5.2 kW against about 4 kW solar (CALCULATED); battery covers it. Is one thruster enough?
2. Heat: radiator is 3.4 kW for the computer; radio adds 0.1 kW (CALCULATED).
3. Unit types `thruster` and `communication` are assumptions; code matching was not traced.
4. Radio `range_km` is null until the L1 location is settled.
5. Material ids unverified: `titanium`, `aluminum_alloy`, `pressure_valves`, `titanium_alloy`, `electronics`, `advanced_alloy` and others.
6. Template v1.5 has no thrust field or storage material list; both are in real_basis or description only.
7. Stale draft `chassis/generic_satellite_mk1_data.json` predates the variant rename and should be ignored.
