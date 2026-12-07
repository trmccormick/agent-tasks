# Phobos and Deimos Starter Mining Outposts

**Status:** Draft — provisional planning  
**Priority:** Later / exploratory; design task only, not an implementation dispatch.

## Purpose

Define the first practical development stage for Phobos and Deimos as two small mining outposts in their existing Mars orbits. Use the Luna settlement/outpost pattern as a starting capability baseline, adapted to the two moons and their survey findings. The goal is a playable survey-driven development loop, not a predetermined resource manifest.

## Scenario role in capability planning

Treat this outpost concept as a scenario used to test and discover shared capabilities, not as a fixed resource or construction manifest. As questions arise about composition, site selection, equipment, processing, or logistics, trace each prerequisite to existing wiki intent, code, tests, completed work, and related drafts before proposing something new. Capture cross-cutting prerequisites in their owning foundation group rather than duplicating their design here. See [Scenario-Driven Capability Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/design/scenario_driven_capability_discovery.md).

## Survey-first resource and site characterization

This outpost plan depends on the shared [Astronomy and Survey Foundation](../astronomy-and-survey-foundation/README.md), not a moon-specific survey implementation. Do not assign Phobos or Deimos fixed resource compositions. Their individual hidden physical inventories and the knowledge available to the AI Manager must remain distinct.

Use the survey wiki as the authoritative description of observation, discovery, uncertainty, provenance, and inventory boundaries. An orbital survey should characterize each moon's broad composition and likely resource-bearing regions, not claim exact deposit locations or mine-ready quantities. Follow with local prospecting at candidate sites to refine location, depth, grade/concentration, quantity, and accessibility where instruments support those estimates. Preserve observations separately from accepted discoveries. Survey reveals or refines knowledge; it does not create physical resources. Extraction consumes the authoritative geological inventory.

The shared lazy resource-materialization behavior must be validated with RSpec before mining workflows rely on it. This is an earlier Luna dependency as well as a prerequisite for any Phobos/Deimos implementation that uses the same mechanism; see the [lazy resource materialization task](../astronomy-and-survey-foundation/2026-12-07-HIGH-IMPL-LAZY-RESOURCE-MATERIALIZATION-AND-RSPEC-COVERAGE.md).

The foundation audit must reconcile the existing ResourceDeposit model and older lazy-on-survey deposit design before this outpost plan is finalized. Do not assume that the complete survey-to-discovery pipeline is already implemented.

## Starter outpost baseline

Both moons receive a small initial outpost, using the Luna pattern as a starting baseline for capabilities rather than copying its exact manifest or sequence. Initial capabilities should be sufficient to conduct follow-up surveys and begin limited operations:

- Survey/prospecting and site characterization.
- Communications and navigation support.
- Local power generation, distribution, and thermal management.
- Robotic access, excavation, collection, and material handling.
- Basic sorting and limited pilot processing.
- Storage for raw materials, processed products, and operational supplies.
- Maintenance, repair, spare parts, and modest fabrication.
- Cargo handling and transfer to the separate Mars-orbit logistics network.

Keep initial processing and fabrication deliberately limited. The outposts should support repairs and incremental growth, not begin as full refineries, shipyards, or large settlements.

## AI Manager adaptation after survey

The AI Manager should use survey discoveries and operational constraints to choose each moon's next development steps. It may select different extraction targets, processing modules, fabrication capability, storage, or site layouts for Phobos and Deimos. Do not predetermine which moon is richer in metals, volatiles, water, or any other resource.

Use the supplied Luna, Psyche, Puck, Rhea, Ceres, and Ariel examples as a library of candidate capabilities and patterns. Reuse appropriate functions, not complete architectures. Compare alternatives against discovered resources, accessibility, expected yield, equipment and transport cost, power/thermal needs, maintenance, and strategic value.

## Protected work and living volume

Use survey results to assess natural cavities, sheltered terrain, and potential excavation sites. A suitable natural cavity is preferred when the survey supports its use, but it is not a prerequisite for a protected outpost.

If no suitable natural cavity or sheltered site is available, allow the small-body tug's hollowing laser to excavate a purpose-built local cavity in the host moon. This is local site preparation, not whole-moon hollowing or conversion. The cavity may become a Worldhouse after structural assessment, access installation, reinforcement as needed, enclosure, sealing, pressure testing, and commissioning.

Review `CelestialBodies::Features::ExcavatedCavity` as the current implementation reference. It models host-body association, dimensions/estimated volume, rotation-related structural stress, suitability/cost adjustments, advantages/challenges, and pressurization eligibility when enclosed and all openings are sealed. Verify whether tug-laser excavation and the construction/sealing lifecycle are implemented elsewhere before proposing new runtime work.

The Worldhouse is the environmental enclosure; workshops, processing equipment, storage, life support, and other internal facilities remain separate structures/assets.

## Relationship to Mars orbital infrastructure

- Phobos and Deimos remain in their existing orbits.
- Their mining outposts are separate from the Mars-orbit depot and station.
- They can supply resources to the Mars orbital network, but the depot/station are independently constructed assets.
- Do not require Atlas or moon relocation for this plan.
- Cyclers remain transport and temporary staging assets, not permanent stations.

## Expected result

1. A small starter-outpost plan for each moon using a shared baseline capability set.
2. A survey-to-discovery data flow that distinguishes unknowns, observations, accepted discoveries, and authoritative geological inventory.
3. A shared-versus-moon-specific capability matrix driven by survey findings, not assumed compositions.
4. A configurable process for the AI Manager to select extraction, processing, and fabrication modules after discoveries.
5. A natural-cavity versus tug-hollowed-cavity decision flow, including Worldhouse sealing and commissioning.
6. A short implementation gap list grounded in current code and design notes, without changing runtime code, blueprints, or mission JSON.

## Constraints

- Do not hard-code Phobos or Deimos resource composition in this plan.
- Clearly distinguish intended survey gameplay from implemented runtime behavior.
- Do not assume lunar-style regolith or copy Luna's resource chain unchanged.
- Keep this a draft planning task; do not promote or dispatch it.
- Do not modify mission profiles, runtime code, blueprints, or operational data.
- Do not invent precise resource percentages, production rates, cavity dimensions, pressure targets, or laser performance.
- Keep the first outposts small, useful, and incrementally expandable.
