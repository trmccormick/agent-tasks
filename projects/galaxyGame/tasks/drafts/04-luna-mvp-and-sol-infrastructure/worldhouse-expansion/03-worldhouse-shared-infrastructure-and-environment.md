---
date: 2026-12-07
status: draft
priority: MEDIUM
type: planning
project: GalaxyGame
---

# Plan Shared Infrastructure and Environmental Systems for the Luna Worldhouse

**Status:** Draft — planning only; not approved for promotion or dispatch.

## Objective

Identify the shared infrastructure required to support multiple structures and growing settlement activity inside the Marius Hills lava tube.

This task is about infrastructure shared across the settlement, not the detailed design of every internal building. The lava tube is intended to be sealed as a gas-retaining Worldhouse, but the initial Luna environment is not intended to be bulk-pressurized to habitat conditions. Distinguish the shared low-pressure volume from independently pressurized habitats and specialized enclosures.

## Infrastructure areas to assess

- **Site preparation and internal access:** routes, floor preparation, equipment access, cargo movement, construction staging, and safe access to work areas.
- **Structural protection and reinforcement:** local stabilization, sealing work, support structures, barriers, and interfaces with the lava-tube construction equipment.
- **Power distribution:** generation interfaces, distribution, storage, redundancy, load growth, and connections to individual structures.
- **Thermal management:** heat collection, distribution, storage, and rejection; assess shared systems versus facility-specific equipment.
- **Gas capture, retention, and atmosphere management:** plan for sealing the tube so vented gases from habitation, life support, and industrial activity can be captured rather than lost. On Luna, imported gas is too costly initially to fill the tube; the early shared environment may remain at very low pressure and gradually develop only a slight atmosphere. Include capture, storage, recycling, monitoring, leak management, and interfaces to independently pressurized spaces.
- **Water and life-support distribution:** storage, treatment, recycling, oxygen, water, and interfaces to habitat and agriculture systems.
- **Data and communications:** shared network infrastructure, monitoring, controls, and links to surface/orbital communications.
- **Fire, contamination, and emergency separation:** compartmentation, isolation, safe shutdown, emergency access, and separation of industrial, medical, and biological functions.
- **Waste and material logistics:** movement of waste, recyclables, feedstocks, finished components, spare parts, and consumables.
- **Lighting and agriculture support:** natural-light delivery concepts, grow lighting, power and thermal implications, and dedicated greenhouse interfaces.
- **Robot and maintenance support:** charging, tool storage, access, maintenance areas, and continued robotic construction after crew arrival.

## Important design boundary: sealed volume

A prior design handoff identified a general sealed-volume/atmosphere-retention requirement applicable to lava tubes, Worldhouses, habitats, and craft. That work was explicitly parked for a dedicated design session and is not confirmed implemented.

This planning task may:
- identify where Worldhouse expansion depends on a sealed-volume capability;
- document questions and interfaces that a dedicated design review must resolve;
- distinguish local sealed structures or compartments from any proposal to pressurize a much larger tube volume.

It must not:
- assume the whole lava tube can be pressurized;
- invent atmosphere-retention behavior, pressure boundaries, leak rates, or safety limits;
- implement or redefine the general sealed-volume system;
- treat a historical proposal as an approved architecture.

## Work required

1. Audit existing structure connection systems, external ports, power/data/atmosphere distribution fields, thermal and safety systems, and the services that use them.
2. Map shared infrastructure versus systems that belong inside individual structures or equipment units.
3. Identify the minimum infrastructure needed to connect an additional internal structure without rebuilding the settlement's entire utility network.
4. Evaluate expansion, redundancy, isolation, maintenance access, and safe failure behavior at a conceptual level.
5. Reconcile existing Worldhouse and lava-tube construction ideas with current implementation.
6. Identify interfaces to the regolith production, smelter/material recovery, lunar construction facility, surface power, storage, and cargo/logistics workstreams.
7. Record the detailed engineering questions for tube sealing, gas capture/retention, monitoring, leak management, and safety as design work. Treat sealing as the baseline; do not expand scope into implementation.
8. Identify missing shared infrastructure capabilities only where a real candidate structure or existing system requires them.

## Deliverables

- Shared Worldhouse infrastructure map.
- Separation of settlement-wide systems from structure-specific systems.
- Interface map for power, thermal, data, atmosphere, water, access, logistics, and safety.
- Expansion and isolation considerations.
- Explicit tube-sealing and gas-retention engineering questions, plus interfaces to independently pressurized spaces.
- Evidence-based gaps and candidate follow-up tasks.

## Acceptance criteria

- [ ] The tube, starter inflatables, individual structures, and shared utilities are treated as distinct layers.
- [ ] Tube sealing and gas retention are treated as established intent, not optional.
- [ ] No assumption is made that the whole tube is initially pressurized to habitat conditions; Luna's initial shared volume may be very low pressure with only captured/retained vent gases.
- [ ] Detailed sealing/gas-retention engineering is identified for review and not treated as already implemented.
- [ ] Existing connection and structure schemas are reused where possible.
- [ ] No unsupported pressure, thermal, power, throughput, or safety values are invented.
- [ ] No code, wiki, mission JSON, blueprints, operational data, or Rake files are changed.
