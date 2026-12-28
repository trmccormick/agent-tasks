---
date: 2026-12-07
status: draft
priority: MEDIUM
type: planning
project: GalaxyGame
---

# Plan Smelter-Enabled Lunar Material Recovery and Production Expansion

**Status:** Draft — future capability planning; not approved for promotion or dispatch.

## Objective

Plan how the lunar smelter and the existing PVE/TEU industrial chain can expand Luna's ability to recover useful materials and produce manufacturing feedstocks from locally available resources.

The smelter extends the existing lunar production chain. It does not replace PVE/TEU and does not introduce a duplicate general regolith-mining system. Its purpose is to unlock additional useful material outputs beyond the early regolith handling, oxygen production, site leveling, and regolith-based 3D-printing capabilities already planned.

Treat this as a capability and production-expansion plan. Do not make every smelter process a mandatory step in the initial settlement deployment sequence.

## Draft facility references

The project already has generic structure templates: `structure_blueprint_v1` and `structure_operational_data_v1`. Use these as the established data schemas when reviewing facility definitions; do not infer or invent a new shared shell schema from repeated facility values.

The current `metal_smelter_facility_bp.json` and `metal_smelter_facility_data.json` are working drafts, not approved designs or locked requirements. The Nuclear Fuel Reprocessing Facility blueprint and operational data are also draft examples. Their repeated dimensions, slot layouts, and connection values are draft configuration choices, not proof that every facility should have the same shell.

Review how each facility should populate the existing templates. The blueprint template covers physical properties, required materials, construction requirements, power requirements, hazard level, and safety requirements. The operational-data template covers operating status, unit/module/rig slots, physical properties, connection systems, external connections, structural systems, and recommended fit. Keep the roles of the two files distinct and check actual implementation expectations before proposing changes.

Record mismatches between each draft blueprint and its operational data rather than silently reconciling them. In particular, the smelter draft specifies 2,500 kW operational consumption while its operational data specifies 1,000 kW power-distribution capacity. Determine whether these fields represent different concepts or a genuine incompatibility from the code and service contracts; do not assume either value is correct.

The future lunar craft-construction facility should also use the existing structure templates, with its own facility-specific values and fit. Its requirements may differ substantially in assembly/work areas, craft handling, logistics, maintenance, and service equipment. This task should identify what the existing templates can represent and document genuine schema gaps only where implementation evidence demonstrates them.

## Established direction

- PVE and TEU already cover regolith handling and oxygen production.
- Early regolith use includes site leveling and suitable feedstock for 3D printers. These uses should not wait for the smelter.
- The smelter provides a later path toward recovering additional useful materials from lunar feedstocks for manufacturing.
- The required recovery processes should be selected from actual downstream needs: structural components, construction materials, printer feedstocks, replacement parts, and other demonstrated Luna production requirements. Include the material needs of the L1 Depot, the identical near-LEO Depot, and L1 shipyards as those construction programs mature, alongside Luna-local consumers.
- Where lunar products may be exported through the hydrolox-transport and mass-driver system, verify their required form, processing state, handling, and transport compatibility; do not assume every recovered material is directly exportable.
- Orbital construction demand should guide scalable production and prioritization, but it does not make a complete smelter/refinery chain a gate to beginning L1 Depot construction. Lunar production can mature alongside the depot milestones, with imports covering deficits where needed.
- A complete refinery should not be designed up front by assumption. Start with the materials and processes that unlock meaningful production.
- Increased production capability should be evaluated as a set of selectable investments driven by demand, bottlenecks, available resources, power, and economics—not a fixed universal deployment order.

## Work required

1. Audit active Luna wiki guidance, PVE/TEU capabilities, smelter definitions and implementation, material/resource data, manufacturing recipes, structure and equipment requirements, existing tasks, and relevant tests.
2. Compare the smelter blueprint/operational-data pair with the Nuclear Fuel Reprocessing Facility draft pair. Identify shared shell fields, differences, omissions, inconsistencies, and any assumptions that the current structure model actually supports. Do not turn matching draft values into authoritative standards.
3. Audit the shell's structural and utility model separately from its specialized process fit: unit/module/rig slots, connection ports, power distribution, data, atmosphere/sealing, structural support, maintenance, and commissioning. Determine which are generic structure capabilities and which are facility-specific.
4. Map the existing chain from locally available feedstocks through PVE/TEU handling and processing to current outputs. Distinguish verified implementation from plans, placeholders, estimates, and historical concepts.
5. Identify the actual material requirements of near- and medium-term lunar manufacturing, especially construction facility expansion, 3D printing, structural members, panels, reinforcement, and maintenance/replacement parts.
6. Determine which required materials can plausibly be recovered or prepared through the smelter and associated processing stages. Identify necessary separation, concentration, refining, alloying, or finishing steps only where supported by the material and manufacturing requirements.
7. Distinguish feedstock preparation already handled by PVE/TEU from new smelter-enabled recovery processes. Avoid duplicating existing extraction, regolith handling, or oxygen production.
8. Identify the minimum useful initial smelter capability and later optional expansions. Organize options around material outputs, throughput constraints, power/thermal needs, and downstream consumers rather than a rigid deployment timeline.
9. Evaluate the supporting production chain: feedstock delivery, storage, power, heat management, consumables, waste/byproducts, maintenance, product handling, and transfer to manufacturing facilities. Use existing system models and services where available.
10. Assess production capacity as demand grows. Identify bottlenecks and possible ways to scale output, including parallel units, upgrades, process improvements, storage, or additional downstream manufacturing capacity where evidence supports them.
11. Determine which products can feed existing regolith printers or other manufacturing systems and which require different equipment or imported starter components.
12. Identify reusable generic tasks/services and genuine missing capabilities. Keep mission plans thin and allow the AI Manager to select production expansions as circumstances warrant.

## Deliverables

- Evidence-based current-state map of PVE/TEU and smelter responsibilities.
- Comparison of the smelter and nuclear facility draft shells, separating common structural/utility concepts from facility-specific processing and safety requirements.
- Assessment of whether a reusable facility-shell pattern exists in current code/data, or is only repeated draft configuration.
- Demand-driven material requirements list tied to actual downstream products and equipment.
- Material recovery/process matrix identifying existing, partial, missing, proposed, and unresolved capabilities.
- Minimum useful smelter capability and optional production-expansion opportunities.
- Capacity/bottleneck analysis covering feedstock, power, thermal handling, processing, maintenance, storage, and manufacturing demand where modeled.
- Local-versus-imported assessment for enabling equipment, specialized components, and initial production inputs.
- Candidate wiki updates and implementation tasks for confirmed gaps; record conflicts in GalaxyGame `NEEDS_REVIEW.md`.

## Acceptance criteria

- [ ] PVE/TEU remain the established baseline for regolith handling and oxygen production.
- [ ] Early site leveling and regolith-based 3D printing do not depend on smelter commissioning.
- [ ] Smelter planning focuses on additional useful material recovery and manufacturing feedstocks, not duplicate general mining.
- [ ] The two facility draft pairs are compared without treating matching draft values as approved standards.
- [ ] Shared shell structure/utility capabilities are distinguished from specialized processing equipment and facility-specific requirements.
- [ ] Blueprint/operational-data discrepancies, including the draft power-capacity mismatch, are recorded as unresolved until implementation evidence settles them.
- [ ] Process selection is tied to actual downstream material needs rather than an assumed complete refinery.
- [ ] Initial capability and later production expansions are separable options.
- [ ] Production expansion is demand- and bottleneck-driven, not locked to a fixed deployment sequence.
- [ ] Existing code/data/services are audited before proposing new systems or numeric parameters.
- [ ] No unsupported material yields, throughput, energy use, costs, equipment counts, or schedules are invented.
- [ ] No code, operational data, blueprints, or mission JSON is changed as part of this planning task.

## Out of scope

- Replacing PVE/TEU or creating another general regolith extraction system.
- Making the smelter a prerequisite for early leveling or regolith-based 3D printing.
- Designing every possible lunar refining process before downstream demand is established.
- Declaring a generic facility shell or finalizing either uploaded facility design.
- Forcing smelter commissioning or every expansion into a single fixed mission sequence.
