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
8. **Just-in-time technology definition:** each phase begins with a technology/capability audit for the objective at that point in the storyline. Define only what that phase needs, using evidence from prior work and current code/data. Later capabilities remain goals with known dependencies, not prematurely detailed engineering specifications.
9. The phase audit must classify each requirement as already implemented and verified, reusable with tuning, data/design change needed, runtime capability missing, or unresolved. It then derives the smallest bounded follow-up tasks and readiness evidence.
10. Preserve future flexibility: identify likely interfaces and dependencies early enough to avoid blocking choices, but defer detailed designs, values, blueprints, and implementation until the preceding experiments or missions provide the evidence. Do not build speculative future systems merely because they appear later in the story.
11. Candidate capability areas are not automatically separate phases. Combine, split, defer, or run them in parallel according to the actual audit findings and dependencies. A phase is a coherent deliverable, not a chapter heading in the narrative.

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
| [AWS Construction Option Evaluation](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/phase17-snap-crisis/2026-03-29-HIGH-REFACTOR-WORMHOLE-EXPANSION-SERVICE-AWS-CONSTRUCTION.md) | Evaluates destination assets, asteroid conversion, tug availability, imported construction, EM access, and construction economics | Retain asset-aware option evaluation and cost/risk comparison as questions for the future audit. Reject the old five-option decision tree as a specification: its fixed asteroid/moon thresholds, “harvest and hold,” Hammer-as-abandon choice, and assumed exit-point EM behavior are not current canon. The converted-asteroid EM station and later AWS destinations must be evaluated from current wiki intent and code evidence. |
| [Core Wormhole Documentation Update](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/oldest-tasks-to-check/backlog_april_2026/wormhole_documentation_update.md) | Mixed proposal for AWS mechanics, variable stability, retargeting costs, multi-wormhole handling, and AI expansion; also includes an orbital-first “Orbital Precedence Protocol” | Historical source only. Retain cost-aware retargeting and variable-stability research questions only where supported by current wiki decisions. Do not revive the bundled logic/documentation changes or rigid orbital-first protocol; that protocol conflicts with the current mission/storyline approach and is not a universal rule. Split any future work by verified capability rather than reviving this mixed task. |

Additional source inventories and historical phase alignment records are useful for finding related material, but they should be followed only when a specific proposal needs them:
- [AI Manager service inventory](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/services/ai_manager_service_inventory.md)
- [Backlog phase-alignment analysis](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/research/BACKLOG_TRIAGE_ANALYSIS_PHASE_ALIGNMENT.md)
- [Historical phase structure](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/backlog/PHASE_STRUCTURE.md)

## 3. Shared enabling work — AI Manager and defect harvest

This review stream is related to the wider GalaxyGame capability roadmap, but it is **not automatically part of the post-Snap program**. Foundational settlement operations, task execution, simulation reliability, and Admin defects must be reconciled against current priorities and the active wiki before they are assigned to a storyline phase.

### AI Manager — authoritative task execution

The [2026-11-23 AI Manager end-to-end execution task](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/ai-manager/2026-11-23-HIGH-FEATURE-AI-MANAGER-END-TO-END-TASK-EXECUTION.md) is a high-value foundational source. Its central intent remains current: AI Manager task effects must invoke authoritative game operations and report success only when the requested outcome is persisted and independently verifiable.

The active [AI Manager service wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md) and [Needs Review register](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/NEEDS_REVIEW.md) now preserve the source-backed findings. Current code search independently confirms that `TaskExecutionEngineV2` still contains a `construct_structure_from_effect` handler that logs “not yet implemented” and returns `true`. The wiki also records additional placeholder/partial execution behavior and wider AI Manager integration gaps. This is therefore not merely a stale historical task.

| Finding | Harvest disposition |
|---|---|
| Construction, resource transfer, and manufacturing effects may report success without performing the operation; state checks and unsupported effects also have false-success risks | Retain as concrete capability gaps recorded in the active wiki. The old task should be reconciled against the current source and narrowed to the remaining authoritative operation/effect coverage, not copied wholesale. |
| The Luna Rake is a benchmark, not the permanent AI Manager operating script | Preserve. Do not hardcode the four-phase Rake sequence into generic planning or treat a Rake pass as proof of a sustained, autonomous settlement. |
| Exact task selection and task JSON fixtures have changed / are split across checked-in examples and local mission-profile data | Re-verify the actual current fixture and resolver paths before using the older task's exact file assumptions. The active wiki explicitly distinguishes checked-in examples from the absent/independent draft task-library path. |
| Broader autonomy: objective-led planning, target assessment, cargo-manifest composition, learning from outcomes, adaptation and recovery | Preserve as longer-term intent. Do not combine this entire target architecture into the immediate execution-correctness task. First establish trustworthy operation semantics and a repeatable benchmark. |

**Preliminary disposition:** keep this as foundational Luna/AI Manager work, outside the post-Snap phase sequence. Its next useful step is a bounded current-code reconciliation of the exact Luna-selected effects, handlers, authoritative domain operations, persisted outcomes, and verification. The active wiki already contains much of the design rationale and initial audit; the task should point to that wiki and ask only for unresolved implementation gaps.

### Other AI Manager development records

| Source | Current reconciliation | Preliminary disposition |
|---|---|---|
| [Multi-System Resource Coordination task](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/ai-manager/2026-06-07-MEDIUM-FEATURE-MULTI-SYSTEM-RESOURCE-COORDINATION.md) and [2026-11-23 architecture research](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/summaries/2026-11-23-ARCHITECTURE-MULTI-SYSTEM-RESOURCE-COORDINATION.md) | The later read-only audit says not to dispatch: SystemOrchestrator uses mock state, allocation does not move/reserve inventory, LogisticsCoordinator cannot schedule real transfers, and wormhole-aware delivery-cost inputs are not ready. It also says Luna's reliable single-system loop and per-settlement acquisition are prerequisites. | Keep as deferred post-Luna capability. Preserve the layer boundary—network coordination sits above local acquisition; it must not become a second acquisition system. Do not turn the old task into implementation work now. |
| [AI Manager decision-logic gap analysis](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/summaries/2026-08-14-RESEARCH-AI-MANAGER-DECISION-LOGIC-GAP.md) | Historical audit found the objective/location decision layer incomplete. The current wiki now describes the real boundaries and still flags inconsistent StateAnalyzer/StrategySelector contracts and partial autonomous decision behavior. | Retain the decision-quality question, but use the current wiki as authority. Do not recreate the old design's proposed generic decision layer without a bounded source audit. |
| [AI Manager service inventory](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/services/ai_manager_service_inventory.md) and [July inventory synthesis](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/summaries/2026-07-24-DOCUMENTATION-AI-MANAGER-SERVICE-INVENTORY.md) | The inventory counted a large number of files/services and categorized them by intended phase, but it is a July structural snapshot. The current wiki provides a more useful behavior-level audit and distinguishes class presence from operational behavior. | Keep as a discovery index only. Do not use service counts, directory cleanup, naming consistency, or the old MVP/Phase 2 split as requirements. Avoid a broad AI Manager refactor. |
| [SystemOrchestrator gap analysis](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/summaries/2026-06-30-GAP-ANALYSIS-PROPOSED-TASKS.md) | Earlier task proposals focused on constructor/spec cleanup, persistence, and integration coverage. The November audit shows the deeper blocker is that resource allocation and logistics are not authoritative operations, not simply missing specs or a class extraction. | Treat the June recommendations as historical. Any future task must be based on current authoritative inventory, reservation, transfer, financial, and route contracts; integration tests should prove real persisted movement between settlements, not mocked method invocation. |

The active [AI Manager wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md) currently distinguishes the immediate single-settlement execution benchmark from the deferred multi-settlement/network layer. It records additional current gaps: no production SystemOrchestrator injection, mock SettlementManager resource data, in-memory placeholder SystemState, a ResourceAllocator that does not move or reserve inventory, hardcoded PriorityArbitrator limits, a LogisticsCoordinator with hardcoded routes and logging-only reservations, fragmented per-settlement acquisition, and no verified end-to-end contract-to-cargo-to-delivery-to-payment lifecycle.

**Working order for AI Manager harvest:** (1) establish truthful local task effects and verification; (2) prove the Luna local operational loop and the acquisition/production/resupply behavior it needs; (3) audit and repair any missing local decision/coordination path; (4) only then revisit cross-settlement and cross-system allocation. The exact boundaries and parallel work should be derived from current code and the mission objective, not from old phase labels.

### Bug-fix and regression task harvest — first pass

Bug tasks are evidence leads, not proof that a defect remains present. For each one, check the latest GalaxyGame code, tests, wiki, completion/supersession records, and any later replacement before retaining work.

| Source | What the record says | Preliminary disposition |
|---|---|---|
| [Admin Planetary Monitor Turbo lifecycle](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/superseded/2026-11-15-HIGH-BUG-FIX-ADMIN-PLANETARY-MONITOR-TURBO-LIFECYCLE.md) | A lifecycle investigation with a narrow scope and explicit requirement to verify the actual current browser behavior and supplied patch. It is now in `superseded`. | Do not revive the old task. Check the current [Admin Celestial Body View wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/05_admin_celestial_body_view.md) and current regression evidence only if this UI is again in scope. |
| [Catalog image path containment](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/old-drafts/2026-10-16-HIGH-BUG-FIX-CATALOG-IMAGE-PATH-CONTAINMENT.md) and [symlink cases](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/old-drafts/2026-10-17-HIGH-BUG-FIX-CATALOG-IMAGE-CONTAINMENT-B-SYMLINK-CASES.md) | Detailed path traversal / real-path / symlink reports; the second task depends on the first. Both are old review drafts, not dispatch authorization. | Retain as a security regression lead. Verify whether the core fix and isolated symlink tests exist in current code before deciding whether either task remains. Preserve the dependency; do not dispatch B without confirming A. |
| [Historical full-suite RSpec investigation](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/status.md) | The status file records a 2026-09-30 baseline with many failures and several unfinished diagnostic steps, explicitly marked as needing re-verification. | Treat counts and failure causes as historical only. Do not revive the old baseline task; obtain a current targeted/full-suite baseline when a specific workstream needs it. |
| Luna mission phase-skip blocker in [project status](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/status.md) | The status snapshot records a blocked Rake caused by drift in a gitignored plan file. | Recheck only when running the current Luna benchmark. Do not carry the old local-path or phase assumptions into a new task without inspecting the current mission profile and fixtures. |
| Sabatier reactor spec disposition in [project status](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/status.md) | Historical status says a focused disposition task was ready for dispatch in September. | Reconcile with current wiki, spec, and current Luna fuel-production plan before retaining; “ready” in an old status snapshot is not current dispatch readiness. |
| StarSim SPEC-01..04 | Recent test-contract series, with SPEC-01..03 completed and SPEC-04 still the current draft/review stream. | Keep in the existing StarSim workstream. Do not re-harvest completed specs as open bugs; keep generator-quality defects separate from output-contract tests. |

**Bug-harvest rule:** distinguish (1) a reproducible current defect, (2) an old defect already fixed, (3) an incomplete investigation whose evidence is stale, (4) a spec/test defect, and (5) a design gap that is not a bug. A task remains only when current evidence supports it; otherwise move its durable intent into the wiki or mark it superseded through the normal task workflow.

## 4. Recent task harvest — current review queue

This pass must include recent tasks, not only frozen documents and old archived tasks. Recent task content can already reflect later owner decisions, code audits, and wiki migration work. Harvest it before deciding whether a task should be moved, thinned, superseded, or retained.

### 2026-11-27 — Structure, equipment, thermal, and Player Surface tasks

The 2026-11-27 entry in [agent-tasks NEEDS_REVIEW](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/NEEDS_REVIEW.md) records four original drafts and their intended dependency order: installed-equipment data audit → structure/settlement aggregation → power/thermal capacity research; Player Surface drill-down is a related UI research stream that must coordinate with the separate galaxy-game-ui prototype.

| Task | Current finding | Preliminary disposition |
|---|---|---|
| Installed equipment and operational data audit | The broad 2026-11-27 task now exists in review/superseded. A narrower replacement, [Shared materials, equipment, and build-data review](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-11-27-MEDIUM-ARCHITECTURE-INSTALLED-EQUIPMENT-DATA-AUDIT.md), was updated 2026-12-04 and is scoped to common conventions needed by the HLT Prototype and Mk1 satellite. | The broad audit is superseded, not missing. Retain the narrowed replacement in Phase 02; it is not a broad future-phase prerequisite and explicitly must not force completed/ongoing Claude work to be repeated. |
| Structure and settlement engineering aggregation | The active [Player View Architecture](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/02_player_view_architecture.md) already records the shared structure/equipment hierarchy, distinct structure and settlement aggregation levels, shared-infrastructure boundaries, and double-counting avoidance (owner-confirmed 2026-11-27). | The design-research portion is substantially represented in the wiki. Retain only a source-backed data/code gap audit if needed after locating and reviewing the installed-equipment audit. Do not repeat the design in the task. |
| Power and thermal capacity research | The active [Settlement Thermal Management](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/settlement_thermal_management.md) page already captures owner intent for direct heat reuse, finite storage/losses, heat pumps, rejection, structure/settlement responsibilities, and lightweight automation. It also explicitly says heat-flow integration is a known missing integration and that current fields/runtime behavior need audit. | Preserve the actual remaining gap: verify available power/thermal fields and identify the smallest missing heat-flow/capacity integration after its prerequisites. Thin away repeated design rationale and arbitrary threshold-setting. Do not dispatch while the prerequisite chain is unresolved. |
| Player Surface structure selection and equipment drill-down | The active [Player View Architecture](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/02_player_view_architecture.md) already records Surface vs Settlement responsibilities, shared structure detail, equipment drill-down, aggregation boundaries, and access/authority constraints. The task itself warns not to duplicate the separate galaxy-game-ui Surface-view port. | Design intent is substantially migrated. Keep in review until the current main-app behavior and separate UI prototype task are checked. If a real gap remains, make it a narrow implementation/data-contract task that points to the wiki; otherwise mark the research task superseded by the wiki. |

These are enabling engineering/UI capabilities, not automatically post-Snap storyline phases. They may support Luna and later stations, settlements, depots, and AWS infrastructure, but phase placement must follow the wider project plan and actual dependencies.

### 2026-11-23 — AI Manager authoritative task execution

[AI Manager — Complete, Authoritative Task Execution](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/review/ai-manager/2026-11-23-HIGH-FEATURE-AI-MANAGER-END-TO-END-TASK-EXECUTION.md) remains important foundational work: task definitions must produce real, persisted, verifiable game operations, with the Luna Rake as the first integration benchmark.

The active [AI Manager service wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md) and [Mission Profiles, Tasks, and Execution wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md) already contain a source-backed partial-implementation audit. The task's older path/handler assumptions and its implementation scope must be reconciled against that current audit before any move or dispatch.

**Preliminary disposition:** retain as a candidate foundational task, but thin it to the verified remaining execution/effect gaps, their authoritative domain operations, persistence, and verification. Do not re-audit or rebuild already working operations, do not migrate the entire draft task library, and do not treat a Rake demonstration as proof of complete autonomous mission execution. It is not a post-Snap expansion phase.

### 2026-12-03/04 — HLT, Mk1 satellite, mounting frames, and Luna fuel

The [2026-12-03 Claude handoff](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/handoffs/claude-free-web/HANDOFF_2026-12-03.md) and the 2026-12-04 drafts contain newer owner decisions and bounded review work. These must be harvested before reusing older satellite, HLT, or Luna tasks.

| Recent item | Intent / current scope | Preliminary disposition |
|---|---|---|
| [HLT Prototype hardware and operational-data review](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md) | Review existing HLT Prototype vehicle, payload, robot, landing/deployment, and support data for the demonstrator; reuse/tune existing assets and distinguish data definitions from runtime capability. Explicitly not operational HLT Mk1 or the full precursor fleet. | Keep in Phase 02 as immediate prototype support. It is correctly bounded and does not wait on the broad installed-equipment audit if needed conventions are already verified. Do not absorb it into future expansion proposals. |
| [Solar and thruster mounting-frame review](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-12-04-MEDIUM-UNIT-SOLAR-AND-THRUSTER-MOUNTING-FRAMES.md) | Correct the classification of solar/thruster “expansion rigs”: these are mounting frames, not optional EVE-style performance rigs. Proposed IDs are solar_mounting_frame and thruster_mounting_frame; audit all references before any rename. | Keep in Phase 02. The handoff records owner agreement on the conceptual distinction and proposed IDs, but the task correctly requires a reference inventory and approval before applying identifier changes. Ensure the canonical engineering wiki captures the distinction; the task should link to it rather than restate it. |
| [Luna Fuel Production and Equipment Delivery](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/04-luna-mvp-and-sol-infrastructure/luna-fuel-production/2026-12-04-HIGH-PLANNING-LUNA-FUEL-PRODUCTION-AND-EQUIPMENT-DELIVERY.md) | Mission-by-mission equipment and production planning: early imported N₂/CH₄, PSR ice mining after first human mission, water processing/electrolysis, lunar hydrolox, later Venus CO₂ + Luna H₂ methane, then Titan feedstocks. It flags gaps in PSR mining, H₂ storage/transfer, resource depletion, and duplicated/hardcoded Rake logic. | Keep as Phase 04 planning work, separate from the post-Snap program. Harvest durable sequence and owner decisions into the Luna/ISRU wiki, then thin the task to the remaining source/code/data reconciliation and equipment-delivery table. Do not copy its unresolved yields or assume old Rake calculations are authoritative. |
| [2026-12-03 handoff — Mk1 satellite and HLT Prototype](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/handoffs/claude-free-web/HANDOFF_2026-12-03.md) | Records the current Mk1 concept as a smaller GCC-mining/communications-relay satellite, with the oversized generic design becoming a later candidate; separates radiator hardware and mounting frames from optional rigs; HLT Prototype is the initial demonstration carrier. | Treat as recent owner-context source, not an implementation task. Reconcile its decisions with active engineering wiki and the 2026-12-04 task set; do not restore older generic-satellite or Mk1 assumptions. |

These recent Phase 01–04 items are intentionally not assigned to the post-Snap proposals. They remain part of the broader task-harvest because the roadmap must not duplicate or contradict current foundations and near-term work.

### 2026-12-04/05 — newly defined active work (not historical backlog harvest)

These entries are primarily new work being defined for the current development effort, not old backlog items rediscovered during cleanup. Treat their current task definitions and review gates as the starting point. The purpose of including them here is to preserve their boundaries and owner intent while ensuring the post-Snap proposal does not duplicate or prematurely absorb them. Historical tasks and handoffs are evidence to reconcile against this newer work, not the authority for rewriting it.

The current [GalaxyGame Draft Organization](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/README.md) already states that every development phase starts with a capability-definition task. It also separates design intent, templates, code, Rake mission intent, and data definitions. The rule above makes that practice explicitly just-in-time: the audit is scoped to the next phase's objective, not a reason to fully design later technology now.

| Recent item | Current scope / evidence | Preliminary disposition |
|---|---|---|
| [HLT Prototype demonstrator mission definition](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/03-hlt-prototype-launch/2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md) and [Phase 03 README](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/03-hlt-prototype-launch/README.md) | Defines the minimum integrated demonstration: deploy the small Mk1 GCC-mining/communications satellite; land the experimental HLT Prototype; deploy a limited robot package; perform landing-pad groundwork; verify operation and tracking. Phase 02 owns detailed asset/data audits; Phase 03 consumes those findings and maps integrated runtime/mission capability. It explicitly distinguishes the demonstrator from the full Luna precursor program and HLT Mk1. | Retain as the Phase 03 first capability-definition task, pending human approval. This is a strong pattern for future phases: define the near-term mission, inspect current code/data, consume prerequisite audits, and derive only verified follow-up tasks. Do not repeat Phase 02 component audits or treat the existing Rake task as proof of working runtime behavior. |
| [Existing mining-unit data correction](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-12-04-MEDIUM-UNIT-EXISTING-MINING-UNIT-DATA-CORRECTION.md) | Keep existing mining units and correct their data where needed for the small Mk1 GCC-mining fit. Inventory IDs, templates, materials, connections, operating modes, throughput, power, heat, and runtime use before proposing changes. Preserve IDs unless an evidenced conflict and owner approval justify a change. | Retain in Phase 02. It is an immediate asset/data review, not a future technology proposal. Do not invent replacement mining units or assume declared data proves runtime behavior. |
| [Advanced-computer operational-data review](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-12-04-HIGH-REVIEW-ADVANCED-COMPUTER-OPERATIONAL-DATA.md) and [2026-12-05 review findings](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/summaries/2026-12-05-REVIEW-ADVANCED-COMPUTER-OPERATIONAL-DATA.md) | Reviewer recommends revise, then approve; findings distinguish verified, reported, proposed, and calculated values. The review states that nothing was applied and no work was sent to Qwen. | Keep within Phase 02 review. Treat the report as decision support, not an applied correction or accepted data baseline. Resolve the human review gate and original-file comparison before any JSON change. |
| [Advanced-computer unit blueprint](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-12-04-MEDIUM-UNIT-ADVANCED-COMPUTER-BLUEPRINT.md) | Follow-on blueprint must match the approved operational-data record and adopted v1.4 template; its mass/BOM affects craft totals. | Keep as a dependent Phase 02 item. Do not finalize before the operational-data review and radiator dependency are resolved; no blueprint values are approved merely by the draft. |
| [Mk1 radiator-panel blueprint and operational data](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-12-04-HIGH-UNIT-RADIATOR-PANEL-BLUEPRINT-AND-DATA.md) | One paired data task for the radiator blueprint and operational record. Preliminary area/mass estimates are explicitly unapproved and depend on the computer heat requirement and verified aluminum-alloy material ID. | Keep as a bounded Phase 02 data item, gated by the computer review and material lookup. Do not turn it into a broad thermal-system redesign or treat estimates as approved specifications. |
| [Solar and thruster mounting-frame review](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-12-04-MEDIUM-UNIT-SOLAR-AND-THRUSTER-MOUNTING-FRAMES.md) | Existing “expansion rigs” are owner-described mounting frames, not optional EVE-style performance rigs. Proposed IDs remain unapproved pending a complete reference inventory. | Keep as a review-only Phase 02 item. Preserve current IDs until the references and compatibility implications are understood and Tracy approves any rename. |
| [Existing mining-unit data correction](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-12-04-MEDIUM-UNIT-EXISTING-MINING-UNIT-DATA-CORRECTION.md) | Retain existing mining units and correct data only where the actual Mk1 fit, templates, BOM, or runtime consumers show a mismatch. | Keep as bounded Phase 02 review. Do not replace existing assets or infer runtime capability from JSON declarations alone. |
| [Mk1 GCC-mining and communications satellite data review](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/02-json-data-review/2026-12-04-MEDIUM-ARCHITECTURE-MK1-GCC-SATELLITE-DATA-REVIEW.md) | Integrates the smaller reusable platform and primary combined GCC-mining/communications fit, with communications-only, survey, and additional-mining alternatives. It consumes focused computer, radiator, mining-unit, and mounting-frame reviews. | Keep as the satellite-level integration review. Its initial platform inventory can proceed independently; final fit depends on the focused data decisions. The oversized generic satellite remains deferred to Mk2. |
| [Luna mission sequence and legacy extraction](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/04-luna-mvp-and-sol-infrastructure/mission-capability-map/2026-12-04-HIGH-PLANNING-LUNA-MISSION-SEQUENCE-AND-LEGACY-EXTRACTION.md) | Maps first robotic precursor through first crew arrival and initial PSR mining; harvests completed/deprecated tasks; separates precursor preparation from first human mission; keeps imported N₂/CH₄ early and Venus/Titan later; identifies concurrent lava-tube work. It explicitly forbids invented payloads, rates, counts, and dates. | Retain as Phase 04 capability/mission map. Use it to determine the next mission's needs and true dependencies, not to engineer the entire later Luna industrial system at once. Migrate durable sequencing decisions to Luna/ISRU wiki before thinning. |
| [Lunar transport and cislunar depot capability map](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/04-luna-mvp-and-sol-infrastructure/lunar-transport-and-cislunar-infrastructure/2026-12-04-MEDIUM-PLANNING-LUNAR-TRANSPORT-AND-DEPOT-CAPABILITY-MAP.md) | Records the intended L1 Depot → identical near-LEO Depot → L1 shipyards order, and asks for evidence-based mapping of hydrolox, mass-driver, cargo, receiving, storage, and construction capabilities without inventing throughput or vehicle values. | Retain as Phase 04 planning inventory, but defer detailed design and implementation tasks until the preceding Luna/ISRU and transport capability audits provide actual requirements. Keep concurrent workstreams visible. |
| [GalaxyGame future-work inventory](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/future-work/README.md) | Already records post-Snap progression as later work, keeps the active storyline as authority, and says implementation tasks wait until the relevant phase is prioritized and code/data/tests/legacy material are audited. | Keep the post-Snap roadmap as proposal/source harvest only. Do not create dispatch-ready tasks from its candidate areas yet. Align this document's just-in-time audit rule with the existing future-work and draft-organization guidance. |

**Boundary note:** the December 4–5 Phase 02–04 drafts are not post-Snap phase candidates. They are reviewed here because they establish the current project workflow, preserve fresh owner decisions, and define near-term capabilities that must not be duplicated by the post-Snap roadmap.

**Other recent records captured without expanding this review into new work:**
- The 2026-12-04/05 craft thermal note in [NEEDS_REVIEW](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/NEEDS_REVIEW.md) records owner intent for heat generation, overclocking, shutdown/damage, and service/repair, alongside a read-only code audit showing that craft heat balance and several operational checks are not wired through. Keep this as a cross-cutting design/evidence lead; the near-term computer/radiator data reviews should use its owner intent, but do not launch a general thermal implementation task from this harvest.
- The mirrored `thermal` blueprint/operational-data folder note records an accepted future loader-path adjustment, explicitly deferred. Preserve the path convention and affected draft filenames; do not move live data or create an immediate loader task.
- The 2026-12-04 manufacturing-factory / liquid-rocket-engine session records unresolved material substitution, job association, facility capacity, power-overhead, and precision-equipment questions. This is a separate manufacturing capability stream; park it until manufacturing is an active objective rather than importing it into the HLT Prototype scope.
- The 2026-12-05 market bootstrap / EAP pricing note is explicitly parked behind the current draft reorganization. Preserve the agreed distinction between Earth-path import reference and local market price, but do not create market tasks now. The noted mistaken GalaxyGame wiki NEEDS_REVIEW entry is a separate cleanup lead; this proposal pass does not change that wiki.

These are discovery records, not new dispatch items. The proposal is the place to retain their pointers and current disposition; detailed review can wait until a concrete objective needs them.

### Recent-task handling rules

For each recent task considered, record:
- original path and current path/status (resolve moves rather than trusting historical links);
- date and source context;
- intent already captured in the active wiki, with exact page links;
- what code/tests prove today versus what remains only design intent;
- whether the task is still needed, completed, partly superseded, duplicated, blocked, or obsolete;
- its destination: retain in review, move to an appropriate draft phase, thin in place, split, or mark superseded;
- any durable owner decision that still needs to be migrated into the active wiki.

Do not move a task solely because a proposed phase seems like a natural home. First reconcile its current lifecycle, code evidence, wiki coverage, and dependencies. When moving, preserve history and verify there is only one active copy. When thinning, remove repeated design rationale and obsolete implementation recipes; retain a clear objective, exact scope, prerequisites, deliverable, acceptance criteria, stop conditions, and wiki links.

**Wiki-first migration rule:** owner-confirmed decisions, domain rules, and durable design rationale belong in the active GalaxyGame wiki. A task should point to those pages and describe only the remaining work needed to verify or implement them. Update the wiki first (or in the same coordinated change), then thin the task against that canonical content. Frozen docs remain untouched as historical sources.

## 4. Candidate capability proposals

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
- The experimental EM station is a converted Sol asteroid; audit whether the existing asteroid conversion and EM infrastructure can support that role before specifying new hardware.
- Progress from the temporary experiment to the first full-scale Sol AWS opposite Saturn and a corresponding System B installation.
- Preserve both natural and artificial connections in Sol and System B for continued observation and research; do not treat the first AWS pair as replacing the natural connection.
- Keep station construction, targeting, and paired-system coordination explicit.
- **Dependency:** enough EM and topology understanding from Proposals A/B; implementation must be based on verified physics/game rules.

### Proposal D — Interstellar Survey & Destination AWS Deployment
- Support temporary access to a known system, stabilization/survey craft, and far-side observation.
- Allow survey evidence to refine a destination before closing and reopening a more precisely targeted connection.
- Reposition a suitable asteroid with an appropriate tug and convert it to destination AWS infrastructure.
- The next Sol AWS is opposite Neptune or Uranus (choice remains evidence-dependent) and targets Alpha Centauri.
- Treat Alpha Centauri as the first known-system demonstration, not a generic scripted template for every destination. A possible fourth Sol AWS is an emergent later opportunity from survey or Hammer discoveries, not a preselected destination.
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

### Current future-work inventory cross-check (2026-12-05)

The active [Future Work Inventory](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxyGame/tasks/drafts/future-work/README.md) already records the revised post-Snap progression and the legacy task material that must be audited before reuse. It adds several details that this proposal must preserve:

- The experimental EM station is a converted Sol asteroid, not an assumed new station class.
- The first full-scale Sol AWS is opposite Saturn with a corresponding System B installation; both systems retain natural and artificial connections for research.
- The next Sol AWS is opposite Neptune or Uranus for the Alpha Centauri operation; the choice is not fixed prematurely.
- A fourth Sol AWS is a possible emergent opportunity from survey or Hammer discoveries, not a committed destination.
- Existing SIMBAD, NASA Exoplanet Archive, and shared TAP client work should be reused; do not recreate astronomy clients.
- The first eventual post-Snap implementation task should be a bounded read-only capability audit across current wormhole, EM/stability, AWS, tug/asteroid, AI Manager, mission-validation, and astronomy integration code—not a broad refactor or an assumption that every story beat needs a new subsystem.

This cross-check does not authorize a new task now. It keeps the candidate roadmap aligned with the current future-work inventory and reinforces the just-in-time audit rule.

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
8. Portal miniaturization follows mature AWS technology. A possible fourth Sol AWS remains an emergent option, not a committed step or fixed destination.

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
