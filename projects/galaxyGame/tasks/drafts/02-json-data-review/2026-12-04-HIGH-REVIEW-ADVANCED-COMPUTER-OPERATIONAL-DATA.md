---
status: draft
resume: false
priority: HIGH
type: data
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-04
---

# Review corrected advanced-computer operational data

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** This is a review task for Tracy and the data-design agent. Do not send changes to Qwen until Tracy approves the reviewed data. JSON data only; no code changes.

## Objective

**Design authority:** [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Settlement Thermal Management](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/settlement_thermal_management.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)


Review the existing corrected `advanced_computer_data.json` draft against the adopted unit operational-data v1.4 template, the Mk1 satellite requirements, and the available source evidence. Decide whether the draft is accurate and ready to become the approved operational-data record.

## Starting state

- Claude reports that a corrected `advanced_computer_data.json` draft exists in the separate JSON working copy.
- Tracy has not yet confirmed that the corrected draft is approved or saved as the authoritative working file.
- The computer is reported to produce 35 kW of heat. Treat this as **REPORTED** until its source and interpretation are checked.
- The radiator task is intended to use the computer's verified heat output as an input.

## Scope

1. Locate and review the current corrected `advanced_computer_data.json` draft supplied by Tracy; do not assume a repository copy is authoritative.
2. Validate its structure against the actual adopted `unit_operational_data_v1.4.json` template. Preserve the template's exact field names and conventions.
3. Compare each material operational value with its cited source or project evidence. Mark facts **VERIFIED** or **REPORTED**; leave unsupported values blank rather than estimating.
4. Confirm the computer's intended role and capabilities in the Mk1 satellite fit. The coprocessor/rig is not part of the Mk1 fit.
5. Verify the reported 35 kW heat output, what the value represents, and whether it is per computer or otherwise qualified. Do not let an unresolved computer count or fit assumption silently alter the per-unit value.
6. Apply the agreed pricing hierarchy where the operational-data template calls for a price:
   - researched real-world/catalog price first;
   - blueprint material/BOM rollup second, using priced materials;
   - mass plus transport-cost estimate as fallback.
   Use 2024 as the baseline price year for researched real-world prices. Record source and year; do not invent a catalog price.
7. Check consistency with the current material pricing conventions, including `price_year` and `price_source` where required by the adopted material template.
8. Record unresolved fields, source gaps, and any follow-up needed before approval.

## Boundaries

- Review the existing draft; do not silently replace it or create a new computer design.
- Do not create the computer blueprint in this task; that is a separate follow-on task after the operational data is approved.
- Do not add the coprocessor to the Mk1 fit.
- Do not edit code, wiki pages, schemas, or unrelated JSON records.
- Do not send anything to Qwen or make repository changes before Tracy has reviewed the findings and approved the data.

## Deliverable

A review note in `projects/galaxyGame/summaries/` containing:
- template-compliance findings;
- a field-by-field review of the corrected operational data;
- verified/reported status and source for each consequential value;
- confirmed heat-output interpretation for radiator sizing;
- pricing method and source gaps;
- a clear recommendation: approve, revise, or hold, with exact corrections listed.

## Acceptance criteria

- [ ] The actual corrected draft and adopted v1.4 template are both inspected.
- [ ] No field names or values are guessed.
- [ ] The 35 kW heat-output claim is verified or explicitly left reported/unresolved.
- [ ] Pricing follows catalog → BOM → mass/transport fallback.
- [ ] The coprocessor is excluded from the Mk1 fit.
- [ ] Tracy receives the review before any implementation handoff.

## Dependencies

**Enables:** Radiator-panel review and advanced-computer blueprint task.  
**Coordinates with:** Mk1 GCC-mining and communications satellite data review.

## Progress / Resume

- **Done so far:** Corrected operational-data draft reported by Claude; owner approval remains outstanding.
- **Next step:** Locate the current draft and review it against the actual v1.4 template and source evidence.
- **Status:** Draft; not approved for dispatch.
