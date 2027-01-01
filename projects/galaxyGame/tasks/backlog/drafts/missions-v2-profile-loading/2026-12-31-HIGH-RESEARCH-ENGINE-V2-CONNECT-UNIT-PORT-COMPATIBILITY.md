---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-31
---

# Research EngineV2 connect_units port compatibility

**Status:** Draft — read-only source/data/spec reconciliation. Not approved for promotion or dispatch.

## Objective

Determine whether the current EngineV2 `connect_units` effect can correctly resolve and consume the actual ports declared by current unit blueprints, especially external mounting slots and typed utility interfaces. Establish whether the port labels in task effects are merely descriptive or should select/validate a specific port. Do not implement a port-system redesign.

## Current source evidence

GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306`:

- `TaskExecutionEngineV2#connect_units_from_effect` reads `port1` and `port2` as descriptive labels and does not match them to blueprint port definitions.
- `determine_port_category` recognizes only propulsion, rig, and storage unit types; all other units default to `internal_unit_ports`.
- `check_and_decrement_port` delegates to `Lookup::LegacyPortAdapter`. For v1.9 `connection_schema`, it maps both `internal_unit_ports` and `external_unit_ports` to the count of `mounting_slots`; utility and storage categories are mapped separately.
- The adapter projects v1.9 `mounting_slots`, `utility_ports`, and `storage_bays` into a legacy count hash. This is a compatibility projection, not proof that the correct physical port was selected.
- The old December 23 report identified radiator/fission blueprints with external-only ports and a `heat_rejection` label. Those exact local blueprint files were not present in the tracked current `develop` tree, so their current schema must be verified from the actual in-scope data.
- Current `execute_effect` handlers include `deploy_unit`, `connect_units`, `construct_structure`, `set_unit_state`, `set_settlement_state`, `check_unit_state`, `transfer_resource`, `manufacture`, `advance_deployment_stages`, `request_import`, and `register_to_bus`. Historical task actions such as `release_satellite`, `install_module`, `survey_area`, and `work_area` are not handled by the current dispatcher. Do not add handlers in this research task.

These are source observations, not runtime reproduction or an approved port contract.

## Required investigation

1. Read the canonical port-connection wiki/ADR, the current Mission V2 authoring-schema report, and the missions-v2-profile-loading workstream README.
2. Inspect the exact current local blueprint files for the units used by in-scope mission task definitions, especially radiator, fission/power, hub, storage, and robot units. Record exact file paths and whether each is tracked, ignored, or untracked. If those files are unavailable, stop before drawing data-specific conclusions.
3. For each selected `connect_units` task effect, trace unit identifiers, `port1`/`port2` labels, unit types, blueprint port definitions, and the code's category-selection/consumption path.
4. Compare legacy flat port counts, pre-v1.9 typed ports, and v1.9 `connection_schema` behavior. Determine whether the current adapter preserves enough information to distinguish internal/external mounting slots and specific utility types such as heat rejection, gas, power, and data.
5. Verify whether the task effect's port labels are intended to be descriptive only or must identify a real compatible port. Use the approved wiki/ADR; if it is ambiguous, record the exact owner decision and stop.
6. Inspect focused specs for `connect_units`, port capacity, category selection, duplicate connections, and persisted connection metadata. State exactly what is covered; do not run tests.
7. Check whether the selected mission data actually uses unsupported actions (`release_satellite`, `install_module`, `survey_area`, `work_area`, or other actions). Distinguish current required scope from historical proposals. Do not create effect handlers.
8. Recommend the smallest correction/test boundary only if the current approved contract and actual mission data establish a concrete defect.

## Scope and exclusions

- Read-only source, wiki/ADR, task, blueprint/operational-data, and spec inspection.
- Do not run RSpec, Rake, seeds, migrations, database operations, or mission simulations.
- Do not modify EngineV2, adapters, specs, task JSON, blueprints, operational data, wiki, or task lifecycle state.
- Do not create new effect handlers or redesign the entire connection/port system.
- Do not infer port compatibility from labels, names, or missing local files.
- If the current port contract or required local blueprints are unavailable, report the evidence gap and stop.

## Required report

Save a dated report under `projects/galaxyGame/summaries/` with exact branch/revision, selected task/blueprint files, port schema table, effect-to-port resolution trace, current spec coverage, unsupported-action inventory for selected mission data, VERIFIED/REPORTED/UNRESOLVED classifications, and the smallest justified follow-up.

## Acceptance criteria

- [ ] Actual task effects and referenced blueprint port schemas are traced using the same local data.
- [ ] Internal/external mounting slots and utility/storage ports are distinguished according to the approved contract.
- [ ] The meaning of `port1`/`port2` labels is established or the owner decision is recorded.
- [ ] Current tests and untested behaviors are identified precisely.
- [ ] Unsupported actions are listed only when used by in-scope task data.
- [ ] No code, spec, data, wiki, or runtime changes occur.

## Dependencies

Read `missions-v2-profile-loading/README.md`, `2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md`, and the current port-connection wiki/ADR. Coordinate with the V2 profile-data inventory task; do not duplicate its full local mission-data inventory.

This draft does not authorize implementation or dispatch.
