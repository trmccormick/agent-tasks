# 2026-12-23 Ion thruster and xenon tank: Mk1 blueprints and Mk2 rename (summary)

Saved point about one thing: the GCC satellite Mk1's thruster and tank had data files but no blueprints. Written by Claude (review/planning agent) with Tracy on the 2014 laptop. Labels: VERIFIED / REPORTED / CALCULATED / ASSUMPTION / PROPOSED. JSON data is not on GitHub; this records what was placed there.

## Finding
- `basic_ion_thruster_mk1_data.json` and `fuel_tank_s_mk1_data.json` (written 2026-12-06) were drafted as new small units but their blueprints were never made. VERIFIED by `check_mission_v2.py` (live run 2026-12-23) and the file listings.
- The unnumbered blueprints `basic_ion_thruster` (300 kg, 50 kW, 15 kW waste heat) and `fuel_tank_s` (1,000 L, 120 kg, hydrazine/hydrogen/methane, not xenon) are different, larger units, not the Mk1.

## Placed on the 2014 laptop (final check: 504 files, 0 parse errors, nothing unresolved; mission checker 0 errors)
- New `basic_ion_thruster_mk1_bp.json` (units/propulsion; 8 kg, 0.6 kW, from the Mk1 data file; NASA-H64M figures are REPORTED there, not re-read) and `fuel_tank_s_mk1_bp.json` (units/storage; 5 kg, 20 kg xenon load, ASSUMPTION in the data file). Bills of materials are ASSUMPTIONS: thruster titanium_alloy 4, electronics 3, copper 1 kg; tank titanium_alloy 4, electronics 1 kg. All ids exist in the live catalog (VERIFIED). Production and cost values are left empty.
- Old units renamed to Mk2 under the owner's rule (oversized without a number becomes Mk2): `basic_ion_thruster_mk2` and `fuel_tank_s_mk2`, blueprints and data files (4 files renamed).
- 13 files that used the old ids now use the Mk2 ids, so each craft keeps the same unit it had: generic probe blueprint and data, four probe data files, `generic_satellite_mk2_bp`, the Mk3 to Mk5 draft satellite blueprints, `gcc_mining_satellite_mk2_data`, `wormhole_stabilization_satellite_mk2_data`, `thruster_expansion_rig_data`. No old ids remain (grep, VERIFIED). Backups under `_to_delete/mk2_1223`.

## Still open
- Whether the probes and Mk2 to Mk5 satellites should use the small Mk1 units instead (owner design choice).
- `basic_ion_thruster_mk2_data.json` uses the craft template, not the unit template.
- The Mk2 units' own blueprints carry no changelog entry for the rename (text-only edit; this file and the backups are the record).
