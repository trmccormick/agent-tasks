---
status: draft
resume: false
priority: MEDIUM
type: data
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-04
---

# Advanced-computer unit blueprint

> **Status note 2026-12-13 (Claude review): PARKED.** Depends on the advanced-computer operational-data review, which is parked (see that task). No work needed for the Prototype or Mk1 satellite.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** This is a follow-on data task. Tracy must approve the corrected operational data and the radiator work before this task is finalized for dispatch. JSON data only; no code changes.

## Objective

**Design authority:** [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Settlement Thermal Management](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/settlement_thermal_management.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)


Create or correct the advanced-computer unit blueprint to match the approved operational-data record, the adopted unit blueprint v1.4 template, and the intended Mk1 satellite installation.

## Scope

1. Inspect the actual `unit_blueprint_v1.4.json` template and relevant existing unit blueprints before drafting.
2. Confirm the advanced-computer ID and file naming conventions from the current data; do not invent or casually rename IDs.
3. Define the blueprint's physical properties, connection schema, materials, and template-compliance metadata using only fields supported by the actual template and examples.
4. Reconcile the blueprint's declared empty mass with its BOM material quantities. Material amounts must sum to the declared mass in the required units.
5. Use confirmed material IDs and material records. Apply the [Material Data and Reference Pricing wiki conventions](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md) only where the actual blueprint/template requires a price; do not duplicate price fields in operational data if the adopted v1.4 contract excludes them.
6. Ensure the blueprint is compatible with the approved advanced-computer operational data and the Mk1 fit. Keep the coprocessor out of the Mk1 fit.
7. Identify any runtime connection or installation limitation as a separate follow-up; do not change code here.

## Boundaries

- This task creates/corrects the blueprint only. The operational-data review is a separate prerequisite.
- Do not invent dimensions, mass, materials, ports, or connection types.
- Do not create a new computer design if the existing advanced-computer asset can be corrected.
- Do not modify templates, schemas, code, wiki pages, or unrelated JSON.
- Do not send the result to Qwen or treat it as approved until Tracy reviews it.

## Deliverable

A reviewed `advanced_computer_bp.json` in the separate JSON working copy, plus a concise review note in `projects/galaxyGame/summaries/` documenting template compliance, material/mass reconciliation, source evidence, and unresolved questions.

## Acceptance criteria

- [ ] The actual unit blueprint v1.4 template and comparable blueprints are inspected.
- [ ] Blueprint ID and filename follow existing conventions.
- [ ] Physical properties and connection schema are evidence-based.
- [ ] BOM material quantities reconcile to declared mass.
- [ ] The blueprint matches the approved operational-data record.
- [ ] Tracy reviews the file before any handoff.

## Dependencies

**Blocked by:** Approval of corrected advanced-computer operational data; radiator-panel work should confirm any shared thermal/interface assumptions before this blueprint is finalized.

## Progress / Resume

- **Done so far:** Blueprint identified by Claude as the next computer-data item after radiator work.
- **Next step:** Wait for the advanced-computer operational data and radiator pair to be reviewed and approved.
- **Status:** Draft; not approved for dispatch.
