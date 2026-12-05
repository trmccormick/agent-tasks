# GalaxyGame Draft Organization

These folders organize draft workstreams and legacy backlog material for review against the current project wiki and verified repository state. They are not dispatch queues or a fixed schedule. Folder numbering is organizational, not a claim that all game development or in-game activity is sequential.

## Development workflow

- **Every development phase starts with a capability-definition task.** Before implementation tasks are drafted, this first task inventories the phase's required hardware, units, equipment, blueprints, operational data, materials, recipes, manufacturing dependencies, power/thermal/storage/logistics needs, deployment requirements, existing capabilities, gaps, and unresolved decisions. It distinguishes what already exists, what must be revised, what must be designed, and what can be imported or manufactured locally. For software/data-focused phases, apply the same rule to the relevant architecture, schemas, data assets, and runtime capabilities rather than inventing physical hardware requirements.
- The definition task derives the actual implementation tasks, dependencies, tests, and parallel workstreams. It maps requirements; it does not force all work into a serial schedule.
- **Rake tasks and mission/task descriptions express game intent and validation goals; they are not, by themselves, settled hardware specifications, JSON schemas, or implementation contracts.** Treat them as requirements to investigate. Inspect the current code, JSON templates, existing data, tests, and wiki before deciding what a blueprint or operational-data record should contain. Record what is verified, reported, proposed, or unresolved; do not promote an assumption into a design decision merely because it appears in a task or draft.
- Keep the evidence layers distinct: code describes current implemented behavior; templates describe data shape and conventions; wiki pages record established design/architecture; Rake tasks describe intended outcomes and test scenarios; blueprints and operational data describe a design only after the required capability and its implementation implications have been worked through.
- A defined implementation **phase corresponds to one feature branch**.
- All bounded tasks belonging to that phase use the same feature branch, with review checkpoints and integrated verification before merge.
- Do not create a branch merely because a planning folder exists. Establish the phase boundary, base branch, dependencies, task sequence, and acceptance criteria first.
- Independent workstreams may proceed concurrently when their dependencies permit. In-game production, settlement construction, robotic work, crew operations, and logistics do not have to wait for one another unless a real dependency requires it.
- **Design for a game-scale simulation, not a complete real-world engineering design.** Use credible real-world materials, technology, and sourced/estimated performance values as starting points, then represent them with simple, consistent game mechanics. Do not reproduce every physical process, component, control loop, or engineering calculation unless it supports a demonstrated gameplay requirement.
- **Prefer the common equipment model:** inputs + power/energy -> outputs + heat, with only the additional properties needed for gameplay (such as capacity, throughput, efficiency, mass, maintenance, operating limits, and compatibility). Reuse it across equipment and facilities rather than creating bespoke simulation systems for each item.
- **For thermal behavior,** model heat generation, transfer, storage, rejection, aggregate environment temperature/capacity, and meaningful operating thresholds. Automatic protection such as throttling or shutdown is sufficient where appropriate; do not default to detailed thermal-fluid or component-level simulation.
- **Research values; do not ask the owner to invent engineering specifications.** Agents should find credible sources, calculate or estimate defensible starting values, document assumptions and uncertainty, and recommend options. The owner decides game intent and meaningful trade-offs, not specialist engineering parameters.
- **Keep the industrial expansion loop in view:** resource extraction -> processing/manufacturing -> transport/delivery -> infrastructure/equipment construction -> expanded extraction and production. Account for access, equipment, processing, power, maintenance, and delivery costs; allow infrastructure, scale, experience, and technology generations to improve economics when justified.
- Keep drafts thin and wiki-linked. Do not dispatch work because a file or folder exists.

## Current development priorities

1. **In parallel:** StarSim planetary-generation repair and NASA data API access; JSON data/materials and active-unit blueprint-build corrections.
2. **Next milestone:** HLT Prototype launch and its demonstration mission. The prototype deploys the crypto-mining/communications satellite, then lands and deploys sample hardware robots; a landing-pad test remains subject to mission-scope review. This experimental prototype is not HLT Mk1.
3. **Luna precursor missions:** HLT Mk1 is the operational vehicle used during the Luna buildup precursor missions. These missions progressively deliver the equipment and infrastructure needed for habitation.
4. **Luna and Sol infrastructure work:** review the existing mission plan step by step, extract still-useful requirements from older tasks, reconcile the wiki and current code, and map mission requirements to implementation, JSON, equipment delivery, local manufacturing, setup, and verification.
5. **Later vehicle programs:** After the Luna base is inhabited and PSR mining has begun, HLT Mk2 enables Venus harvesting. Venus CO₂ supports scaling lunar methane production and local HLT refuelling; this capability is needed before full-scale methane production and should arrive before or during L1 Depot construction. Later, Earth develops HLT Mk3 and multiple remote Titan harvesters to supply nitrogen and hydrocarbons for Luna, the L1 shipyards, and new ships. The deployment window and fleet size remain to be determined.
6. **Further development:** broader system expansion, terraforming, gameplay, economy, and UI.

## Luna and Sol workstreams

The 04-luna-mvp-and-sol-infrastructure folder is divided into related planning areas:

- mission-capability-map/ — reconcile the documented mission sequence and extract useful legacy task content.
- luna-fuel-production/ — plan imported fuel, first-crew PSR mining, water processing, electrolysis, hydrolox, and later methane production.
- lunar-transport-and-cislunar-infrastructure/ — plan lunar-built transport, mass drivers, L1 and near-LEO depots, and L1 shipyards.

These are related workstreams, not a forced serial chain. The mission/capability map identifies actual dependencies and concurrency. Fuel production must be considered in the earlier delivery plans: early N₂ and CH₄ come from Earth; PSR ice mining begins with the first human mission; Venus CO₂ and supplemental N₂ arrive later with HLT Mk2; Titan hydrocarbons and N₂ arrive later with HLT Mk3.

Legacy tasks should be harvested only after their contents, dependencies, current code status, and overlap with completed/draft/superseded work have been checked. Preserve useful historical evidence, but do not copy stale sequencing or assumptions into new tasks. Record documentation/code conflicts rather than silently resolving them.

Do not edit application JSON, blueprints, operational data, or runtime code during planning-only audits unless a separate implementation task is explicitly authorized.

## Sol foundation, economic purpose, and later flexibility

The early human-exodus buildout has constrained, foundational requirements: an inhabited and industrializing Luna, the L1 Depot, an identical near-LEO Depot, and L1 shipyards. The depot order remains L1 first, near-LEO second, then shipyards. Luna's buildup continues throughout; habitation, PSR mining, Venus harvesting, methane ramp-up, depot construction, and industrial development overlap where dependencies allow.

The depots and lunar methane production are intended to reduce the cost of Earth exports and cislunar logistics, not eliminate Earth trade. Earth exports fill resource deficits when local or remote supply is insufficient, but at a transportation and procurement cost. Venus CO₂ enables large-scale lunar methane production from PSR-derived hydrogen, allowing HLT craft to refuel from Luna-produced methane. After both depots are operational and methane production is ramping up, Luna's primary infrastructure focus shifts to the L1 shipyards while Earth develops HLT Mk3 and Titan remote-harvesting capacity in parallel.

After the shipyards are complete, production focus shifts toward cyclers and conventional tugs. Cyclers are reusable transportation assets, not permanent infrastructure; early in a buildout they can deliver equipment and sometimes provide temporary staging, such as operating near Phobos or Deimos while mining is established. Tugs can move smaller asteroids up to a capability limit that remains to be defined, but cannot move Phobos or Deimos. Atlas is the much larger Moon Mover, intended to reposition bodies beyond tug capability, with Phobos and Deimos as intended applications; Atlas remains in design.

For Mars and Venus, test development strategies rather than prescribe one universal build. Mars options include tug-delivered asteroid conversion and support for moon/infrastructure development. Venus options include imported stations, moved asteroids converted into infrastructure, or a cycler used temporarily as a foothold/staging platform while CNT production and station construction are bootstrapped. The cycler/CNT approach is limited by what can actually be extracted and manufactured locally. These are alternatives to evaluate, not a fixed sequence.

Sol is the deliberately developed reference environment for testing strategies. Across hybrid and procedurally generated systems, the AI Manager must evaluate reusable capabilities and strategies against local resources, environment, infrastructure, logistics, costs, and goals. It should score feasible options and adapt them; it must not depend on a bespoke scripted buildout for every system. The early exodus foundation is constrained, while later planetary and system development becomes increasingly flexible.
