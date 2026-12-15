# Review: corrected advanced-computer operational data

**Task:** 2026-12-04-HIGH-REVIEW-ADVANCED-COMPUTER-OPERATIONAL-DATA
**Date:** 2026-12-05 · **Reviewer:** Claude (review/planning) · **Status:** findings for Tracy's decision; nothing applied, nothing sent to Qwen
**Labels:** VERIFIED (seen in a file or code this session) · REPORTED (from the handoff or task text, not re-checked) · PROPOSED (awaiting Tracy) · CALCULATED (derived from a cited value)

## Recommendation: REVISE, then approve

The 35 kW heat interpretation and the retained values are sound. The draft is not yet v1.4-compliant and has two content corrections. Exact changes are listed at the end.

## 1. Availability and provenance

- **Proposed draft** (`advanced_computer_data.json`, metadata version 1.3): VERIFIED, attached by Tracy this session. It was delivered in chat; Tracy has not confirmed saving it, so the original file is unchanged.
- **Original file:** NOT available this session. Original values below (heat 12 kW, mass 85 kg, volume 0.15 m3, base_cost_eap, usd_import_fee) are REPORTED from the handoff. A field-by-field diff against the original is therefore still open.
- **Template:** `unit_operational_data_v1.4.json`, VERIFIED, attached by Tracy (laptop working copy).
- **Code:** read at galaxygame `e3daf88`; no change to app, lib or config since `ffcf64c` (VERIFIED by diff).

## 2. Template compliance (draft vs v1.4)

- **Version:** draft says 1.3; template is 1.4. The changelog in the draft is a list; the template uses a dict keyed by version. (VERIFIED)
- **Template blocks missing from the draft:** `processing_capabilities`, `consumables`, `input_resources`, `output_resources`, `storage`, `operational_status`, `hazards`, `required_crew`, `safety_systems`, `resource_requirements`, `required_technologies`, `units`. (VERIFIED)
- **Draft blocks not in the template:** `physical_properties`, `performance`, `resource_management`, `operational_flags`, `aliases`, `real_basis`. (VERIFIED)
- **Cost fields:** the v1.4 changelog states `base_cost_eap` and `usd_import_fee` were removed from operational data and that Earth price estimates belong on blueprint and material records. The draft's removal is therefore correct. (VERIFIED)
- **`operational_status`** (status, condition, degradation_rate) exists in the template and is absent from the draft. It is the state block Tracy wants for unit condition and damage.
- **Observation:** the draft's `unit_type` is `computer`. `UnitLookupService#match_unit?` tries `unit_type` before `id`, so a lookup for `computer` returns the first unit with that type. Not checked against other files.

## 3. Field-by-field

| Field | Value | Status / source |
|---|---|---|
| power_consumption_kw | 35 | VERIFIED in draft; REPORTED unchanged from original |
| heat_generation_kw | 35 (was 12) | PROPOSED. Equals active electrical draw: all electrical power ends as heat. Matches the wiki's game-scale thermal section (a computer generates heat while operating). |
| physical_properties.mass_kg | 130.2 (was 85) | CALCULATED: 12.8 kg / 3.441 kW = 3.7198 kg/kW; x 35 = 130.19. Draft used the rounded 3.72 kg/kW. M60S inputs REPORTED (D-Central listing, not re-opened). |
| performance.hash_rate_th_s | 1892 (new) | CALCULATED: 186 / 3.441 = 54.054 TH/s per kW; x 35 = 1891.9. Same REPORTED inputs. |
| physical_properties.volume_m3 | 0.09 (was 0.15) | CALCULATED: 0.6 x 0.5 x 0.3. The dimensions are the original file's, not M60S dimensions; retained, unsourced. |
| mining_gcc rate / mining_power | 4.5 / 100 | Left unchanged: no real basis. Note: the actual draft field for 4.5 is `resource_management.generated.mining_gcc.rate`, not `gcc_per_hour` as the task text says. |
| standby / active / overclocked power_draw | 5 / 35 / 55 | REPORTED existing game values, no real basis, unchanged. |
| failure_rate, maintenance_interval_hours, efficiency_upgrade, scaling_limit | existing | Unchanged, no real basis. |

**Correction needed:** `real_basis.reference` reads "Bitmain-class ASIC miner, MicroBT Whatsminer M60S". Bitmain and MicroBT are different companies and the figures are MicroBT's. Should read "MicroBT Whatsminer M60S".

## 4. Code consumption (VERIFIED by reading, not run)

- `heat_generation_kw`: read by no app or lib code.
- `power_consumption_kw`: read at `energy_management.rb` (operational_properties) and in `power_required_for_mining`, which adds a fixed 35 kW. `Units::Computer` does not map this key; its own `power_usage` falls back to 10.0.
- Mining rate: `Units::Computer` takes `operational_properties.mining_rate`, then `performance.mining_rate`, then `resource_management.generated.mining_gcc.rate` (4.5 here). `performance.mining_power` is not used for the rate.
- `performance.efficiency_upgrade` is read. `hash_rate_th_s` is read by nothing. `operational_modes`, `failure_rate`, `maintenance_interval_hours` and `scaling_limit` were not seen in the mining and power paths traced.
- Unit mass for craft totals is read from the unit's blueprint (`physical_properties.empty_mass_kg` or `mass_kg`), not from operational data. The blueprint reportedly says 25 kg and 0.15 m3, so the computer blueprint task is where the mass correction takes effect.

## 5. Heat interpretation for radiator sizing

- Per computer at active load: 35 kW (PROPOSED, consistent with the draw). `gpu_coprocessor_rig` is excluded from the Mk1 fit and from the radiator load.
- Overclocked mode draws 55 kW. A radiator rated 35 kW leaves 20 kW unrejected (CALCULATED), which is the intended overheating case. The draft carries one heat value; per-mode heat is proposed below.

## 6. Exact corrections before approval

1. Set `metadata.version` to 1.4 and put the changelog in the template's per-version form.
2. Add the missing template blocks with template defaults, starting with `operational_status`.
3. Keep `performance`, `resource_management`, `operational_flags` and `aliases` (existing fields; the first two are read by code). Fold `real_basis` into the changelog as a one-line basis, since the template has no such block.
4. Keep `physical_properties` for now, but make the blueprint authoritative for mass and volume; both must show 130.2 kg and 0.09 m3.
5. Correct the reference label to MicroBT.
6. PROPOSED, owner decision: add a heat value per operating mode equal to its power_draw (5, 35, 55).
7. Note on volume: retained from the original, unsourced.
8. Compare against the original file once supplied; until then the original-value column above stays REPORTED.

## 7. Open items

- Original file to compare (Tracy's laptop copy).
- Whether Tracy wants per-mode heat now (item 6).
- Update the task text: the 4.5 rate is `resource_management.generated.mining_gcc.rate`.
