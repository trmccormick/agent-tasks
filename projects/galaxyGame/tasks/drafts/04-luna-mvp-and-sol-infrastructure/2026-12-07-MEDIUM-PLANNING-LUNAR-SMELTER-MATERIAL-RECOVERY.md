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

## Established direction

- PVE and TEU already cover regolith handling and oxygen production.
- Early regolith use includes site leveling and suitable feedstock for 3D printers. These uses should not wait for the smelter.
- The smelter provides a later path toward recovering additional useful materials from lunar feedstocks for manufacturing.
- The required recovery processes should be selected from actual downstream needs: structural components, construction materials, printer feedstocks, replacement parts, and other demonstrated Luna production requirements.
- A complete refinery should not be designed up front by assumption. Start with the materials and processes that unlock meaningful production.
- Increased production capability should be evaluated as a set of selectable investments driven by demand, bottlenecks, available resources, power, and economics—not a fixed universal deployment order.

## Work required

1. Audit active Luna wiki guidance, PVE/TEU capabilities, smelter definitions and implementation, material/resource data, manufacturing recipes, structure and equipment requirements, existing tasks, and relevant tests.
2. Map the existing chain from locally available feedstocks through PVE/TEU handling and processing to current outputs. Distinguish verified implementation from plans, placeholders, estimates, and historical concepts.
3. Identify the actual material requirements of near- and medium-term lunar manufacturing, especially construction facility expansion, 3D printing, structural members, panels, reinforcement, and maintenance/replacement parts.
4. Determine which required materials can plausibly be recovered or prepared through the smelter and associated processing stages. Identify necessary separation, concentration, refining, alloying, or finishing steps only where supported by the material and manufacturing requirements.
5. Distinguish feedstock preparation already handled by PVE/TEU from new smelter-enabled recovery processes. Avoid duplicating existing extraction, regolith handling, or oxygen production.
6. Identify the minimum useful initial smelter capability and later optional expansions. Organize options around material outputs, throughput constraints, power/thermal needs, and downstream consumers rather than a rigid deployment timeline.
7. Evaluate the supporting production chain: feedstock delivery, storage, power, heat management, consumables, waste/byproducts, maintenance, product handling, and transfer to manufacturing facilities. Use existing system models and services where available.
8. Assess production capacity as demand grows. Identify bottlenecks and possible ways to scale output, including parallel units, upgrades, process improvements, storage, or additional downstream manufacturing capacity where evidence supports them.
9. Determine which products can feed existing regolith printers or other manufacturing systems and which require different equipment or imported starter components.
10. Identify reusable generic tasks/services and genuine missing capabilities. Keep mission plans thin and allow the AI Manager to select production expansions as circumstances warrant.

## Deliverables

- Evidence-based current-state map of PVE/TEU and smelter responsibilities.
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
- Forcing smelter commissioning or every expansion into a single fixed mission sequence.
