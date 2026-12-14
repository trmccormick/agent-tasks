# Placement manifest for the 2026-12-13 and 2026-12-14 drafts

Final file name = draft name without `_DRAFT`. Blueprints go under `blueprints/units/<folder>/`, operational data under `operational_data/units/<folder>/`. Do this **after** the energy/power cleanup. Folder rule (PROPOSED): `power` = generate or control; `energy` = store; `thermal` = cooling and radiators; `storage` = tanks.

## Use the newest copy
Downloads may hold several copies of the same file. Use the copy with the newest date, and discard older ones. Four blueprints already sitting in your `power` folder are **out of date** (they point at `units/energy/` instead of `units/power/`); overwrite them with the latest versions: `compact_solar_panel_mk2_bp`, `craft_solar_wing_mk1_bp`, `hull_solar_band_mk1_bp`, `fission_power_unit_mk1_bp`. Delete the stale `deployable_solar_wing_mk1_bp_DRAFT.json` in `power` (renamed to `craft_solar_wing_mk1`).

| Draft id | Blueprint file -> folder | Operational data file -> folder |
|---|---|---|
| `compact_solar_panel_mk2` | `compact_solar_panel_mk2_bp.json` -> power | `compact_solar_panel_mk2_data.json` -> power |
| `craft_solar_wing_mk1` | `craft_solar_wing_mk1_bp.json` -> power (**a live file exists; compare first**) | `craft_solar_wing_mk1_data.json` -> power |
| `hull_solar_band_mk1` (if kept) | `hull_solar_band_mk1_bp.json` -> power | `hull_solar_band_mk1_data.json` -> power |
| `fission_power_unit_mk1` | `fission_power_unit_mk1_bp.json` -> power | `fission_power_unit_mk1_data.json` -> power |
| `cryocooler_mk1` | `cryocooler_mk1_bp.json` -> thermal | `cryocooler_mk1_data.json` -> thermal |
| `deployable_radiator_array_mk1` | `deployable_radiator_array_mk1_bp.json` -> thermal | `deployable_radiator_array_mk1_data.json` -> thermal |
| `multi_purpose_cryogenic_storage_tank_mk2` | `..._tank_mk2_bp.json` -> storage | `..._tank_mk2_data.json` -> storage |
| `multi_purpose_cryogenic_storage_tank_mk3` | `..._tank_mk3_bp.json` -> storage | `..._tank_mk3_data.json` -> storage |
| Mk1 tank (already in place with `_DRAFT` names) | `multi_purpose_cryogenic_storage_bp.json` replaces the original | `multi_purpose_cryogenic_storage_data.json` replaces the original |
| `inflatable_pressure_tank` | `inflatable_pressure_tank_bp.json` -> storage (replaces live) | `inflatable_pressure_tank_data.json` -> storage |
| `inflatable_cryo_tank` (generic LOX or methane) | `inflatable_cryo_tank_bp.json` -> storage (replaces live) | `inflatable_cryo_tank_data.json` -> storage |
| `inflatable_hydrogen_tank` | `inflatable_hydrogen_tank_bp.json` -> storage | `inflatable_hydrogen_tank_data.json` -> storage |
| `heavy_lift_transport_harvester_venus` | - | `..._venus_data.json` -> craft operational data (replaces live) |
| `heavy_lift_transport_harvester_titan` | - | `..._titan_data.json` -> craft operational data (replaces live) |
| `heavy_lift_transport_prototype` | - | `..._prototype_data.json` -> craft operational data (replaces live; owner decision pending) |

Retire after the inflatable tanks are placed: `inflatable_gas_storage_bp.json` (replaced by the pressure tank). `inflatable_cryo_tank` is kept and updated. Do not place the `inflatable_lox_tank` or `inflatable_methane_tank` drafts if you still have them (superseded). Move them aside; do not delete.

Not drafted yet (separate work): Mk2 and Mk3 hull blueprint edits, `lox_tank_mk2/mk3`, `methane_tank_mk2/mk3`, a larger battery unit for the Venus fit.
