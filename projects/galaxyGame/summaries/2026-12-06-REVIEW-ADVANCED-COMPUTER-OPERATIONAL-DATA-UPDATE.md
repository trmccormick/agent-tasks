# Update: advanced-computer operational data review

**Task:** 2026-12-04-HIGH-REVIEW-ADVANCED-COMPUTER-OPERATIONAL-DATA
**Date:** 2026-12-06 · **Reviewer:** Claude (review/planning) · **Status:** update to the 2026-12-05 review note. Nothing applied, nothing sent to Qwen. All files are drafts.
**Labels:** VERIFIED · REPORTED · CALCULATED · ASSUMPTION · PROPOSED, as in the earlier note.

## What changed since the 2026-12-05 note

1. **Per-mode heat was approved and added.** Each operating mode now carries `heat_generation_kw` equal to its `power_draw`: standby 5, active 35, overclocked 55 kW. Tracy saved the file to the working copy (REPORTED by Tracy). The 55 kW overclocked case exceeds a 35 kW radiator by 20 kW (CALCULATED), which is the intended overheating case.
2. **The template gap is closed in draft.** The earlier note listed `physical_properties`, `performance`, `resource_management`, `operational_flags`, `aliases` and `real_basis` as fields outside the v1.4 template and proposed folding or removing some. Tracy decided that fields the data needs should go into the template instead. Draft `unit_operational_data_v1.5` now carries them as optional blocks, plus `heat_dissipation_kw`, `efficiency` and per-mode heat. **Correction items 3 and 4 in the earlier note are therefore replaced: keep these blocks.**
3. **The advanced computer is no longer the Mk1 computer.** The Mk1 satellite uses the new `basic_computer_mk1` (3.4 kW). The advanced computer stays as the larger option, paired with the 35 kW `radiator_panel`, and is still used in the old `crypto_mining_satellite` fit (four per satellite), now drafted as `gcc_mining_satellite_mk2` on the large chassis.
4. **Live data check.** `blueprints/units/computers/advanced_computer_bp.json` exists in the live listing Tracy pasted (REPORTED). Its contents were not shown; the handoff's 25 kg and 0.15 m3 are still unconfirmed.

## Remaining corrections to the operational data

1. Set `metadata.version` to 1.5 (draft template) and move the changelog to the per-version form.
2. Add the v1.4 blocks the file still lacks: `processing_capabilities`, `consumables`, `input_resources`, `output_resources`, `storage`, `operational_status`, `hazards`, `required_crew`, `safety_systems`, `resource_requirements`, `required_technologies`, `units`. Use template defaults; fill `output_resources` with the GCC output as the existing solar files do, once the code is adjusted to read it.
3. Correct `real_basis.reference` to "MicroBT Whatsminer M60S" (it still reads "Bitmain-class ASIC miner, MicroBT Whatsminer M60S").
4. Keep the `unit_type` question open: the file says `computer` but the mining scheduler matches `advanced_computer` or `basic_computer` (VERIFIED in code). How a unit's type is set from its data was not traced.

## Unchanged findings

- The 130.2 kg, 1892 TH/s and 0.09 m3 values are CALCULATED from M60S inputs that are REPORTED, not re-opened. Dimensions were retained from the original and are unsourced.
- The original file is still unavailable, so every original-versus-proposed comparison stays REPORTED.
- `heat_generation_kw`, per-mode heat and `hash_rate_th_s` are read by no code. The computer's GCC rate (4.5 per hour) has no real basis.
- The blueprint task (`ADVANCED-COMPUTER-BLUEPRINT`) stays blocked until the operational data and radiator pair are approved. Mass 130.2 kg versus the reported 25 kg is where the correction takes effect.

## Owner decisions

1. Approve version 1.5 and the optional blocks for this file.
2. Approve keeping the advanced computer as the larger, later option.
3. Supply the original `advanced_computer_data.json` if a field-by-field comparison is wanted.
