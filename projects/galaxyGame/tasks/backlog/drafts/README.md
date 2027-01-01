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

**Current owner-selected focus:** finish and validate the **experimental HLT Prototype craft** and prepare the **first Luna precursor landing (Precursor Landing 1)**, with code changes that directly support those outcomes as the main implementation intent. Keep the two mission contexts distinct:

- **HLT Prototype (Phase 03):** finish/reconcile its craft hardware, blueprints, operational data, variants, fittings, manifest and fit evidence; then inspect and repair only code capabilities demonstrated to be necessary for the prototype's tracked arrival, satellite deployment, Luna landing, settlement initialization and cargo handoff.
- **Precursor Landing 1 (Phase 04):** reconcile the first operational HLT Mk1 delivery package and its mission/profile/plan/task references against the established initial-Luna baseline. Do not copy the Prototype manifest or treat the Prototype as a precursor mission. Identify which existing code paths need correction to support the actual P1 mission and its first landing outcome.

The Prototype is a bounded validation step; P1 is the first operational Luna precursor. Both are current focus areas, but their hardware, manifests, mission identities and acceptance criteria must remain separate. The wiki remains the design authority; task files point back to it and hold only bounded investigation/fix steps, dependencies, evidence requirements and verification. Code changes supporting the selected craft/landing outcomes take priority over unrelated cleanup or broad architecture work.

### Current work order

1. **Prototype craft data and fit:** reconcile the HLT Prototype blueprint/operational data, variants, component identities, physical properties, fittings and approved manifest against the current HLT Prototype Demonstration wiki. Treat local JSON as the active data source only after its current state is inspected; do not infer missing values or silently adopt old draft assumptions.
2. **Prototype supporting code:** trace the exact craft creation, fit, payload, transit/landing, satellite release, settlement binding and cargo handoff paths. Fix only evidenced blockers required by the agreed demonstration, with focused specs and persisted-state verification. Do not broaden the work into a general HLT redesign or unrelated refactor.
3. **Precursor Landing 1 capability reconciliation:** use the current Luna Settlement Establishment wiki/guide and the mission-capability-map draft to reconcile P1's starting state, equipment delivery, tank farm, power, ISRU, manufacturing and logistics requirements. Keep the P1 mission separate from the HLT Prototype demonstration and from Precursor Landing 2 / First Human Mission.
4. **P1 supporting code and mission-data integration:** derive small implementation tasks only after the actual mission/profile/manifest/task references and runtime consumers have been traced. Prioritize code and data-contract fixes that enable the first landing and its real persisted outcome. Do not infer capability from task names or Rake output.
5. **Post-landing responsibility and later capabilities:** preserve the documented AI Manager boundary and validate only the first necessary post-landing operation when the bootstrap/landing state is reliable. Broader settlement buildout, later precursors, PSR mining, orbital infrastructure, and other systems remain separately planned and are not silently pulled into P1.

### Continuous backlog and review-folder reconciliation

This is a rolling review process carried out alongside the implementation backlog, not a one-time cleanup and not a demand to finish every legacy item before development can continue.

1. Review `NEEDS_REVIEW.md` and the `tasks/review/` folder incrementally, generally newest relevant material first and then backward. For each item, compare the current GalaxyGame wiki, current task/draft set, and available source evidence.
2. Decide the item's real disposition: **resolved** (archive the complete entry with evidence), **superseded/duplicate** (preserve the source under the review superseded/archive convention and link the replacement), **deferred** (retain as a working draft in its proper area with explicit reason/dependency), **planning/research still needed** (maintain a bounded draft), or **owner decision still needed** (keep a concise NEEDS_REVIEW entry pointing to the relevant wiki and draft).
3. Move durable, owner-confirmed design intent into the GalaxyGame wiki first. The wiki is the authority; agent-tasks drafts do not become a competing design source.
4. Maintain a working draft/README for each genuine area of work. It should explain the objective, why it exists, links to the wiki, what is already known, ordered steps, dependencies, what needs fixing or verifying, what is deferred, and the evidence/acceptance needed. Keep independent fixes as separate tasks even when they support the same milestone.
5. Reduce `NEEDS_REVIEW.md` by resolving or relocating work only when the replacement is real and traceable. Do not simply delete, merge, or relabel unresolved questions to make the file shorter. Preserve the entry-specific headings and archive resolved entries unchanged under the register's editing rules.
6. Review-folder clearance means every file receives a documented disposition. Do not move a file merely to empty the folder; retain genuinely unresolved review material there until the conflicting intent/evidence is resolved, or move it to a maintained draft only when its scope and owner direction are clear.
7. Folder grouping and milestone organization are for navigation and dependency mapping only. They do **not** authorize batch dispatch, parallel execution, promotion, or implementation. Select work when its need arises, based on the current blocker and available capacity.

### Implementation and review boundaries

- **Code updates supporting the HLT Prototype and first landing are the main current implementation intent.** A passing test, isolated cleanup, refactor or unrelated fix is not progress by itself; prioritize defects that block the next required craft/landing capability or its observable simulation outcome.
- Each code-changing task remains small, independently verifiable, and linked to the relevant GalaxyGame wiki page. Inspect current code, templates, local JSON, tests and runtime consumers before writing its fix steps.
- A capability-definition/reconciliation draft maps requirements and derives possible fixes; it does not authorize those fixes.
- Other workstreams may retain complete planning drafts and continue review preparation, but they remain planning-only unless the owner selects a specific task. Do not dispatch by folder, phase, grouping, or agreement to prepare a draft.
- Continue to keep active file ownership and dependencies clear. Only one selected code task proceeds at a time unless the owner explicitly selects an independent bounded task and file boundaries permit it.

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

- **Precursor 1:** PVE/TEU and enough power to run the chain; the surface tank farm, with tanks deployed and partially filled/inflated before the protective shells are printed; the large-format boom-mounted construction printer (formerly the Shell Printer working name); and the second fission unit.
- **Precursor 2:** lava-tube settlement setup and third fission unit.
- **First Human Mission:** crew arrival and the start of PSR ice mining; its equipment belongs with the human-rated mission, not either robotic precursor.
- **Main general 3D printer and additional settlement solar farm:** neither is a P1 minimum requirement. Their joint P1/P2 placement remains open pending the active power audit. The general printer produces I-beams for the solar-panel support/array structure and regolith-derived panels primarily used in lava-tube construction. Do not duplicate that audit or pre-empt its result.

Luna continues expanding after the initial build through additional habitation, industry, mining, power, manufacturing, transport, and resource production. That expansion can overlap with PSR operations, Venus resource harvesting, lunar exports, and orbital infrastructure as their actual dependencies permit. The strategic milestone order L1 Depot → identical near-LEO Depot → L1 shipyards remains intact; it is not a global serial queue for all development or settlement activity. See the Luna workstream READMEs for the detailed capability map and resource/logistics relationships.

## Additional focused research workstreams — 2026-12-31

The following workstreams hold bounded read-only research proposals. They are planning material, not a dispatch sequence or implementation authorization.

- **Project Tracking Reconciliation** (project-tracking/) — reconcile NEEDS_REVIEW, Review tasks, status, archives, and workstream indexes while preserving current-main evidence and history.
- **Factory-before-build Follow-ups** (factory-before-build-followups/) — investigate volatile-release mass accounting, Sabatier landed-input pricing coverage, and seeded Earth/Venus transit fallback as separate read-only questions.
- **Manufacturing Component Unit Contract** (component-unit-contract/) — trace quantity/unit semantics across BOMs, costing, inventory, and assembly; the RS-100 liner is a case study, not a one-off design rule.
- **Game Time and Simulation Runtime** (simulation-runtime/) — reconcile authoritative game-time advancement, worker scheduling, subsystem cadence, and maintenance checks; keep AI Manager decision architecture separate.
- **Geosphere Terrain Layer Contract** (terrain-data-contract/) — reconcile terrain-map field shapes, elevation/biome/resource provenance, hydrosphere-derived water, and Planetary/Surface/Settlement consumers.
- **StarSim Initial Celestial Position Snapshot** (starsim-positioning/) — reconcile initial spatial state, orbital hierarchy, ephemeris inputs, coordinate frames, validity, and provenance.
- **Unit Heat and Overclocking Contract** (thermal-unit-contract/) — audit thermal fields, runtime consumers, overclock effects, and unit/structure/settlement aggregation boundaries.

The existing Travel and Transit workstream also now includes a separate inter-system wormhole route-finding research draft. The Missions V2 and HLT Backend Readiness workstreams index their new focused port-compatibility and satellite-chassis research drafts.
