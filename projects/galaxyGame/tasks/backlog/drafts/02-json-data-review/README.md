# JSON Materials and Active-Unit Blueprint Build Review

> **Status note 2026-12-13 (Claude review): STALE.** The 8-item sequence predates the dual-role satellite, the basic computer and the `thermal` folder. Rewrite after the tasks above are sorted.

**Priority:** Required blueprint foundation before the prototype Rake; work proceeds when selected by the owner, without overloading or conflicting with SPEC-04/StarSim  
**Status:** Draft task organization; individual work items require Tracy's approval before dispatch

This workstream covers the materials, blueprints, variants, operational data, and runtime build/installation path needed by the HLT Prototype demonstration and the new smaller Mk1 GCC-mining/communications satellite. It must account for the current Claude JSON session rather than restarting already completed work.

The JSON data directory is gitignored and lives in the local working environment. A GitHub task or code review cannot verify those local JSON records; the agent performing a task must inspect the actual current working copy and templates supplied by Tracy.

## Design authority and shared constraints

The active GalaxyGame wiki is authoritative for design intent and shared conventions. Keep this README as a workstream index; individual tasks should contain only their asset-specific inspection steps, dependencies, and acceptance criteria.

- [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) — equipment data, recommended fits, BOMs, and build conventions.
- [Inventory Items and Active-Unit Lifecycle](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md) — inventory consumption, active-unit creation, installation, and runtime boundaries.
- [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md) — material template direction, provenance, reference-price hierarchy, 2024 baseline where possible, and BOM/mass consistency.
- [HLT Prototype Demonstration](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md) — prototype-only scope, latest Claude working manifest artifact v2.3 (confirm active local copy), separate Solar Expansion Rig/panel items, mass/dimension fit review, and deferred robot-data issues.
- [Small Satellite Platforms](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/small_satellite_platforms.md) — small Mk1 GCC-mining/communications platform and alternate configurations.
- [Propulsion Classes & Heavy-Tug Economy](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/propulsion_and_heavy_tug_economy.md) — operational HLT family and later Mk roles.

Task-level guardrails:
- The JSON data directory is gitignored and lives in the local working environment. A GitHub task or code review cannot verify those local JSON records; inspect the actual current working copy and templates supplied by Tracy.
- Treat existing JSON and draft files as evidence to review, not automatically approved specifications.
- Do not edit code, wiki, templates, or JSON unless a task explicitly authorizes a reviewed change. No Qwen handoff before Tracy reviews and approves the relevant diff/status.

## Draft task sequence

These are separate, bounded work items. They are not a dispatch queue. The
owner selects which item proceeds according to deployment needs. Agent
availability alone does not authorize starting another item or parallelizing
the work. The current Grok/Qwen equipment-naming pass may finish as an already
selected assignment; do not overlap its edits. Dependent manifest and mission
references are reconciled only after the relevant names and blueprints settle.

1. **Review corrected advanced-computer operational data** — inspect the existing draft against the adopted unit operational-data v1.4 template, verify the reported 35 kW heat output and its meaning, and obtain Tracy's approval.
2. **Mk1 radiator-panel blueprint and operational data** — one task covering both `radiator_panel_bp.json` and `radiator_panel_data.json`. Review Claude's existing drafts, confirm the computer heat requirement and aluminum-alloy material ID, reconcile BOM mass, and apply the agreed pricing hierarchy.
3. **Advanced-computer unit blueprint** — create/correct the blueprint after the operational-data record is approved, using the unit blueprint v1.4 template and a mass-consistent BOM.
4. **Review and correct existing mining-unit data** — retain the current units and IDs unless a verified conflict justifies a proposed change; check the Mk1 fit and runtime behavior.
5. **Review solar and thruster mounting-frame definitions** — audit current records and all references; evaluate the proposed IDs without applying renames in the review task.
6. **Shared materials, equipment, and build-data review** — consolidate only the common conventions and runtime paths needed by the above work. Do not repeat asset-specific reviews already covered by the focused tasks.
7. **HLT Prototype equipment manifest and craft-fit review** — establish the intended Phase 03 payload, reconcile inventory IDs after the equipment naming pass, verify the four separate `solar_panel_mk1` entries in the current `hlt_prototype_manifest_v2.json` working artifact, and assess item mass, packed dimensions, payload capacity, cargo envelope, and mounting/port fit. Confirm the owner-approved singular `retractable_landing_leg` ×3 craft hardware separately. Record robot-data conflicts as deferred follow-up; do not redesign robots, batteries, or power systems.
8. **Mk1 GCC-mining and communications satellite data review** — integrate the approved computer, radiator, mining-unit, mounting-frame, power, communications, and platform data into the small reusable Mk1 platform and its primary/alternate fits.

The numbered items above capture known asset dependencies and review candidates; they are not a standing dispatch order. The advanced-computer operational-data review, radiator, computer blueprint, mining-unit, mounting-frame, satellite, and manifest items are selected only when the owner determines they are needed next for the deployment. Their technical dependencies still apply, but the list does not authorize starting them automatically or in parallel.

## Deployment dependency and handoff

The HLT Prototype Rake test is gated on the required hardware blueprints and
operational data being complete and reconciled with the manifest. A manifest
entry or task affinity does not substitute for a real blueprint. Grok and Qwen
are currently coordinating the equipment naming pass; do not overlap their
active edits. After the naming decisions settle, reconcile all affected
inventory IDs and references. Once the required blueprints are ready, Phase 03
can proceed to the integrated Rake test.

The prototype Rake does **not** require the AI Manager. It is a controlled
validation harness for the current mission profile and real game entities.
AI Manager work is deferred until a later deployment requirement needs
autonomous selection, scoring, or management of buildout options.

This workstream must remain coordinated with SPEC-04/StarSim and must not
compete for the same agent capacity. The owner decides whether and when a
separate blueprint item is advanced. Agent availability changes scheduling
only when the owner explicitly directs it; it does not independently change
the work order or authorize additional concurrent tasks.

## Workstream boundaries

- **02 JSON data review:** materials, item definitions, blueprints, variants, operational data, equipment fit recipes, and the evidence-based requirements for runtime changes.
- **03 HLT Prototype Launch:** integrated mission profile, deployment sequence, and Rake mission test. It consumes reviewed hardware/data and the Phase 02 manifest/fit assessment; it does not repeat the same asset audits.
- Do not pull operational HLT Mk1/Luna buildup, Venus Mk2 harvesting, or Titan Mk3 harvesting into the HLT Prototype mission.
- Do not expand into general settlement aggregation or thermal-management research unless a demonstrated requirement makes it necessary.
- The HLT Prototype manifest/fit task is limited to selecting the intended equipment and checking mass/dimensions/physical fit. Robot, battery, power, thermal, and runtime corrections are separate later work.

## Reuse existing item, inventory, and aggregate-data patterns

- Materials, gases, fuels, components, and finished products are inventory items resolved through existing lookup services. Storage equipment provides capacity and compatibility; stored contents remain ordinary inventory items.
- Repeated physical elements use aggregate quantities where supported, not one live record per physical component.
- Prefer existing blueprint, variant, operational-data, lookup, build, and assembly patterns. Do not introduce bespoke schema or simulation architecture merely to represent an item or fit.
- A draft JSON record is not an approved design merely because it has been written.

## Robot blueprint review references

- [CAR-300 physical-property discrepancy — reference for Claude](./REFERENCE-CAR300-PHYSICAL-PROPERTY-MISMATCH-FOR-ROBOT-BLUEPRINT-REVIEW.md) preserves the historical blueprint/operational-data mismatch and the December 9 handoff context. It is reference-only, not a dispatchable task. Claude should consult it during the already-planned CAR-300 / SMR-500 blueprint review, inspect the current local JSON, and determine whether the operational-data physical-properties block is stale duplication. Do not create a parallel task or assume the historical values are authoritative.

## Current Claude session state

Claude reports that `radiator_panel_bp.json` and `radiator_panel_data.json` have been created in a separate working copy. The corrected `advanced_computer_data.json` was delivered in chat but the session transcript explicitly says it was not saved on Tracy's side; its original file was not changed. Establish whether Tracy saved the proposed draft before reviewing it. The local JSON files are not in this task repository; verify their actual contents from the files Tracy supplies.


## Proposed unit operational-data template v1.5

Claude's proposed `unit_operational_data_v1.5.json` is a proposal, not an approved template or evidence that local unit files have been migrated. The intended common pattern is inputs + power → heat + outputs; v1.5 proposes optional operational, thermal, power-generation, physical-property, performance, battery, and real-world-basis fields. It retains `resource_management` as a legacy location because current code reportedly still reads the mining path; moving data to `input_resources` and `output_resources` is deferred until code support exists.

**Phase 02 JSON review responsibility:** compare v1.5 with v1.4 and the actual operational-data records; identify new/changed fields, their intended semantics, current code readers/writers/validators, and any compatibility gaps. Produce a field-to-code support assessment rather than assuming template presence means runtime support. Establish whether existing v1.4 records remain supported, need migration, or are intended for deprecation.

**Code responsibility:** any required loader, validator, writer, or runtime changes become separate bounded draft code tasks based on the Phase 02 findings. Do not implement those changes in the JSON-only review. Do not approve/adopt v1.5 until its required code support and existing-version compatibility are verified. This review is separate from the HLT manifest mass/dimension task.
