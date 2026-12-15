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

# Review and correct existing mining-unit data

> **Status note 2026-12-13 (Claude review): STILL OPEN.** No mining-unit files seen. Scope change: the satellite is now a dual-role GCC mining and communications satellite (Tracy, 2026-12-12). Needs the current mining-unit blueprint and operational data files.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Review existing assets first. Tracy must approve the correction plan before any JSON is changed or sent to Qwen.

## Objective

**Design authority:** [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)


Retain the existing mining units and correct their data where needed for the Mk1 satellite and related early-game uses. Avoid replacing existing units with newly invented equipment.

## Scope

1. Locate the existing mining-unit blueprints and operational-data records relevant to the Mk1 GCC-mining fit.
2. Verify their IDs, templates, materials, physical properties, connections, operating modes, inputs/outputs, throughput, power, heat, and limits from the actual records and consuming code.
3. Compare existing definitions with the intended GCC-mining role and the current Mk1 satellite platform constraints.
4. Identify which existing units can be reused as-is, which need data correction, and which limitations are genuinely runtime/code gaps.
5. Preserve existing IDs unless a documented conflict makes a change necessary. If an ID change is proposed, inventory every reference and obtain Tracy's approval before changing it.
6. Check BOM quantities against declared mass. Apply the [Material Data and Reference Pricing wiki conventions](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md) only where a price is required.
7. Record the required corrections as a small, explicit diff plan. Do not create replacement mining units merely to avoid correcting existing assets.

## Boundaries

- Keep and correct existing mining units; do not replace them without owner approval.
- Do not add the optional coprocessor/rig to the Mk1 fit.
- Rigs are optional EVE-style player modifications, not mandatory real-world hardware.
- Do not assume mining capability exists in runtime merely because a data record declares it.
- No code, schema, wiki, or unrelated JSON changes.

## Deliverable

A review report in `projects/galaxyGame/summaries/` listing existing mining units, verified capabilities, proposed corrections, references affected, BOM/mass and pricing findings, and a bounded follow-up diff plan.

## Acceptance criteria

- [ ] Existing mining units are inventoried before proposing changes.
- [ ] Existing IDs are preserved unless Tracy approves a justified change.
- [ ] Data-defined and runtime-implemented capabilities are distinguished.
- [ ] Mk1 fit compatibility is assessed without adding the coprocessor.
- [ ] No replacement architecture is introduced.
- [ ] No JSON is changed before Tracy approves the diff plan.

## Dependencies

**Coordinates with:** Mk1 GCC-mining and communications satellite data review.  
**Enables:** Finalization of the Mk1 mining fit.

## Progress / Resume

- **Done so far:** Owner decision recorded: retain and correct existing mining units.
- **Next step:** Inventory the existing mining-unit records and verify their actual runtime behavior.
- **Status:** Draft; not approved for dispatch.
