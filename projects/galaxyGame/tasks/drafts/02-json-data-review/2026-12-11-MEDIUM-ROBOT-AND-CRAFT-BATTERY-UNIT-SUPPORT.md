---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-11
---

# Installed battery-unit support for robots and craft

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Tracy must review and approve before dispatch. This work is a prerequisite to proving the Phase 03 HLT Prototype robot and craft power behavior in the demonstration Rake.

## Objective

**Owner-approved design direction (2026-12-11):** batteries are separate, generic, installable units. The same battery-unit concept applies to robots and craft; packs carry charge, charge/discharge limits, service-life and condition/wear information. Do not reopen this decision or propose embedding a robot's primary battery back into its operational-data record.

The new local battery-pack and robot operational-data drafts are on Tracy's 2014 laptop and are not stored in this repository. Review those exact files when Tracy supplies them. Compare identifiers, `unit_type`, operational-data layout, capacity, charge/discharge rates, cycle-life/wear fields and blueprint references against the current code and templates. Do not infer their contents from Claude's handoff.

Establish the smallest coherent runtime contract and implementation/test plan that lets the Phase 03 demonstration Rake create the intended robots and craft, attach their battery units, consume and replenish charge correctly, and report observable state. Keep the scope tied to that demonstration; defer general power-grid redesign and unrelated simulation cleanup.

## Existing findings to verify against the current working copy

Claude's 2026-12-11 review reported these as source-inspection findings, not runtime-proven behavior:

1. **Robot battery state is embedded today.** `Units::Robot` includes `BatteryManagement`. The concern reads `operational_data['battery']` (`capacity`, `current_charge`, `drain_rate`) and its `after_initialize` callback creates a default 100-capacity / 100-charge battery block for new records when absent. This default can mask missing installed equipment. The installed battery unit must become the robot's source of battery state.
2. **A battery unit class exists, but there is no common host contract.** `Units::Battery` also includes `BatteryManagement`; it supplies fallback charge/discharge rates of 50 kW / 75 kW. Null rates invoke defaults, not zero. Confirm how the supplied pack records map to these fields.
3. **Robot activity is stub-like.** `Units::Robot#move_to` and `#scan_area` call `consume_battery` on the robot itself with fixed amounts (5 and 3). `battery_drain` returns fixed values for `wheels` and `legs`, and 1.0 for other strings. `RechargeBehavior` reads the robot's own battery methods and uses a placeholder `recharge_battery(25)`. Establish which methods the Phase 03 Rake actually invokes.
4. **Mobility data placement needs reconciliation.** Robot validation requires top-level `operational_data['mobility_type']`; it does not read `physical_properties.mobility_type`. Claude reported inconsistent placement/values in local CAR-300 and SMR-500 drafts. Verify against the supplied files and Phase 03 robot records; do not invent drain coefficients or silently rename owner-approved concepts.
5. **Satellite battery handling is hardcoded.** `Craft::Satellite::BaseSatellite#process_tick` finds the first attached unit with `unit_type == 'satellite_battery'` and directly reads/writes its `operational_data['battery']`. It does not use a common battery-host interface or aggregate multiple packs.
6. **Robot and craft processing paths differ.** `Craft::BaseCraft#process_tick` calls `process_tick` on attached units that implement it. `GameService#advance_by_days` processes settlement units with `consume_resources`, docked/free craft through craft `process_tick`, then settlement shared services. In the inspected `BaseSettlement#manage_robot_services`, robots are selected and logged; that alone does not advance robot tasks or battery drain. `GameSimulation#process_units` is commented-out future code, while `app/models/game.rb` has a separate `process_units` method. Trace the actual Rake boot/call chain; do not assume either method is active.
7. **Time and energy units are underspecified.** The game service receives elapsed game days; manufacturing converts days to hours using `* 24`. Battery methods accept untyped numeric amounts; satellite code adds/subtracts power values directly from charge; `Units::Battery#apply_self_discharge` accepts hours but is marked untested. Establish the demonstration's conversion boundary (kW power, kWh stored energy, elapsed hours from the simulation step) without proposing a global clock rewrite unless required.
8. **Lifecycle fields are not proven active.** Cycle-life, cycles-used, condition/wear and damage fields are part of the new data direction, but runtime readers/writers and update behavior remain unverified.

## Scope

1. Inspect the supplied local battery-pack and robot operational-data files, blueprints and relevant templates. Record exact filenames, IDs and versions; distinguish saved drafts from proposals.
2. Independently verify or correct findings 1–8 in the current GalaxyGame working copy. Record exact paths/methods. Mark source inspection separately from runtime-tested behavior.
3. Trace the Phase 03 HLT Prototype Rake entrypoint and actual creation, attachment, task-execution, power and reporting paths for CAR-300, SMR-500, RH-100 and the Prototype craft. Identify which entities need battery support for the intended demonstration and where packs are installed.
4. Define a minimal shared battery-unit contract for robot/craft hosts: discover attached packs through existing associations/lookups; determine whether one or multiple packs are needed; read capacity/current charge from installed packs; enforce charge/discharge limits and valid bounds; preserve pack identity and lifecycle fields; expose consistent status to host behavior and the Rake. Reuse existing patterns; do not invent a new schema unnecessarily.
5. Trace the generic charging-port module and hub interaction only as needed by the demonstration. Determine whether code actually connects a robot/craft to a charger and transfers energy; a port record alone is not proof of charging.
6. Establish the time/energy calculation for the actual demonstration tick interval. Provide worked examples using supplied pack values; do not invent values if the files are not supplied.
7. Propose a bounded implementation sequence and focused RSpec/integration/Rake acceptance plan. Separate robot host integration, craft host integration, charger interaction and time-step correction where practical.

## Boundaries

- Research and design only. Do not edit application code, JSON, blueprints, templates, wiki pages or mission files.
- Do not change the owner-approved separate-battery-unit design.
- Do not redesign robot mobility, mission behavior, craft power generation, the whole power grid or the global simulation clock.
- Do not assume every craft needs battery support; identify the Phase 03 requirements.
- Do not use a hardcoded `satellite_battery` check as the generic solution.
- Do not silently preserve the embedded 100-capacity default when the demonstration requires an installed battery. Recommend explicit missing-battery behavior for owner approval.
- Keep code findings distinct from local JSON/template findings and runtime test results.
- No implementation, data migration, task promotion or dispatch is authorized by this draft.

## Acceptance criteria

- Supplied local pack/robot files are inventoried and compared with actual code readers, writers, defaults and validators.
- Claude's findings 1–8 are each confirmed, corrected or marked unknown with exact code paths and evidence type.
- The active Phase 03 Rake call chain is documented, including robot creation, battery installation, task execution, craft processing, charging and observable output.
- The shared battery-unit contract is concrete enough to implement without reopening the owner-approved design.
- The implementation proposal includes tests for missing battery, pack discovery, charge/discharge limits, multiple-pack behavior if required, lifecycle handling, charging transfer and time conversion.
- The report identifies what must be implemented before the demonstration Rake can prove the intended behavior, what can be deferred, and what constitutes a successful run.
- Deliver the evidence-based report and implementation proposal in `projects/galaxyGame/summaries/`.

## Related

- Local owner files to inspect when supplied: battery-pack M/L Mk1 operational data and blueprints; `satellite_battery_mk1`; CAR-300 data v1.3; SMR-500 data v1.2; RH-100 data v1.4; associated robot/unit templates. Confirm exact saved filenames and versions from the files.
- Code starting points:
  - `galaxy_game/app/models/concerns/battery_management.rb`
  - `galaxy_game/app/models/concerns/recharge_behavior.rb`
  - `galaxy_game/app/models/units/robot.rb`
  - `galaxy_game/app/models/units/battery.rb`
  - `galaxy_game/app/models/craft/base_craft.rb`
  - `galaxy_game/app/models/craft/satellite/base_satellite.rb`
  - `galaxy_game/app/services/game_service.rb`
  - `galaxy_game/app/models/settlement/base_settlement.rb`
- Related handoff: `projects/galaxyGame/NEEDS_REVIEW.md`, 2026-12-11 entry “HLT Prototype power, batteries, robots and template alignment”.
