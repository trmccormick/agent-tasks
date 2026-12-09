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

This task is about infrastructure shared across the settlement, not the detailed design of every internal building. The lava tube is intended to be sealed as a gas-retaining Worldhouse. After sealing, establish a site-appropriate pressure to test the enclosure's seals and pressure boundary before long-term atmospheric conditioning. On Luna, this should begin at a controlled low positive pressure supported by available gas, not an assumed habitat-level bulk fill. Distinguish the shared Worldhouse volume from independently pressurized habitats and specialized enclosures.

## Infrastructure areas to assess

- **Site preparation and internal access:** routes, floor preparation, equipment access, cargo movement, construction staging, and safe access to work areas.
- **Structural protection and reinforcement:** local stabilization, sealing work, support structures, barriers, and interfaces with the lava-tube construction equipment.
- **Power distribution:** generation interfaces, distribution, storage, redundancy, load growth, and connections to individual structures.
- **Thermal management:** heat collection, distribution, storage, and rejection; assess shared systems versus facility-specific equipment.
- **Gas capture, retention, and atmosphere management:** plan for sealing the tube so vented gases from habitation, life support, and industrial activity can be captured rather than lost. Include the initial pressure-test gas supply, pressure/retention monitoring, leak localization, repair and retest, later capture/storage/recycling, and interfaces to independently pressurized spaces. On Luna, use a controlled low positive test/early operating pressure supported by available gas; do not assume an initial habitat-level bulk fill. Raise pressure only as inventory and structural validation permit, repeating integrity checks as pressure changes.
- **Water and life-support distribution:** storage, treatment, recycling, oxygen, water, and interfaces to habitat and agriculture systems.
- **Data and communications:** shared network infrastructure, monitoring, controls, and links to surface/orbital communications.
- **Fire, contamination, and emergency separation:** compartmentation, isolation, safe shutdown, emergency access, and separation of industrial, medical, and biological functions.
- **Waste and material logistics:** movement of waste, recyclables, feedstocks, finished components, spare parts, and consumables.
- **Lighting and agriculture support:** treat photovoltaic electricity generation separately from natural-daylight collection. Assess dedicated daylight-collection surfaces that redirect available sunlight through fiber optics into selected Worldhouse areas, plus artificial lighting that supplements natural light and maintains a managed 24-hour interior day/night cycle. Where practical, collected daylight and artificial light may share optical distribution runs and delivery points while remaining independently controllable. Evaluate zone-level source selection/blending, schedules, distribution, power demand/storage, thermal effects, and dedicated greenhouse/grow-light interfaces. Do not assume natural daylight is continuously available, that every area needs the same lighting, or that photovoltaic panels are themselves daylight collectors.
- **Robot and maintenance support:** charging, tool storage, access, maintenance areas, and continued robotic construction after crew arrival.

## Lighting and optical daylight distribution

For the Luna reference Worldhouse, plan two distinct external collection systems: photovoltaic panel assemblies that generate electrical power, and dedicated optical daylight collectors that capture available natural sunlight and route it into selected interior spaces through fiber optics. These are different functions and should not be represented as one interchangeable panel type. Transparent glazing is another distinct, selective enclosure function.

Artificial lighting supplements collected daylight when it is unavailable or insufficient and supports a controlled 24-hour interior day/night cycle despite Luna's long external day/night period. Where practical, natural daylight and artificial light can use shared fiber-optic distribution runs and delivery points, while the sources remain independently controllable. The infrastructure plan should consider zone-level controls, source selection/blending, schedules, power demand and storage, thermal effects, and the different needs of habitation, work areas, and biological/growing systems. Direct fixtures remain appropriate where optical distribution is unsuitable. Adapt collector design and schedules to local conditions on other worlds; do not impose Luna's long-cycle solution unchanged everywhere.

## Current panel and lighting code audit leads

The current code has partial panel-type and covering support that must be inspected before proposing new infrastructure:

- `Manufacturing::Construction::SkylightService` recognizes transparent, solar, thermal-insulation, and structural cover types. Its solar panel material recipe includes solar cells and power-related materials, but this alone does not demonstrate electrical generation or connection to settlement power storage/distribution.
- `Manufacturing::Construction::SegmentCoveringService` has a separate `solar_panel_array` material path and defaults Worldhouse segments to `modular_structural_panel`. Its equipment quantities and generic recipes are not validated Luna requirements.
- `Structures::WorldhouseSegment#required_materials` defines another panel/support/seal/mount material list. Reconcile this with the segment-covering service so the two paths do not create competing requirements.
- A focused code search did not locate fiber-optic daylight collection or distribution behavior. Treat the optical daylight network and shared natural/artificial light distribution as design intent until implementation is demonstrated.

Use these as evidence leads. Distinguish a named panel type or material recipe from an end-to-end capability, and identify the smallest integration gap rather than creating duplicate panel, power, or lighting systems.

## Established Worldhouse boundary: sealed does not mean fully pressurized

The lava tube is intended to be sealed so it can retain gases released by settlement operations. This is established Worldhouse intent, not an open question about whether to seal it. The detailed engineering design for sealing, gas capture, leak management, and safe operation still requires review.

On Luna, importing enough gas to pressurize the entire tube to habitat conditions would be prohibitively expensive initially. The first pressure after sealing is therefore a commissioning/test pressure selected to be supportable by available stored, recovered, or produced gas and appropriate to the enclosure's structural limits. A controlled low positive pressure can verify that the tube retains gas without implying that the whole volume is ready for habitation. A successful test at that pressure does not certify the enclosure for higher pressures; repeat validation as pressure is increased. After commissioning, the Worldhouse should capture and recycle gases vented by habitation, life support, and industrial activity, and may gradually develop only a slight shared atmosphere while starter habitats retain their own breathable pressure.

Distinguish:
- the shared Worldhouse volume, sealed and pressure-tested at a site-appropriate initial pressure, with pressure increased only as gas inventory and structural validation permit;
- inflatable starter habitats and other spaces that maintain their own breathable pressure;
- internal structures that can operate openly in the shared low-pressure environment;
- selected structures or compartments that need independent pressure, environmental, biological, medical, or hazardous-process containment.

The pressure test is a real sealing-validation step: monitor pressure retention, leakage, and structural behavior; isolate suspect areas where practical; repair and retest; and retain ongoing monitoring after acceptance. It is not a breathable-atmosphere test. This planning task should identify the required interfaces and engineering questions for sealing, test-gas supply, pressure/retention monitoring, recycling, leak management, and safety. It must not invent numeric pressure targets, leak rates, gas inventories, or safety limits, or implement/redefine a generic sealed-volume system. The open architectural question is the role and enclosure level of structures inside the sealed tube—not whether the tube is sealed.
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
