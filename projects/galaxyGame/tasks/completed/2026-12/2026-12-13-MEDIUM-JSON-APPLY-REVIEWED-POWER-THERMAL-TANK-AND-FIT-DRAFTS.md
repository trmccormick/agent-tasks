---
status: completed
resume: false
priority: MEDIUM
type: refactor
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-18
---

# Apply the reviewed 2026-12-13 power, thermal, tank and fit drafts to the JSON data

> **Completion note 2026-12-18 (Claude review/planning, per owner):** The reviewed power, thermal, tank and fit drafts were placed in the live data folder and the leftover `_DRAFT` files were renamed (check: 0 drafts). Not done and carried to NEEDS_REVIEW (2026-12-18 entry): Step 4, the hull blueprint edits (add the RTG to the Prototype's compatible units; needs owner approval), and confirmation that the 2026-12-17 Prototype data update (RTG in the fit, `landed_power_kw` 3.0, PROPOSED) was placed.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Tracy must review and approve before dispatch. JSON data only: no Ruby, no specs, no wiki, no config. Do not dispatch until **(1)** the energy/power folder cleanup task (`2026-12-13-MEDIUM-JSON-ENERGY-POWER-FOLDER-CLEANUP.md`) is done, so files land in their final folders, and **(2)** the owner decisions below are answered. The JSON data is not in git: back up first.

## Objective

Claude's review sessions of 2026-12-13 and 2026-12-14 produced JSON drafts, all saved with a `_DRAFT` suffix and labelled in their own `real_basis` blocks. Tracy has them in her Downloads folder (not yet in the JSON data folder). The file list, final names and target folders are in `summaries/DRAFT_PLACEMENT_MANIFEST_2026-12-14.md`; use it as the placement list. Copy the approved ones into the live data as normal files. **Copy values exactly; do not edit, round or "improve" any value.** The only changes allowed are the file name (drop `_DRAFT`), the target folder, and the path inside `operational_data_reference.file` if the folder differs.

## Owner decisions needed first (Tracy)

1. Boil-off targets for the Mk2 and Mk3 tanks (0.05 % and 0.01 % per day) and Mk2/Mk3 tank power (cryocooler only: 0.5 kW and 1.0 kW).
2. `hull_solar_band_mk1` stays in the Prototype fit (yes or no), and the Prototype sustained power of 30 kW with new field `peak_power_kw` 130.
3. Fission unit allowed on the Titan harvester (replaces the RTG).
4. `craft_solar_wing_mk1`: replace the existing blueprint, keep it, or merge (see Step 3).
5. DECIDED 2026-12-14: `inflatable_cryo_tank` stays as the generic LOX-or-methane tank (replace the live file with the updated draft). Only `inflatable_hydrogen_tank` is new. The earlier LOX and methane tank drafts are dropped (kept in `superseded/`, do not place).

## Step 1 — Back up and inventory

1. Copy `blueprints/units`, `operational_data/units` and the craft operational-data folder to a dated backup outside the data folder.
2. Find the drafts in Tracy's Downloads folder (and any `_DRAFT.json` already placed in the data folders). If the same file name appears more than once, use the newest by date and list the older copies as ignored.
   - Four blueprints already in `blueprints/units/power` are out of date (they point at `units/energy/`): `compact_solar_panel_mk2_bp`, `craft_solar_wing_mk1_bp`, `hull_solar_band_mk1_bp`, `fission_power_unit_mk1_bp`. Replace them with the newest versions.
   - Superseded, do NOT place: `inflatable_lox_tank_*_DRAFT.json` and `inflatable_methane_tank_*_DRAFT.json` (bp and data). Tracy may still have them in Downloads. Move them to `_to_delete/` in Downloads and list them as ignored. The generic `inflatable_cryo_tank` covers LOX and methane.
   - `deployable_solar_wing_mk1_bp_DRAFT.json` in `power` is stale (renamed to `craft_solar_wing_mk1`); move it to `_to_delete/`.
3. List each draft with its `id`.
4. For each draft, report whether a live file with the same `id` already exists, and where.

## Step 2 — Where each draft goes

Place by id. If the folder cannot be determined, stop and ask.

| Draft id | Blueprint folder | Operational data folder |
|---|---|---|
| `multi_purpose_cryogenic_storage_tank_mk2`, `_mk3` | next to the existing Mk1 tank files | same |
| `multi_purpose_cryogenic_storage_mk1` / `..._tank_mk1` | replace the Mk1 files already marked `_DRAFT` (keep a copy of the originals) | same |
| `compact_solar_panel_mk2`, `fission_power_unit_mk1`, `hull_solar_band_mk1` (if approved) | `blueprints/units/power` | `operational_data/units/power` |
| `cryocooler_mk1`, `deployable_radiator_array_mk1` | `blueprints/units/thermal` | `operational_data/units/thermal` |
| `craft_solar_wing_mk1` | `blueprints/units/power` (existing file: see Step 3) | `operational_data/units/power` |
| `inflatable_cryo_tank`, `inflatable_pressure_tank`, `inflatable_hydrogen_tank` | `blueprints/units/storage` (the cryo and pressure tanks replace the live files) | `operational_data/units/storage` |
| `heavy_lift_transport_harvester_venus`, `..._titan`, `heavy_lift_transport_prototype` | — | the craft operational-data folder; replace the live file with the same `id` after a backup |

Note: the `thermal` folder is not scanned by `UnitLookupService` (read at `24bc606`; the Rails 8 branch may differ). That is a known code finding and not part of this task; place the files anyway.

## Step 3 — Conflicts: stop and report, do not overwrite

- `craft_solar_wing_mk1_bp.json` already exists (2026-12-10). Compare it with the draft field by field and report every difference. Overwrite only if Tracy chose "replace" in decision 4.
- If any other live file with the same `id` differs from its draft in a way not listed in the draft's own `changelog`, stop and report.

## Step 4 — Hull blueprints (small edits, PROPOSED, only after Tracy approves them)

- `heavy_lift_transport_mk3_bp.json`: add `cooling_ports: 2` to `ports` and `"cooling_system": { "status": "offline" }` to `systems`, copied from `heavy_lift_transport_mk2_bp.json`.
- `heavy_lift_transport_mk2_bp.json` and `..._mk3_bp.json`: add to `compatible_units`: `craft_solar_wing_mk1`, `battery_pack_l_mk1`, `deployable_radiator_array_mk1`, `cryocooler_mk1`; Mk3 also `fission_power_unit_mk1`.
- No other hull value changes.

## Retire (move aside, do not delete)

- `inflatable_gas_storage_bp.json` (replaced by `inflatable_pressure_tank`). Move it to `_to_delete/` next to its folder. `inflatable_cryo_tank` is NOT retired; it is updated (JSON comments removed).

## Do not touch

- Any value inside a draft; the Mk1 satellite, battery and radiator files; wiki and code.

## Verify (report the results)

1. Every moved or created JSON file parses.
2. No `id` appears twice under `blueprints/units/` or `operational_data/units/` (ignoring `_to_delete/`).
3. Every blueprint's `operational_data_reference.file` resolves to a real file.
4. Every unit `id` in the three craft fits exists as a blueprint (list any that do not; known gap: `lox_tank_mk2`, `methane_tank_mk2`, `lox_tank_mk3`, `methane_tank_mk3`, `power_controller`, `landing_radar`).
5. Before and after file counts per folder.

## Deliverable

A short report: files placed, conflicts found, ids still missing, anything unclear. No code changes.
