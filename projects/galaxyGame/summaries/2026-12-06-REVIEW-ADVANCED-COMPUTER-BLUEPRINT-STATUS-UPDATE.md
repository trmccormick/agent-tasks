# Update: advanced-computer blueprint task status

**Task:** 2026-12-04-MEDIUM-UNIT-ADVANCED-COMPUTER-BLUEPRINT
**Date:** 2026-12-06 · **Reviewer:** Claude (review/planning) · **Status:** status update and proposed edits to the task draft for Tracy's decision. Nothing applied, nothing sent to Qwen. The task stays a draft and is not dispatchable.
**Labels:** VERIFIED · REPORTED · CALCULATED · ASSUMPTION · PROPOSED.

## Summary

The task's scope item 6 says the blueprint must match "the intended Mk1 satellite installation". That has changed. The Mk1 satellite now uses the new `basic_computer_mk1` (3.4 kW, 12.8 kg). The advanced computer is kept as the larger, later option for the Mk2 satellite fits. The task is therefore no longer on the demonstrator path and is not urgent.

## What has changed since the task was written

1. **Mk1 computer.** `basic_computer_mk1` (blueprint and operational data) is drafted and saved by Tracy (REPORTED). The Mk1 fit has no `advanced_computer` and no coprocessor.
2. **Where the advanced computer is still used.** The large `gcc_mining_satellite_mk2` fit carries four `advanced_computer` units on `generic_satellite_mk2` (VERIFIED in the draft variant, unchanged from the original `crypto_mining_satellite`).
3. **Operational data.** The proposed advanced-computer data is 35 kW with per-mode heat (standby 5, active 35, overclocked 55 kW). It was saved to the working copy (REPORTED). Corrections still pending are in the 2026-12-06 update note (version 1.5 label, missing v1.4 blocks, `real_basis.reference` wording).
4. **Radiator pair.** Two draft radiator pairs exist: `radiator_panel` (35 kW, for the advanced computer) and `radiator_panel_mk1` (3.4 kW, for the Mk1). The 35 kW file is labeled 1.4 but should say 1.5.
5. **Template.** Draft `unit_operational_data_v1.5` now holds the optional blocks the advanced computer file needed. The unit blueprint template is still v1.4.

## What is still unknown

- **The blueprint itself has not been seen.** `blueprints/units/computers/advanced_computer_bp.json` exists in the live listing (REPORTED, filename only). Its contents, ids and BOM are unread.
- **Mass.** The handoff reports 25 kg and 0.15 m3 (REPORTED, not confirmed). The corrected operational data gives 130.2 kg and 0.09 m3 (CALCULATED from the REPORTED M60S figures: 186 TH/s, 3441 W, 12.8 kg; ten units to reach 1892 TH/s). If the blueprint says 25 kg, the 130.2 kg correction is where it changes.
- **BOM.** The existing `basic_computer` lists `processing_chips` and `computer_frame` as unit counts with no live material definitions (REPORTED). The advanced computer's BOM likely has the same problem and cannot be reconciled to mass until the real ids and masses are known.
- **Original operational data.** The original `advanced_computer_data.json` has never been supplied, so every comparison is REPORTED.

## Proposed edits to the task draft (not applied)

1. Scope item 6: change "the intended Mk1 satellite installation" to "the Mk2 satellite fit; the Mk1 uses `basic_computer_mk1`". Keep "coprocessor out of the Mk1 fit".
2. Add to Dependencies: the radiator pair, now two pairs; the `basic_computer_mk1` pair as the model for how a computer blueprint is drafted (REPORTED: it follows unit blueprint v1.4).
3. Progress: record that the Mk1 no longer depends on this task, and lower its practical urgency below the demonstrator work. Priority label stays Tracy's call.
4. Next step: Tracy supplies `advanced_computer_bp.json` and the original `advanced_computer_data.json`; then compare mass, BOM and dimensions.

## Owner decisions

1. Approve the scope change in edit 1 (Mk2 fit, not Mk1).
2. Supply the two original advanced-computer files when convenient.
3. Confirm the task can wait until after the demonstrator mission work.
