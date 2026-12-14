# Status notes to paste into the 02-json-data-review draft tasks

Source: `summaries/2026-12-13-REVIEW-02-JSON-DATA-TASKS-STATUS.md` (Claude review, 2026-12-13). Paste each block under the task's title (or at the end under a heading "Status note"). Labels: VERIFIED (seen in a file Tracy attached) · REPORTED (stated elsewhere, not seen) · PROPOSED.

---

## 2026-12-04-HIGH-REVIEW-ADVANCED-COMPUTER-OPERATIONAL-DATA.md

> **Status note 2026-12-13 (Claude review): PARKED.** The Mk1 satellite now uses `basic_computer_mk1` (3.4 kW) with `radiator_panel_mk1`, whose description says it was resized from the 35 kW draft sized for `advanced_computer` (VERIFIED, radiator blueprint). The advanced computer is no longer on the Prototype or Mk1 satellite path. Keep as reference for a later, larger computer. Not dispatchable until the owner needs it again.

## 2026-12-04-MEDIUM-UNIT-ADVANCED-COMPUTER-BLUEPRINT.md

> **Status note 2026-12-13 (Claude review): PARKED.** Depends on the advanced-computer operational-data review, which is parked (see that task). No work needed for the Prototype or Mk1 satellite.

## 2026-12-04-HIGH-UNIT-RADIATOR-PANEL-BLUEPRINT-AND-DATA.md

> **Status note 2026-12-13 (Claude review): MOSTLY DONE.** `radiator_panel_mk1_bp.json` exists in the `thermal` folder (v1.4, 3.4 kW, 34 kg aluminum alloy, sized for `basic_computer_mk1`) (VERIFIED). The 35 kW `radiator_panel` draft is kept as the larger unit. Leftovers: `item_produced.id` is `radiator_panel` (blueprint id is `radiator_panel_mk1`); dimensions, production data and cost are empty; the operational data file was not seen. Close after Tracy checks the data file.

## 2026-12-04-MEDIUM-UNIT-SOLAR-AND-THRUSTER-MOUNTING-FRAMES.md

> **Status note 2026-12-13 (Claude review): SOLAR HALF DONE.** The solar item is now `solar_expansion_frame_mk1` (passive frame for four panels, 120 kg, installed by CAR-300) (VERIFIED, 2026-12-10). It replaces the rig concept and does not use the proposed id `solar_mounting_frame`. It lists only `compact_solar_panel_mk1` as compatible. Thruster mounting frame: no evidence seen; still open.

## 2026-12-04-MEDIUM-UNIT-EXISTING-MINING-UNIT-DATA-CORRECTION.md

> **Status note 2026-12-13 (Claude review): STILL OPEN.** No mining-unit files seen. Scope change: the satellite is now a dual-role GCC mining and communications satellite (Tracy, 2026-12-12). Needs the current mining-unit blueprint and operational data files.

## 2026-11-27-MEDIUM-ARCHITECTURE-INSTALLED-EQUIPMENT-DATA-AUDIT.md

> **Status note 2026-12-13 (Claude review): SUPERSEDED.** The README says not to repeat the broad audit, and the 2026-12-12 synthesis says not to send Qwen another broad repository review. Lifecycle and path findings are in the inventory/active-unit wiki page and the 2026-12-12 NEEDS_REVIEW entries; templates v1.5 (blueprint) and v1.6 (operational data) are the current conventions. Candidate for closing.

## 2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md

> **Status note 2026-12-13 (Claude review): PARTLY DONE, NEEDS UPDATE.** `heavy_lift_transport_prototype_data.json` was revised 2026-12-10 and 2026-12-11 (v1.8; mass convention set) (VERIFIED). PROPOSED drafts from 2026-12-13 (not yet applied): the four `craft_solar_wing_mk1` leave the Prototype fit (wings are for HLT Mk1 and Mk2); the frame and compact panels stay mission cargo; an optional `hull_solar_band_mk1` (about 15 kW) is added; sustained power 130 kW becomes 30 kW with `peak_power_kw` 130 for landing, backed by `battery_pack_l_mk1` (150 kWh). Re-run the mass and fit check once these are accepted.

## 2026-12-04-MEDIUM-ARCHITECTURE-MK1-GCC-SATELLITE-DATA-REVIEW.md

> **Status note 2026-12-13 (Claude review): PARTLY DONE.** `solar_panel_mk1` and `satellite_battery_mk1` exist (VERIFIED, folder listings); `basic_computer_mk1` and `radiator_panel_mk1` are drafted (REPORTED/VERIFIED). The satellite is now dual-role GCC mining and communications; the old id `crypto_mining_satellite` is superseded by `gcc_mining_comms_satellite_mk1`. Four owner decisions from the 2026-12-06 review remain open (approve the pairs, array margin, `energy` folder, battery capacity).

## 2026-12-11-MEDIUM-HLT-PROTOTYPE-ID-RENAMES-CODE-TOUCHPOINTS.md

> **Status note 2026-12-13 (Claude review): HOLD.** Line numbers were read at an older commit; the Rails 8 branch may have moved them. Re-check after it merges. New ids to add to the search: `craft_solar_wing_mk1`, `hull_solar_band_mk1`, `fission_power_unit_mk1`, `cryocooler_mk1`, `deployable_radiator_array_mk1`, `multi_purpose_cryogenic_storage_tank_mk2` and `_mk3`.

## 2026-12-11-MEDIUM-ROBOT-AND-CRAFT-BATTERY-UNIT-SUPPORT.md

> **Status note 2026-12-13 (Claude review): JSON SIDE DONE, CODE OPEN.** The prerequisite "drafts not yet supplied" is met: `battery_pack_l_mk1`, `battery_pack_m_mk1`, `car300_battery_mk1`, `craft_battery_mk1` and `rh100_battery_mk1` blueprints exist in the `energy` folder (VERIFIED, listing 2026-12-13). `battery_pack_l_mk1` is 150 kWh (per the Prototype file). Hold the code review for the Rails 8 branch.

## 2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md

> **Status note 2026-12-13 (Claude review): NO CHANGE.** Owner decisions (a), (b), (c) are still unanswered. Claude added decision (d), the Prototype flight profile, in NEEDS_REVIEW (2026-12-12 addendum). Code may be stale because of the Rails 8 branch.

## REFERENCE-CAR300-PHYSICAL-PROPERTY-MISMATCH-FOR-ROBOT-BLUEPRINT-REVIEW.md

> **Status note 2026-12-13 (Claude review): KEEP.** The CAR-300 mass conflict (4,500 kg blueprint against 1,200 kg operational data) is still open (REPORTED).

## README.md

> **Status note 2026-12-13 (Claude review): STALE.** The 8-item sequence predates the dual-role satellite, the basic computer and the `thermal` folder. Rewrite after the tasks above are sorted.
