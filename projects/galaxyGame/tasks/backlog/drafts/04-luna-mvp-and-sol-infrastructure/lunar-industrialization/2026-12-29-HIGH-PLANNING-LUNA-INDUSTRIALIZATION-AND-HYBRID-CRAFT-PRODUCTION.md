---
date: 2026-12-29
status: draft
priority: HIGH
type: planning
project: GalaxyGame
---

# Plan Luna Industrialization and Hybrid Lunar Craft Production

**Status:** Draft — integrated capability planning and source reconciliation only. Not approved for implementation or dispatch.

## Objective

Build an evidence-based plan for industrializing the established Luna settlement so it can manufacture useful bulk materials and products locally, combine them with precision equipment and electronics imported from Earth, and eventually manufacture, assemble, test and commission its own lunar-built transport craft.

The plan must connect the Marius Hills lava-tube settlement, its internal structures and utilities, surface industrial operations, resource extraction, material processing, manufacturing facilities, craft-construction facility, and surface-to-orbit export infrastructure. The goal is not total lunar self-sufficiency. The intended model is a hybrid supply chain in which Luna progressively supplies bulk mass and suitable structural products while Earth continues to supply advanced components and equipment that Luna cannot yet produce.

This task coordinates existing drafts. It must not duplicate their detailed audits or create a second design for ore mining, smelting, fuel production, Worldhouse construction, the craft facility, or the transport system.

## Authority and source order

Use the active GalaxyGame wiki as the owner-confirmed design-intent baseline and current code/data as evidence of what is actually implemented. Relevant wiki references include:

- `docs/wiki/technical/lunar_isru_and_remote_gas_operations.md`
- `docs/wiki/infrastructure/worldhouse_engineering.md`
- `docs/wiki/infrastructure/regolith_construction_and_printed_enclosures.md`
- `docs/wiki/infrastructure/pre_player_era_logistics_pipeline.md`
- `docs/wiki/infrastructure/settlement_infrastructure.md`
- `docs/wiki/logistics/ai_manager_logic.md`
- `docs/wiki/astronomy/sol_system_reference.md`

The active wiki is the self-contained source for current design intent; current code and data are evidence of implementation. Do not use frozen legacy documents as active references or link to them from current documentation. If a historical detail is still needed but is absent from the wiki, record that as a documentation gap and seek owner direction rather than relying on the frozen file. Review-archive tasks may be examined as historical task material, but reconcile every surviving point against the active wiki and current code/data; do not restore obsolete sequences or unsupported assumptions.

The following existing drafts are the primary work inputs:

- `../2026-12-07-MEDIUM-PLANNING-LUNAR-REGOLITH-PRODUCTION-EXPANSION.md`
- `../2026-12-07-MEDIUM-PLANNING-LUNAR-ORE-MINING-CAPABILITY.md`
- `../2026-12-07-MEDIUM-PLANNING-LUNAR-SMELTER-MATERIAL-RECOVERY.md`
- `../worldhouse-expansion/README.md` and its canonical construction, shared-infrastructure and settlement-growth tasks
- `../lunar-construction-facility/2026-12-07-MEDIUM-PLANNING-LUNAR-CONSTRUCTION-AND-SERVICE-FACILITY.md`
- `../luna-fuel-production/README.md` and its planning task
- `../lunar-transport-and-cislunar-infrastructure/README.md` and its capability-map task
- `../mission-capability-map/README.md` and its mission-sequence task
- Review-archive source: `projects/galaxyGame/tasks/review/phase06-lava-tube-base/2026-06-17-HIGH-FEATURE-LUNA-Bootstrap-Manufacturing-Loop.md`

The older Bootstrap Manufacturing Loop is a source to reconcile, not an automatically approved implementation task. Also reconcile the exact review-archive task `projects/galaxyGame/tasks/review/phase08-shipyards/2026-06-17-HIGH-FEATURE-SHARED-Hybrid-Structural-Component-Catalog.md`. Its component list and Lunar/Earth/hybrid origin split are historical proposals, not an approved bill of materials. The active wiki page `docs/wiki/ui/06_catalog_blueprint_and_visual_assets.md` already records that the legacy component list and ratios were not confirmed as current canonical rules. Verify any surviving component names and origin assignments against current blueprints, owner-confirmed wiki intent and the present Luna export plan. The current wiki pages listed above contain the reconciled Luna lifecycle, mission, ISRU and logistics direction; do not reopen frozen legacy files to recover it.

## Established direction that this plan must preserve

1. **Initial settlement baseline.** Precursor 1 establishes the tank farm, power/ISRU foundation, protective tank shells and the second fission unit. Precursor 2 establishes the lava-tube settlement setup and third fission unit. The First Human Mission brings the crew and begins PSR ice mining. Preserve this owner-confirmed baseline; do not move PSR mining into robotic precursors.
2. **Early regolith production.** The main 3D printer is intended to produce I-beams for solar-array support structures and regolith-derived panels primarily for lava-tube construction. The P1/P2 placement and associated solar-farm timing remain subject to the active power audit. Early PVE/TEU regolith handling, site preparation and suitable printer feedstock are not dependent on the later smelter.
3. **Distinct extraction paths.** Regolith handling, mineral-bearing ore mining and PSR ice mining are separate responsibilities. Ore and PSR mining depend on the shared resource/deposit spawning system. Do not duplicate the general regolith-harvesting capability already covered by PVE/TEU.
4. **Progressive material recovery.** Smelting and broader recovery of metals/alloys and other feedstocks are later industrial capabilities selected according to real downstream demand. Do not assume a complete refinery or require every material process before basic construction can proceed.
5. **Lava-tube settlement.** The Marius Hills lava tube is the protected settlement environment and is intended to be sealed as a gas-retaining Worldhouse. This does not imply habitat-level pressure throughout the tube. Starter habitats and specialized controlled spaces retain independent pressure boundaries. Robotic sealing and settlement expansion can continue after crew arrival.
6. **Hybrid production.** Luna is intended to provide locally available bulk materials and manufactured structural products. Earth continues to provide precision electronics, controls, specialist equipment and other components until local capability is demonstrated. The precise local/import boundary must be determined from actual bills of materials, processes and qualification requirements.
7. **Craft facility prerequisite.** A lunar construction/service facility must be built and commissioned before the future Luna-built export transport can be constructed. This facility is distinct from the reusable generic craft-construction workflow and is expected to be smaller and more limited than the L1 shipyards.
8. **Export architecture.** Mass-driver infrastructure and hydrolox-powered Luna-built transport are the intended combined route for moving suitable lunar products toward L1. Their detailed division of work, capture/receiving arrangement, payload and throughput remain open.
9. **Orbital milestones.** L1 Depot first, an identical near-LEO Depot second, then L1 shipyards. Luna industrialization continues alongside these milestones wherever dependencies and capacity permit. Full local methane production is not a prerequisite to starting either depot.

Do not add a new owner-confirmed vehicle specification, factory location, production rate, material recipe, component list, mission date or capacity value in this task.

## Planning questions and work

### 1. Establish the real current capability baseline

Audit the current wiki, code, data, blueprints, operational data, recipes, material definitions, unit/facility definitions, construction/manufacturing services, mission profiles, task definitions and validation scripts.

For each capability, classify it as:
- implemented and meaningfully validated;
- implemented but only partially integrated or unverified;
- represented only by blueprint/operational data or a planning draft;
- proposed design intent;
- missing;
- conflicting or unresolved.

At minimum, audit:
- PVE/TEU regolith processing, oxygen production, depleted-regolith handling and printer feedstock;
- basic and large-format regolith printing, including the current main 3D printer and boom-mounted construction printer;
- resource/deposit spawning, survey and extraction support;
- ore extraction and ore preparation;
- PSR ice extraction, water processing, electrolysis and cryogenic H₂/O₂ handling;
- smelting, metal recovery, alloying, glass production and component finishing where represented;
- power, thermal management, storage, maintenance, repair, communications and logistics;
- structure construction, Worldhouse containment, lava-tube access and internal structure placement;
- craft manufacturing, assembly, testing, commissioning and maintenance;
- mass-driver, hydrolox transport, cargo loading, launch/capture and orbital receiving interfaces.

Do not count a JSON declaration, blueprint, task description or stubbed service as a working end-to-end capability.

### 2. Build the lunar material and product ladder

Map each resource and product through its actual process chain. Separate at least:

- raw regolith and excavated material;
- conditioned/depleted regolith suitable for particular printer feedstocks;
- printed regolith panels, I-beams and other supported structural products;
- mineral-bearing ore and any concentration/preparation stages;
- recovered metals and alloys, with their actual verified feedstock and process requirements;
- lunar glass and glass/metal transparent panels;
- shielding mass and other bulk products;
- precision components and finished assemblies that remain imported;
- craft-specific structures, tanks, plumbing, propulsion and integrated systems.

For every candidate product, record:
- source resource and deposit/discovery dependency;
- extraction and preparation equipment;
- processing/manufacturing equipment and recipes;
- power, thermal, consumable, maintenance and safety needs;
- product form, quality/qualification and storage needs;
- local consumers and possible orbital-export consumers;
- handling, packaging and transport compatibility;
- current evidence and unresolved assumptions.

Do not assume that every metal in regolith can be economically or technically recovered, that every recovered metal is suitable for a pressure vessel or propulsion component, or that every printed component is automatically flight-qualified. Distinguish bulk structural products from pressure-boundary, cryogenic, propulsion and precision parts.

### 3. Define the hybrid local-versus-imported component strategy

Create a component-sourcing matrix for the lunar settlement, industrial plant and future export transport.

Evaluate local production candidates such as:
- basic regolith-derived construction panels and structural members;
- bulk shielding and construction mass;
- metal/alloy products only where a verified extraction, refining and quality path exists;
- selected glass/metal construction panels after the necessary feedstock and fabrication capabilities exist;
- large structural frames, brackets, housings and non-critical components where material properties and inspection support the use.

Evaluate Earth-import candidates such as:
- semiconductor devices, computing hardware, avionics and flight-control electronics;
- sensors, navigation instruments, communications and high-reliability electrical components;
- power electronics, motor drives and specialist control modules;
- precision motors, actuators, bearings, pumps, valves and mechanisms;
- cryogenic valves, seals, instrumentation and specialist fluid-control hardware;
- propulsion assemblies and other high-performance components where local manufacturing is not demonstrated;
- machine tools, metrology, calibration equipment, software/control packages and initial production tooling.

These are assessment categories, not a final approved bill of materials. Verify each candidate against actual craft/facility blueprints, operational data, material definitions, technology prerequisites and supplier/production data. A component may be imported initially and become a local-production candidate later. Track this transition explicitly.

Include bootstrap tooling and replacement supply: the first local manufacturing capability cannot be assumed to produce all the equipment needed to establish itself. Identify imported starter machines, precision tooling, reference standards, electronics and consumables required to unlock local production, then identify which later equipment or structures can be reproduced locally.

### 4. Plan the lava-tube industrial settlement and surface interface

Treat the lava tube as the protected settlement and a potential home for industrial, assembly, maintenance, storage and integration facilities. Do not assume all industrial operations belong inside it.

Map:
- internal settlement structures and industrial zones;
- clean/precision workspaces versus dusty, hot, noisy or hazardous processing areas;
- independent pressure/enclosure requirements;
- power distribution, thermal rejection, water/gas, data and communications;
- cargo routes, staging, lifting/handling, storage and maintenance access;
- access points, openings, elevators/hoists or other transfer systems where supported;
- safe coexistence of occupied starter habitats, crew spaces, robots and ongoing industrial construction;
- surface-connected facilities needed for large-format production, heavy assembly, testing, loading, launch and vehicle access.

Determine whether each process belongs inside the lava tube, in a separately enclosed internal facility, or in a surface-adjacent industrial area. The shared tube is intended to be gas-retaining but is not assumed to have breathable or habitat-level atmosphere. Hot processes, contaminants, gases and industrial hazards require appropriate isolation and extraction/containment rather than assuming the whole tube is a single workshop.

### 5. Establish the bootstrap and staged industrial capability

Build a dependency-based progression, not an arbitrary fixed schedule. At minimum, evaluate these capability bands:

**A. Initial foothold and early construction**
- Deliver and commission the owner-confirmed P1/P2 baseline.
- Establish site preparation, power, PVE/TEU and early regolith handling.
- Provide the main printer and boom-mounted printer when their audited power and mission allocations permit.
- Produce basic regolith panels and I-beams for lava-tube and solar-array construction where current equipment/data support them.
- Import specialized tools, electronics, controls and machinery required for the initial settlement.

**B. Habitable lava-tube settlement and first-crew resource operations**
- Establish the starter habitat and safe industrial/construction separation.
- Begin PSR ice mining with the first crew and commission the water-processing/electrolysis path as equipment permits.
- Continue robotic lava-tube sealing, construction and regolith manufacturing in parallel.
- Establish local maintenance, storage, spare-part management and quality/inspection capabilities needed to keep production operating.

**C. Expanded local material processing**
- Assess ore mining and material preparation after confirming the shared deposit-spawning foundation.
- Commission smelting/material recovery only for materials with demonstrated downstream demand and a credible feedstock/process path.
- Add glass/metal production and transparent panel fabrication where selected Worldhouse sections require it.
- Scale printing, processing, storage and power as demand and bottlenecks justify. Optional capacity upgrades must not become universal mission gates.

**D. Lunar industrial and craft-manufacturing facility**
- Build and commission the lunar construction/service facility using the existing structure templates and reusable craft-construction workflow where supported.
- Import enabling machine tools, precision equipment, controls and critical subsystems.
- Manufacture locally suitable bulk structural elements and facility expansions as verified.
- Establish receiving, inspection, component preparation, clean integration, assembly, testing, repair and maintenance functions.
- Demonstrate that the facility can accept a craft build request and build/commission the selected transport configuration before treating Luna craft production as available.

**E. Export operations and scale-up**
- Connect production sites to surface cargo staging and the selected mass-driver/transport system.
- Establish the complete cargo path from product storage to loading, launch or vehicle transfer, orbital capture/receiving, unloading and destination storage.
- Validate exportable product classes individually; do not assume every product can use every transport path.
- Increase throughput only when production, launch, transport and orbital receiving capacities are mutually compatible.
- Support L1 Depot construction first, the identical near-LEO Depot second and L1 shipyards third.

These are capability bands for dependency analysis, not a promise that every item in one band must finish before any work in the next band begins. Identify genuine prerequisites and parallel opportunities.

### 6. Resolve craft manufacture and launch interfaces

Use the future lunar export transport as the manufacturing target, but do not invent its final blueprint or operating data.

Determine:
- which structural elements can be made from lunar feedstocks;
- which propulsion, cryogenic, electronics, avionics, sensors, control, navigation and precision subsystems initially arrive from Earth;
- which parts require local finishing or integration;
- how large components and imported precision equipment reach the facility;
- how the craft is assembled, inspected, tested, qualified, fuelled and commissioned;
- how maintenance, repair, spares, software/configuration and replacement electronics are supported;
- whether completed craft are assembled inside the lava tube, in a surface-adjacent assembly bay, or through a staged combination;
- how the craft exits the assembly area and reaches its operating/launch interface;
- what must be compatible with mass-driver-launched cargo versus cargo carried by the hydrolox transport.

Keep the mass-driver/hydrolox division open. Evaluate alternatives including mass-driver export of suitable bulk products with hydrolox craft handling cargo that requires controlled maneuvering or destinations not served directly by a mass driver. Also assess any required capture/transfer vehicle or orbital receiving mechanism. Do not assume a mass-driver payload can simply be delivered to L1 without a receiving/capture solution.

### 7. Integrate with the lava-tube and orbital programs

Coordinate with the Worldhouse series so the industrial facility does not undermine the tube's sealing, environmental separation, access, lighting, safety, maintenance or future expansion.

Coordinate with Luna fuel-production planning so transport readiness includes usable hydrolox, not merely H₂/O₂ production: conditioning, liquefaction, storage, transfer, thermal management, reserves and operating support must be addressed.

Coordinate with the lunar transport/cislunar task so product forms, cargo classes, handling interfaces, throughput and receiving infrastructure are consistent.

Coordinate with the mission/capability map so delivery, construction, commissioning and production dependencies are represented in the mission plan without forcing all optional industrial investments into one serial queue.

The LTR-100 surface logistics robot and LTR-200 orbital logistics/transfer robot are local handling assets, not substitutes for the lunar-built export transport. Their interfaces may support staging and cargo operations but do not solve surface-to-orbit export by themselves.

### 8. Reconcile legacy industrialization material

Review and classify:
- the older Luna Bootstrap Manufacturing Loop task;
- the shared hybrid structural-component catalog and its source material;
- active wiki pages containing the reconciled Luna lifecycle, mission, ISRU and logistics direction;
- relevant older Worldhouse, manufacturing, mining, smelter, depot and shipyard tasks.

For each useful legacy element, record whether it is:
- retained as compatible design intent;
- retained as a research lead requiring validation;
- already covered by a current draft;
- contradicted or superseded by current owner direction;
- obsolete or unsupported by current code/data.

Do not revive old fixed quantities, ore grades, yields, process temperatures, material recipes, costs, pressure values, dimensions, schedules or mission order unless current sources independently support them.

## Required deliverables

1. **Capability baseline:** evidence-backed inventory of current and proposed Luna resource, processing, manufacturing, construction, facility, craft and logistics capabilities.
2. **Material-flow map:** resources → extraction → feedstock preparation → processing → bulk products/components → assembly → export.
3. **Hybrid component sourcing matrix:** locally producible, Earth-imported initially, future local candidate, imported long-term/unknown; include evidence, prerequisites and qualification.
4. **Lava-tube/industrial-campus concept:** internal facility roles, surface-connected heavy operations, environmental separation, access, cargo handling and unresolved siting questions.
5. **Bootstrap/tooling dependency map:** imported enabling equipment and the first local capabilities needed to expand production without assuming self-building factories.
6. **Craft manufacturing readiness map:** facility, equipment, local structure, imported systems, integration, testing, commissioning, maintenance and launch/egress.
7. **Export interface map:** product classes, mass-driver/transport suitability, cargo staging, loading, launch/capture, orbital receiving and L1/LEO destinations.
8. **Dependency/concurrency graph:** true gates, optional investments, shared-resource conflicts and work that can proceed in parallel.
9. **Review-task reconciliation report:** retained, superseded, duplicated and unresolved material from the older review-archive tasks, checked against active wiki intent and current code/data.
10. **Focused follow-up task proposals:** only for genuine gaps not already covered by the existing drafts.

## Acceptance criteria

- [ ] The plan preserves the current P1, P2 and First Human Mission baseline.
- [ ] Early regolith handling and basic regolith printing are not incorrectly gated on ore mining or smelting.
- [ ] Regolith, ore and PSR ice extraction remain distinct and correctly dependent on shared resource/deposit spawning where applicable.
- [ ] Local bulk products are distinguished from precision and specialist components imported from Earth.
- [ ] The plan does not assume Luna can manufacture semiconductors, avionics, precision controls, cryogenic valves or propulsion systems without demonstrated capability.
- [ ] Initial imported production tooling and precision equipment are included in the bootstrap chain.
- [ ] The lava tube is treated as the protected settlement environment, with industrial zones and surface interfaces assessed rather than assumed.
- [ ] The plan does not assume a completed transport craft can pass through the lava-tube access opening.
- [ ] The lunar construction/service facility is commissioned before lunar transport construction.
- [ ] Craft assembly, testing, qualification, commissioning, maintenance and replacement supply are included.
- [ ] Hydrolox and mass-driver roles are evaluated as a connected export system without prematurely fixing their division.
- [ ] Cargo receiving/capture and orbital unloading are included; no unsupported direct-delivery assumption is made.
- [ ] L1 Depot → identical near-LEO Depot → L1 shipyards remains the strategic milestone order.
- [ ] Capacity and optional expansions are demand-driven; no unsupported rates, quantities, costs, dimensions, equipment counts or schedules are invented.
- [ ] Existing drafts are reconciled and cross-linked rather than duplicated or silently superseded.
- [ ] The active wiki remains self-contained for current Luna design intent; no frozen legacy file is linked as an active reference.
- [ ] No code, wiki, mission JSON, blueprint, operational data, recipe, schema or Rake file is changed by this planning task.

## Out of scope

- Final design or numeric specification of the lunar export transport.
- Final mass-driver architecture, payload, throughput or capture design.
- Final facility dimensions, equipment count, production rates, costs or construction schedule.
- Approval of a specific ore composition, alloy, refining recipe or material yield without evidence.
- Assuming full lunar self-sufficiency or eliminating Earth imports.
- Changing the owner-confirmed initial Luna mission baseline.
- Implementing code, data, blueprints, operational data, recipes, missions, tests or Rake tasks.
- Updating active wiki design intent without a separate source-reconciliation and owner-confirmation step.
- Promoting, dispatching or assigning implementation work.
