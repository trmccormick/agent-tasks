# Fabrication Facility Operational Profile

**Type:** Data design / operational-data authoring  
**Status:** Draft — requires owner selection before dispatch  
**Priority:** Useful facility capability; not a bespoke blueprint or runtime redesign

## Objective

Create the operational-data profile for a fabrication plant that uses the project's shared generic facility-shell catalog.

The plant is a facility, not a new purpose-locked physical structure. Reuse an appropriate generic facility shell from the current catalog. Its physical blueprint remains responsible for dimensions, mass, construction materials, structural limits, and physical interfaces. The operational data defines the plant's manufacturing purpose and recommended equipment fit.

## Design authority

- [Settlement Infrastructure](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/settlement_infrastructure.md)
- [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md)
- [ISRU Fabrication Chain](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/isru_fabrication_chain.md)
- [CNT Production](https://github.com/trmccormick/galaxyGame/blob/main/docs/architecture/isru/cnt_production.md)

The wiki is the design authority. The old review task is source material only.

## Required investigation

1. Inspect the current generic facility blueprint catalog and facility operational-data template in the local `data/json-data` working copy. The directory is gitignored; do not infer its current contents from GitHub.
2. Select the appropriate generic shell/size class based on the equipment fit and operating requirements. Do not create a special `fabrication_plant` physical blueprint solely to name its function.
3. Inspect existing CNT fabricator Mk1–Mk3 blueprints and operational data, supporting equipment, material definitions, and the canonical CNT production chain.
4. Reconcile the old proposal's `graphene_composite` product with the current `advanced_composites` and CNT outputs. Do not silently treat those names as equivalent. Determine which product(s) this facility is intended to manufacture and which CNT generation is needed.
5. Re-evaluate the old graphite + epoxy-resin recipe, 8-hour cycle, 10 kg output, and 45,000 GCC cost against canonical material records, existing fabricator capability, and credible engineering/game-scale assumptions. Retain only values that can be justified; otherwise replace them with sourced estimates or clearly marked proposals.
6. Inspect `Structures::BaseStructure`, `Structures::ManufacturingFacility`, structure lookup/loading, and any applicable templates/validators to establish how facility operational data is consumed. The current code includes legacy `recommended_units` handling and resource/slot accessors; the owner-confirmed design convention is `recommended_fit`. Verify actual support instead of assuming it.
7. Identify which operational properties are needed for this plant: recommended unit fit, slot/capacity requirements, input resources, outputs/by-products, power, heat, throughput, storage, maintenance, operating modes, and environmental/connection requirements. Include only fields supported by the template or explicitly identify a template/runtime gap.

## Deliverable

A template-compliant facility operational-data JSON record for the fabrication plant, plus a concise evidence note identifying:
- the generic facility shell it is intended to use;
- the selected operational role and equipment fit;
- the supported product(s), feedstocks, and by-products;
- sourced/estimated operating values and assumptions;
- template and runtime compatibility findings;
- any gaps that prevent the profile from being loaded or used as intended.

## Guardrails

- Do not create a separate fabrication-plant physical blueprint.
- Do not duplicate or rename CNT fabricator units or their blueprints.
- Do not invent material IDs, recipes, output names, capacity, throughput, power, heat, cycle time, or cost.
- Do not treat a recommended fit as installed or free equipment. Each unit remains a separately manufactured/imported item that must be delivered and installed.
- Do not edit application runtime code or shared templates as part of this data-authoring task. If code/template support is missing, document the exact mismatch and propose a separate bounded follow-up only if required.
- Do not claim the facility is runtime-operational merely because the JSON validates. Verify what the current structure loader and manufacturing path actually consume.
- Do not revive the old Phase 11 scheduling label.

## Acceptance criteria

- The operational profile uses the shared generic facility model and current applicable template.
- The facility's recommended fit references existing, valid equipment records.
- Product/feedstock definitions align with the canonical CNT chain and material catalog.
- Operating values have traceable sources or explicit, defensible estimates.
- The record does not duplicate physical properties already owned by the facility blueprint.
- Runtime compatibility is accurately classified as verified, partial, or blocked, with evidence.
- No runtime code, generic shell blueprint, or CNT unit blueprint is changed by this task.
