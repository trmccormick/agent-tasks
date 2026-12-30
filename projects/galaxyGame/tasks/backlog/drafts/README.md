# GalaxyGame Draft Organization

These folders organize draft workstreams and legacy backlog material for review against the current project wiki and verified repository state. They are not dispatch queues or a fixed schedule. Folder numbering is organizational, not a claim that all game development or in-game activity is sequential.

- **Facility Operational Data** (`facility-operational-data/`) — operational profiles for reusable generic facility shells, beginning with the fabrication plant; uses existing units and keeps physical shell blueprints separate from facility purpose.
- **Market Local Production** (`market-local-production/`) — reconcile local-production eligibility and NPC valuation with complete feedstock supply, imported-input landed costs, installed process capability, and regional inventory/logistics effects.

- **Travel and Transit** (`travel-and-transit/`) — reconcile existing spacecraft transit, cycler logistics, surface-unit movement, spatial-position reporting, and downstream UI/API needs without creating a parallel movement engine.
- **TransitEngine Orbital Data** (`transit-engine-orbital-data/`) — repair JSONB orbital-key normalization, period-field reconciliation, and dynamic transfer-duration calculation without weakening topology checks or inventing transit values.
- **Visual Asset Generation and Presentation** (`visual-asset-generation-and-presentation/`) — deferred visual/UI workstream behind current Rake execution and JSON/data-contract work; future outputs feed Surface first, then Catalog/Blueprint and other representations, with displayed values sourced from JSON separately from generated image pixels.


- **Optional Game-Data Generation** (optional-game-data-generation/) — reconcile the experimental GameDataGenerator and related callers against the owner-confirmed direction for optional, general-purpose structured-data generation. Generation must not be a runtime or test prerequisite; the first work item is a capability-definition review, not implementation or dispatch.

## Development workflow

- **Every development phase starts with a capability-definition task.** Before implementation tasks are drafted, this first task inventories the phase's required hardware, units, equipment, blueprints, operational data, materials, recipes, manufacturing dependencies, power/thermal/storage/logistics needs, deployment requirements, existing capabilities, gaps, and unresolved decisions. It distinguishes what already exists, what must be revised, what must be designed, and what can be imported or manufactured locally. For software/data-focused phases, apply the same rule to the relevant architecture, schemas, data assets, and runtime capabilities rather than inventing physical hardware requirements.
- The definition task derives the actual implementation tasks, dependencies, tests, and any genuinely independent workstreams. It maps requirements; it does not authorize parallel dispatch. The owner selects which piece proceeds next.
- **Rake tasks and mission/task descriptions express game intent and validation goals; they are not, by themselves, settled hardware specifications, JSON schemas, or implementation contracts.** Treat them as requirements to investigate. Inspect the current code, JSON templates, existing data, tests, and wiki before deciding what a blueprint or operational-data record should contain. Record what is verified, reported, proposed, or unresolved; do not promote an assumption into a design decision merely because it appears in a task or draft.
- Keep the evidence layers distinct: code describes current implemented behavior; templates describe data shape and conventions; wiki pages record established design/architecture; Rake tasks describe intended outcomes and test scenarios; blueprints and operational data describe a design only after the required capability and its implementation implications have been worked through.
- A defined implementation **phase corresponds to one feature branch**.
- All bounded tasks belonging to that phase use the same feature branch, with review checkpoints and integrated verification before merge.
- Do not create a branch merely because a planning folder exists. Establish the phase boundary, base branch, dependencies, task sequence, and acceptance criteria first.
- Workstreams may proceed concurrently only when the owner has selected/authorized the work and their dependencies and active file boundaries permit it. A theoretical ability to parallelize is not permission to do so.
- **Design for a game-scale simulation, not a complete real-world engineering design.** Use credible real-world materials, technology, and sourced/estimated performance values as starting points, then represent them with simple, consistent game mechanics. Do not reproduce every physical process, component, control loop, or engineering calculation unless it supports a demonstrated gameplay requirement.
- **Prefer the common equipment model:** inputs + power/energy -> outputs + heat, with only the additional properties needed for gameplay (such as capacity, throughput, efficiency, mass, maintenance, operating limits, and compatibility). Reuse it across equipment and facilities rather than creating bespoke simulation systems for each item.
- **For thermal behavior,** model heat generation, transfer, storage, rejection, aggregate environment temperature/capacity, and meaningful operating thresholds. Automatic protection such as throttling or shutdown is sufficient where appropriate; do not default to detailed thermal-fluid or component-level simulation.
- **Research values; do not ask the owner to invent engineering specifications.** Agents should find credible sources, calculate or estimate defensible starting values, document assumptions and uncertainty, and recommend options. The owner decides game intent and meaningful trade-offs, not specialist engineering parameters.
- **Keep the industrial expansion loop in view:** resource extraction -> processing/manufacturing -> transport/delivery -> infrastructure/equipment construction -> expanded extraction and production. Account for access, equipment, processing, power, maintenance, and delivery costs; allow infrastructure, scale, experience, and technology generations to improve economics when justified.
- **Keep data and simulation deliberately simple.** Use existing inventory items and lookup services for materials, gases, fuels, parts, and finished equipment. A tank or other container is equipment with capacity and compatibility limits; the contents remain ordinary inventory items. Do not create a separate storage/inventory model for each substance or container type.
- **Scale world simulation through selective activation and offloading.** Systems that are not currently needed for gameplay do not have to remain actively simulated; their persistent state can be offloaded as JSON and restored when needed. Retaining inactive systems in memory may still be worthwhile when capacity permits, and loaded does not necessarily mean actively simulated. Do not set a fixed limit on simultaneously loaded or running systems in advance. Stress testing must measure the cost of keeping increasing numbers of systems loaded and actively simulated, including CPU, memory, update throughput, persistence/reload overhead, and gameplay responsiveness. Use those results to tune retention, activation, and offloading policies as the game grows.
- **World-object spawning is on demand, not exhaustive.** The shared spawning/materialization system supports resources and other objects that become relevant through mining, surveys, exploration, or simulation events. Do not pre-generate every possible object or continuously track every potential object. Keep persistent records, loaded data, and actively simulated entities distinct; tune generation, persistence, lifecycle, and tracking policies through testing as world scale and object diversity grow.
- **Use aggregate quantities when individual objects do not matter.** A swarm, shade, array, or large structure can record counts by item/type (for example, `CNT Panel Mk1: 1,000`), plus only the aggregate condition or replacement counts needed by gameplay. Calculate collective effects from the type metadata and quantity. Do not create or simulate a separate live object for every panel, beam, or repeated element unless individual identity is required by a demonstrated gameplay feature. Estimate construction materials from counts and design metadata; repairs consume replacement inventory and estimate labor/time from the aggregate damage counts.
- **Recommended fits are not free loadouts.** Variant operational data may describe an NPC or player starting/recommended fit. Each listed component remains a real item that must be purchased or manufactured, transported to the assembly location, and installed using existing build/assembly and inventory systems. The fit is a recipe/configuration suggestion, not a grant of equipment or a fixed role.
- **Simulation progress is the reason to do development work.** A passing test, isolated bug fix, refactor, or cleanup is not progress by itself. Prioritize defects that block the next deployment step or a capability it requires. Tests should validate the real simulation path and observable outcomes, preferably using persisted game entities. Record unrelated defects for later rather than creating active work just to improve test counts or make unrelated suites pass. Ask: does this let us run more of the intended simulation, more reliably?
- Keep drafts thin and wiki-linked. Do not dispatch work because a file or folder exists.
- **Owner-controlled selection, owner-directed background preparation:** agents do not choose the next draft, create follow-on tasks, start adjacent audits, or parallelize themselves. The owner chooses priority work according to deployment needs and may deliberately assign a small, bounded, independent future task to Qwen or another agent when that agent is otherwise idle—even if the capability is needed in a later milestone. Record this as a scheduling choice; it does not change the deployment dependency order. Check active file ownership and decision boundaries before assigning parallel work.
- **Findings are not automatic tasks:** record incidental gaps in the selected workstream handoff, the relevant wiki page, or `projects/galaxyGame/NEEDS_REVIEW.md`. Create a draft only when there is a distinct actionable deliverable; it may be future work and need not block the next deployment. Record unresolved design choices in the wiki instead of inventing answers.
- **Continuous review-file harvest:** continue until no unprocessed review tasks remain. For each item, migrate durable intent to the canonical wiki, preserve genuine work as one or more focused template-compliant drafts, align the workstream README and mission dependencies, and retire stale/duplicate/superseded source files after migration. Consolidate related workstreams, but do not combine independently executable tasks into a monolith.

## Current development priorities and deployment gates

### Luna deployment sequence — two robotic precursors before crew

The HLT Prototype is a separate Phase 03 prototype-launch/validation effort; it is not one of the Luna precursor missions and does not replace them. The intended operational sequence remains **Precursor Landing 1 → Precursor Landing 2 → First Human Mission**. Precursor Landing 1 establishes the early robotic landing and initial ISRU/tank-farm infrastructure; TEU/PVE processing may yield some water, but this is not PSR ice mining. Precursor Landing 2 expands/prepares the habitat and supporting extraction infrastructure and makes the initial occupied habitat safe. The First Human Mission then brings the crew and begins scalable PSR polar-ice mining, commissioning the extraction, power, processing, storage, and safety systems while robotic settlement construction continues. Do not collapse these into a single HLT/bootstrap mission or move scalable PSR mining into either precursor.


**Deployment objective (owner direction, 2026-12-25):** build out a functioning Earth–Luna settlement with the AI Manager directing its operations. Mars expansion follows that Earth–Luna milestone. The HLT Prototype is a bounded validation step toward this objective; it is not the complete Luna settlement or the full Luna precursor program.

This remains an owner-directed progression, not an autonomous dispatch queue. Mission files express deployment intent, prerequisites, required assets/capabilities, and when those capabilities are needed. Keep the development assignments in this repository distinct from the in-game JSON task definitions and mission files.

1. **Rails compatibility — current code-maintenance priority:** Atmosphere dust has landed; the focused AccessPoint Rails compatibility investigation is the next selected code task. Execute one code task at a time on `upgrade/rails-8.2`; describe the compatibility target accurately as Rails 8.1 unless the owner changes it.
2. **Required HLT equipment/data and mission inputs:** complete the selected blueprints, operational data, identifiers, fit inputs, profile, mission plan, and manifest references needed for the bounded prototype. Data-only preparation may be scheduled separately when the owner selects it and file boundaries permit.
3. **EngineV2 / prepared Luna missions:** preserve the focused schema, profile-to-plan, ordered-phase, phase-task-reference, and parameter work sequence. Verify the actual local data and runtime consumers; do not assume the loader or reusable task library is complete.
4. **Finite HLT Prototype bootstrap and integrated validation:** run only after its data, mission, manifest, fit, and backend prerequisites are ready. It establishes the selected scenario, tracked arrival/landing, settlement and cargo handoff, then exits. It must not script the full settlement or perform Manager-owned post-handoff work.
5. **AI Manager operational handoff:** separately prove the Manager takes responsibility after bootstrap, selects/assigns a real operation, and produces observable persisted effects through the application runtime. The prototype's finite bootstrap Rake does not require the Manager, but the broader demonstrator includes a post-handoff Manager validation.
6. **Earth–Luna settlement buildout, then Mars:** use the prototype evidence to select the next concrete settlement capabilities and dependencies. The longer-range foundation includes Luna habitation/industry and fuel production, L1 depot, near-LEO depot, and L1 shipyards, with later HLT Mk3/Titan work coordinated as designed. Do not pull all of this into the prototype.
7. **Other work (including StarSim and later system expansion):** retain useful plans, but schedule only when selected against deployment dependencies and current evidence. AI Manager settlement power/thermal roll-up remains deferred until a demonstrated capability requires it.

### Hold notice (Nov 27)

The Nov 27 power-thermal capacity research and structure/settlement aggregation tasks remain on hold. Unit/craft JSON work does not authorize those research tasks.

The owner may deliberately schedule independent future work to use otherwise-idle agent capacity. That does not change the underlying deployment sequence, authorize agents to choose follow-on work, or permit conflicting file edits.

## Post-Snap storyline and development planning boundary

The active GalaxyGame wiki now defines a delayed Eden-reconnection progression. Draft tasks must use that storyline rather than older fixed Eden-first assumptions. The intended in-game capability progression is natural-wormhole research and stabilization; experimental artificial-rift work and the first full-scale System B AWS pair; Alpha Centauri survey, retargeting, and destination asteroid conversion; bounded Eden identification using real astronomy data; the final Sol AWS and the existing Eden reconnection operation; then later portal technology and possible further network expansion. Hammer Protocol research runs in parallel against the already-connected System B natural wormhole.

This is a **storyline and capability dependency order**, not a command to implement every capability now or to make all development phases serial. The immediate development priority is HLT Prototype deployment/operations, subject to its mission, blueprint, operational-data, manifest, and fit gates. StarSim and JSON work may continue when separately selected and when file ownership permits, but SPEC-04 review is complete and is not a blocker. Luna/Sol infrastructure and later expansion work remain separately planned. Do not create or dispatch wormhole/AWS implementation tasks until the relevant phase is prioritized and the existing code, data, tests, and legacy task material have been audited.

The active wiki pages are the design authority:
- [Eden Disconnect and Emergent History](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/player/eden_disconnect_and_emergent_history.md)
- [Portals & AWS](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/portals_and_aws.md)
- [Natural Wormholes & EM](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/natural_wormholes_and_em.md)
- [System Blueprints & Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md)


## Future work inventory

`future-work/README.md` records identified concerns that are explicitly outside current priorities. It is a planning inventory, not a dispatch queue. Original legacy task files remain in their existing review/archive locations; create a bounded active draft only when a future item becomes necessary and has been checked against current code, data, tests, and wiki decisions.

## System expansion and survey foundation

The [05-system-expansion-and-terraforming/astronomy-and-survey-foundation](05-system-expansion-and-terraforming/astronomy-and-survey-foundation/README.md) group consolidates the future survey-driven body-characterization work and optional shared astronomy/planetary-science package investigation. It is downstream of current StarSim stabilization and upstream of final Phobos/Deimos outpost planning. Keep the detailed design in the GalaxyGame wiki and the task files thin and evidence-focused.

## Luna and Sol workstreams

The 04-luna-mvp-and-sol-infrastructure folder is divided into related planning areas:

- mission-capability-map/ — reconcile the documented mission sequence and extract useful legacy task content.
- luna-fuel-production/ — plan imported fuel, first-crew PSR mining, water processing, electrolysis, hydrolox, and later methane production.
- lunar-transport-and-cislunar-infrastructure/ — plan lunar-built transport, mass drivers, L1 and near-LEO depots, and L1 shipyards.
- access-and-lava-tube-construction/ — keep AccessPoint model/lifecycle, natural openings, engineered entrances, sealing, airlocks, and construction-job architecture together; focused Rails enum compatibility remains a separate workstream.

These are related workstreams, not a forced serial chain. The mission/capability map identifies actual dependencies and concurrency. Fuel production must be considered in the earlier delivery plans: early N₂ and CH₄ come from Earth; PSR ice mining begins with the first human mission; Venus CO₂ and supplemental N₂ arrive later with HLT Mk2; Titan hydrocarbons and N₂ arrive later with HLT Mk3.

Legacy tasks should be harvested only after their contents, dependencies, current code status, and overlap with completed/draft/superseded work have been checked. Preserve useful historical evidence, but do not copy stale sequencing or assumptions into new tasks. Record documentation/code conflicts rather than silently resolving them.

Do not edit application JSON, blueprints, operational data, or runtime code during planning-only audits unless a separate implementation task is explicitly authorized.

## Sol foundation, economic purpose, and later flexibility

The early human-exodus buildout has constrained, foundational requirements: an inhabited and industrializing Luna, the L1 Depot, an identical near-LEO Depot, and L1 shipyards. The depot order remains L1 first, near-LEO second, then shipyards. Luna's buildup continues throughout; habitation, PSR mining, Venus harvesting, methane ramp-up, depot construction, and industrial development overlap where dependencies allow.

The depots and lunar methane production are intended to reduce the cost of Earth exports and cislunar logistics, not eliminate Earth trade. Earth exports fill resource deficits when local or remote supply is insufficient, but at a transportation and procurement cost. Venus CO₂ enables large-scale lunar methane production from PSR-derived hydrogen, allowing HLT craft to refuel from Luna-produced methane. After both depots are operational and methane production is ramping up, Luna's primary infrastructure focus shifts to the L1 shipyards while Earth develops HLT Mk3 and Titan remote-harvesting capacity in parallel.

After the shipyards are complete, production focus shifts toward cyclers and conventional tugs. Cyclers are reusable transportation assets, not permanent infrastructure; early in a buildout they can deliver equipment and sometimes provide temporary staging, such as operating near Phobos or Deimos while mining is established. Tugs can move smaller asteroids up to a capability limit that remains to be defined, but cannot move Phobos or Deimos. Atlas is the much larger Moon Mover, intended to reposition bodies beyond tug capability, with Phobos and Deimos as intended applications; Atlas remains in design.

For Mars and Venus, test development strategies rather than prescribe one universal build. Mars options include tug-delivered asteroid conversion and support for moon/infrastructure development. Venus options include imported stations, moved asteroids converted into infrastructure, or a cycler used temporarily as a foothold/staging platform while CNT production and station construction are bootstrapped. The cycler/CNT approach is limited by what can actually be extracted and manufactured locally. These are alternatives to evaluate, not a fixed sequence.

Sol is the deliberately developed reference environment for testing strategies. Across hybrid and procedurally generated systems, the AI Manager must evaluate reusable capabilities and strategies against local resources, environment, infrastructure, logistics, costs, and goals. It should score feasible options and adapt them; it must not depend on a bespoke scripted buildout for every system. The early exodus foundation is constrained, while later planetary and system development becomes increasingly flexible.

## Legacy task harvest — first review batch (2026-12-05)

This section records triage findings from older drafts. The original files remain in `tasks/review/`; no legacy task is promoted or deleted by this inventory. The intent is to extract still-useful requirements into the current workstream plan, then create a bounded draft stub only when a real future capability or implementation gap is identified.

### November 27 engineering/UI cluster

| Legacy task | Current disposition | Planning consequence |
|---|---|---|
| `2026-11-27-MEDIUM-ARCHITECTURE-POWER-THERMAL-CAPACITY-RESEARCH.md` | **Hold / narrow later.** Its prerequisites include the installed-equipment audit, which is now in `review/superseded/`; its scope also spans unit, structure, and settlement thermal control. | Do not dispatch as written or make it a prerequisite for the current computer/radiator data drafts. Preserve the useful question of how verified equipment power/heat values roll up to capacity. Revisit only after actual Luna/settlement capabilities demonstrate the need. |
| `2026-11-27-MEDIUM-ARCHITECTURE-STRUCTURE-SETTLEMENT-AGGREGATION.md` | **Hold / narrow later.** The distinction between one structure and a settlement-wide roll-up remains useful, but the proposed broad audit depends on the superseded installed-equipment audit and risks creating a generalized aggregation system before a concrete use case. | Carry forward the distinction and double-counting concern into the Luna capability map. If needed, stub a focused readout task around a real structure/settlement requirement rather than reviving the original research task. Repeated panels/beams and similar assemblies should remain aggregate quantities unless individual identity has gameplay value. |
| `2026-11-27-MEDIUM-RESEARCH-PLAYER-SURFACE-STRUCTURE-DRILLDOWN.md` | **Hold for UI capability mapping.** It explicitly references an existing Surface-view port task and current Player-view wiki boundaries. | Do not create a parallel Surface/Settlement UI task now. Harvest the selection and structure/equipment drill-down requirement into the gameplay/UI capability-definition review, then compare it with the existing port task before deciding whether a new stub is needed. |

### November 5 architecture-review cluster

| Legacy task | Current disposition | Planning consequence |
|---|---|---|
| `2026-11-05-MEDIUM-ARCHITECTURE-SIMULATION-PROCESSING-BOUNDARIES-REVIEW.md` | **Hold for evidence-based consolidation.** It is a broad architecture review, not a bounded implementation task. | Keep its useful questions—simulation authority, AI Manager versus physical execution, duplicate schedulers, idempotency, and failure reporting—as a candidate audit only if current task-engine or simulation work cannot answer them. Do not introduce workers/services merely to imitate the external example. |
| `2026-11-05-MEDIUM-ARCHITECTURE-PLAYER-PLANS-UI-STATE-SIMULATION-STATE-REVIEW.md` | **Hold / likely split by concrete need.** It mixes saved player plans, remembered UI state, and authoritative simulation state, while pointing to an existing SystemState persistence task. | Preserve the three-way distinction. Do not create a generic persistence feature. Revisit only when a specific player-owned reusable plan or UI-state requirement is established; keep simulation state separate and avoid duplicating SystemState work. |

### Resulting planning order

1. Continue the owner-selected HLT Prototype deployment/operations work. SPEC-04 review and task closeout are complete; its live task is under `tasks/completed/2026-12/` and is not a prerequisite to HLT.
2. Complete the blueprints, operational data, equipment naming, mission/profile definitions, and manifest reconciliation needed for the prototype. The related workstreams may proceed independently only where the owner has selected the work and active file boundaries permit; do not overload agents or overlap active edits.
3. Run the Phase 03 HLT Prototype Rake only after the required hardware definitions, operational data, mission/profile, manifest references, and fit inputs are ready. It validates the integrated mission using real persisted game entities. It does not depend on the AI Manager.
4. Defer AI Manager implementation until the deployment sequence reaches the need for autonomous option scoring and buildout management. Do not pull it forward as a prerequisite for the prototype Rake.
5. Use the prototype results and Luna/Sol deployment requirements to select the next capability work. Draft-folder numbering is organizational; it is not an instruction to execute every phase in order or to dispatch work without owner approval.

**Triage rule:** Review the newest relevant legacy work first, then work backward. For each item, record whether it is still needed, already implemented/completed, superseded, duplicated, or worth harvesting into a current draft. Keep source files in review until their disposition is clear. Do not revive old phase numbers or copy old dispatch order as authoritative.



### Owner-confirmed Luna build baseline and parallel programs — 2026-12-27

The Luna construction program is mostly fixed at the architectural level and should be treated as the baseline, not repeatedly reopened during downstream planning. Precursor 1 establishes the tank-farm/industrial foundation, including ISRU-supported protective shells around the tank farm. Precursor 2 establishes the lava-tube settlement setup and carries the third fission unit. The first human mission brings PSR ice-mining equipment; mining begins with the crew while robotic construction continues.

The main 3D printer produces I-beams for the solar-panel support array and regolith-derived panels primarily for lava-tube construction. Its Precursor 1 versus Precursor 2 allocation, and whether the additional solar farm must be online during Precursor 1, remain subject to the active power audit.

Two human-rated craft are expected together at Luna for recurring crew rotations and resupply. The precursor craft and methane tanker return to Earth for servicing and reuse. Lunar ISRU supplies LOX; methane is initially imported and later transitions toward local production. PSR water supports local hydrogen and hydrolox production for lunar-built material transports, working with mass drivers to export construction materials.

The orbital milestone order is L1 Depot first, identical near-LEO Depot second, then L1 shipyards, which unlock tug and cycler construction. Local methane production is not a prerequisite for depot construction. Mission plans and resource-development programs can run concurrently when their real dependencies permit; do not convert the milestone order into a global serial mission queue.

### Owner-confirmed Luna baseline and continuous expansion — 2026-12-27

Treat the initial Luna build as an established baseline, not an open-ended redesign exercise or a completed/capped settlement. The initial mission architecture is mostly fixed; planning work should reconcile capability delivery, evidence, implementation gaps, and unresolved engineering details against that baseline.

- **Precursor 1:** tank farm, full power grid, ISRU, main 3D printer, large-scale boom-mounted construction printer (the former shell printer), and second fission unit.
- **Precursor 2:** lava-tube settlement setup and third fission unit.
- **First Human Mission:** crew arrival and the start of PSR ice mining; its equipment belongs with the human-rated mission, not either robotic precursor.
- The main 3D printer produces I-beams for the solar-panel support/array structure and regolith-derived panels primarily used in lava-tube construction. Whether the printer and additional solar farm belong in P1 or can move together to P2 remains open pending the active power audit. Do not duplicate that audit or pre-empt its result.

Luna continues expanding after the initial build through additional habitation, industry, mining, power, manufacturing, transport, and resource production. That expansion can overlap with PSR operations, Venus resource harvesting, lunar exports, and orbital infrastructure as their actual dependencies permit. The strategic milestone order L1 Depot → identical near-LEO Depot → L1 shipyards remains intact; it is not a global serial queue for all development or settlement activity. See the Luna workstream READMEs for the detailed capability map and resource/logistics relationships.
