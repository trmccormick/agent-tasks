# System Expansion and Terraforming

**Priority:** Longer-term development; reassess after Luna is established and operating  
**Status:** Draft organization only; legacy intent retained for review

Collect work for expansion beyond the initial Solar-System foothold, including Mars, Venus, Titan, additional systems, terraforming, and related large-scale simulation capabilities.


## Reusable mission execution capability

- [Missions V2 remote harvesting execution](2026-12-09-HIGH-ENGINEERING-MISSIONS-V2-REMOTE-HARVESTING-EXECUTION.md): reconcile and implement the generic, data-driven harvest-to-cargo-to-receiver operation required by the Venus Mk2 and Titan Mk3 examples. This is a capability task, not a Venus/Titan-specific mission script; it remains a draft and is not dispatched.

## Later HLT harvesting programs

- [HLT Mk2 — Venus harvesting](hlt-mk2-venus-harvesting/README.md): a later vehicle program, developed after Luna is established and operating. Its intended Luna supply role is to deliver Venus CO₂ for methane synthesis and some supplemental N₂. Venusian N₂ is not assumed to satisfy Luna's full nitrogen requirement.
- [HLT Mk3 — Titan harvesting](hlt-mk3-titan-harvesting/README.md): a later Earth-led development program. Early Titan deliveries support Luna before Mars orbital depots and the core cycler loop are operational. Once that network is running, the Saturn/Titan buildout establishes local infrastructure and multiple persistent harvesters, with cyclers delivering gases to Mars orbital depots. Determine fleet size and throughput from demand; no deployment window is fixed. Earth exports fill remaining deficits at a cost.

Neither program belongs to the HLT Mk1 prototype, robotic precursor missions, or first-human-mission readiness. Keep them separate from early Luna fuel imports and first-crew PSR ice mining.

Retain valid design intent while checking each task against current wiki decisions, actual implementation state, and prerequisites. Do not infer that old numbered phases remain the correct order. When an implementation phase is defined, one feature phase maps to one feature branch; independent workstreams may proceed concurrently where dependencies permit.

## First task: expansion capability definition

The first task in this phase defines the available expansion capabilities, vehicles, remote harvesters, blueprints, materials, extraction/processing chains, transport and delivery systems, and candidate planetary infrastructure strategies. It distinguishes tested Sol options from generic capabilities, identifies missing capabilities and unresolved limits, and derives implementation tasks. Do not assume one buildout path for every world.

## Astronomy and survey foundation

The [Astronomy and Survey Foundation](astronomy-and-survey-foundation/README.md) group holds the reusable body-characterization/resource-discovery work and the optional shared astronomy/planetary-science package investigation. This capability must be developed before the Phobos/Deimos outpost plan can be finalized, but it is general to asteroids, moons, and planets.

The group waits for current StarSim implementation/stabilization work to settle, then audits and reuses existing StarSim, astronomy, geological, deposit, inventory, mission, mapping, and AI Manager work before deriving bounded tasks. The package investigation is not a mandatory prerequisite; extraction depends on evidence of genuine shared code.

## Later post-Snap wormhole and interstellar capability program

**Storyline direction:** This is a later capability program, not part of the immediate HLT Prototype, Luna precursor, or HLT Mk2/Mk3 work. Use the active wiki pages linked below as the source of truth. Do not revive old Eden-first task assumptions or dispatch implementation from this outline.

The intended in-game progression is:

1. **Natural-wormhole research:** observe the active Sol–System B natural connection; develop EM capture/reinjection and rift-survey capabilities; compare EM generation, ejection, and counterbalance behavior on both sides.
2. **Stabilization and experimental AWS:** deploy stabilization satellites at both natural apertures; convert an asteroid in Sol into an experimental EM station; demonstrate a short-lived artificial rift aimed at a monitored System B location.
3. **System B full-scale AWS pair:** construct the first large-scale Sol AWS opposite Saturn and a corresponding System B AWS. Both systems retain natural and artificial connections for continued observation and tuning.
4. **Alpha Centauri:** build the next Sol AWS opposite Neptune or Uranus. Open a temporary rift to the known Alpha Centauri system, send stabilization satellites and survey craft, and sustain the rift with EM imported from Sol. Survey a better destination, close and reopen the rift with more precise targeting, then use a tug to reposition a suitable asteroid and convert it into the destination AWS.
5. **Eden identification:** in parallel, use historical observations and the astronomy API/catalog data to identify Eden's real stellar location. The AI Manager manages no more than 10 plausible candidates, with the actual pool determined by available real data. Surveys can fail but must progressively narrow the search; eventual identification is guaranteed by the main-story progression.
6. **Eden AWS and reconnection:** after Eden is identified, build the final Sol AWS in the initial three-installation program and perform the existing Eden reconnection operation. Do not replace that established tug, stabilization-satellite, EM-harvester, abandoned-WS, residual-field, and cycler sequence with the earlier System B or Alpha Centauri experiments.
7. **Later network growth:** a fourth Sol AWS is an emergent opportunity if survey work or Hammer Protocol reveals another worthwhile system. In that later scenario Sol has one natural and four artificial connections (five total). The fourth destination is not predetermined.

**Parallel Kinetic Hammer / Hammer Protocol:** testing proceeds while System B has an active natural connection so observers there can report the far-side effects of a controlled shift. A shift may leave System B needing a new AWS connection, or its existing AWS may need to be relocated/reassigned to serve a suitable natural-wormhole position. These are alternative outcomes to evaluate, not a settled construction specification.

**Portal technology is later:** portals are a lower-powered, miniaturized offshoot of mature AWS technology. They are not an early independent capability and are not required for the System B or Alpha Centauri experiments or the Eden reconnection operation.

### Task-planning rules for this program

- Keep this as a roadmap until the program is prioritized. Do not create a broad implementation epic or dispatch a legacy task merely because it mentions AWS, portals, Eden, or Hammer Protocol.
- When activated, begin with a capability-definition/reality-check task: inspect current wormhole models/services, EM/stability/counterbalance behavior, station and satellite data, tug/asteroid movement, mission/Rake paths, AI Manager decisions, and the completed astronomy API clients. Separate implemented behavior, reusable existing capability, missing capability, and unresolved physics/game-design decisions.
- Derive small tasks from the verified gaps. Keep EM capture/reinjection, natural-aperture stabilization, experimental rift opening, AWS construction/targeting, destination survey/retargeting, asteroid reposition/conversion, Eden candidate management, Hammer Protocol, and portal miniaturization as distinct concerns where their dependencies permit.
- Eden candidate search must be data-aware and bounded to 10 or fewer plausible real-star candidates. Do not assume every provider has complete data or that the full matching workflow already exists.
- Keep the System B AWS relocation/replacement decision conditional on the actual post-shift geometry and network goal.
- Keep Sol-side AWS counts distinct from destination-side AWS infrastructure. Initial Sol program: System B, Alpha Centauri, Eden. Later fourth Sol AWS: emergent.
- Preserve the existing Eden reconnection operation; early AWS research and Alpha Centauri are capability-building steps, not replacements for that operation.

**Design authority:** [Eden Disconnect and Emergent History](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/player/eden_disconnect_and_emergent_history.md) · [Portals & AWS](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/portals_and_aws.md) · [Natural Wormholes & EM](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/natural_wormholes_and_em.md) · [System Blueprints & Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md)

## Mars as the inner/outer Sol logistics hub

Mars is intended to become the interchange hub between the asteroid belt and outer-planet network on one side, and the Earth–Venus–Mars inner-system loop on the other. This is a network role, not merely a Mars settlement or a destination for the first cycler. Its orbital infrastructure must support inbound/outbound cargo consolidation, storage, transfer, servicing, refueling where supplied, repair, ship construction, and onward dispatch. Mars surface industry and its moon outpost(s) are suppliers to this hub; they are not substitutes for the orbital depot/station or shipyards.

The likely development progression is:

1. Following the Luna L1 shipyard milestone, the first cycler and tug begin the Mars expansion program and establish transport capability for the initial Mars setup.
2. Establish a Mars foothold/settlement and its supporting local operations using a staged bootstrap and AI Manager handoff comparable in principle to Luna, but adapted to Mars. This is not a requirement to copy Luna's exact manifest or settlement architecture.
3. Establish a separate Mars-orbit depot/station as the logistics interchange. Keep the minimum useful depot/station capability distinct from later full industrial expansion.
4. Develop Mars orbital shipyards after the depot/station and their material/logistics requirements are understood.
5. Use the resulting hub to connect belt/outer-system traffic with the Earth–Venus–Mars inner loop.

The exact order and overlap of surface foothold, orbital depot/station, and industrial buildout must be reconciled against the existing Mars mission/profile material and actual dependencies. Cyclers are reusable transport and may provide temporary staging; they are never permanent stations. Tugs are transport/construction assets within their demonstrated capability limits.

### Station and depot construction alternatives

Asteroid relocation is one of **three distinct infrastructure approaches** to evaluate for the Mars and Venus depot/station requirements. Do not make the asteroid path the default merely because the tug can relocate smaller bodies.

1. **Asteroid relocation and conversion:** survey and select a suitable asteroid, move it to the intended destination (or to Mars for industrial conversion where that is advantageous), then convert it into a depot, station, or shipyard-capable structure.
2. **Small-moon conversion and/or relocation:** identify a suitable small moon and compare converting it in its existing orbit with relocating it before or during conversion. Evaluate body suitability, orbital mechanics, the capability of the assigned mover (including Atlas for bodies beyond tug limits), structural integrity, usable volume, access, resource composition, conversion effort, and the effect on existing orbital traffic and operations. This is a station-substrate option, not an assumption that Phobos or Deimos should be moved; their current Mars mining-outpost plan keeps them in place. The tug is not capable of moving either moon. Improving the moons' orbital stability is a separate, longer-horizon objective: it does not require relocation at a predetermined milestone or before normal Earth–Mars–Venus cycler operations. Once suitable orbital infrastructure and capabilities exist, gradual orbit adjustment/boosting and ongoing station-keeping can be evaluated; the intended concept is to install slag engines on the moons and use locally available industrial slag as their propellant for low-thrust, long-duration orbit boosting and station-keeping. This remains subject to engineering validation, including slag collection, conditioning and feed, propellant consumption and replenishment, thrust duration, control authority, engine wear, and achievable orbital change.
3. **Purpose-built assembled station (Earth–L1 pattern):** transport prefabricated modules/components and assemble a station in the required orbit, without converting an asteroid or moon. Evaluate launch/delivery mass, assembly capability, construction time, supply-chain dependence, expansion, repair, and lifecycle cost.

These are alternatives, and hybrid designs may be viable (for example, a natural body providing shielding, mass, or industrial feedstock while a purpose-built module supplies specialized station functions). Compare them against the same required service capacity and operational assumptions. A depot, general station, and shipyard may justify different approaches rather than forcing one construction method to serve every function. Apply the comparison independently to Mars, Venus, and any other destination whose existing mission calls for a station, depot, orbital hub, or comparable infrastructure—including relevant outer-system mission options. First verify that the destination's mission actually supports each alternative; do not force asteroid relocation, small-moon conversion, or assembled-station construction into a plan where it does not fit. The best approach may differ by destination, facility role, and milestone.

### Tug propulsion and Luna slag supply

The asteroid-relocation tug already has slag engines as part of its propulsion capability, and its final propulsion suite may include additional engine types as well. Do not model slag propulsion as a technology that must first be invented during the Mars moon-stabilization program. The tug is an existing application and operational reference for slag-engine technology; the exact engine mix, performance, operating envelope, and fuel logistics still need to be verified against its craft design and operational data.

For the planned outbound leg from Luna toward Mars and/or the asteroid belt, the tug will most likely be loaded with slag produced at Luna and carried as propellant. Treat this as a real cargo, storage, loading, and propulsion-supply requirement: verify the usable slag specification, conditioning, quantity, storage/containment, transfer equipment, engine feed compatibility, consumption, reserves, and whether the available Luna production can support the intended mission. Do not assume the tug can simply use arbitrary industrial waste without preparation or that a full load is guaranteed.

This creates a useful technology-tree distinction: slag-engine technology may already be developed and installed on the tug, while other organizations or later moon installations may still need access to the technology, compatible designs, fabrication/installation capability, propellant processing and feed systems, and operational expertise. Installing or adapting engines on Phobos/Deimos is a separate engineering and deployment step; it can reuse the tug's proven technology where compatible, but must validate scale, mounting, control, propellant supply, and long-duration station-keeping for each moon. The tug may also carry other propulsion systems for different mission phases or requirements; do not assume slag engines are its only engines.

### Reuse across other settlement, station, and depot missions

The Mars and Venus examples above are not the only destinations where natural-body conversion, relocation, hollowing, and station/depot construction matter. Existing mission material also describes other settlement and infrastructure options across the outer system—for example, Jupiter's orbital hub, Ariel settlement, Neptune small-moon depot phases, Uranus ammonia depot and L3 anchor work, Miranda mining, and Portia depot conversion. The historical post-Luna mission inventory is a discovery aid, not proof that every profile is current, complete, or approved; reconcile each candidate against the active mission files, current wiki decisions, implementation, and tests before reusing or changing it.

Apply the same capability questions wherever a mission calls for a station, depot, orbital hub, settlement, or industrial outpost:

- Is the intended infrastructure assembled from delivered modules, built by converting a natural body in place, or based on relocating and converting a suitable asteroid or small moon?
- If a body is moved, can the assigned tug/mover handle its mass, trajectory, and destination requirements? Do not generalize the small-asteroid tug's limits or capabilities to Atlas or other craft.
- Can the body be hollowed during movement, and does that operation recover additional slag? Treat this as a conditional capability of a compatible mover/operation, with collection losses, material characterization, containment, storage, and processing accounted for—not as an automatic yield for every body or mission.
- Can recovered slag be used as industrial feedstock or propulsion propellant after any required conditioning? Keep production, recovery, usable inventory, transfer, and engine consumption distinct in the material and mission ledgers.
- Does the destination's mission design actually call for a natural-body substrate, or is a purpose-built assembled station/depot the better fit? Compare alternatives against the same service capacity and operating needs rather than forcing one architecture across all worlds.

These are reusable simulation and planning capabilities, not a new universal mission sequence. Preserve the differences among destination-specific missions, local resources, orbital environments, available movers, construction methods, and technology readiness. Use the existing mission profiles/manifests/phases as candidate scenario inputs, identify duplicate or superseded variants, and derive shared implementation work only where the same behavior is genuinely needed. Do not rewrite outer-planet missions or promote their legacy plans as part of this roadmap clarification.

### Tug's post-Mars asteroid-belt sourcing and relocation program

After completing the work actually required for the initial Mars setup, the tug is intended to travel to the asteroid belt and begin a staged asteroid-sourcing program. The first belt assignment is not Venus-only: it can identify, select, and relocate suitable **smaller asteroids for the Mars orbital station/depot**. Once the Mars requirement is addressed, the tug can repeat the belt-sourcing and relocation process for Venus infrastructure.

The intended sequence is:
- **Mars orbital station/depot:** survey and select one or more smaller asteroids whose usable mass/volume, composition, structure, accessibility, and relocation requirements fit the Mars orbital depot/station needs. Relocate them for conversion or construction as the selected strategy allows. Do not assume a single body is sufficient; derive count and size from facility requirements and verified tug capability.
- **Venus depot:** on a subsequent sourcing leg or mission, identify and relocate suitable asteroid material/body capacity for a Venus depot.
- **Venus station and shipyards:** repeat the process for a separate, appropriately capable body or bodies for the Venus station and shipyards. Additional bodies remain possible if capacity analysis supports separating or expanding functions.

The tug's work therefore may involve multiple belt visits, candidate surveys, and relocation legs across the Mars and Venus buildouts, limited to smaller asteroids within its verified capability.

**In-transit asteroid hollowing and slag recovery:** the tug can also hollow an asteroid while it is under movement, and this operation produces additional slag. Treat that output as a recoverable industrial byproduct of the relocation/hollowing process, not as a free or automatically usable propellant supply. Scenario and mission accounting should track the material removed, slag quantity and condition, containment/collection losses, storage capacity, handling and processing requirements, and where the recovered material is delivered or consumed. This may create a useful additional slag stream during asteroid relocation and can affect the economics and cargo plan for the tug's onward work, including later Luna/Mars/belt supply chains. Do not assume all recovered slag meets the tug's engine-feed specification without conditioning and compatibility checks, or that hollowing is possible for every candidate body or at every point in a maneuver; verify equipment capability, structural/trajectory constraints, and safe operating limits. It cannot move Phobos or Deimos. The moons do not have to be relocated on a fixed schedule: the longer-term objective is to improve their orbital stability, potentially through gradual orbit boosting and slow station-keeping using slag engines. This is distinct from relocation and is not a prerequisite for Mars settlement, depot/shipyard construction, or the normal Earth–Mars–Venus cycler loop. Atlas remains a later large-body mover concept, not an assumed requirement for this orbital-stability work. Do not collapse these into one Venus-only selection mission or assume that the same asteroid/body must serve every destination. Candidate suitability is not determined by nominal diameter alone: evaluate usable mass/volume, composition and resource potential, structural integrity/shape/rotation, accessibility, delta-v and tug capability, relocation time and risk, conversion work, and finished facility capacity.

For each destination, compare feasible strategies such as relocating the asteroid to the destination for conversion, relocating it to Mars for conversion at the Mars industrial/logistics hub before supplying another destination, or using partial source processing/hybrid approaches. The Mars station/depot requirement remains its own initial sourcing target; Mars-as-conversion-hub is also an alternative for later Venus supply. Do not decide the winning approach in advance.

### Comparative test runs and strategy scoring

This is a deliberate reason to support controlled alternative scenario runs in the Rake/JSON/RSpec testing framework. Create comparable test scenarios for all three station/depot approaches—asteroid relocation and conversion, small-moon conversion in place or after relocation, and purpose-built Earth–L1-style assembly. Vary candidate body, destination, relocation strategy, degree/location of conversion, assembly approach, and number/scale of bodies or modules while holding required service capacity and demand assumptions constant. Include hybrid approaches where credible. The runs should produce evidence for a transparent strategy score rather than a hard-coded answer.

The scoring model should expose its inputs and trade-offs, including:
- suitability and usable capacity for each required facility;
- survey confidence, resource composition, and uncertainty;
- tug capability fit, propulsion/energy, relocation duration, and operational risk;
- mining, processing, conversion, and construction effort;
- transport distance, transfer legs, cargo throughput, and schedule;
- infrastructure commissioning time and ability to meet Venus demand;
- lifecycle operating, maintenance, and replacement costs;
- resilience, redundancy, and consequences of a failed or unsuitable candidate.

Keep hard feasibility gates separate from weighted preferences: a candidate that exceeds verified tug limits or cannot meet minimum structural/capacity requirements should not win merely through a favorable weighted score. Preserve per-run inputs, assumptions, intermediate metrics, final score, and rationale so alternatives can be compared and the scoring method itself can be validated. The AI Manager should ultimately select among feasible strategies using these explainable criteria; the test harness must not substitute a scripted choice for Manager behavior where Manager ownership applies.

## Mars moon industrial supply: capacity before count

The current preferred approach is to start with **one** of Phobos or Deimos as a small, survey-driven industrial mining outpost, then expand to the second moon only when required production capacity, resource diversity, resilience, or economics justify it. The choice of first moon and its resource portfolio remain open pending survey and engineering evidence.

Do not treat one outpost as a fixed design limit or two outposts as an automatic prerequisite. Size the first operation against the material and throughput demand for the Mars depot/station, shipyards, and their operating supply chains. Compare required construction schedules with recoverable resources, extraction/processing throughput, power, maintenance, equipment replacement, and delivery capacity. Add the second outpost when the first cannot meet the justified demand or when a second site provides a meaningful resource or resilience advantage.

Phobos and Deimos have very low surface gravity. Outpost feasibility and capacity estimates must account for anchoring/restraint, excavation reaction forces, equipment mobility, regolith/material containment, dust and particle handling, cargo capture/transfer, and construction/maintenance in a microgravity-like environment. Do not assume that lunar surface equipment or workflows transfer unchanged. Compare surface processing with restrained or nearby orbital processing where that materially changes feasibility or transport economics. Keep resource composition unknown until survey/prospecting supports discoveries; do not assign a moon-specific resource mix in advance.

## Milestone-oriented Rake, JSON, and integration-test coverage

The Rake workflows, JSON profiles/manifests, and accelerated RSpec integration coverage are intended to support the complete milestone progression, not just the initial Luna demonstrator.

- **JSON profiles/manifests:** define reusable scenario inputs, starting conditions, asset/cargo configurations, location-specific constraints, and controlled variants. Keep shared schema/configuration reusable while allowing Luna, Mars, moon-outpost, depot, shipyard, cycler, and tug scenarios to express their actual differences.
- **Rake workflows:** provide explicit developer/operator workflows to preflight inputs, prepare or reset a scenario, perform finite bootstrap and handoff, and advance the real game loop in bounded intervals with observable reports. They must not script AI Manager decisions or perform Manager-owned operations after handoff.
- **RSpec integration tests:** provide accelerated, independently asserted verification of domain/service behavior, failure paths, persisted state, inventory and cargo effects, logistics, production, and authoritative economic/ledger effects. They must not merely invoke Rake and trust its output.

The test plan should grow by milestone: Luna bootstrap and operations; L1 then near-LEO depot; L1 shipyards; cycler/tug commissioning; Mars settlement and orbital depot/station; first moon outpost and its material supply; Mars shipyards; and belt/outer-system to inner-loop interchange. Include one-outpost and eventual two-outpost capacity scenarios. Earth HLT Mk3/Titan development remains a parallel supply workstream where its dependencies permit. Do not create duplicate executables or premature implementation tasks: inventory and extend existing Rake, JSON, and RSpec paths, then derive small independently verifiable tasks from demonstrated gaps.

## Sol-tested options and reusable strategy selection

Sol is the reference environment in which we can deliberately test one development path and later try alternatives. It does not imply a bespoke fixed plan for every system. The AI Manager must eventually score feasible strategies against local resources, environment, infrastructure, logistics, costs, and development goals, then adapt to hybrid or procedurally generated systems.

- **Mars:** Tugs can deliver suitable smaller asteroids for conversion and assist with moon/orbital buildout. They cannot move Phobos or Deimos; Atlas is the later larger-body mover concept for bodies beyond tug capability; it is not required merely to improve Phobos/Deimos orbital stability.
- **Venus:** Candidate approaches include importing stations; locating and surveying appropriately sized belt asteroids for a Venus depot and a separate station/shipyard body; moving those bodies toward Venus for conversion; moving them to Mars for conversion at the industrial hub; or using a hybrid source-processing/relocation approach. The first post-Mars tug assignment is intended to survey the belt and identify candidate bodies after its required Mars work is complete. Compare these alternatives through controlled test runs and transparent feasibility gates plus strategy scoring; do not preselect the destination or assume a fixed number/size of asteroids. A cycler may provide temporary transport/staging support but is not permanent infrastructure. The CNT path is limited by what can actually be extracted and manufactured locally.
- **Cyclers:** Reusable transportation vehicles. They can deliver equipment and temporarily stage early operations, including mining setup near Phobos or Deimos, but are never intended as permanent stations.
- **Tugs:** Move smaller asteroids up to a capability limit still to be established.
- **Atlas:** The much larger Moon Mover, a later craft/program still in design, intended to reposition celestial bodies beyond tug capability. Phobos and Deimos are possible applications for Atlas, not the tug; this is a later capability and is not part of the initial Mars mining-outpost plan.

These approaches are options to test and compare, not a mandatory sequence or exhaustive catalog. The AI Manager's strategic evaluation must remain capability- and condition-based rather than system-specific scripting.


## Technology tree and capability availability

Treat this expansion roadmap as a source of scenarios and capability requirements for the GalaxyGame technology tree—not as a list of missions that automatically grant technology. The tech tree governs what technologies exist, what is researched or otherwise developed, what has been unlocked, and what is actually available for use at a given point in the simulation.

Keep these states distinct:
- **Known or discoverable:** a technology may exist in the world's knowledge/research space without being available to the player's or AI Manager's organization.
- **Researchable:** prerequisites, observations, facilities, expertise, and resources make the technology a valid research or development target.
- **Developed/unlocked:** the required research and engineering work has produced a usable capability or blueprint.
- **Available to an organization:** the organization has access to the technology, required designs/blueprints, trained capability, and any licensing or transfer rights.
- **Operationally deployable:** the organization also has the required craft, equipment, materials, facilities, power, propellant, workforce/robots, and logistics to build and operate it.

Do not equate a technology-tree unlock with a finished asset, a completed construction project, or immediate operational readiness. Conversely, do not make a capability available merely because a scenario needs it. Scenario planning should expose the technology and capability gaps that block an approach, while the AI Manager chooses research, investment, acquisition, construction, and deployment priorities within the rules.

Use the Phobos/Deimos slag-engine progression as one example of a reusable technology chain: mining and contained material handling; slag collection, sorting, and conditioning; reliable propellant storage/feed; slag-engine design and fabrication; mounting, controls, and orbital navigation; controlled low-thrust orbit adjustment; and sustained station-keeping with replenished propellant and maintenance. Each stage should establish reusable technologies, facilities, recipes, equipment, or operational knowledge that can support other bodies and projects—not a one-off moon mission unlock. Keep engineering performance and feasibility unresolved until validated.

The same principle applies to asteroid relocation/conversion, small-moon conversion, purpose-built station assembly, orbital depots and shipyards, and cycler/tug operations. Comparative scenario runs should record which technologies and organizational capabilities each strategy requires, which are available at the start, which can be researched or acquired, the dependency chain, development/build time, and the resulting operational readiness. Keep hard feasibility gates separate from strategic scoring. Do not hard-code a winning strategy or a fixed technology availability date.

