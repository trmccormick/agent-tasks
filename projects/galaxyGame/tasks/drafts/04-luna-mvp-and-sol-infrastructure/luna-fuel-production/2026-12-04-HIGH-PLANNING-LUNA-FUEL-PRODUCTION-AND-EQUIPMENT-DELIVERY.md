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
5. **Later methane production:** after HLT Mk2 Venus harvesting is available, use delivered CO₂ with PSR-derived H₂ in the Sabatier reaction (CO₂ + 4H₂ → CH₄ + 2H₂O). Track the water coproduct and recycling implications.
6. **Later Titan resource expansion:** HLT Mk3 brings hydrocarbons and N₂. Identify possible feedstock use only from actual atmospheric composition and processing capability; do not assume an unverified conversion route.

## Work required

- Review current wiki and old mission/task material, including the existing PSR/ISRU and Sabatier discussions.
- Trace current code, materials, blueprints, operational data, mission profiles/manifests, and existing production services before proposing new components.
- Create a mission-by-mission equipment and capability table: delivery, imported vs locally manufactured parts, required feedstocks, commissioning prerequisites, production outputs, storage, consumption, and reserve requirements.
- Separate early Earth-import requirements from later Venus/Titan supply.
- Distinguish oxygen from regolith/oxide processing from oxygen recovered through water electrolysis; reconcile both pathways without assuming they are interchangeable in every context.
- Identify which existing Rake scripts/specs can validate extraction, electrolysis, fuel production, storage, and integrated mission readiness. Flag stubs and hardcoded yields.
- Record unresolved quantities and physical design questions in the wiki/NEEDS_REVIEW rather than inventing values.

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