---
date: 2026-12-07
status: draft
priority: MEDIUM
type: planning
project: GalaxyGame
---

# Plan Lunar Regolith Handling and Early Construction-Feedstock Production Expansion

**Status:** Draft — future capability planning; not approved for promotion or dispatch.

## Objective

Assess how to increase Luna's existing regolith-handling and early construction-feedstock production capabilities so site preparation and regolith-based 3D printing can support settlement growth.

This is a production-capacity and capability-improvement task, not a new general mining-system design and not a mission deployment step. Existing PVE and TEU capabilities already cover regolith handling and oxygen production. Build on those systems and their actual implemented responsibilities.

## Established direction

- Early regolith use includes leveling and preparing sites for landing, equipment placement, construction, and settlement expansion.
- Suitable regolith is also an early feedstock for 3D printers and regolith-based construction products where the current printer/process supports it.
- PVE and TEU already provide the relevant baseline regolith/oxygen capabilities. Do not create a duplicate general regolith mining or harvesting system.
- Raw regolith availability does not mean unlimited processed feedstock or unlimited construction throughput. Equipment capacity, power, processing, movement, printer availability, maintenance, and operating time can all constrain production.
- This work is about increasing useful production and reducing bottlenecks, not assuming that every production upgrade must be deployed in a prescribed order.

## Work required

1. Audit the active Luna wiki, current PVE/TEU definitions and implementation, relevant resource/material data, 3D-printer capabilities, leveling/site-preparation systems, mission tasks, and tests.
2. Separate demonstrated capability from declared data, planned capability, estimates, stubs, and mission-specific orchestration.
3. Establish which regolith streams/products are currently available to site preparation and printers. Do not treat raw, moved, screened, processed, and printer-ready material as interchangeable unless the implementation does.
4. Identify production bottlenecks and candidate improvements, such as additional or upgraded equipment, parallel processing, improved material handling/storage, better power availability, printer throughput, maintenance support, or reduced movement overhead. Include only candidates supported by actual system needs and code/data evidence.
5. Evaluate production expansion in terms of useful output and operational cost. Account for power, equipment, maintenance, processing, transport, and labor/robotic support where modeled; do not invent numeric rates or costs.
6. Keep site leveling and printer feedstock as distinct consumers where their material preparation or handling requirements differ.
7. Identify reusable generic tasks/services and any genuine capability gaps. Do not add mission-specific duplicates or redesign PVE/TEU without evidence.
8. Record possible improvements as independently selectable capability investments. The AI Manager/mission planning system may choose among them based on demand, resources, costs, and strategic priorities; do not encode a rigid universal deployment order.

## Deliverables

- Evidence-based baseline of existing PVE/TEU regolith handling and oxygen production responsibilities.
- Current production-path map from regolith acquisition/handling to site-preparation use and 3D-printer feedstock.
- Bottleneck and capacity assessment, distinguishing verified constraints from unknowns.
- Candidate production-expansion options with prerequisites, benefits, tradeoffs, and evidence; no unsupported engineering values.
- Recommendations for active wiki updates and candidate implementation tasks only where a confirmed gap exists.
- Any conflicts between active wiki, code, data, and historical documents recorded in GalaxyGame `NEEDS_REVIEW.md`.

## Acceptance criteria

- [ ] Existing PVE/TEU regolith capabilities are reused; no duplicate general mining system is proposed.
- [ ] Early site leveling and regolith-based 3D printing are treated as existing use cases that can be scaled.
- [ ] Raw regolith, handled regolith, processed feedstock, and printer-ready material are distinguished where supported by the system.
- [ ] Production improvements are driven by demonstrated bottlenecks and demand.
- [ ] Candidate expansions remain independently selectable and are not forced into a fixed deployment sequence.
- [ ] No unsupported production rates, equipment counts, power values, costs, or schedules are invented.
- [ ] No code, operational data, blueprints, or mission JSON is changed as part of this planning task.

## Out of scope

- Designing a second general regolith mining/harvesting system.
- Replacing or duplicating PVE/TEU.
- Treating the smelter as a prerequisite for early site leveling or existing regolith-based 3D printing.
- Defining the complete lunar refinery or smelter process chain.
- Locking production upgrades to the initial settlement deployment sequence.
