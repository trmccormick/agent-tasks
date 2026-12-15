---
status: draft
resume: false
priority: HIGH
type: data
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-05
---

# Review corrected advanced-computer operational data

> **Status note 2026-12-13 (Claude review): PARKED.** The Mk1 satellite now uses `basic_computer_mk1` (3.4 kW) with `radiator_panel_mk1`, whose description says it was resized from the 35 kW draft sized for `advanced_computer` (VERIFIED, radiator blueprint). The advanced computer is no longer on the Prototype or Mk1 satellite path. Keep as reference for a later, larger computer. Not dispatchable until the owner needs it again.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** This is an owner-review task for Tracy and the data-design agent. Do not send changes to Qwen until Tracy approves the reviewed data. JSON data only; no code changes.

## Objective

**Design authority:** [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Settlement Thermal Management](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/settlement_thermal_management.md) · [Small Satellite Platforms](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/small_satellite_platforms.md)

Review the chat-delivered proposed correction to `advanced_computer_data.json`, reconcile it with the actual adopted unit operational-data v1.4 template and source files, and obtain Tracy's approval before treating it as the authoritative record.

## Starting state — important distinction

- **REPORTED from the Claude session transcript:** Claude drafted a corrected `advanced_computer_data.json` in chat and delivered it, but Tracy had not confirmed saving it. The transcript explicitly says it was not saved on Tracy's side and the original file was not changed.
- An earlier attached operational-data file reportedly listed `power_consumption_kw: 35` (active) and `heat_generation_kw: 12`. This is the discrepancy the correction addresses; do not mistake the original 12 kW heat entry for an approved value.
- **Proposed correction, not yet approved:** set computer heat generation to 35 kW, equal to its 35 kW active electrical draw; set mass to 130.2 kg (calculated from the cited M60S mass-per-kW ratio); set volume to 0.09 m³ (calculated from the supplied 0.6 × 0.5 × 0.3 m dimensions); and add a hash-rate value of 1,892 TH/s (calculated from the M60S reference).
- The proposed draft reportedly left `gcc_per_hour: 4.5` and `mining_power: 100` unchanged because no defensible real-world basis had been established.
- The corrected draft's metadata version reportedly remained 1.3 because the exact adopted v1.4 template was not available to Claude at drafting time.
- The Mk1 fit excludes `gpu_coprocessor_rig`. Do not include its 15 kW draw or heat in the Mk1 radiator requirement.
- The proposed 35 kW heat figure is a per-computer proposed correction based on the computer's reported 35 kW active draw. Confirm the actual operational record, code field names, and intended operating mode before using it as a radiator design input.

## Scope

1. Locate the original `advanced_computer_data.json`, the chat-delivered proposed correction (if Tracy saved it), and the actual adopted `unit_operational_data_v1.4.json` template. If the proposed draft was not saved, ask Tracy to provide it or explicitly authorize reconstruction from the transcript; do not silently recreate it.
2. Validate the proposed record against the actual template, preserving exact field names, required blocks, metadata versioning, and changelog conventions. Do not assume that a v1.3 metadata value is compliant with v1.4.
3. Compare each changed field with its source:
   - active electrical draw and heat generation;
   - mass scaling from the cited Whatsminer M60S reference;
   - volume calculation from the supplied dimensions;
   - hash-rate scaling from the cited M60S reference;
   - unchanged GCC/hour and mining-power values.
4. Check whether the code consumes the relevant field names, especially `heat_generation_kw` and `power_consumption_kw`. Report code evidence only; do not change code.
5. Confirm that the computer is the intended real-hardware processing/mining unit in the small Mk1 satellite fit. The optional EVE-inspired coprocessor rig is not part of that fit.
6. Check the v1.4 template's actual cost/provenance conventions. Do not assume the transcript's discussion of removing `base_cost_eap` and `usd_import_fee` is correct without comparing the current template and wiki.
7. Record unresolved fields, source gaps, and follow-up needed before approval.

## Boundaries

- Review the existing original and proposed correction; do not silently replace either or create a new computer design.
- Do not create the computer blueprint in this task; that is a separate follow-on task after operational data is approved.
- Do not add the coprocessor rig to the Mk1 fit or include its power/heat in the Mk1 radiator load.
- Do not infer that a proposed value is approved merely because it appears in the transcript.
- Do not edit code, wiki pages, schemas, or unrelated JSON records.
- Do not send anything to Qwen or make repository changes before Tracy has reviewed the findings and approved the data.

## Deliverable

A review note in `projects/galaxyGame/summaries/` containing:
- availability and provenance of the original file, proposed correction, and adopted v1.4 template;
- template-compliance findings;
- a field-by-field review of each changed and retained value;
- VERIFIED / REPORTED / PROPOSED status and source for each consequential value;
- code-consumption findings for the power and heat fields;
- confirmed per-computer heat interpretation for radiator sizing, explicitly excluding the coprocessor rig;
- pricing/template-convention findings and source gaps;
- a clear recommendation: approve, revise, or hold, with exact corrections listed.

## Acceptance criteria

- [ ] The original operational-data file and adopted v1.4 template are inspected.
- [ ] The chat-delivered proposed correction is located, or its absence is recorded and Tracy is asked to provide/authorize reconstruction.
- [ ] The proposed 35 kW heat value is distinguished from the original 35 kW electrical draw and 12 kW heat entry.
- [ ] Mass, volume, and hash-rate calculations are reproduced from cited inputs or left unresolved.
- [ ] Unsupported GCC/hour and mining-power values are not presented as verified real-world values.
- [ ] Field names are checked against actual code consumers without changing code.
- [ ] The coprocessor is excluded from the Mk1 fit and radiator load.
- [ ] Tracy receives the review before any implementation handoff.

## Dependencies

**Enables:** Radiator-panel review and advanced-computer blueprint task.  
**Coordinates with:** Mk1 GCC-mining and communications satellite data review.

## Progress / Resume

- **Done so far:** Claude reviewed attached source files and delivered a proposed correction in chat. The session transcript says that correction was not saved on Tracy's side; the original file was not changed.
- **Next step:** Establish whether Tracy saved the chat-delivered draft. If not, obtain the original file, v1.4 template, and approval to reconstruct the proposal before performing the field-by-field review.
- **Status:** Draft; not approved for dispatch or data replacement.
