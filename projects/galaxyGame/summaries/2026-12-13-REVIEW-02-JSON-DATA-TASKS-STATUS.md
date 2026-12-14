# Review: status of the 02-json-data-review tasks

**Date:** 2026-12-13 · **Reviewer:** Claude (review/planning) · **Scope:** read-only review of `tasks/drafts/02-json-data-review/` at agent-tasks `a5a8f62`. Nothing was changed.
**Labels:** VERIFIED (seen in a file Tracy attached or in the repo) · REPORTED (stated in a task, summary or NEEDS_REVIEW, not seen) · PROPOSED.
**Limits:** the unit JSON is not in git. Status below rests on the files Tracy attached on 2026-12-12 and 2026-12-13 plus the folder listings she pasted. I read each task's objective and scope, not every line. The local data may be ahead of what I saw.

## Status by task

| # | Task | Call | Evidence | Suggested action |
|---|---|---|---|---|
| 1 | Advanced-computer operational data review (HIGH) | Park | The Mk1 satellite now uses `basic_computer_mk1` (3.4 kW) and `radiator_panel_mk1`, which says it was "resized from the 35 kW radiator_panel draft (sized for advanced_computer)" (VERIFIED, radiator blueprint). Units listed as drafted: `basic_computer_mk1`, `radiator_panel_mk1`, `solar_panel_mk1`, `satellite_battery_mk1` (REPORTED, NEEDS_REVIEW L569) | Move out of the active set; keep as reference for the later larger computer |
| 2 | Advanced-computer blueprint | Park | Same as 1 | Same |
| 3 | Radiator panel blueprint and data (HIGH) | Mostly done | `radiator_panel_mk1_bp.json` exists in `thermal`, v1.4 (VERIFIED). Leftovers: `item_produced.id` is `radiator_panel`, not the blueprint id; dimensions, production and cost are empty; data file not seen | Close after Tracy checks the data file; list the leftovers |
| 4 | Solar and thruster mounting frames | Half done | `solar_expansion_frame_mk1` exists (VERIFIED, 2026-12-10) and replaces the rig concept. It does not use the proposed `solar_mounting_frame` id. Thruster frame: no evidence | Record the solar frame as the decision; keep the thruster half open |
| 5 | Existing mining-unit data correction | Open | No mining-unit file seen. The satellite is now dual-role GCC mining and comms (Tracy, 2026-12-12) | Keep; update the scope; needs the current mining-unit files |
| 6 | Shared equipment / build-data audit (2026-11-27) | Superseded | The README says "do not repeat" the broad audit, and the 2026-12-12 synthesis says not to send Qwen another broad repository review. Lifecycle is covered by the 2026-12-12 wiki page and templates v1.5/v1.6 | Close and fold its useful conventions into the README |
| 7 | HLT Prototype equipment manifest and fit review | Partly done, now stale | Prototype data v1.8 shows 12-10 and 12-11 revisions (VERIFIED). Since then: wings moved out of the fit, hull solar band added, sustained power cut to 30 kW (PROPOSED drafts, 2026-12-13) | Keep; update with the 12-13 drafts; re-run the mass and fit check after they are accepted |
| 8 | Mk1 GCC satellite data review | Partly done | `solar_panel_mk1`, `satellite_battery_mk1` exist (VERIFIED, folder listings); the 2026-12-06 review has four open owner decisions; old id `crypto_mining_satellite` is superseded by `gcc_mining_comms_satellite_mk1` | Keep; update for the dual-role satellite and the 12-06 decisions |
| 9 | HLT Prototype id renames, code touchpoints | Hold | Code task; line numbers were read at an older commit and the Rails 8 branch may have moved them | Hold until the Rails 8 branch merges, then re-check line numbers; add tonight's new ids |
| 10 | Robot and craft battery unit support | JSON side done; code open | `battery_pack_l_mk1`, `battery_pack_m_mk1`, `car300_battery_mk1`, `craft_battery_mk1`, `rh100_battery_mk1` exist (VERIFIED, `energy` listing). The task's prerequisite ("drafts not yet supplied") is now met | Update the prerequisite line; hold the code work for Rails 8 |
| 11 | Demonstrator deploy path and robot dispatch | Open, owner decisions | Decisions (a), (b), (c) unanswered (VERIFIED in the task) | No change; needs Tracy |
| 12 | CAR-300 mismatch reference | Keep | Mass conflict (4,500 kg blueprint against 1,200 kg operational data) is still open (REPORTED) | Keep as reference |
| 13 | README | Stale | Its 8-item sequence predates the dual-role satellite, the basic computer and the `thermal` folder | Rewrite after tasks 1 to 12 are sorted |
| 14 | Energy and power folder cleanup (new, 2026-12-13) | Waiting for review | Tracy will have ChatGPT and other agents review it | No change |

## Work done 2026-12-13 that no task covers (PROPOSED new draft tasks)

- Multi-purpose cryogenic tank family: Mk1, Mk2, Mk3 data and blueprints; boil-off targets and cryocooler unit.
- Venus (Mk2) and Titan (Mk3) harvester fits: stowable wings, batteries, radiator array, fission power unit; dip-and-recharge cycle fields.
- New power and thermal units: `craft_solar_wing_mk1`, `compact_solar_panel_mk2`, `hull_solar_band_mk1`, `fission_power_unit_mk1`, `cryocooler_mk1`, `deployable_radiator_array_mk1`.
- HLT Mk3 blueprint: missing `cooling_ports` and `cooling_system`; compatibility list lacks reactor, battery and radiator.
- Inflatable tank blueprints: invalid JSON, wrong capacities, mixed fuel gases.
- Wiki: the 584 h Earth-Venus leg is probably the 584-day synodic period.
- Reconcile `craft_solar_wing_mk1` (existing blueprint of 2026-12-10) with Claude's new draft.

## Suggested order

1. Tracy's reviewers finish the folder cleanup task (14).
2. Close or park tasks 1, 2, 3 and 6; record the solar-frame decision in 4.
3. Update tasks 5, 7, 8 and 10 for the current plan; rewrite the README.
4. File the new draft tasks above, one per item.
5. Hold 9 and the code half of 10 until the Rails 8 branch merges; 11 waits for the owner decisions.
