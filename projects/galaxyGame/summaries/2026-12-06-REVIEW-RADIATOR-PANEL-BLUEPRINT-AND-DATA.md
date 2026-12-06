# Review: radiator-panel blueprint and operational data

**Task:** 2026-12-04-HIGH-UNIT-RADIATOR-PANEL-BLUEPRINT-AND-DATA
**Date:** 2026-12-06 · **Reviewer:** Claude (review/planning) · **Status:** findings for Tracy's decision. Nothing applied, nothing sent to Qwen. All files are drafts on the separate JSON working copy.
**Labels:** VERIFIED (seen in a file or code this session) · REPORTED (from the handoff or earlier notes, not re-checked) · CALCULATED (derived from a cited value) · ASSUMPTION (no source; owner allowed assumptions where data is missing) · PROPOSED (awaiting Tracy)

## Recommendation: APPROVE the Mk1 pair after two owner decisions

The task asked for one radiator sized to the advanced computer's 35 kW. The Mk1 satellite now uses `basic_computer_mk1` at 3.4 kW (see the computer notes), so there are two draft pairs:

| Pair | Heat rating | Sized for | Use |
|---|---|---|---|
| `radiator_panel` | 35 kW | `advanced_computer` | The later, larger option |
| `radiator_panel_mk1` | 3.4 kW | `basic_computer_mk1` | The Mk1 satellite |

## 1. Availability and provenance

- Both pairs exist as downloadable drafts. `radiator_panel_bp.json` and `radiator_panel_data.json` were delivered on 2026-12-04, and `radiator_panel_mk1_bp.json` and `radiator_panel_mk1_data.json` on 2026-12-05. Whether Tracy saved each one is not known to the reviewer; the earlier file listing showed no radiator file because it was filtered by id.
- The radiator is not in the live `data/json-data` listing Tracy pasted. The `thermal` folder is a deferred loader change (see NEEDS_REVIEW).

## 2. Template compliance

- **Blueprints:** both match `unit_blueprint_v1.4` with no missing or extra top-level keys (VERIFIED by script).
- **Operational data:** both match the draft `unit_operational_data_v1.5` with no extra top-level keys (VERIFIED by script). Against v1.4 the only extra field is `operational_properties.heat_dissipation_kw`, which is a draft v1.5 addition.
- **Fix needed:** `radiator_panel_data.json` (35 kW) is labeled version 1.4 but uses `heat_dissipation_kw`. It should say 1.5, like the Mk1 file. Not yet corrected.

## 3. Heat rating and evidence

- **Mk1:** 3.4 kW. This equals `basic_computer_mk1` at active load, which is the M60S's 3.441 kW rounded (CALCULATED; M60S figure REPORTED from the handoff, listing not re-opened).
- **Overclocked mode** draws 5.3 kW (ASSUMPTION, advanced-computer ratio applied), so the radiator falls 1.9 kW short in that mode (CALCULATED). This is the intended overheating case.
- **35 kW unit:** matches `advanced_computer` at 35 kW (draw is VERIFIED in its draft; the interpretation that all electrical power becomes heat is owner-confirmed).
- `gpu_coprocessor_rig` is excluded from the Mk1 load.

## 4. Area and mass

| | 35 kW unit | Mk1 (3.4 kW) |
|---|---|---|
| Area = heat / 501 W/m2 | 69.9 m2 | 6.79 m2 |
| Mass at 5 kg/m2 | about 350 kg | about 34 kg |
| Mass range at 2 to 10 kg/m2 | about 140 to 699 kg | about 13.6 to 67.9 kg |

- **REPORTED inputs, not re-verified:** 501 W/m2 net at 350 K, emissivity 0.9; 5 kg/m2 base with a 2 to 10 kg/m2 range; arXiv 2604.27197.
- **Sanity check (CALCULATED):** a single-sided surface at 350 K and emissivity 0.9 emits about 766 W/m2 (Stefan-Boltzmann). The reported 501 W/m2 is lower, which is consistent with a surface that also absorbs radiation from its surroundings (implied sink about 268 K). How the source derived 501 was not checked, so treat the figure as preliminary.
- The 5 kg/m2 mass basis is the weakest input: the range spans a factor of five.

## 5. Material and BOM reconciliation

- **BOM matches mass:** 350 kg of `aluminum_alloy` equals the declared 350 kg, and 34 kg equals 34 kg (VERIFIED by script).
- **`aluminum_alloy` id is unresolved.** The id check output Tracy pasted did not include it (that part of the output scrolled off). Run the filename-based check again; until it exists, the id is carried over unverified. Do not substitute another id.
- Dimensions and volume are blank. No mounting geometry exists yet, and the area is not a length and width.

## 6. Price method

- `purchase_cost.amount` is null in both blueprints. Pricing follows catalog price, then BOM, then mass and transport. No `aluminum_alloy` price was sourced, so nothing is estimated.

## 7. Remaining owner decisions

1. Approve two radiator units, or keep one unit and a quantity in the fit.
2. Confirm the id `radiator_panel_mk1`, and whether Mk2 to Mk5 drafts should use `radiator_panel` or `radiator_array` (the satellite drafts and the wormhole variant use `radiator_array`).
3. Confirm the `thermal` folder name, the `heat_dissipation_kw` field and the version 1.5 label.
4. Run the `aluminum_alloy` id check.
5. Decide whether overclocking should overheat and shut the unit down when it exceeds the rating (design intent is in NEEDS_REVIEW; code does not do this yet).
