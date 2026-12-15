# Review: existing mining-unit data and the Mk1 computer

**Task:** 2026-12-04-MEDIUM-UNIT-EXISTING-MINING-UNIT-DATA-CORRECTION
**Date:** 2026-12-06 · **Reviewer:** Claude (review/planning) · **Status:** findings and a small diff plan for Tracy's decision. Nothing applied, nothing sent to Qwen. All files are drafts.
**Labels:** VERIFIED · REPORTED · CALCULATED · ASSUMPTION · PROPOSED.

## Recommendation: replace the existing basic computer with `basic_computer_mk1` for the Mk1 only

The task says to retain and correct existing mining units. Tracy has since decided that the Mk1 uses a new `basic_computer_mk1` ("the new basic_computer_mk1 is what we will use"). The older `basic_computer` is left unchanged until nothing references it. This is the owner-approved exception to "do not replace".

## 1. Inventory of existing mining units

| Unit | Blueprint (live) | Operational data | Status |
|---|---|---|---|
| `basic_computer` | `blueprints/units/computers/basic_computer_bp.json` (VERIFIED, read) | `basic_computer_operational.json` referenced; **not seen** | Keep unchanged |
| `advanced_computer` | `blueprints/units/computers/advanced_computer_bp.json` exists (REPORTED); contents not seen | `advanced_computer_data.json` (proposed corrections in a separate review) | Larger option |
| `gpu_coprocessor_rig` | not reviewed | not reviewed | Excluded from the Mk1 |

## 2. Existing `basic_computer` blueprint (VERIFIED)

- Dimensions 0.5 x 0.4 x 0.3 m = 0.06 m3 (matches the stated volume). Mass 12.0 kg. Version 1.3, older than the v1.4 template.
- Subcategory `mining_computers`; description says "simple GCC mining computer unit used in low-demand automation and control tasks".
- Build list: 5 `processing_chips` and 1 `computer_frame`, counted in units, so it cannot be reconciled to 12.0 kg (the masses of those items are unknown).
- Price 500 GCC with no stated basis.

## 3. New `basic_computer_mk1` draft pair

- **Blueprint:** same dimensions and volume, mass 12.8 kg, price null, operational-data file `basic_computer_mk1_data.json`, v1.4.
- **Operational data:** v1.5 draft. Power and heat 3.4 kW; standby 0.5 and overclocked 5.3 kW; hash rate 186 TH/s; GCC rate 0.44 per hour.
- **Real basis (REPORTED, M60S listing not re-opened):** 186 TH/s, 3441 W, 12.8 kg. Blueprint mass 12.0 kg is within 7 percent of 12.8 kg (CALCULATED).
- **Assumptions (no data):** standby and overclocked power use the advanced computer's ratios; GCC rate and `mining_power` 9.7 are the advanced computer's values scaled by 3.4/35; efficiency upgrade, ports and interfaces are copied from the advanced computer. Failure rate and maintenance interval are blank.
- **Not compared:** the existing basic computer's operational data was never seen, so its power, heat and GCC rate could not be compared with the Mk1 values.

## 4. Runtime versus data (VERIFIED by reading, not run)

- The mining scheduler selects satellites by `base_units.unit_type` in `advanced_computer` or `basic_computer`. The Mk1 uses `unit_type: computer`; it may not be found. How `unit_type` is set was not traced.
- `Units::Computer` takes its mining rate from `operational_properties.mining_rate`, then `performance.mining_rate`, then `resource_management.generated.mining_gcc.rate`. It maps `mining_power` and not `power_consumption_kw`. What `mining_power` means in kW is unclear: the advanced computer uses 100 for a 35 kW unit.
- `heat_generation_kw`, per-mode heat and `hash_rate_th_s` are read by nothing.

## 5. Findings affecting the build

- No live material definition exists for `processing_chips` or `computer_frame` (REPORTED, from Tracy's file listing), so neither basic computer can be built from materials. Earth-origin hardware loads from manifests, so the Mk1 mission is not blocked.
- `unit_type` and id mismatches with the scheduler need the code review (NEEDS_REVIEW, Mk1 housekeeping entry).

## 6. Diff plan (proposed, nothing applied)

1. Save the `basic_computer_mk1` pair (done by Tracy on the working copy, REPORTED).
2. Leave `basic_computer` and `advanced_computer` ids unchanged.
3. When the code is adjusted, point the Mk1 fit and any manifests at `basic_computer_mk1`; then decide whether to retire `basic_computer`.
4. Supply `basic_computer_operational.json` to compare power, heat and GCC rate against the Mk1 values.
5. Resolve `processing_chips` and `computer_frame` before any build-from-materials work.

## 7. Owner decisions

1. Confirm replacing, not correcting, the basic computer for the Mk1.
2. Confirm the 0.44 GCC per hour rate is acceptable as an assumption until the code review settles how rates combine.
3. Confirm `unit_type` handling once the scheduler matching is reviewed.
