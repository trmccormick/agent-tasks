---
date: 2026-12-04
status: draft
priority: MEDIUM
type: planning
project: GalaxyGame
---

# Lunar Transport and Cislunar Depot Capability Map

## Objective

Map the post-arrival lunar transport and orbital infrastructure requirements, including the hydrolox/mass-driver logistics concept, L1 Depot, identical near-LEO Depot, and L1 shipyards.

## Scope

- Identify the capability and production thresholds needed before Luna can build and operate its own material transport.
- Trace PSR water extraction, H₂/O₂ production, hydrolox conditioning and storage, and the equipment required to support transport.
- Determine how mass-driver infrastructure and hydrolox-powered transports divide the work of moving lunar materials toward L1. Do not decide this from assumptions; evaluate the existing design notes and record open engineering questions.
- Map cargo classes: bulk lunar materials, manufactured structural assemblies, propellant, and Earth-imported high-technology equipment.
- Identify L1 receiving, storage, transfer, assembly, and maintenance needs.
- Map construction of the L1 Depot first, then an identical near-LEO Depot, then L1 shipyards. Do not make local methane production a prerequisite for starting either depot; imported methane bridges HLT refueling while Venus CO₂ harvesting and Sabatier production scale alongside the construction program.
- Identify which workstreams can progress concurrently and which are true dependencies.
- Inventory existing station/depot construction Rake scripts and specs; do not add duplicate validation tasks without need.

## Existing validation entry points to inspect

- galaxy_game/lib/tasks/lunar_base_pipeline.rake — older manifest-driven base construction path.
- galaxy_game/lib/tasks/luna_mission.rake — V2 mission execution path and manifest inventory seeding.
- galaxy_game/lib/tasks/cislunar_infrastructure.rake — currently provisions organizations/accounts and records an initial contract; do not assume it constructs a depot.
- galaxy_game/lib/tasks/structures_assembly_validation.rake — uses mocked lookup data; do not treat it as proof of live depot assembly.
- galaxy_game/lib/tasks/lunar_precursor_mission_validation.rake — contains the existing L1/LEO supply validation but is tied to superseded early Venus/Titan sequencing.

Classify each task's actual state changes, input files, dependencies, and test coverage before choosing one for integrated depot/transport validation. Reuse/extend an appropriate entry point rather than creating a duplicate.

## Explicit exclusions

- No application code or raw JSON changes.
- No vehicle blueprint, engine, tank, mass-driver throughput, payload, or economic values invented.
- Do not use HLT Mk1 as the lunar-built export transport.
- Do not make Venus or Titan harvesting a prerequisite for the early hydrolox transport system.

## Deliverables

1. Capability and dependency map from first crew/H₂ production through regular lunar deliveries to L1.
2. Imported vs lunar-manufactured components and material flow table.
3. L1 → identical LEO → L1 shipyard construction requirements and concurrency map.
4. Existing code, blueprint, operational-data, Rake, and test references.
5. Candidate implementation feature boundaries; one future phase per coherent feature and one branch per phase.



## Iterative review boundary

This is an initial capability-mapping pass, not a final tuned mission design. Haiku's tuning of the existing `missions_v2` material yesterday is the current baseline; preserve that work and review it in context rather than rebuilding the structure. Review the supplied V1 L1 construction profiles and their component plans incrementally to determine which capabilities and stages are genuinely required, reusable, optional, superseded, or still unresolved. Claude's L1/shipyard blueprint work is not complete, so do not freeze blueprint-dependent quantities, materials, equipment, crew, schedules, costs, or success criteria. Record open questions and evidence, then derive additional focused Qwen tasks as real gaps emerge. Do not try to finish every profile or resolve every V1 discrepancy in this pass.

The current `missions_v2` folder is the working source. Follow its existing `mission_plans/`, `phases/`, `profiles/`, `tasks/`, and `manifests/` organization and inspect actual code/path resolution. Treat current files as first-pass mission material under ongoing tuning, not as final specifications. Reuse the existing task library; create or revise generic reusable tasks only where review demonstrates a genuine gap. Do not use the removed, unauthorized HLT Prototype Demonstrator as a reference.

## Acceptance criteria

- L1 Depot is first, near-LEO Depot second and identical in design, L1 shipyards third.
- Hydrolox and mass-driver roles are both represented without prematurely fixing their detailed architecture.
- The plan accounts for production, storage, transfer, maintenance, receiving, and material handling.
- Concurrency and real dependencies are explicit.
- No implementation is dispatched and no unverified quantities are asserted.