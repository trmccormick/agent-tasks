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

# Clean up the energy and power JSON folders (blueprints and operational data)

> **Completion note 2026-12-18 (Claude review/planning, per owner):** Done by the owner with commands from Claude. The energy and power overlap was resolved and the live data folder was cleaned: 12 duplicate ids resolved, 10 parse failures fixed, 25 data links fixed. Final check: 494 files, 0 parse errors, 0 duplicate ids, 0 drafts. Originals are under `_to_delete/` in the data folder. See `summaries/2026-12-17-CLAUDE-JSON-DATA-CLEANUP-AND-POWER-UNITS-SUMMARY.md`. Remaining unresolved links (27 old concept blueprints) are open items in NEEDS_REVIEW.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Tracy must review and approve before dispatch. JSON data only: no Ruby, no specs, no config changes. The game is in development (not live). The JSON data is not in git, so this task makes its own backup first.

## Objective

The unit JSON data has two overlapping power folders, `energy` and `power` (the old `power_generation` folder is already gone). Give them one clear rule and remove the duplicate files, in **both** trees:

- blueprints: `data/json-data/blueprints/units/energy` and `.../units/power`
- operational data: `data/json-data/operational_data/units/energy` and `.../units/power`

## Rule (PROPOSED by Claude review, 2026-12-13, Tracy to confirm)

- `power`: units that **generate or control** power — solar panels, wings and hull bands, reactors, RTGs, generators, power controllers, power distribution units, the planetary power management unit.
- `energy`: units that **store** energy — batteries and the energy storage unit.

## Step 1 — Back up and list (no changes yet)

1. Copy both trees to a dated backup folder outside the data folder (for example `json-data-backup-2026-12-13/`).
2. List every `*.json` in the four folders above with: file name, `id`, `template`, `metadata.version`, and `category` (read from the file).
3. Report ids that appear in more than one file anywhere under `units/` (blueprints and operational data separately). Do not rely on file names.

## Step 2 — Move plan (blueprints, from the 2026-12-13 listing; operational data to be listed by Step 1)

Move from `energy` to `power`:
- `biogas_generator_engine_bp.json`
- `nuclear_reactor_fusion_bp.json`
- `radioisotope_thermoelectric_generator_mk1_bp.json` (see duplicates)
- `solar_panel_mk1_bp.json` (see duplicates)
- `planetary_power_management_unit_bp.json`
- `power_controller_bp.json` (see duplicates)

Move from `power` to `energy`:
- `energy_storage_unit_bp.json`

Stay in `energy`: `battery_pack_l_mk1`, `battery_pack_m_mk1`, `car300_battery_mk1`, `craft_battery_mk1`, `rh100_battery_mk1`, `satellite_battery_mk1`.

Apply the same rule to the matching operational data files (`*_data.json`) in `operational_data/units/energy` and `operational_data/units/power`, including the old operational data for the files above. Anything Step 1 finds that is not on this list: place it by the rule and list it in the report.

## Step 3 — Duplicates: do not delete, move aside

Put every duplicate in a `_to_delete/` folder next to its original folder and list it for Tracy. Cases known from the listing:

| Duplicate | Where | Note |
|---|---|---|
| `solar_panel_mk1_bp.json` | both folders, both 3,256 bytes | likely identical; compare content; keep one in `power` |
| `power_controller_bp.json` | `energy` (1,206 B, Aug 2025) and `power` (3,109 B, Dec 2025) | different versions; keep the newest by `metadata.version` and `id` content; report both |
| `radioisotope_thermoelectric_generator_mk1_bp.json` and `rtg_power_unit_bp.json` | `energy` and `power` | probably the same unit; the craft data uses the id `rtg_power_unit`, so keep that id; report, do not merge |
| `deployable_solar_wing_mk1_bp_DRAFT.json` | `power` | stale draft; renamed to `craft_solar_wing_mk1_bp_DRAFT.json` |

## Step 4 — Paths inside files

Each blueprint has `operational_data_reference.file`. After moving, make it point at the operational data file's new folder (for example `operational_data/units/power/<name>_data.json`). Do not change any other value in any file.

## Do not touch

- Files whose names end in `_DRAFT`, other than reporting them. Tracy and Claude review handle those.
- Any `id`, number, description or `real_basis`.
- The `thermal` folder and the loader (`UnitLookupService` has no `thermal` path; that is a separate code task).

## Verify (report results, do not skip)

1. Every JSON file under `units/` still parses (list any that do not).
2. No `id` appears twice under `blueprints/units/` and none twice under `operational_data/units/` (excluding `_to_delete/`).
3. Every blueprint's `operational_data_reference.file` resolves to an existing file.
4. A before/after file count for each folder.

## Deliverable

A short report: what moved, what went to `_to_delete/`, anything unclear. No code changes.

## Owner decisions needed first

1. Confirm the rule above (power = generate/control, energy = store).
2. Confirm that duplicates go to `_to_delete/` for Tracy to delete.
