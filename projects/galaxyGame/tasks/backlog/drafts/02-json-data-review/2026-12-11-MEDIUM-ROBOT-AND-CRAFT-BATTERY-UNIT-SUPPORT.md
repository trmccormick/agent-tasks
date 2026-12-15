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

> **Status note 2026-12-13 (Claude review): JSON SIDE DONE, CODE OPEN.** The prerequisite "drafts not yet supplied" is met: `battery_pack_l_mk1`, `battery_pack_m_mk1`, `car300_battery_mk1`, `craft_battery_mk1` and `rh100_battery_mk1` blueprints exist in the `energy` folder (VERIFIED, listing 2026-12-13). `battery_pack_l_mk1` is 150 kWh (per the Prototype file). Hold the code review for the Rails 8 branch.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Tracy must review and approve before dispatch. This is a focused design/review task; it does not authorize implementation.

## Objective

Establish the minimum battery behavior required for the HLT Prototype demonstration using the owner-approved separate, installable battery-unit design.

**Owner-confirmed direction (2026-12-11):** a battery pack is its own generic unit, represented as an inventory item until installed/deployed. Consuming that inventory item creates a separate active unit record. The same pack concept can serve robots and craft. The pack owns its charge, charge/discharge limits, and service-life/condition information. Do not propose moving the robot's primary battery back into robot operational data.

The system lifecycle and current service/code discrepancies are documented in the GalaxyGame wiki: [Inventory Items and Active-Unit Lifecycle](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md). Treat that page as the durable architecture/evidence source; do not copy its service inventory into this task.

## Inputs and prerequisites

- Tracy's battery-pack blueprint/operational-data drafts and robot operational-data drafts are saved on the 2014 laptop and have **not yet been supplied in this task context**. When provided, inspect those exact files, record filenames/IDs/versions, and compare their fields with the active templates and code. Do not infer their contents from Claude's handoff.
- The HLT Prototype integrated Rake is not yet complete. Use existing Rake examples and integration specs as evidence for current lifecycle and execution conventions; do not treat the future HLT Rake as the only available test path.
- The current code snapshot contains separate robot, battery, satellite, inventory, fitting, and unit-assembly implementations. Verify the current working copy before making final claims.

## Required review

1. Trace existing examples and integration tests for the full inventory-item → active-unit → attached/deployed-unit lifecycle. Identify which service path each example actually exercises and whether it consumes inventory, loads operational data, and attaches/locates the resulting unit.
2. Verify how active robot records receive robot-specific behavior. The existence of `Units::Robot` is not sufficient if the chosen inventory/fitting path creates `Units::BaseUnit` records.
3. Trace installed battery-pack discovery and charge state for both robot and craft hosts. Determine whether the current host methods use the attached pack or still use embedded battery data/defaults.
4. Inspect the satellite-specific battery tick separately. Establish which behavior can be reused and which is specific to `satellite_battery`; do not treat it as a generic host contract.
5. Inspect the actual charging-port/charger path needed by the intended HLT demonstration. A port record or mission task name is not proof that energy is transferred.
6. Establish only the time/energy conversions required by the actual example tick interval (power in kW, stored energy in kWh, elapsed hours). Do not propose a global simulation-clock rewrite without evidence.
7. Review pack cycle-life, cycles-used, condition/wear and damage fields against actual readers/writers. Identify what is required for the demonstrator and what can be deferred.
8. Produce a bounded implementation sequence and focused acceptance plan using existing RSpec/integration/Rake conventions. A successful path must show inventory quantity consumed, correct active pack/robot records attached, charge changes within limits, and observable robot/craft behavior.

## Boundaries

- Research and design only. Do not edit application code, JSON, blueprints, templates, wiki pages, or mission files in this task.
- Do not reopen the owner-approved separate-battery-unit design.
- Do not redesign robot mobility, mission behavior, craft generation, the whole power grid, or the global simulation clock.
- Do not assume every craft needs a battery; establish which HLT demonstration entities require it.
- Do not invent values for the local pack drafts before inspecting them.
- Do not create another inventory/deployment service. Recommend reuse or repair of an existing path only after tracing callers and examples.
- No implementation, data migration, task promotion, or dispatch is authorized by this draft.

## Acceptance criteria

- Existing item-to-active-unit examples and tests are identified, with their exact service paths and limitations.
- The local pack/robot files (when supplied) are inventoried and compared against actual code readers, writers, defaults, and validators.
- Robot and craft hosts are traced to the installed battery unit; embedded defaults and satellite-specific behavior are explicitly accounted for.
- Charging behavior and time/energy conversions are evidenced, not inferred from names or numeric fields.
- The report separates demonstrator blockers from unrelated defects and proposes a minimal, testable implementation order.
- Deliver the focused findings in `projects/galaxyGame/summaries/`; link to the wiki for lifecycle/service architecture rather than duplicating it here.

## Related work — keep separate unless evidence proves consolidation is useful

- GalaxyGame wiki: [Inventory Items and Active-Unit Lifecycle](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md).
- [UnitModuleAssemblyService inventory-seeding and storage-fixture diagnosis](../validation-support/2026-12-06-MEDIUM-TEST-FIX-UNIT-MODULE-ASSEMBLY-INVENTORY-SETUP.md) — separate test-fixture/assembly-spec issue; verify its status before relying on that spec.
- [HLT Prototype ID rename/code touchpoints](2026-12-11-MEDIUM-HLT-PROTOTYPE-ID-RENAMES-CODE-TOUCHPOINTS.md) — identifier and component-category code references; coordinate but do not duplicate.
- [HLT Prototype manifest and craft-fit review](2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md) — payload/fit scope, not battery runtime.
- Historical GCC satellite investigation: `projects/galaxyGame/tasks/completed/2026-09/2026-09-03-MEDIUM-RESEARCH-GCC-SAT-POWER-BATTERY-DISCREPANCY.md` — retain as satellite-specific evidence; do not reopen its test-only conclusions without new evidence.
