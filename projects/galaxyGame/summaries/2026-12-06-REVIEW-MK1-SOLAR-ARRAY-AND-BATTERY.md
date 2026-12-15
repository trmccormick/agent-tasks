# Review: Mk1 solar array and battery

**Task:** 2026-12-04-MEDIUM-ARCHITECTURE-MK1-GCC-SATELLITE-DATA-REVIEW
**Date:** 2026-12-06 · **Reviewer:** Claude (review/planning) · **Status:** drafts for Tracy's decision. Nothing applied, nothing sent to Qwen. All files are drafts on the separate JSON working copy.
**Labels:** VERIFIED (seen in a file or code this session) · REPORTED (not re-checked) · CALCULATED · ASSUMPTION · PROPOSED.

## Summary

Two new small units were drafted for the Mk1 satellite: `solar_panel_mk1` and `satellite_battery_mk1`. Tracy confirmed the existing solar panels and battery are settlement-scale or inconsistent, and said to use the new ones rather than keep the old ones if they are wrong. The existing files are left unchanged on disk until the code stops using them.

## 1. Solar array: `solar_panel_mk1`

**Files:** `solar_panel_mk1_bp.json`, `solar_panel_mk1_data.json` (blueprint v1.4, operational data draft v1.5).

| | Existing `solar_panel` | Existing `compact_solar_panel` | New `solar_panel_mk1` |
|---|---|---|---|
| Output | 500 kW | 150 kW | 4.0 kW |
| Mass | 500 kg | 150 kg | 133 kg |
| Size | 10 x 3.5 x 0.1 m | 5 x 2 x 0.08 m | 5 x 2 x 0.08 m |
| Output per kg (CALCULATED) | 1.0 kW/kg | 1.0 kW/kg | 0.03 kW/kg |

All existing values are VERIFIED (files attached by Tracy).

- **Real basis (REPORTED, NASA Small Spacecraft State-of-the-Art, power chapter):** spacecraft arrays give about 30 W/kg and space solar cells about 398 W/m2. Existing panels are about 33 times that per kg (CALCULATED), so they cannot be reused for a small satellite.
- **Mass:** 4,000 W / 30 W/kg = 133 kg (CALCULATED).
- **Area check:** 5 x 2 m = 10 m2 x 397.7 W/m2 = about 3.98 kW (CALCULATED). This is cell level, so a real array would be somewhat larger.
- **Pattern copied from the existing files (VERIFIED):** `unit_type` `power_generation`, an `output_resources` entry for energy with the condition `sunlight_available`, an `environmental_factors` block, failure rate 0.001 and maintenance interval 720 hours (copied from the compact panel).
- **Heat:** 0.08 kW, which is 2 percent of output, the convention the existing files follow (10/500 and 3/150, CALCULATED). It is not a real-world figure.
- **Dimensions and thickness:** copied from the compact panel (ASSUMPTION).
- **BOM:** steel 66.5, glass 40, electronics 26.5 kg, sums to 133 kg. The 50/30/20 proportions are copied from the large panel (ASSUMPTION). The ids are unverified.
- **`efficiency` is null** because its game meaning is unconfirmed (existing panels use 0.9 and 0.85 next to an output value).
- **Cost, production and repair data:** purchase cost is null; production, maintenance and deployment values are copied from the compact panel.
- **Distance from the Sun:** handled by the game's existing `variable_output` behavior, not defined here.

## 2. Battery: `satellite_battery_mk1`

**Files:** `satellite_battery_mk1_bp.json`, `satellite_battery_mk1_data.json`.

| | Existing `satellite_battery` | New `satellite_battery_mk1` |
|---|---|---|
| Capacity | 500 | 4.0 kWh |
| Charge / discharge rate | 100 / 150 kW | 4.0 / 4.0 kW |
| Mass | 80 kg | 20 kg |
| Size | 1.5 x 0.8 x 0.5 m | 0.4 x 0.25 x 0.1 m |
| `unit_type` | `battery` | `satellite_battery` |

- **Existing file problems (VERIFIED):** if capacity is in kWh, 500 kWh in 80 kg is 6,250 Wh/kg against 150 to 270 Wh/kg reported for real Li-ion (CALCULATED). Its blueprint BOM is 75 kg of lithium_cells plus 15 kg of wiring (90 kg) plus two unit-count items, against a declared 80 kg.
- **Real basis (REPORTED, NASA small spacecraft power chapter):** Li-ion 150 to 270 Wh/kg; 200 Wh/kg used.
- **Capacity:** 4 kWh is one hour at the 4.0 kW load (ASSUMPTION: the hour is a guess). Mass 4,000 Wh / 200 Wh/kg = 20 kg (CALCULATED).
- **Size:** 0.4 x 0.25 x 0.1 m = 0.01 m3, assuming a pack density of 2 kg per litre (ASSUMPTION).
- **BOM:** battery_cells 10, electronics 6, steel 4 kg (sums to 20). Proportions are a guess. `battery_cells` is a placeholder id and does not necessarily exist; the old file used `lithium_cells`.
- **Copied from the existing file (ASSUMPTION):** efficiency 0.95, failure rate 0.001 and maintenance interval 2000 hours.
- **Not copied:** existing power use (0.2 kW) and heat (0.5 kW). Heat here is 0 because charging loss is ignored.
- **`unit_type` stays `satellite_battery`.** The satellite's power tick looks for that exact value (VERIFIED in `base_satellite.rb`). The existing file says `battery`, which is a mismatch the code review should confirm.
- **Charge fields:** the power tick reads `battery.capacity`, `current_charge` and `max_charge_rate_kw`. `Units::Battery` also reads `max_discharge_rate_kw` and `self_discharge_rate`, and defaults to 50 and 75 kW and 0.001 per hour (VERIFIED by reading, not run). Units for capacity are assumed to be kWh; not confirmed in the code. `self_discharge_rate` is null so the code default applies.

## 3. Findings that affect the satellite

1. **No charging margin (CALCULATED).** The array makes 4.0 kW and the load is 4.0 kW, so nothing is left to recharge the battery. Either the array needs margin or the battery only matters when the array loses sunlight. The load estimate is itself partly an assumption (0.5 kW for modules and housekeeping).
2. **Eclipse.** The one-hour battery size assumes eclipses. Whether the demonstrator orbit has eclipses depends on the L1 location, which is still undecided.
3. **Both thrusters firing** pushes the load to 5.2 kW (CALCULATED), above the array. The battery covers it for a short time only.
4. **Unit matching.** The battery is found by `unit_type` `satellite_battery` (VERIFIED). How the satellite finds and sums solar generation was not traced for this review, so whether `solar_panel_mk1` is counted is unknown.
5. **Folders.** Energy equipment is split across `energy`, `power` and `power_generation` folders. These Mk1 files assume `energy` as the canonical folder (proposed; the loader merge is deferred; see the Mk1 housekeeping entry).
6. **Existing units not corrected.** `solar_panel`, `compact_solar_panel` and `satellite_battery` are used by the Mk2 variants and are left as they are.

## 4. Owner decisions

1. Approve both pairs as the Mk1 solar and battery drafts.
2. Whether to add margin to the array (for example a larger array) so the battery can charge.
3. Confirm the `energy` folder for these files.
4. Confirm the battery capacity assumption (one hour) once the demonstrator's orbit is known.
