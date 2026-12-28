---
date: 2026-12-04
status: draft
priority: HIGH
type: planning
project: GalaxyGame
---

# Luna Fuel Production and Equipment Delivery

## Objective

Integrate fuel production into the existing Luna mission plan by determining when the parts and equipment must arrive, what can be built from local materials, and which fuel capabilities become available at each milestone.

## Required progression

1. **Robotic precursor period:** import initial N₂ and CH₄ from Earth. Deliver and commission the enabling power, storage, handling, construction, and utility systems needed to support the first crew and later production. Do not start PSR ice mining in this period.
2. **First human mission:** begin PSR ice mining. Include the mining equipment and the support needed for extraction, transport, water processing, and safe operation.
3. **Water-to-gas production:** map the water processing and electrolysis chain that yields H₂ and O₂, including conditioning, compression/liquefaction where needed, storage, transfer, power, thermal management, maintenance, and reserves.
4. **Hydrolox:** determine how locally produced H₂/O₂ can support LH₂/LOX production for the planned lunar-built transport and mass-driver logistics. Identify which equipment arrives from Earth and which supporting structures/components can be manufactured locally.
5. **Later methane production:** after HLT Mk2 Venus harvesting is available, use delivered CO₂ with PSR-derived H₂ in the Sabatier reaction (CO₂ + 4H₂ → CH₄ + 2H₂O). Track the water coproduct and recycling implications. Develop this capability alongside depot construction; local methane is not a gate to starting either the L1 Depot or the identical near-LEO Depot. Earth-imported methane remains available as a bridge until local production can support HLT refueling.
6. **Later Titan resource expansion:** HLT Mk3 brings hydrocarbons and N₂. Identify possible feedstock use only from actual atmospheric composition and processing capability; do not assume an unverified conversion route.

## Work required

- Review current wiki and old mission/task material, including the existing PSR/ISRU and Sabatier discussions.
- Trace current code, materials, blueprints, operational data, mission profiles/manifests, and existing production services before proposing new components.
- Create a mission-by-mission equipment and capability table: delivery, imported vs locally manufactured parts, required feedstocks, commissioning prerequisites, production outputs, storage, consumption, and reserve requirements.
- Separate early Earth-import requirements from later Venus/Titan supply.
- Distinguish oxygen from regolith/oxide processing from oxygen recovered through water electrolysis; reconcile both pathways without assuming they are interchangeable in every context.
- Identify which existing Rake scripts/specs can validate extraction, electrolysis, fuel production, storage, and integrated mission readiness. Flag stubs and hardcoded yields.
- Record unresolved quantities and physical design questions in the wiki/NEEDS_REVIEW rather than inventing values.

## Legacy equipment leads to verify

The 2026-08-24 asset audit listed TEU Mk1 and PVE Mk1, mining/harvesting equipment, power and comms assets, inflatable pressure/cryogenic tanks, multipurpose cryogenic storage, LOX/methane tank families, volatiles storage, and local regolith shell/I-beam fabrication equipment. It also listed Luna-upgrade provenance for some higher-mark shell printers and storage tanks. Recheck current blueprints, operational data, BOMs, materials, and active-unit construction before assigning any of these to a mission or claiming local manufacture.

Do not conflate:
- TEU/PVE regolith volatile processing with a dedicated PSR ice-mining operation;
- H₂ output in a simulation estimate with a complete water extraction and electrolysis chain;
- a cryogenic methane/LOX tank with a compatible H₂ storage tank;
- a blueprint's existence with the ability to manufacture it locally from available Luna materials.

The old audit does not establish a complete PSR mining system or H₂ cryogenic storage/transfer package. Those are explicit inventory gaps to resolve.

## Current code-path evidence to reconcile

- LunaOperationsSimulationService currently contains hardcoded TEU/PVE cycle estimates. Its PVE path reportedly calculates H₂ output from H₂O inventory, but the inspected feedstock-consumption path does not visibly subtract that H₂O. Treat this strictly as a code-path observation requiring reconciliation, not as confirmation of PVE's intended physical role: PVE is the regolith-oxide processing path, while PSR ice extraction and water processing are a distinct capability. Verify the actual current implementation and data before drawing a production conclusion.
- AIManager::ISRUEvaluator reads deployed units, operational-data JSON, geosphere stored_volatiles, atmosphere gases, and power to estimate ISRU production rates. Its current methane-capability predicate looks for an atmospheric-processing unit with CH₄ in output_resources; verify whether any actual unit data expresses the intended CO₂ + H₂ Sabatier chemistry.
- Manufacturing::MaterialProcessingService#complete_job can derive H₂O and other volatile outputs from geosphere stored_volatiles, but the inspected method does not visibly decrement the underlying Geosphere reservoir. Verify source depletion and prevent double extraction.
- The existing Rake files isru_production_validation.rake and lunar_base_with_isru_pipeline.rake define duplicated/stubbed production calculations with hardcoded yields/gas ratios. multi_mission_lunar_base_pipeline.rake also contains hardcoded timeline/output assumptions. Do not treat these as authoritative production benchmarks.
- The 2026-08-24 asset audit reported TEU/PVE Mk1, regolith printers, power/comms assets, and several lunar robots as existing inventory leads. Recheck current blueprints, operational data, materials, and schema compatibility before assigning them to a mission.

## Constraints

- Planning and documentation only. Do not edit application JSON, blueprints, operational data, code, or Rake tasks.
- Do not move PSR mining into the robotic precursor missions.
- Do not make Venus or Titan a prerequisite for the first crew.
- Do not treat methane as the fuel for lunar bulk-material transport; hydrolox and mass-driver infrastructure are the planned local route.
- Preserve the existing mission plan and optional alternatives where valid.

## Deliverables

- Fuel-production capability timeline integrated into the mission/capability map.
- Imported-equipment vs locally manufacturable component matrix.
- Resource/propellant flow map for Earth imports, PSR water, H₂/O₂, hydrolox, later Venus CO₂, methane, and later Titan hydrocarbons/N₂.
- Existing code/JSON/Rake evidence and conflict list.
- Candidate implementation feature boundaries, without creating branches or dispatching work.

## Acceptance criteria

- Every early mission that contributes equipment or infrastructure to fuel production is identified.
- The first crew mission can begin PSR ice mining with the planned equipment and support.
- Hydrolox readiness includes more than hydrogen production: oxygen, processing, liquefaction, storage, transfer, power, thermal management, and reserves are considered.
- Local manufacturing claims are supported by materials/blueprints and not assumed.
- Venus and Titan remain later HLT Mk2/Mk3 programs.
- No unsupported rates, quantities, or equipment counts are invented.