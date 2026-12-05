# Post-Snap Capability Roadmap — Proposal Source Harvest

**Status:** Working proposal material — not approved for backlog or dispatch  
**Created:** 2026-12-05  
**Project:** GalaxyGame  
**Purpose:** Preserve useful intent from frozen storyline documentation and historical task records, then organize it into candidate development phases that can be reconciled against the active wiki and current code.

> This is a source-harvest and phase-proposal document. It is not an implementation plan, a commitment to phase numbering, or authority to dispatch tasks.

## 1. Planning rules

1. The active GalaxyGame wiki is the current design-intent authority.
2. Current application code and tests establish what is actually implemented. Historical task claims about implementation must be rechecked.
3. Frozen documentation and archived/review tasks are discovery sources. Preserve useful intent; do not restore obsolete sequencing, constants, or implementation instructions.
4. The new docs/wiki/storyline/ section governs the current narrative progression. The older docs/storyline/ archive is not current canon.
5. Keep proposals capability-oriented. Narrative chronology informs dependencies but does not require strictly sequential implementation. Independent capabilities may proceed on separate feature branches.
6. A proposal may identify an audit or investigation as its first task. Do not create implementation tasks until existing code and tests have been checked.
7. Keep the current StarSim/JSON/HLT Prototype priorities separate from this longer-term post-Snap program.

## Current design authority to reconcile against

- [Storyline index](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/storyline/README.md)
- [Narrative arc](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/storyline/01_narrative_arc.md)
- [Snap and Eden isolation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/storyline/02_snap_and_eden_isolation.md)
- [Post-Snap research and expansion](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/storyline/03_post_snap_research_and_expansion.md)
- [Institutions and factions](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/storyline/04_institutions_and_factions.md)
- [Natural Wormholes & EM](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/natural_wormholes_and_em.md)
- [Portals & AWS](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/portals_and_aws.md)
- [System Blueprints & Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md)

These active pages supersede conflicting historical assumptions in the frozen sources below. Use the current wiki for design intent; use code and tests to establish implementation state.

## 2. Sources harvested

### Frozen GalaxyGame storyline documentation

| Source | Intent worth preserving | Reconciliation |
|---|---|---|
| [01 — Story Arc](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/01_story_arc.md) | AI Manager learns reusable deployment patterns; validate missions and compare settlement options; Sol experience informs later expansion | Preserve pattern learning and option comparison. Discard old Act/phase numbering and the old Eden-first Snap chronology where it conflicts with the active storyline |
| [02 — Crisis Mechanics](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/02_crisis_mechanics.md) | Snap as a disruptive natural-wormhole event; system isolation, forensic research, recovery, and changing connectivity | Preserve crisis consequences and recovery capability. Exact thresholds, timing, and fixed event scripts remain uncommitted |
| [03 — Consortium Framework](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/03_consortium_framework.md) | Logistics and construction organizations coordinate expensive network infrastructure; shared investment, route decisions, transit economics | Preserve institutional and economic capability. Reconcile formation, ownership, and governance with the active faction wiki |
| [04 — TerraGen Consortium](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/04_terra_gen_consortium.md) | Terraforming coordination, resource identification, surveys, contracts, knowledge exchange, and destination development | Preserve TerraGen as a later colonization/terraforming coordination capability. Do not revive controlled-Snap mission timing as its core function |
| [05 — Physics & Topology](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/05_physics_topology.md) | Natural-wormhole stability, EM as a physical resource, counterbalance, AWS effects, network topology | Preserve the domains for research and simulation. Brown-dwarf hubs, fixed mass-limit equations, fixed multipliers, and prescribed anchor placements are not current locked rules |
| [06 — Deployment Hierarchy](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/06_deployment_hierarchy.md) | Local-first ISRU, body-specific settlement options, infrastructure as a means to support network growth | Preserve option-based, local-resource strategy. Ordinary tugs moving Phobos/Deimos is superseded by current tug/Atlas capability boundaries |
| [07 — Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/07_procedural_generation.md) | Ground-truth astronomy combined with procedural completion; system identity and generated gaps | Preserve hybrid data/procedural generation intent. Do not assume the old fixed AOL-732356 narrative override or identifier rules are current |
| [08 — AI Intelligence](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/08_ai_intelligence.md) | AI learning, memory, reusable decision patterns, adaptation to unfamiliar systems | Preserve adaptive decision-making as a cross-cutting capability; verify current AI Manager architecture before proposing new services |
| [09 — Economic Systems](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/09_economic_systems.md) | Local markets, imports, resource allocation, infrastructure investment, transit and expansion economics | Preserve economic coordination intent. EM remains an energy/fuel resource, not a currency |
| [10 — Implementation Phases](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/10_implementation_phases.md) | Distinguishes validation/training from later capabilities; emphasizes testing before autonomous operation | Preserve the validation-first principle. Its phase numbers and dependency ladder are historical, not current phase assignments |
| [11 — Lore Canon](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/11_lore_canon.md) | Separates confirmed lore, assumptions, and undecided elements; slow, resource-constrained, institution-led expansion | Preserve uncertainty labels and grounded setting constraints. Reconcile individual lore claims with the active wiki |
| [12 — Lore & Mechanics Summary](https://github.com/trmccormick/galaxyGame/blob/main/docs/storyline/12_lore_mechanics_summary.md) | Venusian industrial capacity, Mars infrastructure patterns, cyclers as portable/temporary infrastructure, expansion hooks | Preserve reusable strategy concepts only where active wiki and code support them. Do not assume old CNT, slag, cycler, or Alpha Centauri implementation claims remain accurate |

### Historical and review task records

| Source | Harvested capability intent | Reconciliation |
|---|---|---|
| [EM Harvesting Network Integration](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/oldest-tasks-to-check/backlog_april_2026/old/em_harvesting_network_integration.md) | EM capture, storage, transfer, stabilization support, network allocation, and monitoring | Retain as separate capability concerns. Reject its EM-as-currency/exchange-rate language; EM is fuel/energy, not money |
| [Counterbalance Effect Calculations](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/oldest-tasks-to-check/backlog_april_2026/implement_counterbalance_effect_calculations.md) | Evaluate anchor mass/position, stability effects, mass/tension limits, and buildup risk | Retain the need for evidence-based system-specific calculations. Do not adopt its fixed 180-degree, 500,000-ton, or system multiplier assumptions |
| [AI Multi-Wormhole Learning Event](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/oldest-tasks-to-check/backlog_april_2026/ai_multi_wormhole_learning_event.md) | Learn from multiple natural/artificial connections; compare stability, counterbalance, EM needs, route choices, and network outcomes | Retain adaptive multi-connection learning. Do not adopt its random 15% event chance, fixed event payload, or old local-bubble assumptions |
| [Dynamic Wormhole Pathfinding](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/oldest-tasks-to-check/dynamic_wormhole_pathfinding_service.md) | Live graph traversal, path reconstruction, and reaction to connection changes | The historical task says the service did not exist. Later records and current wiki refer to WormholeNavigator; audit actual implementation/tests rather than recreate it |
| [Wormhole Factory & Injection](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/oldest-tasks-to-check/backlog_april_2026/wormhole_factory_and_injection.md) | Separate natural connection behavior from explicitly targeted artificial openings; validate destination geometry and collisions | Retain targeted placement and spatial validation as design questions. Do not adopt its fixed outer-rim natural-spawn rule |
| [AI Wormhole Integration](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/oldest-tasks-to-check/ai_wormhole_integration.md) | Network-aware route planning, hub analysis, multi-system development, and resource flows | Retain as network-planning intent; reconcile with current AI Manager layers and connectivity behavior |
| [Multi-System Resource Coordination](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/ai-manager/2026-06-07-MEDIUM-FEATURE-MULTI-SYSTEM-RESOURCE-COORDINATION.md) and [November 2026 architecture research](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/summaries/2026-11-23-ARCHITECTURE-MULTI-SYSTEM-RESOURCE-COORDINATION.md) | Coordinate surpluses/shortages across settlements without bypassing local acquisition, inventory, transport, economics, or connectivity | Goal remains valid but is deferred. November research found the end-to-end capability was not ready; preserve its prerequisites and do not dispatch the old task |
| [AI Manager Autonomous Expansion Blueprint](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/phase07-depot-building/2026-05-18-HIGH-ARCHITECTURE-AI-MANAGER-AUTONOMOUS-EXPANSION-DESIGN-BLUEPRINT.md) | Design-first service boundaries, multi-hop system evaluation, foothold planning, and data-backed decisions | Retain design-first and reusable decision patterns. Check current AI Manager architecture before creating another blueprint or service |
| [Wormhole Connectivity Status](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/phase16-eden-expansion/2026-07-15-HIGH-FEATURE-WORMHOLE-CONNECTIVITY-STATUS.md) | Connectivity is derived from the live wormhole graph and affects resource/import availability | Retain graph-derived connectivity as a requirement. Historical task status and code instructions need current verification |

Additional source inventories and historical phase alignment records are useful for finding related material, but they should be followed only when a specific proposal needs them:
- [AI Manager service inventory](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/services/ai_manager_service_inventory.md)
- [Backlog phase-alignment analysis](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/research/BACKLOG_TRIAGE_ANALYSIS_PHASE_ALIGNMENT.md)
- [Historical phase structure](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/backlog/PHASE_STRUCTURE.md)

## 3. Candidate capability proposals

These are candidate boundaries for review, not approved numbered phases.

### Proposal A — Natural Wormhole Observation & Topology Intelligence
- Observe the surviving natural Sol–System B connection and represent both-side observations.
- Track connection state, connectivity, natural aperture behavior, EM signatures, and evidence of instability.
- Reuse and verify existing graph/pathfinding and system-state services.
- Provide AI Manager with observations and uncertainty, not invented certainty.
- **Prerequisite/overlap:** current astronomy and system-data foundations; coordinate with EM/stabilization work.

### Proposal B — EM Capture, Reinjection & Stabilization
- Characterize capture and reinjection as distinct operations.
- Model EM as a physical energy/fuel resource with storage, transfer, consumption, and reserves.
- Support stabilization satellites and observation of their effects on both sides of a natural connection.
- Compare EM generation/ejection and counterbalance behavior without hardcoded universal constants.
- **Dependency:** Proposal A's observation model provides the evidence and state needed to evaluate results.

### Proposal C — Experimental Rift & Core AWS Capability
- Demonstrate a small, temporary artificial rift aimed at a monitored destination.
- Establish what targeted opening, location validation, EM requirements, counterbalance, monitoring, and failure handling actually require.
- Progress from experiment to a full-scale AWS pair, preserving natural connections for observation.
- Keep station construction, targeting, and paired-system coordination explicit.
- **Dependency:** enough EM and topology understanding from Proposals A/B; implementation must be based on verified physics/game rules.

### Proposal D — Interstellar Survey & Destination AWS Deployment
- Support temporary access to a known system, stabilization/survey craft, and far-side observation.
- Allow survey evidence to refine a destination before closing and reopening a more precisely targeted connection.
- Reposition a suitable asteroid with an appropriate tug and convert it to destination AWS infrastructure.
- Treat Alpha Centauri as the first known-system demonstration, not a generic scripted template for every destination.
- **Dependency:** experimental rift/AWS capability and validated tug/asteroid conversion capabilities.

### Proposal E — Eden Identification & Reconnection
- Use historical Eden observations plus real astronomy/catalog data to maintain at most 10 plausible candidates; the actual count depends on evidence.
- Have the AI Manager prioritize candidates, direct surveys, record failures, and progressively refine constraints.
- After identification, build the final Sol-side AWS in the initial three-installation program.
- Preserve the established Eden operation: tug, stabilization satellites, abandoned Eden-side WS, residual EM field, EM harvesters, cycler-delivered upgrade package, and WS conversion to AWS.
- **Dependency:** astronomy data and survey capability; AWS and destination infrastructure; do not merge this operation with the earlier System B or Alpha Centauri experiments.

### Proposal F — Hammer Protocol (Parallel Research Workstream)
- Test controlled shifts against the already-connected natural System B wormhole while far-side observers can report effects.
- Distinguish deliberate controlled shifting from the historical uncontrolled Snap.
- Determine whether a shift requires a new System B AWS or relocation/reassignment of an existing AWS based on actual geometry and network goals.
- Preserve the possibility that observations reveal another useful natural connection or destination.
- **Dependency:** active System B connection and sufficient observation/stabilization capability. This workstream can proceed in parallel with later AWS and survey development once those foundations exist.

### Proposal G — Network Logistics, AI Strategy & Institutional Operations
- Connect system connectivity and route quality to transport cost, delivery feasibility, resource availability, and AI Manager strategy.
- Preserve the layer boundary: foothold choice → local sourcing/acquisition → local escalation/resupply → inter-settlement logistics → network-wide optimization.
- Revisit WTC coordination of infrastructure, routes, investment, and transit economics; revisit TerraGen's later resource/survey/terraforming coordination.
- Treat multi-system resource coordination as a later capability gated by reliable local operations, inventory/reservation, transport-cost inputs, and connectivity.
- **Cross-cutting:** AI Manager should score feasible strategies from local conditions and goals; no fixed plan for every system.

### Proposal H — Portal Miniaturization
- Treat portals as a later, lower-powered and miniaturized offshoot of mature AWS technology.
- Reuse mature AWS knowledge rather than create a parallel early technology tree.
- Keep outside the early experimental-rift, Alpha Centauri, and Eden-reconnection work.

## 4. Cross-cutting requirements to carry into every proposal

- **Evidence over fixed constants:** old mass limits, multipliers, stability thresholds, and EM yields are not accepted without current design approval and validation.
- **Real system data:** use astronomy/catalog evidence where available; distinguish known data from procedural completion and uncertainty.
- **AI Manager learning:** record outcomes and improve future decisions; do not hardcode a single universal expansion sequence.
- **Connectivity-aware operations:** pathfinding, route availability, import access, and isolation must derive from the actual network state.
- **No duplicate systems:** reuse current AI Manager, astronomy API clients, wormhole graph, logistics, financial, and construction capabilities where they work.
- **Simulation and test evidence:** each proposal should state what can be demonstrated and what evidence would establish readiness.
- **Separate narrative from implementation:** story sequence informs dependencies, not an inflexible serial build schedule.

## 5. Candidate dependency sketch

1. Natural-wormhole observation and topology intelligence provides evidence and connection state.
2. EM capture, reinjection, and stabilization builds on observation and informs artificial-opening work.
3. Experimental rift and core AWS capability builds on topology and EM foundations.
4. Interstellar survey and destination AWS deployment uses temporary access, targeting, and validated asteroid/tug capabilities.
5. Eden identification can run alongside Alpha Centauri work; Eden reconnection follows identification and destination/AWS readiness.
6. Hammer Protocol is a parallel workstream once System B observation conditions exist.
7. Network logistics, AI strategy, and institutional operations mature alongside the network.
8. Portal miniaturization follows mature AWS technology.

This is intentionally a dependency sketch, not a committed sequence. Hammer research is parallel once the connected System B observation conditions are available. Eden candidate analysis can also run alongside Alpha Centauri work.

## 6. What must happen before these become draft phases

1. Review the active storyline pages and the current Phase 05/future-work README together with this harvest.
2. Perform a bounded, read-only code/test capability audit for each proposed area. Start with the existing service inventory and current code, not old task file paths.
3. Classify each harvested item as: already implemented and verified; implemented but incomplete; reusable with tuning; missing; superseded; or unresolved design decision.
4. Identify shared foundations so separate proposals do not create duplicate work.
5. Define phase boundaries around deliverable capabilities and real dependencies. Assign phase numbers only after the boundaries are accepted.
6. Convert approved proposals into thin draft-phase READMEs that point to the active wiki for design details. Create implementation tasks only after a proposal's code audit identifies concrete gaps.

## 7. Explicitly out of scope for this harvest

- Reopening the immediate StarSim, JSON, or HLT Prototype work.
- Recreating old wormhole/pathfinding/EM services just because an old task requested them.
- Reintroducing fixed Brown Dwarf hub, fixed 180-degree anchor, fixed mass threshold, or random multi-wormhole-event assumptions.
- Making portals an early technology.
- Treating the old numbered phases or task locations as current sequencing authority.
- Dispatching any task or changing GalaxyGame application code.
