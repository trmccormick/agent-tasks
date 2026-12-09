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

## Sol-tested options and reusable strategy selection

Sol is the reference environment in which we can deliberately test one development path and later try alternatives. It does not imply a bespoke fixed plan for every system. The AI Manager must eventually score feasible strategies against local resources, environment, infrastructure, logistics, costs, and development goals, then adapt to hybrid or procedurally generated systems.

- **Mars:** Tugs can deliver suitable smaller asteroids for conversion and assist with moon/orbital buildout. They cannot move Phobos or Deimos; Atlas is the larger-body concept for bodies beyond tug capability.
- **Venus:** Candidate approaches are importing stations; moving asteroids into orbit for conversion; or bringing a cycler as a temporary foothold/staging platform, starting CNT production, and using the material to build stations. The cycler is not permanent infrastructure, and the CNT path is limited by what can actually be extracted and manufactured locally.
- **Cyclers:** Reusable transportation vehicles. They can deliver equipment and temporarily stage early operations, including mining setup near Phobos or Deimos, but are never intended as permanent stations.
- **Tugs:** Move smaller asteroids up to a capability limit still to be established.
- **Atlas:** The much larger Moon Mover, still in design, intended to reposition celestial bodies beyond tug capability, with Phobos and Deimos as intended applications.

These approaches are options to test and compare, not a mandatory sequence or exhaustive catalog. The AI Manager's strategic evaluation must remain capability- and condition-based rather than system-specific scripting.
