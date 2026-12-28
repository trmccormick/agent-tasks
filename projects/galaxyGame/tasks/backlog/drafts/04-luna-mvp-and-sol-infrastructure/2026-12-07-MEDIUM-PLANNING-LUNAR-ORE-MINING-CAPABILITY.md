# Draft: Lunar Ore Mining Capability and Equipment Assessment

**Status:** Draft — planning and refinement only  
**Project:** GalaxyGame  
**Area:** Luna MVP and Sol infrastructure

## Purpose

Assess what additional lunar mining capability is needed to extract mineral-bearing ore for the proposed Metal Smelter Facility and downstream manufacturing.

This is a distinct capability from the existing lunar regolith harvesting work and permanently shadowed region (PSR) ice mining. The task is to determine what the game already supports, what equipment or supporting systems are missing, and how ore extraction should supply the smelting/material-recovery chain.

**Shared prerequisite:** Ore mining and PSR ice mining both depend on the resource/deposit spawning system being operational. Ore extraction must not be treated as an independent source of deposits or as able to run while that system is inactive. Audit the shared spawning/materialization path and its operational integration before defining ore-mine readiness; coordinate with the astronomy and survey foundation rather than designing a parallel spawner.

This is not approval to implement a new mining system or finalize an equipment design.

## Existing capability boundaries

Preserve these distinctions during the audit:

- **Regolith harvesting:** Existing PVE/TEU work already covers general regolith handling. This includes early site preparation/leveling and suitable regolith feedstock for 3D printing. Do not create a duplicate general regolith-mining task.
- **PSR ice mining:** Targets water ice and has its own extraction, handling, storage, and processing requirements. Do not assume its equipment or operating workflow is automatically suitable for ore.
- **Ore mining:** Targets mineral-bearing deposits/material for metal recovery. Its extraction and material-preparation requirements need to be assessed separately.
- **Smelting/material recovery:** Covered by the separate lunar smelter planning draft. Coordinate interfaces with that work rather than duplicating smelter design here.

## Planning work

### 1. Audit existing mining and resource systems

Inspect current code, unit definitions, operational data, blueprints, recipes, resource definitions, services, mission tasks, and relevant wiki guidance.

Identify what currently exists for:
- Regolith excavation and handling through PVE/TEU
- PSR ice extraction and transport
- Mineral/ore deposits, if represented
- Excavation, drilling, crushing, sorting, loading, hauling, and storage equipment, if represented
- Material preparation or concentration before smelting
- Power, thermal management, maintenance, repair, and operator/automation support

Use the actual implementation as the baseline. Distinguish implemented capability from blueprint-only proposals, placeholders, and assumptions.

### 2. Determine how ore mining differs from ice mining

Establish the actual differences supported by the game data and identify unresolved requirements. Consider, where applicable:

- Deposit identification, surveying, and access
- Excavation or drilling methods
- Breaking, collecting, and moving solid mineral-bearing material
- Separation or concentration of useful ore from unwanted material
- Size reduction or other preparation required before smelting
- Storage, dust control, material containment, and transfer
- Equipment wear, maintenance, power, heat, and operating support
- Waste or tailings handling and possible reuse

Do not assume every listed operation requires a separate unit. Determine whether existing equipment can perform multiple roles and where genuinely different equipment is needed.

### 3. Establish the smelter feedstock interface

Coordinate with the Metal Smelter Facility planning draft to determine:

- What material forms the smelter can actually accept
- Whether ore can be delivered directly or requires preparation/concentration
- Which material identifiers, recipes, and outputs are implemented
- What quality, composition, or handling information the production chain needs
- Whether intermediate storage, transfer, or processing equipment is required

Do not invent ore grades, yields, extraction rates, energy use, equipment counts, or production costs. Record unsupported values as unresolved.

### 4. Identify a practical initial capability and optional expansions

Define the minimum useful ore-mining capability based on verified downstream demand and existing game systems. Include both Luna-local manufacturing demand and the growing material requirements of the L1 Depot, the identical near-LEO Depot, and L1 shipyards. Evaluate orbital demand as a driver for scalable production and export, not as a prerequisite for starting depot construction or for completing every lunar mining expansion.

Identify additional equipment and capacity expansions as independent options that can be selected when demand justifies them. Treat a material as an orbital-export candidate only where its actual form, processing state, and transport compatibility support that use. Do not impose a fixed sequence of all mining and industrial upgrades, and do not make optional expansions prerequisites for unrelated lunar activities.

Evaluate whether existing PVE/TEU equipment or supporting infrastructure can be extended or reused without duplicating its current responsibilities.

### 5. Check facility and logistics requirements

Determine whether ore extraction needs:
- A dedicated mining outpost or structure
- Mobile or fixed extraction equipment
- Loading and haulage equipment
- Ore staging/storage near the extraction site
- Dedicated power, communications, maintenance, or crew support
- Connections to the smelter/material recovery facility

Use the existing structure blueprint and operational-data templates if a supporting structure is justified. Do not assume a dedicated facility is necessary before examining the existing equipment and structure models.

## Deliverables

1. **Current capability inventory** identifying implemented, partial, proposed, placeholder, and missing functionality.
2. **Ore-versus-ice comparison** grounded in current unit definitions, recipes, data, and services.
3. **Equipment gap assessment** identifying which existing equipment can be reused and which additional equipment or support systems may be required.
4. **Smelter interface assessment** documenting verified feedstock requirements and unresolved handoffs.
5. **Initial capability proposal** plus independently selectable expansion options.
6. **Wiki updates** for confirmed durable decisions and unresolved questions.
7. **Candidate implementation drafts** only for gaps confirmed by the audit.

## Constraints and exclusions

- Do not create another general regolith-harvesting system; PVE/TEU already cover that responsibility.
- Do not treat ice-mining equipment as ore-mining equipment without evidence.
- Do not redesign the Metal Smelter Facility in this task; coordinate its input requirements with the separate smelter draft.
- Do not assume specific lunar ore deposits, mineral compositions, extraction methods, yields, or production rates that are not supported by current game data or approved project intent.
- Do not lock equipment designs, dimensions, mass, power, throughput, crew, costs, or schedules.
- Do not change code, blueprints, operational data, or mission JSON as part of this planning task.
- Keep this work in Draft status until reviewed and approved.

## Completion criteria

The task is ready for review when the team can explain, using repository evidence:

- What ore-mining capability already exists
- How it differs from existing regolith harvesting and PSR ice mining
- What additional equipment is genuinely needed
- How ore becomes usable smelter feedstock
- Which supporting facilities and logistics are required
- Which gaps merit separate implementation tasks and which remain unresolved
