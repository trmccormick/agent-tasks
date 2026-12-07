# Phobos and Deimos Starter Mining Outposts

**Status:** Draft — provisional planning  
**Priority:** Later / exploratory; design task only, not an implementation dispatch.

## Purpose

Define the first practical development stage for Phobos and Deimos as two distinct, small mining outposts in their existing Mars orbits. The goal is a playable, internally consistent game plan—not a claim that real deposits or engineering details are known.

Use explicit, tunable game-world composition assumptions so the AI Manager can make concrete development choices. Revisit quantities and recipes during balancing without requiring a new architecture.

## Starting game-world resource profiles

These are intentional gameplay assumptions, not assertions about confirmed real-world composition.

- **Phobos:** mixed rocky/silicate feedstock, iron/nickel-bearing material, and some water-/volatile-bearing deposits. Give it a balanced mining profile that supports modest mineral/metal processing and basic fabrication.
- **Deimos:** more carbon-/volatile-rich material, water-bearing deposits, and some rocky/mineral feedstock, with less emphasis on bulk metal production. Give it a profile suited to volatile extraction, separation, storage, and limited fabrication.

Keep exact abundance, accessibility, grade, and extraction yield configurable. Do not assign unsupported precision or assume the two moons have identical resource mixes.

## Shared starter-outpost capabilities

Both outposts begin small and build incrementally. The baseline capability set should include:

- Survey/prospecting and site selection.
- Communications and navigation support.
- Local power generation, distribution, and thermal management.
- Robotic excavation, collection, and material handling.
- Sorting/separation and limited pilot processing.
- Storage for raw materials, processed products, and operational supplies.
- Maintenance, repair, spare parts, and modest fabrication.
- Cargo handling and transfer to Mars-orbit logistics.

The outposts should be able to repair equipment and fabricate selected simple components or infrastructure parts when the required feedstock and recipes are available. They are not initially full refineries, shipyards, or large settlements.

## Moon-specific emphasis

- **Phobos:** prioritize mixed mineral extraction, modest metal/mineral concentration or refining, and fabrication of selected structural/mechanical parts where the assumed feedstock supports it.
- **Deimos:** prioritize water/volatile extraction and separation, storage/transfer, carbon-bearing material handling, and fabrication of selected consumables or simple components where supported.
- Both may share equipment classes, but do not force identical manifests, throughput, or facility layouts. The AI Manager should select modules based on the resource profile and local operating needs.

## Protected work and living volume

Assess natural cavities or sheltered terrain first, but do not make their availability a prerequisite.

If no suitable natural cavity is available, allow the small-body tug's hollowing laser to excavate a purpose-built cavity in the host moon. The excavated cavity can become the enclosed volume for a Worldhouse after structural assessment, access installation, reinforcement as needed, sealing, pressure testing, and commissioning.

Review `CelestialBodies::Features::ExcavatedCavity` as the current implementation reference. It models host-body association, dimensions/estimated volume, rotation-related structural stress, suitability/cost adjustments, advantages/challenges, and pressurization eligibility when enclosed and all openings are sealed. Verify whether the tug hollowing operation and the construction/sealing lifecycle are implemented elsewhere before proposing new runtime work.

The Worldhouse is the environmental enclosure; workshops, processing equipment, storage, life support, and other internal facilities remain separate structures/assets. Hollowing is local cavity construction, not whole-moon conversion.

## Relationship to Mars orbital infrastructure

- Phobos and Deimos remain in their existing orbits.
- Their mining outposts are separate from the Mars-orbit depot and station.
- They can supply resources to the Mars orbital network, but the depot/station are independently constructed assets.
- Do not require Atlas or moon relocation for this plan.
- Cyclers remain transport and temporary staging assets, not permanent stations.

## Design references

Use Luna, Psyche Mining Hub, Puck Conversion Hub, Rhea Resource Extraction, Ceres, and Ariel as a library of candidate capabilities and patterns. Reuse appropriate functions, not complete architectures. Luna's resource chain and construction assumptions are not automatically transferable.

## Expected result

1. A concise Phobos starter-outpost capability and development plan.
2. A concise Deimos starter-outpost capability and development plan.
3. A shared-versus-moon-specific capability matrix.
4. A configurable resource/processing/fabrication assumption set suitable for later game data.
5. A natural-cavity versus hollowed-cavity decision flow, including the Worldhouse sealing and commissioning steps.
6. A short implementation gap list grounded in current code, without changing runtime code, blueprints, or mission JSON.

## Constraints

- Treat composition profiles as game assumptions and label them clearly.
- Keep this a draft planning task; do not promote or dispatch it.
- Do not modify mission profiles, runtime code, blueprints, or operational data.
- Do not invent precise resource percentages, production rates, cavity dimensions, pressure targets, or laser performance.
- Keep the first outposts small, useful, and incrementally expandable.
