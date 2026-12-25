# Phobos and Deimos Starter Mining Outposts

**Status:** Draft — provisional planning  
**Priority:** Later / exploratory; design task only, not an implementation dispatch.

## Purpose

Define a capacity-driven, expandable industrial mining program for Phobos and Deimos in their existing Mars orbits. Start with one small mining outpost on the moon that survey, resource, engineering, and logistics evidence identifies as the better initial site. Add the second outpost only when Mars construction/operating demand, resource diversity, resilience, or economics justify the additional capacity. Use the Luna settlement/outpost pattern as a capability reference, not a fixed manifest or identical build sequence. The goal is a playable survey-driven development loop, not a predetermined resource manifest.

## Scenario role in capability planning

Treat this outpost concept as a scenario used to test and discover shared capabilities, not as a fixed resource or construction manifest. As questions arise about composition, site selection, equipment, processing, or logistics, trace each prerequisite to existing wiki intent, code, tests, completed work, and related drafts before proposing something new. Capture cross-cutting prerequisites in their owning foundation group rather than duplicating their design here. See [Scenario-Driven Capability Discovery](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/design/scenario_driven_capability_discovery.md).

## Survey-first resource and site characterization

This outpost plan depends on the shared [Astronomy and Survey Foundation](../astronomy-and-survey-foundation/README.md), not a moon-specific survey implementation. Do not assign Phobos or Deimos fixed resource compositions. Their individual hidden physical inventories and the knowledge available to the AI Manager must remain distinct.

Use the survey wiki as the authoritative description of observation, discovery, uncertainty, provenance, and inventory boundaries. An orbital survey should characterize each moon's broad composition and likely resource-bearing regions, not claim exact deposit locations or mine-ready quantities. Follow with local prospecting at candidate sites to refine location, depth, grade/concentration, quantity, and accessibility where instruments support those estimates. Preserve observations separately from accepted discoveries. Survey reveals or refines knowledge; it does not create physical resources. Extraction consumes the authoritative geological inventory.

The shared lazy resource-materialization behavior must be validated with RSpec before mining workflows rely on it. This is an earlier Luna dependency as well as a prerequisite for any Phobos/Deimos implementation that uses the same mechanism; see the [lazy resource materialization task](../astronomy-and-survey-foundation/2026-12-07-HIGH-IMPL-LAZY-RESOURCE-MATERIALIZATION-AND-RSPEC-COVERAGE.md).

The foundation audit must reconcile the existing ResourceDeposit model and older lazy-on-survey deposit design before this outpost plan is finalized. Do not assume that the complete survey-to-discovery pipeline is already implemented.

## Starter outpost baseline

Only one moon receives the initial outpost. The first site's selection must be evidence-based and remains open until survey, accessibility, low-gravity engineering, resource, and transport comparisons are available. The second moon remains a future expansion option, not an initial prerequisite. The first outpost uses the Luna pattern as a starting baseline for capabilities rather than copying its exact manifest or sequence. Initial capabilities should be sufficient to conduct follow-up surveys and begin limited operations:

- Survey/prospecting and site characterization.
- Communications and navigation support.
- Local power generation, distribution, and thermal management.
- Anchoring/restraint and reaction-force management appropriate to extremely low gravity.
- Contained excavation, collection, sorting, and transfer methods that prevent uncontrolled material escape.
- Robotic access, excavation, collection, and material handling.
- Basic sorting and limited pilot processing.
- Storage for raw materials, processed products, and operational supplies.
- Maintenance, repair, spare parts, and modest fabrication.
- Cargo handling and transfer to the separate Mars-orbit logistics network.

Keep initial processing and fabrication deliberately limited. The outposts should support repairs and incremental growth, not begin as full refineries, shipyards, or large settlements.

## Capacity and second-outpost decision

The number of outposts is a capacity decision, not a fixed mission count. Establish the material demand for the Mars orbital depot/station, shipyards, maintenance, and recurring operations. Compare that demand with the first outpost's sustainable extraction, processing, fabrication, storage, and delivery throughput. Include power, maintenance, spare parts, equipment replacement, crew/robot availability, transport windows, and losses/costs. The second outpost is justified when it closes a demonstrated capacity shortfall, supplies a materially different resource portfolio, or provides worthwhile resilience at an acceptable lifecycle cost.

Do not assume the two moons have equal resources or identical operating costs. Keep the first site's identity open until survey and engineering evidence is available.

## Low-gravity engineering constraints

Phobos and Deimos surface gravity is extremely weak. The design review must explicitly assess how mining and industrial equipment stays anchored, how drilling/cutting reactions are managed, how loose material is contained, how equipment moves without uncontrolled recoil, and how collected cargo is secured for transfer. Compare surface processing with restrained orbital or nearby processing where it changes the mass/energy/logistics balance. These are game-scale feasibility and capacity questions; do not invent detailed hardware performance values.

## AI Manager adaptation after survey

The AI Manager should use survey discoveries and operational constraints to choose each moon's next development steps. It may select different extraction targets, processing modules, fabrication capability, storage, or site layouts for Phobos and Deimos. Do not predetermine which moon is richer in metals, volatiles, water, or any other resource.

Use the supplied Luna, Psyche, Puck, Rhea, Ceres, and Ariel examples as a library of candidate capabilities and patterns. Reuse appropriate functions, not complete architectures. Compare alternatives against discovered resources, accessibility, expected yield, equipment and transport cost, power/thermal needs, maintenance, and strategic value.

## Protected work and living volume

Use survey results to assess natural cavities, sheltered terrain, and potential excavation sites. A suitable natural cavity is preferred when the survey supports its use, but it is not a prerequisite for a protected outpost.

If no suitable natural cavity or sheltered site is available, allow the small-body tug's hollowing laser to excavate a purpose-built local cavity in the host moon. This is local site preparation only: the tug cannot relocate Phobos or Deimos and must not be treated as a moon mover. This is not whole-moon hollowing or conversion. The cavity may become a Worldhouse after structural assessment, access installation, reinforcement as needed, enclosure, sealing, pressure testing, and commissioning.

Review `CelestialBodies::Features::ExcavatedCavity` as the current implementation reference. It models host-body association, dimensions/estimated volume, rotation-related structural stress, suitability/cost adjustments, advantages/challenges, and pressurization eligibility when enclosed and all openings are sealed. Verify whether tug-laser excavation and the construction/sealing lifecycle are implemented elsewhere before proposing new runtime work.

The Worldhouse is the environmental enclosure; workshops, processing equipment, storage, life support, and other internal facilities remain separate structures/assets.

## Relationship to Mars orbital infrastructure

- Phobos and Deimos remain in their existing orbits as the initial mining-outpost plan. Improving their orbital stability is a separate long-term objective; it does not impose a fixed relocation date or require either moon to be moved to another destination.
- Their mining outposts are separate from the Mars-orbit depot and station.
- They can supply resources to the Mars orbital network, but the depot/station are independently constructed assets.
- Do not require Atlas or moon relocation for this initial in-place mining-outpost plan. The tug cannot move Phobos or Deimos. The intended concept is to install slag engines on the moons and use locally available industrial slag as their propellant for low-thrust, long-duration orbit boosting and station-keeping. This remains subject to engineering validation, including slag collection, conditioning and feed, propellant consumption and replenishment, engine operation, control authority, and achievable orbital change; it is not yet a committed implementation. Atlas is a later, larger Moon Mover still in design and is relevant only if a future strategy explicitly calls for physical relocation; it is not a prerequisite for stabilizing, establishing, or operating either outpost.
- Cyclers remain transport and temporary staging assets, not permanent stations.

## Expected result

1. A capacity-sized first-outpost plan for one selected moon, with the second moon retained as a conditional expansion.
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
- Start with one small, useful, incrementally expandable outpost; add the second only when demonstrated demand/capacity analysis justifies it.


## Existing tug propulsion as a technology-tree reference

The asteroid-relocation tug already has slag engines, and its propulsion suite may include other engine types for different operating requirements. This is an existing craft capability—not a future engine invention that must be unlocked by the Phobos/Deimos outpost. The tug's design and operational data should be checked to establish exactly which engines are fitted, what each does, and what propellant and support systems they require.

For its planned departure from Luna toward Mars and/or the asteroid belt, the tug will most likely carry slag produced on Luna as propellant. The mission plan must account for slag availability and production, any required conditioning, loading/transfer equipment, compatible storage and feed, quantity, reserves, and expected consumption. Do not assume all slag is usable or that the required load is automatically available.

The technology tree should therefore distinguish an existing developed/installed tug propulsion capability from the additional capabilities needed to supply, maintain, reproduce, or adapt it elsewhere. The tug can serve as an existing technology and operational reference for later slag-engine installations on Phobos/Deimos. Moon installations still require their own compatibility and engineering checks for mounting, scale, controls, feed/storage, replenishment, and sustained low-thrust orbital operation. Reuse proven technology where appropriate; do not conflate the tug's current propulsion with a completed moon station-keeping system.

## Technology-tree progression and unlock dependencies

The slag-engine concept is intended as a progression of technologies and industrial capabilities, not a special scripted Phobos/Deimos mission. The technology tree must represent both prerequisite knowledge and the practical industrial chain needed to make the capability usable.

A candidate progression to investigate is:

1. **Mining and material handling:** establish extraction, collection, containment, sorting, and reliable movement of raw materials in very low gravity.
2. **Slag stream management:** identify and characterize industrial slag outputs; develop separation, collection, storage, and handling methods that produce a consistent feedstock rather than assuming all waste is suitable.
3. **Propellant preparation and feed:** develop conditioning, metering, storage, transfer, and controlled feeding of the selected slag-derived propellant.
4. **Slag-engine research and manufacture:** research and validate the engine concept, then establish the blueprint, fabrication processes, materials, and quality controls needed to produce an engine.
5. **Installation and control:** develop suitable mounts, power/control interfaces, navigation, attitude/orbit determination, and thrust-management capability.
6. **Initial orbital demonstration:** demonstrate controlled low-thrust operation and measure actual propellant use, thrust duration, controllability, wear, and orbital effect.
7. **Sustained station-keeping and orbit improvement:** establish replenishment, maintenance, monitoring, and operational procedures that support long-duration use.

These are capability stages to validate and map into the actual technology tree; they are not a predetermined research order, guaranteed unlocks, or claims that the proposed propulsion method is physically proven. Dependencies may be shared with other industrial, propulsion, robotics, materials-processing, and orbital-engineering technologies.

Keep five states separate when modeling availability: a technology may be known/discoverable; researchable given prerequisites; developed/unlocked; available to a specific organization through ownership, licensing, or transfer; and operationally deployable only when the required blueprint, facilities, equipment, materials, power, propellant, workforce/robots, and logistics are present. A tech-tree unlock must not instantly create an engine or install it on a moon.

The AI Manager should recognize capability gaps and decide whether to research, develop, acquire, manufacture, or defer each capability. As the industrial chain matures, its outputs should become reusable elsewhere in the game. The same treatment should apply to asteroid relocation/conversion, small-moon conversion, assembled stations, depots, shipyards, and other advanced infrastructure: scenario runs identify prerequisites and compare strategies without assuming all technologies are available at scenario start.

**Validation requirement:** preserve the prerequisite chain, technology state, organization access, required facilities/assets, and operational test results in scenario evidence. Do not award an orbital-stability capability merely because mining or slag production exists; verify the complete chain through a real controlled operation and persisted orbital effects.

