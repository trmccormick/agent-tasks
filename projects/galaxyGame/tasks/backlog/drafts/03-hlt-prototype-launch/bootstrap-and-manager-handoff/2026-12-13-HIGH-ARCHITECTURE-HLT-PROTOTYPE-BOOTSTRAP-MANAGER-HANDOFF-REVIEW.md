---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: AI_MANAGER
mvp_alignment: HLT_PROTOTYPE
local_worker_safe: true
last_updated: 2027-01-01
---

# HLT Prototype bootstrap → AI Manager operational takeover review

## Draft status

**DRAFT ONLY — INDEPENDENT REVIEW REQUESTED; NOT DISPATCHABLE FOR IMPLEMENTATION.**

This is a read-only architecture reconciliation. It does not authorize application-code, Rake, test, JSON/blueprint, wiki, API/UI, or task-file implementation changes. Do not run the HLT bootstrap or claim runtime behavior was exercised.

Read the sibling [README](README.md) first. It records the owner intent, existing work to reuse, open questions, and review sequence.

## Objective

Establish the smallest correct architecture for the HLT Prototype from the Cape-origin mission setup through Luna landing and the AI Manager's operational takeover.

The owner has clarified a critical sequencing requirement: **after the HLT lands and the Luna settlement is initialized, the AI Manager must take operational responsibility for deploying the equipment and running the robots.** Do not assume that a Rake script or a standalone V2 deployment pass deploys all equipment before the Manager takes control.

The bootstrap Rake is a finite setup and validation instrument. It may establish the tracked craft scenario, flight/landing state, named settlement, and settlement inventory seed, then establish and verify the handoff. It must exit. The AI Manager and normal application runtime must own subsequent deployment and operations.

The central architecture question is how `AIManager::Manager`, `TaskExecutionEngineV2`, mission profiles/tasks, robot task execution, communications, and the production simulation runtime fit together. The answer must come from concrete current call paths, not inferred class names or intended APIs.

## Required source and prior-work review

Read and reconcile:

1. Current GalaxyGame HLT Prototype Demonstration wiki and the current AI Manager wiki.
2. The parent HLT Prototype task README and mission-definition draft.
3. The existing pre-Rake deployment-readiness draft and its synthesis. That broad audit is already consolidated; do not repeat it.
4. The HLT communications/operational-loop readiness draft and relevant findings. Do not repeat the entire communications audit.
5. The 2026-12-12 deployment/operations synthesis.
6. Grok's 2026-12-13 Mission V2 bootstrap capability review.
7. The inventory-to-unit deployment and robot-dispatch review.
8. AI Manager draft README, the completed `01-manager-runtime-entrypoint-review.md` if available, `03-luna-task-execution.md`, and relevant OperationalManager audit material. Respect the README's priority boundary: this task concerns the minimum HLT-required Manager role, not a general unpark of AI Manager strategy/teaching work.

Use current GalaxyGame `develop` as the primary runtime review baseline. At the 2027-01-01 check, `develop` was `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`; `upgrade/rails-8.2` was 140 commits behind with zero commits ahead, so it is stale and must not be preferred. Use `main` or another branch only as an explicitly identified comparison, with exact SHAs and no blended claims.

## Owner-required end state

The review must assess this mission sequence without silently changing it:

1. HLT Prototype exists as a tracked craft at Cape Canaveral, not pre-created on Luna.
2. Approved payload is loaded and its state is traceable.
3. The GCC-mining/communications satellite becomes a separate orbital craft through an honest, evidenced release/deployment path.
4. HLT progresses through the currently supported/simplified flight representation and lands on Luna. Do not claim unsupported orbital mechanics or flight physics.
5. The named Luna settlement is found/created and associated with the landed operation.
6. Landed cargo is available in settlement inventory with the metadata required by the supported deployment lookup (the prior review identifies `metadata['unit_type']` as important; verify current implementation).
7. **AI Manager takes operational responsibility here.** It directs deployment of the approved equipment from settlement inventory, verifies the resulting persisted units/connections, and then directs initial robot operations.
8. The Manager-led loop uses actual operational state and supported reporting/communications paths to make decisions, assign work, and observe persisted outcomes.
9. The bootstrap Rake exits. Normal application runtime continues the Manager's work; the Rake is not the permanent operating brain.

The review must distinguish the owner-required responsibilities from the still-open technical mechanism. In particular, do not presume that Manager already invokes V2, that V2 already creates the correct runtime class for every inventory item, or that a production runtime already owns Manager ticks.

## Focused current-source recheck — 2027-01-01

This is an initial static source check, not completion of the full architecture review. Primary baseline: GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`.

- `galaxy_game/lib/tasks/hlt_prototype_bootstrap.rake` is a scaffold. Cape lookup/checks are present, but HLT creation, manifest loading, satellite release, flight/landing transitions, named settlement creation, cargo transfer, V2 deployment, and Manager handoff remain `BUILD:` placeholders or commented examples. It does not invoke Manager.
- `AIManager::Manager` has an instance `advance_time` cycle and constructs `StrategySelector`, but current tracked-code search finds no production `AIManager::Manager.new` or `advance_time` caller. The production class-method call to `AIManager::Manager.fulfill_material_request` does not instantiate or tick Manager.
- `StrategySelector#execute_via_task_engine` constructs `TaskExecutionEngineV2` for resource acquisition. This is a partial internal bridge, not proof of a production Manager runtime or a complete HLT equipment-deployment/robot-operation path. No production call chain from Manager to HLT surface deployment and robot task execution was established.
- `AIManager::OperationalManager` is a separate older service; current tracked constructor references are in Rake/docs rather than a verified production runtime. Do not conflate it with `AIManager::Manager`.
- `LocationOperationsCoordinatorJob` and `LocationOperationsJob` are a separate Sidekiq operations path and do not call `AIManager::Manager#advance_time`. A production scheduling/initial-enqueue path for that coordinator was not established.
- The current HLT wiki requires an observable post-landing Manager feedback loop: status reports, decisions, assignments, robot execution, and persisted outcomes. Current source does not establish that end-to-end loop.
- The old `missions_v2:demonstrator` Rake, finite HLT bootstrap scaffold, V2 task engine, Manager decisions, and Sidekiq location-operation path are distinct and must be traced separately.

No Rake, RSpec, database, deployment, robot operation, or communications path was run. These findings identify current gaps; they do not change owner intent or authorize implementation.


### UI port and API responsibility boundary — 2027-01-01

The frontend views are progressively moving to the separate `galaxy-game-ui` repository. This review is about backend/runtime ownership and authoritative state, not the future location or implementation of views:

- `galaxy-game-ui` owns frontend routes/views, JavaScript renderers, presentation, navigation, interactions, and data/API adapters.
- Main `galaxyGame` owns authoritative game/domain data, simulation, backend services, API endpoints/contracts, and asset generation/delivery.
- At UI `main` `38418376ce2085c7c1855a0e18baabf4d80854ad`, Planetary is still backed by hardcoded mock data; Space combines sourced system JSON with fixture craft and operation data. These are prototype presentation paths, not live HLT state.
- At GalaxyGame `develop` `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`, the tracked API route surface includes `/api/assets/*path` for assets; no HLT operational-state, communication, report, robot, or Manager-decision API resources were found in `galaxy_game/config/routes.rb`.
- The separate [Space Operations live API and spatial-data readiness review](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md) owns the cross-repository field-to-source map, minimal read-only API proposal, and fixture-to-live UI adapter plan. Do not duplicate its endpoint-design work here.

For this HLT review, identify the actual domain records, runtime producers, persisted outcomes, and communications lifecycle that the main app would need to expose. Do not design frontend views, treat current main-app HTML routes as the future UI, invent an API schema, or assume the API already exists. Keep API contract coordination as a separate downstream integration responsibility.


### Main-app UI is transitional, not the target architecture — 2027-01-01

Do not frame this migration as merely moving a few selected views while assuming the existing main-app UI otherwise remains the product's future interface. **A substantial portion of the UI currently present in the main `galaxyGame` application is expected not to be there in the future.** The separate `galaxy-game-ui` project is becoming the home for the user-facing views and presentation being ported out. Accordingly:

- Treat current main-app views, navigation, controllers, templates, and UI-specific presentation glue as transitional evidence unless an explicit future ownership decision says otherwise.
- Do not preserve, expand, or create main-app UI work just because a current screen or route exists there. First ask whether the responsibility belongs in `galaxy-game-ui`.
- Keep main-app work focused on authoritative game/domain behavior, simulation/runtime, backend services, data, APIs, and asset generation/delivery that the separate UI consumes.
- Do not overcorrect by assuming every UI surface or operator/developer interface disappears from the main app. The future disposition of any retained admin, developer, or operational interfaces must be established explicitly; do not infer it from today's code.
- When auditing current main-app UI, distinguish what exists today from what the future architecture requires. Its presence is not evidence that it should be maintained as the long-term interface.


## Additional focused source findings — 2027-01-01

A second static trace against GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` identifies several concrete blockers that should be resolved before any implementation slice is drafted:

1. **Bootstrap ownership conflict:** the scaffold's Phase 4 is explicitly labelled `TaskExecutionEngineV2 surface deploy`, followed by Phase 5 `AI Manager handoff`. If implemented as written, it would perform the deployment before Manager takeover, contrary to the owner-required post-landing Manager responsibility. The Rake currently only prints BUILD placeholders, so this is a scaffold design conflict, not an executed behavior. Reconcile the phase boundary before implementation.
2. **Engine settlement binding:** `TaskExecutionEngineV2#initialize` resolves its own settlement from the target body. `load_settlement` returns an existing settlement or creates a generic temporary settlement with placeholder coordinates; the engine exposes a reader but no public settlement-binding interface was found. The Rake's commented instruction to ensure/rebind the engine to the named demonstrator settlement is not yet supported by an established public contract.
3. **Deployment effect is not yet a trustworthy HLT deployment path:** `deploy_unit_from_effect` returns `true` when no settlement is loaded; it looks up inventory by metadata `unit_type`; and it creates `Units::BaseUnit` records using blueprint `physical_properties`, with a minimal fallback when blueprint lookup fails. The separate `missions_v2:demonstrator` seed path writes `hardware_type`, not `unit_type`, so that existing cargo path and the effect's lookup key disagree. This mismatch must not be projected onto uninspected HLT-local cargo data; the exact HLT manifest/seed remains its own evidence requirement.
4. **Robot execution is disconnected:** the EngineV2 effect dispatcher has no robot task-assignment/execution action. `Units::Robot#assign_task` and `#execute_current_task` exist, but repository search found `execute_current_task` only in its model spec and definition, not a production caller. The model method supports only basic move/scan behavior; it is not proof of an operational robot loop.
5. **Manager continuity is unresolved:** `AIManager::Manager#advance_time` coordinates services and chooses actions, but no production Manager construction/tick caller was found. `SharedContext` keeps queues, resource requests, active engine instances, and economic state in memory; serialization helpers exist, but the inspected Manager/Coordinator path does not persist and restore the context. The Sidekiq location-operation jobs are a separate path and do not tick Manager; no initial scheduling call for `LocationOperationsCoordinatorJob` was found.

These are static source findings, not runtime reproductions. The existing [inventory and active-unit lifecycle wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md) already records several EngineV2/deployment/robot findings; reuse and reconcile it rather than create duplicate broad research. No tests, Rake tasks, database operations, API changes, UI changes, or implementation were run.

## Investigation

### A. Verify the takeover point and responsibility boundary

- Identify the exact persisted conditions that mean the HLT has landed and the named Luna settlement is initialized.
- Determine what context and entity Manager should target at that point. Verify the current `Manager.new(target_entity: ...)` contract and its callers.
- Map which actions belong to finite bootstrap setup versus Manager-owned operations.
- Identify whether Manager is expected to deploy all approved surface equipment, select only the next required deployment, or coordinate staged deployment based on prerequisites. Do not invent a policy; distinguish owner intent from unresolved detail.
- Reconcile the general AI Manager README's parked-runtime priority with the minimum Manager responsibility now required by the HLT Prototype. Recommend a narrowly scoped exception or explain the dependency that must be satisfied first.

### B. Trace Manager → Mission V2 → deployment execution

- Trace Manager entry points, strategy/action selection, task queueing, orchestration services, and any real call path into `TaskExecutionEngineV2`.
- Verify V2 constructor, profile/manifest loading, task selection, execution methods, supported effects, settlement binding, and failure behavior from current source.
- Establish whether Manager can invoke V2 through a public interface, whether an adapter/coordinator is missing, or whether an existing service is the intended bridge.
- Keep mission-specific profile configuration separate from reusable task operations. Verify the actual loader and files before describing the roles of `missions/tasks_v2` and `missions_v2/tasks`; do not invent a profile/task example.
- Trace inventory consumption and unit creation to persisted entities. Check whether the deployment path creates the correct runtime type for robot and non-robot equipment, how owner/location/settlement are assigned, and how failed deployment preserves inventory.
- Verify post-deployment state and connections independently. A task declaration, successful method return, or log line is not enough.

### C. Trace robot assignment and actual execution

- Follow the complete path from Manager decision to assignment/command, delivery to the Luna operation, robot task queue, task handler invocation, and persisted result.
- Distinguish task assignment from execution. Inspect whether the normal simulation tick actually invokes robot task handlers; do not equate inherited unit operating/resource processing with robot movement/scan/work execution.
- Identify the smallest existing robot action suitable for the HLT Prototype and the real persisted effect that proves it ran.
- Record any missing bridge, unsupported task type, incorrect runtime-class lookup, or dead-end caller. Do not repair it.

### D. Establish production runtime continuity after Rake exit

- Trace the actual application runtime owner for simulation ticks and Manager lifecycle after the finite bootstrap Rake exits.
- Search concrete callers of `Manager#advance_time`, simulation/game tick entry points, jobs, schedulers, orchestrators, and pre-player runtime setup.
- Distinguish production callers from Rake-only, teaching, test, console, or manual invocation paths.
- Determine whether a Manager instance is registered/persisted/reconstructed by an existing runtime, whether it is process-local only, and how its target entity and state are recovered.
- A bounded `advance_time` smoke call inside Rake is useful evidence of callable behavior only. It does not prove a persistent handoff if the Manager object disappears when the Rake process exits.
- If no production runtime currently owns Manager ticks, state that plainly and define the smallest missing lifecycle/runtime responsibility. Do not propose an infinite Rake loop.

### E. Reconcile communications and remote operations

- Use the existing operational-loop readiness findings to separate local post-landing deployment from later Earth-side reporting/decision/command flow.
- Identify which Manager actions can occur at the settlement/runtime boundary and which must use the satellite communications path.
- Preserve the intended distance-dependent delay and store-forward behavior. Do not assume Earth can read Luna's local database directly or issue instantaneous commands.
- Trace distinct report generation, transmission, receipt, Manager consumption, decision, command delivery, robot execution, and subsequent report stages only as far as needed to identify the integration boundary. Do not repeat the complete communications audit.

### F. Recommend a minimal dependency-ordered architecture

Provide the smallest coherent sequence that satisfies the owner-required end state. Explicitly distinguish:

- verified existing capability;
- present but disconnected/incomplete capability;
- missing blocker;
- unresolved owner decision;
- deferred broader AI Manager work.

Reuse existing drafts and identify only genuinely new follow-up tasks. Do not create or promote implementation tasks during this review.

## Required deliverable

Create a concise report under `projects/galaxyGame/summaries/` containing:

1. Exact branch/commit baseline and source paths/methods for every key claim.
2. A sequence diagram or equivalent ordered call-path description from Cape setup to Manager-led deployment and robot operations.
3. A responsibility table separating Rake setup, Manager decisions/orchestration, V2/task execution, normal simulation runtime, and communications.
4. A verified/incomplete/missing/owner-decision/deferred capability matrix.
5. The concrete production caller (or absence) that continues Manager ticks after Rake exit.
6. The concrete Manager-to-deployment path (or missing bridge), including inventory and runtime-class correctness.
7. The concrete robot assignment-to-execution path and smallest observable operation.
8. A dependency-ordered recommendation that reuses existing HLT and AI Manager drafts and avoids duplicate audits.
9. Explicit open owner decisions and what evidence would resolve them.
10. A clear list of files/tests/Rakes not run.

## Review questions for Grok and other reviewers

- Is the proposed post-landing Manager takeover point correct given the verified code?
- Should Manager direct equipment deployment through `TaskExecutionEngineV2`, and what exact code path supports or prevents that?
- What real production runtime owns Manager ticks after the finite bootstrap Rake exits?
- What is the smallest correct Manager → deployment → robot-operations architecture that satisfies the HLT Prototype without unpausing the entire AI Manager workstream?
- Which existing drafts already cover each finding, and what genuinely new work remains?

## Boundaries

- Read-only. No code, Rake, tests, JSON/blueprints, wiki, API/UI, or task-file edits.
- Do not run the bootstrap Rake, perform a live deployment, or claim an end-to-end test.
- Do not make the Rake an ongoing simulation/Manager loop.
- Do not implement Manager/V2 integration or a new adapter.
- Do not redesign global strategy, AI training, teaching/pattern knowledge, or the whole simulation clock.
- Do not repeat the broad pre-Rake or communications-loop audits.
- Do not treat Grok's proposed V2-before-Manager ordering as approved.
- Do not commit/push implementation changes or promote this draft.

## Exit criteria for this review

The review is ready for normal human task review when the report answers the takeover, deployment-authority, robot-execution, and post-Rake runtime-continuity questions with concrete source evidence—or clearly labels the unresolved gap and the owner decision needed. It must recommend a minimal next-task sequence without authorizing implementation.
