# Mars Settlement and Worldhouse Review

**Status:** Draft — provisional planning  
**Priority:** Later / exploratory; this is a review task, not an implementation dispatch.

## Purpose

Review the supplied `mars_settlement(1).zip` archive against current GalaxyGame wiki intent and the recently refined Luna settlement / Worldhouse design. Determine which parts of the Mars plan remain useful, which need adaptation, and which legacy assumptions should be retained only as historical options or moved to review.

The output should improve the maintained wiki and identify a small number of follow-up draft tasks only where a real gap exists. Do not convert the old mission phases into a new fixed sequence.

## Read first

- `docs/wiki/engineering/mars_settlement_development_path.md`
- `docs/wiki/infrastructure/worldhouse_engineering.md`
- `docs/wiki/infrastructure/settlement_infrastructure.md`
- `docs/wiki/infrastructure/surface_habitat_options.md`
- `docs/wiki/infrastructure/power_options.md`
- `docs/wiki/infrastructure/settlement_thermal_management.md`
- `docs/wiki/infrastructure/life_support_systems_and_waste_recycling.md`
- `docs/wiki/infrastructure/artificial_magnetosphere.md`
- `docs/wiki/infrastructure/terraforming_options.md`

Review the archive files, especially:

- `README.md`
- `phases/mars_genesis_phase1_surface_outposts.json`
- `phases/mars_genesis_phase2_resource_infrastructure.json`
- `phases/mars_genesis_phase3_advanced_mining.json`
- `phases/mars_cnt_foundry_establishment.json`
- `phases/mars_genesis_phase4_worldhouse_construction.json`
- `phases/mars_genesis_phase5_atmospheric_enrichment.json`
- `phases/mars_genesis_phase6_human_settlement.json`
- `phases/mars_genesis_phase8_great_warming.json`
- the orbital-establishment profile, manifest, and Phobos/Deimos phase files.

## Review questions

### 1. Mars orbital arrival, industrial foothold, and separate depot/station — first

Treat this as the first major Mars-system development track after departure from the Earth/Luna network and the first cycler/tug capability. Mars is intended to become the interchange hub between the asteroid belt and outer planets and the Earth–Venus–Mars inner-system loop. Establish the initial Mars foothold/settlement and the separate Mars-orbit depot/station as coordinated but distinct assets following the staged Luna setup principles where applicable. Start with one survey-first mining outpost on either Phobos or Deimos; add the second only when demand, resource diversity, resilience, or economics justify it. The outpost has limited initial processing/fabrication. Do not preassign composition: survey results reveal and characterize the resources and site conditions that determine each outpost's later equipment mix. This orbital infrastructure is not a side issue to be considered after the surface base; it is the initial Mars-system staging and logistics layer that enables and supports subsequent surface development.

- Reconstruct the archive's orbital-establishment profile, manifest, and Phobos/Deimos phases as a connected program. Follow actual file dependencies rather than the README's potentially shifted phase numbering.
- Identify the intended arrival, staging, communications, cargo handling, crew staging, propellant/depot, repair/construction, resource-processing, and transport-transfer capabilities. Treat Mars orbital infrastructure as a regional interchange: inbound belt/outer-system cargo must be consolidated, stored, serviced, and transferred to Earth–Venus–Mars inner-loop traffic, and vice versa. Include fleet support and later shipyard interfaces without conflating the initial depot/station with completed shipyards.
- Preserve the survey-first discovery loop: do not hard-code or assume Phobos/Deimos compositions in the outpost plan. The survey mission should reveal/characterize body and site composition, deposit locations, concentrations, depth, estimated quantity, accessibility, and relevant terrain/subsurface features. Keep observations, provenance, and uncertainty distinct from accepted discoveries and active world data. Survey characterizes/discovers resource deposits; it does not create the physical material. The exact ownership and runtime integration of generated resource distributions, survey-triggered discoveries, and geological inventory remain open and must be reconciled against the current StarSim, survey, AI Manager, and celestial-body design.
- Use the supplied Psyche, Puck, Rhea, Ceres, and Ariel examples, plus Luna, as a design library of options. Extract reusable capabilities but do not copy any one complete architecture. Build the first moon outpost as a small, survey-driven mining and materials operation with limited processing and fabrication. Model the second moon as a conditional expansion, not a starting requirement. Size and expand capacity against the materials and throughput required by Mars's depot/station and later shipyards.
- Evaluate common capabilities separately from facility architecture: survey, access, communications, power, robotics, extraction, processing, storage, utilities, and export logistics may be reusable, while the chosen arrangement and sequence should depend on local conditions.
- Do not assume lunar-style regolith or transfer Luna's material-processing chain unchanged. Select processing and fabrication modules only after survey discoveries characterize available feedstock; keep recipes and module choices configurable.
- Compare Phobos and Deimos as candidate first sites using survey value, accessible resources, low-gravity engineering, power, maintenance, delivery cost, and required production throughput. Design shared interfaces so the second moon can be added later without duplicating the entire Mars industrial architecture.
- Establish how the orbital foothold supports robotic precursor missions and cargo/crew delivery to the Mars surface, including interfaces with cyclers and transfer vehicles. Cyclers remain transport and temporary staging assets, not permanent stations.
- Do not relocate Phobos or Deimos, hollow out either entire moon, convert either moon into the orbital depot/station, or make Atlas a prerequisite for this Mars plan. Local cavity excavation with the tug's hollowing laser is allowed as a protected-outpost construction option. Treat legacy relocation and whole-moon conversion profiles as historical alternatives that are superseded for this Mars architecture.

#### Small-body excavation and Worldhouse construction

- Start by assessing natural cavities and accessible sheltered terrain, but do not require a naturally suitable cavity for either outpost.
- If a suitable natural cavity is unavailable, plan an option to use the small-body tug's hollowing laser to excavate a purpose-built cavity in the host moon. This is a local construction operation, not whole-moon hollowing or conversion.
- Review the uploaded/current `CelestialBodies::Features::ExcavatedCavity` implementation. It already models a cavity associated with a host body and settlement, dimensions/estimated volume, host-body rotation effects on structural suitability/cost, advantages/challenges, and pressurization eligibility once enclosed and all openings are sealed. Distinguish these implemented data/behavior hooks from any missing tug-laser excavation, reinforcement, sealing, and construction workflow.
- Plan the cavity lifecycle: site assessment → hollowing/excavation → structural assessment and any reinforcement → access/airlock installation → enclosure and seal validation → pressure establishment and commissioning. Do not invent cavity dimensions, pressure targets, or laser performance values; use game-scale assumptions where balancing requires them and mark them configurable.
- Keep the small-body Worldhouse as an option for a protected working/living volume. Internal workshops, processing plants, storage, and other facilities remain separate structures/assets within or adjacent to that volume.
- Define the separate Mars-orbit depot and station as constructed infrastructure modeled on the Earth–L1 pattern. Keep their functions distinct from the moon mining outposts.
- Identify the minimum useful orbital foothold versus the later full orbital-industrial vision. Do not assume all legacy orbital facilities must be completed before any surface robotic work can begin; make dependencies explicit.

### 2. Protected foothold and human arrival

- Compare the Noctis Labyrinthus lava-tube outpost concept with the Luna Marius Hills settlement pattern.
- Reuse the general site-assessment, access, natural-shielding, habitat-placement, independent life-support, sealing, pressure-test, and commissioning principles where applicable.
- Identify what is genuinely Mars-specific: atmospheric conditions, dust, thermal environment, gravity, local resource access, terrain, and the selected site's geology.
- Keep robotic precursor/outpost capability distinct from human-rated occupancy. A protected natural feature is not automatically sealed or suitable for habitation.
- Do not assume the first crew must wait for a planet-scale Valles Marineris Worldhouse.

### 3. Valles Marineris Worldhouse

- Treat the canyon-spanning Worldhouse as a separate megastructure proposal, not a simple extension of the lava-tube outpost.
- Examine the proposed canyon anchors, rib/I-beam framework, panel layers, aerogel insulation, maintenance access, pressure boundary, seal testing, and distributed environmental systems.
- Compare the proposed structure with the generic structure blueprint / operational-data templates and current Worldhouse intent.
- Identify whether construction should be modular and independently testable by sections, and whether the initial inhabited footprint can be smaller than the ultimate concept.
- Do not accept the archive's spans, depths, quantities, pressures, ratings, leak rates, or material performance claims as validated values. Mark them for evidence or design review.
- Distinguish the pressure boundary from outer protection, insulation, maintenance cavities, transparent daylight sections, photovoltaic surfaces, and opaque structural panels. Do not assume the full canyon roof is transparent or that all panels perform the same role.

### 4. Shared materials and manufacturing

- Compare Mars regolith panel and printed I-beam use with the shared Luna design intent, while keeping it specific to Mars evidence. Do not transfer the lunar assumption that depleted regolith is abundant feedstock to Phobos or Deimos. For the moons, first establish what surface materials are present, accessible, and suitable for processing before proposing regolith-derived panels or printed structural members.
- Separate basic regolith panels and structural members from transparent glass/metal glazing and higher-performance composite/aerogel assemblies.
- Review the silica, iron/steel, rare-earth, CNT, and titanium/composite manufacturing claims as separate material/process chains.
- Determine which are local Mars capabilities, which depend on imported equipment or feedstock, and which are legacy speculative claims.
- Do not make the CNT foundry a universal prerequisite for initial shelter or the first crew.

### 5. Power, thermal management, and lighting

- Reconcile the legacy nuclear-power emphasis with current early-power options and the staged availability of advanced technologies. Fusion must not be assumed to exist at initial Mars settlement.
- Consider solar generation at Mars, dust accumulation/storms, storage, nuclear generation, distribution, redundancy, and industrial load.
- Apply the reusable settlement lighting concept: photovoltaic generation is distinct from daylight collection; collected natural daylight can be distributed optically; artificial light supplements it and supports a managed interior schedule. Mars's near-Earth-length day helps schedule management but does not remove the need for controlled lighting in underground or poorly lit areas.
- Use the settlement thermal-management model rather than inventing Mars-only heat rules. Identify environmental parameters that require adaptation.

### 6. Local ISRU vs. terraforming supply chains

Keep separate:
- Local water extraction for crew, agriculture, and industrial use.
- Local oxygen production and storage for settlement needs.
- Local CO2 processing / methalox production where supported by the actual process chain.
- Regolith and mineral extraction for construction and manufacturing.
- Planetary-scale atmospheric imports, magnetosphere, warming, and any future ocean / biogenesis program.

Check whether the archive incorrectly conflates oxygen and nitrogen storage, cryogenic propellant storage, and bulk atmosphere storage. Identify what each tank farm actually stores and why. Avoid carrying forward mass, rate, pressure, and throughput figures without validation.

### 7. Mars as the belt/outer-system to inner-system interchange

- Model Mars as the regional interchange connecting asteroid-belt and outer-planet traffic with the Earth–Venus–Mars inner loop.
- Identify the cargo, storage, servicing, refueling, repair, transfer, scheduling, and fleet-support functions required for the interchange. Distinguish initial minimum useful capability from later high-throughput expansion.
- Trace how the first cycler and tug initiate the Mars setup and how subsequent cyclers/tugs support recurring traffic. Cyclers are reusable transport and may provide temporary staging, never permanent stations.
- Keep Mars surface settlement, the moon mining outpost(s), orbital depot/station, and later shipyards as separate but coordinated assets with explicit interfaces and material/logistics dependencies.
- Evaluate whether one moon outpost can meet the depot/station and shipyard material schedule; model second-outpost expansion only when the capacity/resource/economic case supports it.

### 8. Later orbital expansion and logistics reconciliation

- Distinguish the initial separate Mars-orbit depot and station from later expansion such as shipyards, additional depots, and larger industrial facilities.
- Reconcile the archive's cycler, depot, station, construction, and transport concepts with the Earth–L1 depot/station pattern and the rule that cyclers are temporary transport/staging platforms, not permanent stations.
- Separate useful orbital-support functions from legacy vehicle and maneuver assumptions.

### 8. Archive integrity and phase inconsistencies

The archive README contains repeated and shifted phase labels, and its files include inconsistent mission IDs and references. Identify:
- actual file-to-file dependencies rather than trusting README phase numbering;
- duplicate, superseded, or renamed concepts;
- references to missing or differently named files;
- contradictory ordering between surface outposts, Worldhouse construction, human settlement, magnetosphere, atmospheric enrichment, and warming;
- any profile/manifest assumptions that no longer match current mission/task conventions.

Do not silently repair the source archive or rewrite its JSON during this review.

## Expected output

1. Two distinct but comparable Phobos and Deimos starter-outpost plans using the provisional game resource profiles, with shared baseline capabilities and moon-specific processing/fabrication differences.
2. A natural-cavity versus tug-hollowed-cavity decision path, including the Worldhouse lifecycle and a code-versus-design gap check for `ExcavatedCavity`.
3. A concise comparison matrix: **shared with Luna / Mars adaptation / Mars-specific / unresolved / legacy-only**.
2. A corrected conceptual relationship map showing:
   - robotic precursor and protected foothold;
   - first human-rated habitat and local life support;
   - industrial ISRU and material production;
   - optional/expandable Valles Marineris Worldhouse;
   - first-stage Phobos/Deimos orbital arrival and support, followed by later orbital expansion;
   - separate planetary atmospheric engineering.
3. A list of concrete wiki corrections, with exact target pages and rationale.
4. A list of genuine capability gaps that may warrant later draft tasks.
5. A short list of archive contradictions and unsupported quantitative assumptions for `NEEDS_REVIEW.md` or the relevant wiki OPEN sections.

## Constraints

- Active wiki is the design-intent source. Code wins for claims about current implementation.
- Treat the supplied Mars archive as historical design material, not current authority.
- Treat Luna's settlement/outpost architecture as one reusable option, not a universal template. Reuse general capabilities where appropriate, but do not force Luna's site, hardware, surface-material assumptions, resource chain, or construction order onto Mars or its moons.
- The Worldhouse is an engineered environmental volume; it is not automatically one giant building, and its internal facilities remain separate structure assets.
- Do not conflate local habitat pressurization with global planetary atmospheric enrichment.
- Keep decisions and implementation options open where the source material does not resolve them.
- Do not create blueprints, change runtime code, modify mission JSON, or promote this draft.
- Keep follow-up tasks thin and independent where possible; do not create a monolithic Mars implementation epic.

## Completion criteria

- The Mars orbital/interchange role is defined between belt/outer-system traffic and the Earth–Venus–Mars inner loop, with surface settlement, depot/station, moon supply, and later shipyards kept distinct.
- The first moon outpost is capacity-sized; the second is a conditional expansion justified by demand, resource diversity, resilience, or economics.
- Low-gravity mining, anchoring, excavation, material containment, and cargo-transfer constraints are explicitly assessed.
- The Mars wiki and supplied archive have been compared against current Luna / Worldhouse intent.
- Shared principles and Mars-specific adaptations are clearly distinguished.
- The first starter outpost has configurable, survey-grounded resource, processing, and fabrication assumptions; the second moon is modeled as a conditional expansion with explicit capacity/resource/economic triggers.
- Natural-cavity assessment and tug-laser excavation are both considered as paths to a protected Worldhouse; current `ExcavatedCavity` code behavior is separated from unimplemented workflow gaps.
- Legacy phase/order conflicts and unsupported assumptions are recorded rather than silently normalized.
- Any proposed wiki edits are grounded in the review and verified against current source/code.
- Follow-up draft tasks are created only for confirmed, separable gaps.
