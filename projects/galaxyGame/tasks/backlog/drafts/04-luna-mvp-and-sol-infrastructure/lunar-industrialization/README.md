# Luna Industrialization and Hybrid Craft Production

**Status:** Draft workstream organization — planning and reconciliation only. Not approved for implementation or dispatch.

## Purpose

Define how the Luna settlement grows from its established human-habitable bootstrap into an industrial base capable of manufacturing useful bulk products and, eventually, assembling and commissioning its own lunar-built transport craft.

The intended production model is **hybrid**:

- Luna supplies the bulk mass and products it can realistically extract, process, and manufacture: regolith-derived construction products, structural members, panels, shielding mass, and later recovered metals/alloys and other qualified products.
- Earth initially supplies precision and high-technology equipment that Luna cannot yet manufacture reliably: electronics, avionics, sensors, control systems, specialist machinery, precision mechanisms, and other components whose local production capability has not been demonstrated.
- Luna integrates these imported components with locally produced structures and materials into finished equipment and transport craft.
- Local capability expands when resource availability, processing, manufacturing, quality control, power, maintenance, and economics justify it. Imports remain available to cover gaps; local production is not assumed to become total independence.

This workstream connects the lava-tube settlement and its industrial facilities to the lunar export system. It does not replace the existing mission, fuel, Worldhouse, mining, smelter, construction-facility, or transport drafts.

## Owner-confirmed baseline and constraints

- The initial Luna build baseline remains Precursor 1 (tank farm, power/ISRU foundation, boom-mounted construction printer and second fission unit), Precursor 2 (lava-tube settlement setup and third fission unit), then the First Human Mission (crew arrival and start of PSR ice mining). Do not reopen or silently reassign this baseline.
- The main 3D printer produces I-beams for solar-array support structures and regolith-derived panels primarily for lava-tube construction. Its P1/P2 placement and related solar-farm timing remain subject to the existing power audit.
- Early PVE/TEU regolith handling, site preparation and suitable regolith-printing feedstock are distinct from later ore mining and smelter-enabled metal recovery. Do not make the smelter a prerequisite for basic early regolith construction.
- Ore mining and PSR ice mining depend on the shared resource/deposit spawning system. PSR ice mining starts with the first crew, not in the robotic precursor missions.
- The lava tube is the settlement's protected growth environment and is intended to be sealed as a gas-retaining Worldhouse. Sealing does not mean filling the entire tube to habitat pressure. Starter habitats and any specialized pressure-controlled spaces retain their own pressure boundaries.
- Robotic construction, local production, lava-tube development, and human operations continue in parallel when their actual prerequisites and safety constraints permit.
- The lunar construction/service facility must be built and commissioned before Luna can construct its future locally produced transport craft.
- The intended lunar export path combines mass-driver infrastructure with hydrolox-powered Luna-built transport. The exact division of work, launch/capture interfaces, payloads and throughput remain open.
- Strategic orbital milestones remain L1 Depot first, an identical near-LEO Depot second, then L1 shipyards. Luna's industrial expansion supports these milestones but does not need to finish in full before depot construction begins.

## Core system model

Treat Luna industrialization as a connected chain with explicit handoffs:

1. **Resource discovery and extraction:** survey and materialize deposits through the shared resource/deposit system; harvest and prepare regolith; begin PSR ice mining with the first crew; assess separate mineral-bearing ore extraction.
2. **Feedstock preparation and processing:** separate existing PVE/TEU responsibilities from ore preparation, water processing, electrolysis, smelting, refining, glass production and other later processes.
3. **Bulk-material manufacturing:** produce basic regolith panels, I-beams and other verified printed products early; add metal/alloy, glass/metal and advanced products only when their feedstocks and processes are demonstrated.
4. **Lava-tube settlement and industrial facilities:** establish internal structures, utilities, protected work areas, logistics routes, storage, maintenance and quality/inspection capability. Determine which industrial processes belong inside the tube and which need isolated or surface-adjacent facilities.
5. **Hybrid component supply:** match locally produced bulk components with Earth-imported precision equipment and specialist parts. Track each component by source, required process, qualification, maintenance and replacement path.
6. **Craft manufacturing and commissioning:** construct the lunar transport facility, receive or manufacture components, assemble the craft, integrate imported systems, test, qualify, load propellant and commission it for operation.
7. **Surface-to-orbit logistics:** move finished cargo and structural assemblies from production to staging, launch/capture or vehicle loading, then deliver them to L1 and later between orbital structures as the transport architecture supports.

Every handoff must be checked. A product is not an orbital export merely because it can be manufactured: its dimensions, mass, packaging, attachment/handling points, launch environment, receiving/capture method, destination and transport compatibility must also be established.

## Workstream composition

The planning work is organized around the existing drafts below. Keep those tasks in their current folders; do not duplicate or move them merely to make the folder tree look uniform.

### Resource and feedstock foundation

- [Lunar regolith production expansion](../2026-12-07-MEDIUM-PLANNING-LUNAR-REGOLITH-PRODUCTION-EXPANSION.md) — early regolith feedstock, site preparation, printing inputs and capacity.
- [Lunar ore mining capability](../2026-12-07-MEDIUM-PLANNING-LUNAR-ORE-MINING-CAPABILITY.md) — mineral-bearing deposits, extraction, preparation and smelter feedstock.
- [Lunar smelter and material recovery](../2026-12-07-MEDIUM-PLANNING-LUNAR-SMELTER-MATERIAL-RECOVERY.md) — demand-driven metal/material recovery and production feedstocks.
- [Luna fuel production](../luna-fuel-production/README.md) — PSR water, H₂/O₂, hydrolox, cryogenic systems and later methane.

### Lava-tube settlement and industrial environment

- [Worldhouse expansion](../worldhouse-expansion/README.md) — internal structure portfolio, shared infrastructure, growth and local construction strategy.
- [Lava-tube construction and sealing](../worldhouse-expansion/05-luna-lava-tube-construction-and-sealing.md) — physical enclosure, sealing and pressure validation.
- [AccessPoint and lava-tube construction architecture](../access-and-lava-tube-construction/README.md) — geological access points, engineered interfaces and construction lifecycle.

### Manufacturing and export

- [Lunar construction and service facility](../lunar-construction-facility/2026-12-07-MEDIUM-PLANNING-LUNAR-CONSTRUCTION-AND-SERVICE-FACILITY.md) — the facility that must be commissioned before lunar transport craft construction; also evaluates HLT servicing separately.
- [Lunar transport and cislunar infrastructure](../lunar-transport-and-cislunar-infrastructure/README.md) — mass drivers, hydrolox transport, orbital receiving and depot/shipyard milestones.
- [Luna mission and capability map](../mission-capability-map/README.md) — mission timing, delivery, dependencies, concurrency and verification.

### Deferred future energy and fusion placeholders

- [Future Luna He-3 and Fusion Industry](future-he3-and-fusion/README.md) — **incomplete placeholders only; deferred from current planning**. Reserves later work on He-3 recovery/export/allocation, application-specific fusion reactor families and fuel cycles, and Luna's possible manufacturing/support role. These items do not block the current industrialization capability map or alter the early settlement sequence.

### Integration task

[2026-12-29 integrated industrialization and hybrid craft-production capability map](2026-12-29-HIGH-PLANNING-LUNA-INDUSTRIALIZATION-AND-HYBRID-CRAFT-PRODUCTION.md) is the coordinating task for this workstream. It must reconcile the component tasks into one evidence-based capability, dependency and material-flow model. It must not repeat their detailed design work or silently decide unresolved engineering questions.

## Facility-location principle: lava tube and surface interface

The lava tube is the protected settlement and industrial base, but do not assume every manufacturing or craft-assembly operation must physically fit inside it.

Assess a **connected industrial campus** with:
- protected production, integration, maintenance, precision work and inventory spaces inside the lava-tube settlement where environmental and access requirements permit;
- suitable separation between dusty/hot/heavy processes and clean electronics, precision assembly, crew habitation and medical/biological areas;
- surface-connected receiving, heavy cargo handling, staging, large-format fabrication, craft assembly, test and launch interfaces where the actual craft dimensions and operations require them;
- safe, maintainable movement of materials and large assemblies between the tube and surface facilities.

Determine whether the transport craft can be assembled inside the tube, assembled in a surface-adjacent bay, or built through a staged combination. This depends on verified tube geometry, access-point dimensions, lifting/handling capability, assembly envelope, thermal and contamination control, and launch/egress requirements. Do not invent a craft size or assume that the lava-tube entrance can pass a completed vehicle.

## Industrialization principles

- Treat local production as an evidence-based capability, not a blanket assumption that lunar resources can replace Earth imports.
- Separate raw feedstock, prepared feedstock, intermediate products, finished bulk components, precision components, and integrated assemblies.
- Keep PVE/TEU regolith handling and oxygen production distinct from PSR ice mining and mineral ore mining.
- Do not treat regolith as a finished, cost-free building material. Account for collection, conditioning, processing, power, equipment wear, maintenance, transport and quality.
- Do not assume one printer, smelter or facility performs every manufacturing role. Identify actual equipment and process interfaces.
- Do not assume the smelter, glass line, ore mine, or every later industrial expansion must be commissioned before basic regolith construction or early settlement growth.
- Imported precision components may remain necessary even after Luna can manufacture most structural mass. Evaluate local substitution only where the full process chain and quality assurance are credible.
- Include imported enabling equipment, machine tools, metrology, calibration, software/controls and replacement parts in the bootstrap plan. Do not assume the first local factory can build all of its own production equipment.
- Keep the initial industrial facility and transport-manufacturing facility distinct in purpose, even if they share some structures, utilities, handling equipment or workshops.
- Do not treat LTR-100 or LTR-200 robots as the lunar export transport craft. They serve local surface logistics and orbital/station cargo-transfer roles respectively; the lunar-built export craft is a separate vehicle capability.
- Preserve concurrency. Show prerequisite relationships and resource conflicts rather than imposing one serial mission queue.

## Required integrated deliverables

- A source-backed industrial capability map, distinguishing implemented, partially implemented, proposed, placeholder and unknown capabilities.
- A material and component flow map from lunar resource/deposit discovery through extraction, processing, manufacturing, assembly and export.
- A local-versus-imported component matrix, including initial bootstrap equipment and likely precision/electronics imports.
- A facility and site architecture showing lava-tube internal roles, surface-connected heavy operations, environmental separation and cargo interfaces.
- A dependency graph identifying true prerequisites, optional capacity investments and activities that can proceed concurrently.
- A craft-manufacturing readiness assessment, including facility construction, equipment/tooling, imported components, integration, testing, commissioning and maintenance.
- An export-readiness assessment connecting product form and handling to mass-driver/transport interfaces and orbital receiving.
- A list of unresolved owner decisions and engineering questions; do not silently turn them into approved design.
- Candidate focused implementation tasks only after the audit establishes genuine gaps.

## What this README does not authorize

No application code, mission JSON, blueprints, operational data, recipes, schemas, wiki design intent, Rake tasks, branch creation, implementation dispatch or promotion is authorized by this planning workstream. Existing task drafts remain drafts until separately reviewed and authorized.
