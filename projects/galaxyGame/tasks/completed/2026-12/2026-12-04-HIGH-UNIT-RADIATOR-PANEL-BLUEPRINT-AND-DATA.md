---
status: completed
resume: false
priority: HIGH
type: data
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-18
---

# Mk1 radiator-panel blueprint and operational data

> **Completion note 2026-12-18 (Claude review/planning, per owner):** `radiator_panel_mk1` exists and is used as the radiator basis (501 W/m2, 5 kg/m2); a `deployable_radiator_array_mk1` was added for craft and surface use. Leftovers (not blocking, from the 2026-12-13 status review): `item_produced.id` is `radiator_panel` rather than the blueprint id; dimensions, production and cost values are empty. Tracked in NEEDS_REVIEW if wanted.

> **Status note 2026-12-13 (Claude review): MOSTLY DONE.** `radiator_panel_mk1_bp.json` exists in the `thermal` folder (v1.4, 3.4 kW, 34 kg aluminum alloy, sized for `basic_computer_mk1`) (VERIFIED). The 35 kW `radiator_panel` draft is kept as the larger unit. Leftovers: `item_produced.id` is `radiator_panel` (blueprint id is `radiator_panel_mk1`); dimensions, production data and cost are empty; the operational data file was not seen. Close after Tracy checks the data file.

## Agent Dispatch Interface

**DRAFT ONLY — NOT DISPATCHABLE.** This is one bounded task covering the radiator's blueprint and operational-data files together. Tracy must review and approve the resulting pair before any implementation handoff. JSON data only; no code changes.

## Objective

**Design authority:** [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) · [Settlement Thermal Management](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/settlement_thermal_management.md) · [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md)


Review and complete the existing radiator-panel draft as one coherent unit definition for the Mk1 satellite. Produce or reconcile its blueprint and operational data using the adopted v1.4 unit templates, with sourced values and a physically consistent material bill of materials.

## Starting state

Claude reports that the following draft files have already been created in the separate JSON working copy:
- `radiator_panel_bp.json`
- `radiator_panel_data.json`

The intended material is `aluminum_alloy`. The design target was based on the corrected advanced computer's reported 35 kW heat output. The preliminary estimate of approximately 70 m² radiator area and approximately 350 kg mass was calculated from reported source inputs; it is not an approved specification.

## Scope

1. Locate and inspect the existing two radiator draft files in the current JSON working copy.
2. Validate the blueprint against the adopted `unit_blueprint_v1.4.json` template and operational data against `unit_operational_data_v1.4.json`. Use exact template field names, modes, ports, and metadata conventions.
3. Confirm the radiator's intended unit-level heat-dissipation rating and the source/assumptions behind it. The 35 kW figure is a design target only if the advanced-computer review confirms that interpretation.
4. Recheck the preliminary radiator-area and mass calculations from their cited inputs. Clearly label source inputs **VERIFIED** or **REPORTED** and label derived values as calculated. Do not present preliminary estimates as approved specifications.
5. Use `aluminum_alloy` only after confirming the material ID and the current material record. If the ID is unresolved, request the owner-run ID check rather than inventing or substituting an ID.
6. Ensure the blueprint's material quantities are expressed in the template's required units and sum to the blueprint's declared empty mass. Do not repeat the known type of inconsistency where an item's mass and listed BOM disagree.
7. Apply the material reference-pricing and provenance conventions in the [Material Data and Reference Pricing wiki page](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md). Leave unsupported values blank.
8. Confirm that the operational data references the intended blueprint/ID consistently and that all connections, operating modes, and ports conform to the actual template and relevant examples.
9. Record any uncertainty that affects radiator count, mounting, heat rejection, or fit. Do not assume whether the satellite carries one or two computers; the radiator definition should state a per-unit capacity and allow the fit to determine quantity if that is what the source design supports.

## Boundaries

- This is a single task for the blueprint and operational-data pair; do not split it into two independent tasks.
- Do not create a new radiator architecture or invent unsupported engineering values.
- Do not change the advanced-computer draft as part of this task. Use its reviewed heat output as an input and record any dependency if it remains unresolved.
- Do not modify templates, schemas, runtime code, wiki pages, or unrelated JSON.
- Do not send files to Qwen or treat the drafts as approved until Tracy has reviewed the pair.

## Deliverable

A reviewed pair of files in the separate JSON working copy:
- `radiator_panel_bp.json`
- `radiator_panel_data.json`

Accompany them with a concise review note in `projects/galaxyGame/summaries/` recording:
- template compliance;
- verified/reported source inputs and calculations;
- final per-unit heat-dissipation rating and its evidence;
- area and mass calculation;
- aluminum-alloy ID and BOM/mass reconciliation;
- price method and sources;
- remaining owner decisions.

## Acceptance criteria

- [ ] Both files conform to the actual adopted unit v1.4 templates.
- [ ] All consequential values have evidence or remain blank/unresolved.
- [ ] The heat rating is tied to the reviewed computer requirement.
- [ ] Blueprint material quantities reconcile to declared mass.
- [ ] Pricing follows catalog → BOM → mass/transport fallback.
- [ ] Blueprint and operational data use consistent IDs and connection definitions.
- [ ] Tracy reviews the complete pair before any handoff.

## Dependencies

**Blocked by:** Confirmation of the advanced computer's heat-output requirement and the aluminum-alloy material record/ID.  
**Coordinates with:** Mk1 GCC-mining and communications satellite data review.

## Progress / Resume

- **Done so far:** Claude reports that both draft files exist; preliminary sizing calculations were discussed but are not approved specifications.
- **Next step:** Inspect both drafts, verify the computer heat requirement and material ID, then complete the pair against the actual templates.
- **Status:** Draft; not approved for dispatch.
