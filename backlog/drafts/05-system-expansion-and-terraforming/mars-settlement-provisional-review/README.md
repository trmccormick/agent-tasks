# Mars Settlement — Provisional Review

**Status:** Draft / provisional planning only  
**Priority:** Later work; can be refined alongside the Luna Worldhouse review without changing the current Luna implementation priority.

This folder holds a focused review of the retained Mars settlement plan against current GalaxyGame design intent and the recent Luna settlement / Worldhouse decisions.

The goal is not to revive the legacy Mars phase sequence or turn the archive into a fixed mission script. Mission profiles are examples and test scenarios; the long-term task library must give the AI Manager reusable choices it can combine for generated worlds.

## Source material

- User-provided archive: `mars_settlement(1).zip`
- Maintained design reference: [Mars Settlement Development Path](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/mars_settlement_development_path.md)
- Shared settlement design: [Worldhouse Engineering](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/worldhouse_engineering.md)
- Shared settlement model: [Settlement Infrastructure](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/settlement_infrastructure.md)
- Shared power and thermal references: [Power Options](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/power_options.md) and [Settlement Thermal Management](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/settlement_thermal_management.md)

## Review boundary

1. Identify which Luna / Worldhouse principles transfer directly to Mars and which need environmental adaptation.
2. Keep the initial protected surface outpost, the Valles Marineris Worldhouse concept, and planet-wide atmospheric engineering as distinct scopes.
3. Reconcile the archive's older terminology, duplicated/moved phase labels, dependencies, and numerical assumptions against current wiki intent and actual data/code.
4. Record reusable capabilities, Mars-specific capabilities, missing capabilities, and unresolved design questions.
5. Recommend only the next small wiki or draft-task changes supported by that review.
6. Compare the supplied mining-outpost examples as alternative patterns; do not promote any one example to a universal template.

Do not create or promote implementation tasks, rewrite mission profiles, assume every legacy objective is valid, or treat the archive's phases as an approved order. Preserve parallel work where dependencies permit.

## Current provisional framing

**Important development relationship: Mars orbital infrastructure first, with the moons retained in place.** After departure from the Earth/Luna network, establish the Mars orbital development track. The selected direction is to develop **Phobos and Deimos as mining outposts in their existing orbits**, and to **build a separate Mars-orbit depot and station** following the Earth–L1 infrastructure model. The Luna outpost is one candidate pattern, not the default. Psyche Mining Hub, Puck Conversion Hub, and Rhea Resource Extraction are also examples of possible approaches to evaluate, combine, or adapt. Do not relocate either moon or hollow out the whole body. Local cavity excavation for a protected Worldhouse is an allowed outpost-construction option; neither moon becomes the depot or station. Their exact mining portfolios and facility allocations remain to be reviewed, but the no-relocation and separate-depot/station decisions are established.

- **Phobos and Deimos mining outposts:** establish two small in-place starter outposts using the Luna settlement/outpost pattern as a baseline for capabilities, not a fixed manifest or identical build sequence. Do not assign resource compositions in advance. Survey missions are intended to reveal and characterize body/site composition, deposit locations and concentrations, depth, estimated quantity and accessibility, and useful surface/subsurface features. Their findings persist as discoveries and guide the AI Manager's choices for each moon's limited processing, fabrication, and expansion. The resulting resource portfolios and equipment mixes may differ. Start with survey, communications, power, robotic extraction/material handling, sorting, limited processing, storage, maintenance/repair, and modest fabrication; scale up only as discoveries and operational needs justify it. The survey-data pipeline and its service ownership are not yet fully implemented.
- **Excavated Worldhouse option:** assess natural cavities first. If neither a suitable natural feature nor an accessible cavity is available, the small-body tug's hollowing laser can excavate a cavity in the moon for a protected Worldhouse. Include site assessment, cavity sizing, structural suitability, access openings, reinforcement as needed, sealing, pressure testing, and commissioning. Hollowing is a site-preparation option, not whole-moon conversion and not a substitute for the separately built Mars-orbit depot/station.
- **Mars orbital depot and station:** separate constructed orbital assets modeled on the Earth–L1 depot/station pattern. They provide storage, servicing, transfer, staging, and station functions distinct from the moon mining operations.
- **Orbital-to-surface relationship:** identify how the outposts and orbital assets support robotic precursor, cargo, and crew access to Mars. Not every later orbital capability must be complete before the first robotic surface work begins.
- **Initial foothold:** The archive's Noctis Labyrinthus lava-tube outpost is the closest Mars parallel to the Luna protected underground settlement pattern. Site suitability, access, sealing, and available resources still require assessment.
- **Worldhouse:** Valles Marineris is a separate large engineered enclosure concept. It is not simply a larger lava tube, and it should not be conflated with the first crew habitat.
- **Shared construction principles:** Reuse the general lifecycle of enclosure, sealing and validation, pressure establishment, gas inventory, conditioning, and maintenance. Adapt materials and construction methods to Mars.
- **Construction materials:** Revisit regolith-derived panels, printed I-beams, transparent glazing, aerogel/composite layers, and CNT materials as distinct functions and supply chains. Do not assume every legacy material specification or panel stack is valid.
- **Lighting:** Apply the reusable combination of photovoltaic generation, natural daylight collection/distribution, and artificial lighting. Mars's roughly 24-hour-39-minute solar day makes a managed near-Earth interior schedule comparatively straightforward, but dust, seasons, terrain, and underground locations still affect natural light and power.
- **Power and thermal systems:** Evaluate early power using technologies actually available at that stage. Do not assume fusion is an initial utility. Account for Mars-specific solar intensity, dust, storage, nuclear options, heat recovery, and heat rejection.
- **Local resources vs. planetary imports:** Keep settlement water, oxygen, construction materials, and methalox production separate from the much larger imported gas and water flows proposed for planetary terraforming.
- **Orbital architecture:** Phobos and Deimos remain in place as mining outposts; a separate Mars-orbit depot and station are built using the Earth–L1 pattern. The review should recover detailed dependencies and resource/facility requirements, not reopen the settled no-relocation or separate-infrastructure decisions.

## Survey foundation dependency

The [Astronomy and Survey Foundation](../astronomy-and-survey-foundation/README.md) is the shared prerequisite for finalizing the Phobos/Deimos outpost architecture. The [Phobos and Deimos Starter Mining Outposts](02-phobos-deimos-mining-outposts.md) draft remains downstream and provisional: survey findings must drive each moon's resource and site plan. Do not duplicate survey architecture in this Mars review folder or finalize either moon's extraction/processing manifest before the shared capability is available.

## First review task

See [01 — Mars Settlement and Worldhouse Review](01-mars-settlement-and-worldhouse-review.md).