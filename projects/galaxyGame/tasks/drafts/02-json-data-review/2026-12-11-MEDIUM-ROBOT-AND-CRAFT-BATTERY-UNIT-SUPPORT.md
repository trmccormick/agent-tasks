---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-11
---

# Robots and crafts use installed battery units

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Tracy must review and approve before dispatch. Must be resolved before the Phase 03 robots (CAR-300, SMR-500, RH-100) are run.

## Objective

Owner decision (2026-12-11): batteries are always separate, generic units (wear, damage, swappable), as on the satellite. The JSON data for the Phase 03 robots now follows this. The code does not. Make robots and crafts use installed battery units, or decide a different standard.

## Findings (read only, not run; claude review session 2026-12-11)

1. `Units::Robot` includes `BatteryManagement` and `RechargeBehavior`; the battery is read from the robot's own `operational_data['battery']` (`capacity`, `current_charge`). A robot has no way to find an installed battery unit.
2. `BatteryManagement#initialize_battery_data` creates a default battery (capacity 100, charge 100) when a new robot has no `battery` block. The new data sets `capacity` 0 to avoid this.
3. `Units::Robot` requires `operational_data['mobility_type']` at the top level and refuses creation without it. Only 6 of 14 robot data files had it; the CAR-300 draft had it under `physical_properties`. `battery_drain` only knows `wheels` (2.0) and `legs` (3.0); `wheeled`, `gantry` and `thrusters` fall to 1.0.
4. `Craft::Satellite::BaseSatellite#process_tick` finds a battery with `unit_type == 'satellite_battery'`. New generic packs use other ids and `unit_type` values. No other craft class was seen reading a battery unit (Prototype, RH-100 are unverified).
5. Satellite `process_tick` adds the power balance (kW) straight to the battery charge with no time factor, while `GameService.advance_by_days` passes days (jobs convert to hours with `* 24`).
6. `Units::Battery` falls back to 50 kW charge and 75 kW discharge when the data has no rates. The new packs set them to null. The HLT Prototype's 130 kW exceeds the default.
7. `process_units` in `GameSimulation` is commented out; units tick only through their craft or settlement.

## Scope

1. Confirm 1-7 above in the correct local workspace.
2. Design (no schema invention): how a robot or craft finds and uses its installed battery units (sum of capacities, wear), reusing `BatteryManagement` data keys (`capacity`, `current_charge`, plus proposed `cycle_life`, `cycles_used`, `condition`).
3. Decide how cycles, damage and condition change, and how `RechargeBehavior` and the generic charging port interact.
4. Decide the time unit for power and battery ticks (kW versus kWh, days versus hours) for the day-stepped loop.
5. Propose the change list, with tests, for owner approval.

## Boundaries

- Research and design only until approved. Do not edit JSON, code or wiki in this task.
- Use existing lookup, inventory and unit patterns. Real-world hours and kW stay in the data.

## Acceptance criteria

- Each finding is confirmed, corrected or marked unknown with file paths.
- A proposed design and change list is delivered in `projects/galaxyGame/summaries/`.
- The robots can be created and run with batteries as units, or the owner picks another standard.

## Related

- Data: `battery_pack_m_mk1`, `battery_pack_l_mk1`, `satellite_battery_mk1`; CAR-300 data v1.3, SMR-500 data v1.2, RH-100 data v1.4 (drafts, 2026-12-10 and 2026-12-11).
- NEEDS_REVIEW update pending.
