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

# Review solar and thruster mounting-frame definitions

> **Status note 2026-12-13 (Claude review): SOLAR HALF DONE.** The solar item is now `solar_expansion_frame_mk1` (passive frame for four panels, 120 kg, installed by CAR-300) (VERIFIED, 2026-12-10). It replaces the rig concept and does not use the proposed id `solar_mounting_frame`. It lists only `compact_solar_panel_mk1` as compatible. Thruster mounting frame: no evidence seen; still open.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** Review and reference audit only until Tracy approves the proposed naming and any ID changes.

## Objective

**Design authority:** [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)


Correct the conceptual and data treatment of the existing solar and thruster items currently described as "expansion rigs." They are mounting frames, not optional EVE-style performance rigs. Determine the safest way to represent them in existing blueprint/operational-data conventions.

## Scope

1. Locate the current solar and thruster expansion-rig records, their templates, and all references in variants, recommended fits, inventory, build recipes, and code.
2. Verify what each item physically does and distinguish mounting/attachment function from optional performance modification.
3. Evaluate the proposed canonical IDs:
   - `solar_mounting_frame`
   - `thruster_mounting_frame`
4. Before recommending an ID change, inventory every reference and determine whether aliases or a compatibility transition are needed. Do not rename IDs solely to improve wording.
5. Confirm whether these items are represented as units, modules, rigs, components, or another existing category; reuse the established data model.
6. Separate the required mounting-frame definition from optional player-installed rigs. Do not treat the coprocessor as part of the Mk1 satellite fit.
7. Provide a bounded change plan for names, IDs, descriptions, references, and any required fit updates. No changes are made in this task.

## Boundaries

- Treat `solar_mounting_frame` and `thruster_mounting_frame` as proposed IDs until Tracy approves them.
- Do not change existing IDs or references in this review.
- Do not create a new equipment category or schema.
- Do not turn mounting frames into optional performance rigs.
- No code, JSON, schema, wiki, or unrelated file changes.

## Deliverable

A concise report in `projects/galaxyGame/summaries/` with source paths, current definitions, reference inventory, recommended category and naming, migration/compatibility risks, and an exact proposed diff plan.

## Acceptance criteria

- [ ] Current records and every relevant reference are identified.
- [ ] Mounting function is distinguished from optional rig modification.
- [ ] Proposed IDs are evaluated but not applied.
- [ ] Existing data categories and schemas are reused.
- [ ] No files are changed before Tracy approves the plan.

## Dependencies

**Coordinates with:** Mk1 GCC-mining and communications satellite data review.  
**Does not block:** HLT Prototype data review unless the prototype uses these specific mounting frames.

## Progress / Resume

- **Done so far:** Owner clarification recorded: solar and thruster "expansion rigs" are mounting frames; proposed canonical IDs are noted above.
- **Next step:** Audit existing records and references before recommending any rename.
- **Status:** Draft; not approved for dispatch.
