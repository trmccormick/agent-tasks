# HLT Prototype — bootstrap and AI Manager handoff

**Status:** Draft review package — independent review requested; not approved for implementation dispatch.  
**Parent workstream:** [03 HLT Prototype Launch](../README.md)

## Purpose

Pull the existing HLT Prototype deployment, Mission V2, AI Manager, and communications findings into one focused architecture review. The goal is to establish the smallest honest end-to-end path from the Cape Canaveral scenario to a functioning Luna operation, with the AI Manager taking operational responsibility after landing.

This package is deliberately a review layer over existing work. It is not a replacement for the parent HLT mission definition, the deployment-readiness review, the communications/operational-loop review, or the general AI Manager workstream.

## Owner intent to preserve

The HLT Prototype remains one integrated but deliberately limited demonstrator:

1. Start with the HLT Prototype as a tracked craft at Cape Canaveral, carrying its approved demonstration payload and the satellite intended for orbital release.
2. Represent the Earth-to-Luna journey and lunar-orbit insertion through the currently supported/simplified simulation path, with honest craft, location, and mission-state evidence. The owner-established mission does not start with the HLT already in lunar orbit and does not use a separate vehicle to deliver it there.
3. Release the GCC-mining/communications satellite as a separate orbital craft while the HLT is in lunar orbit.
4. After satellite release, descend and land the HLT at the designated lunar location using its landing capability; initialize/bind the intended named settlement and make landed cargo available through the correct settlement inventory path.
5. The bootstrap boundary ends after landing, named settlement initialization, and cargo handoff. It does not deploy the surface payload or build the full Luna settlement.
6. Landing-pad and short access-road preparation are optional stretch objectives for later Manager-led operations if time and supported capabilities permit. The SMR-500 lava-tube survey/mapping is a site-validation objective, not a full lava-tube construction program.
7. **The AI Manager takes operational responsibility after landing and settlement initialization. It must decide/direct subsequent asset deployment, assign work to robots and equipment, and operate them through the real application systems.** If site preparation or survey is attempted, assignment, execution, and persisted result must be observable; Rake declarations or console messages do not prove Manager operation.
8. The Manager-led operation must produce observable persisted outcomes: deployed equipment, robot assignments, executed work, and follow-up state/reporting.
9. The bootstrap Rake is a finite setup/validation instrument. It must not perform the AI Manager's work assignments or asset operations, become the permanent operating brain, or build the complete settlement; it must exit after establishing and verifying the handoff.

The precise relationship between `AIManager::Manager`, `TaskExecutionEngineV2`, mission profiles/tasks, the simulation runtime, and the communications path is the central subject of review—not a settled design.

## Current source recheck — 2027-01-01

**Primary source baseline:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`. The review task's former preferred `upgrade/rails-8.2` branch is stale: it is 140 commits behind `develop` with zero commits ahead. Use current `develop` as the primary source baseline; use another branch only as an explicitly identified comparison.

- `hlt_prototype_bootstrap.rake` is still a scaffold. Its Cape lookup/check is real, but HLT creation, manifest loading, satellite release, flight/landing transitions, named settlement creation, cargo transfer, V2 deployment, and Manager handoff remain `BUILD:` placeholders or commented examples. It does not yet establish the finite bootstrap or invoke Manager.
- `AIManager::Manager` has an instance `advance_time` cycle and constructs `StrategySelector`, but current tracked-code search finds no production `AIManager::Manager.new` or `advance_time` caller. The class method `fulfill_material_request` has a production caller, but it does not instantiate or tick Manager.
- `StrategySelector#execute_via_task_engine` can construct `TaskExecutionEngineV2` for resource acquisition. This is a partial internal capability, not proof of a production Manager runtime or a complete HLT equipment-deployment/robot-operation path. No production call chain from Manager to HLT surface deployment and robot task execution was established.
- `AIManager::OperationalManager` is a separate older service, with tracked construction references in Rake/docs rather than a verified production runtime. Do not conflate it with `AIManager::Manager`.
- `LocationOperationsCoordinatorJob` and `LocationOperationsJob` form a separate Sidekiq operations path; they do not call `AIManager::Manager#advance_time`. A production scheduling/initial-enqueue path was not established in the tracked source search.
- The finite HLT bootstrap Rake, the older `missions_v2:demonstrator` Rake, V2 task execution, Manager decisions, and the Sidekiq location-operation path are distinct. Do not infer one path's behavior from another.
- The current HLT wiki requires an observable post-landing Manager feedback loop: reports, decisions, assignments, robot execution, and persisted outcomes. Current source does not establish that end-to-end loop.

This is a static source/caller recheck only. No Rake, tests, database, deployment, robot operation, or communications path was run. The source findings identify missing bridges; they do not change owner intent or authorize implementation.


## UI port and backend/API ownership boundary — 2027-01-01

The frontend views are being progressively ported to the separate `galaxy-game-ui` repository. Do not treat the current main-app server-rendered views as the target home for these interfaces or as a reason to expand the main app's presentation layer. The intended ownership is:

- **`galaxy-game-ui`:** frontend routes/views, JavaScript renderers, presentation, navigation, interactions, and adapters consuming data/assets.
- **Main `galaxyGame`:** authoritative game/domain data and behavior, simulation, backend services, API contracts/endpoints, asset identity/generation, and source-side asset delivery.

This boundary is already explicit in `galaxy-game-ui/README.md` and `docs/wiki/README.md`. The split is progressive, not complete. At the inspected UI `main` snapshot (`38418376ce2085c7c1855a0e18baabf4d80854ad`), Planetary still uses hardcoded display-only mock data and Space combines source system JSON with fixture craft/operation data. The separate [Space Operations live API and spatial-data readiness review](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md) owns the cross-repository field mapping, minimal read-only API proposal, and fixture-to-live adapter sequence; do not duplicate that work here.

At the inspected GalaxyGame `develop` snapshot (`0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`), `galaxy_game/config/routes.rb` exposes `/api/assets/*path` for asset delivery, but no corresponding API resources for HLT craft/orbit/surface state, communications, reports, robot operations, or AI Manager decisions were found in the tracked routes. Existing main-app HTML/admin routes are not a substitute for those data contracts. The HLT handoff review should identify the authoritative backend state and runtime/event producers that an API could expose; it must not design UI views, assume an endpoint exists, or prescribe a UI-owned simulation. API schema and endpoint design remain coordinated with the separate UI readiness review.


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

### Shared Mission V2 task capability — player and AI Manager

The owner-confirmed intent is that `missions/tasks_v2` is a reusable, world-agnostic task library for the game, available to **both players and the AI Manager**. It is not a Manager-only executor and not a set of Luna-specific scripts. A task definition describes a supported operation and its requirements/effects without embedding the identity of its caller.

Players should be able to choose and initiate tasks that are available to them under game rules. The AI Manager should be able to select, prioritize, assign, and schedule the same reusable operations as part of its autonomous responsibilities. These are different decision/authorization paths into shared task capabilities; they must converge on the same authoritative execution semantics and persisted domain effects rather than duplicate the operation in separate player and NPC implementations.

Mission profiles and world-specific configuration provide scenario context and parameterization; they do not redefine the shared task library as world-bound. The demonstrator review must therefore verify the task library and engine as reusable game infrastructure, while separately tracing (a) player-facing task discovery/selection/authorization/execution and (b) AI Manager selection/assignment/execution. The current HLT milestone specifically validates the Manager-owned post-landing operation, but it must not narrow the architecture or acceptance criteria of the shared task system to Manager use alone.

## GCC mining satellite harness — complementary economic deployment pattern

The [gcc_mining_sat_integration_production_2.rb](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/integration-tests/gcc_mining_sat_integration_production_2.rb) is a complementary historical reference to the precursor mission harness. It demonstrates an integrated lifecycle for an economically active deployed asset: establish LDC/AstroLift and currency accounts, seed test funds, load manifest/task data, build a satellite from a blueprint, establish orbital location and deploy it, fit components, calculate construction/launch costs, pay through a launch-payment service, run mission tasks, inspect power/mining behavior, record revenue, inspect bonds, and simulate a daily operating cycle.

The architecture review should preserve and compare this lifecycle pattern with current Rake/EngineV2 and AI Manager paths. Explicitly classify each stage as **preserved, improved/replaced, missing, or intentionally deferred**. The first legacy harness supplies the craft/manifest/ordered-mission-phase integration pattern; this second harness adds the economic-actor, account, payment, operational-output, revenue, liability, and recurring-operation pattern. Together they form a useful comparison baseline for both deployment testing and later Manager-led settlement economics.

Do not treat the script's values or mechanics as current approved policy. It uses test-only seed deposits, hard-coded launch pricing and a construction multiplier, randomized power-cycle behavior, rescue-to-zero cost fallbacks, manual mining-revenue deposits, and historical GCC/USD payment assumptions. Verify current ledger, mining, launch, currency, and runtime implementations before reusing any behavior. Tests should prove costs, revenues, and bond obligations are posted once to the authoritative accounts in the correct currencies and that repeat runs do not duplicate funding or transactions. This is a pattern reference, not an approved LDC financial contract.

## Separate integration tests alongside the Rake tasks

The review should consider a maintained integration-test suite that is separate from the planned Rake scenario tasks. They should complement one another rather than duplicate one another:

- The **Rake bootstrap** creates a repeatable scenario and establishes/verifies the finite landing-to-settlement handoff. It exits there; it does not perform Manager-owned deployment or operations.
- **Focused integration tests** exercise the actual application services and persisted contracts used by bootstrap and by the AI Manager: manifest/profile loading, craft fit and payload readiness, landing and settlement binding, inventory transfer, Manager selection/assignment, deployment, robot execution, persisted effects, failure handling, and idempotency.
- A **small number of end-to-end tests** should connect the bootstrap handoff to the first Manager-owned deployment/operation, proving the ownership boundary without making every test run the entire demonstrator.

Do not make a single giant integration test that simply invokes the Rake task and treats its exit status or printed report as proof. Nor should tests duplicate Rake setup with a parallel fake world. Prefer focused tests at real service/domain boundaries, shared fixtures/factories where suitable, persisted-state assertions, and before/after evidence. The Rake report remains useful for scenario diagnostics; integration-test assertions are the independent correctness oracle.

Candidate initial test groups (subject to current repository conventions and existing coverage): profile/manifest preflight; craft/fit/payload readiness; landing/settlement/cargo handoff; Manager decision and assignment creation; one real deployment or robot operation; failure, reset/isolation, and idempotency; and one narrow end-to-end handoff-to-operation test. Before creating new tasks, inventory existing tests and helpers so we extend coverage rather than duplicate it. Exact test paths, framework conventions, and dependencies remain to be verified.

## Additional integration-test examples — initial validation pattern

The integration-test folder contains several useful precedents that should shape the review's initial test plan:

- `ai_manager_mission_training_integration.rb`: profile discovery/analysis, pattern-quality validation, training validation, and a report, separated from database-backed mission execution. Use this as a model for a read-only profile/data preflight, not as proof of current Manager runtime behavior.
- `ai_manager_basic.rb`: settlement and inventory setup, manifest cargo transfer, a construction plan passed to Production Manager, then inspection of construction/assembly jobs and material requests. Preserve the **plan/input → generated work → inspectable requirements** pattern; do not infer that its legacy Manager path is the current one or that job creation proves execution.
- `construction_integration.rb`: inventory availability, material requests, fulfillment, job-state transitions, resulting structure state, and remaining-material checks. Preserve these verification checkpoints, but its manual material fulfillment and job completion are simulated effects, not evidence of real robot operation.
- `resource_acquisition.rb`: separate local harvesting, local processing, Earth imports, and contracted supply routes. These belong in later focused operational tests, with each route verified through current services and persisted jobs, inventory, and ledger effects.
- `old-integration-test-scripts/starship_integration_test.rb`: blueprint and operational-data discovery plus aggregate mass, volume, power, and heat checks against craft limits. Retain the readiness-check pattern while rejecting its fallback objects and hard-coded example limits as authoritative behavior.
- GCC mining satellite integration variants: fitting, recalculated effects, power balance, operational output, financial posting, liabilities, and a subsequent operating cycle. These extend the economic lifecycle pattern already described above.

### Initial testing sequence to evaluate against EngineV2

1. **Read-only profile/data preflight:** validate manifest/profile/task references and required blueprints/operational data before scenario mutation.
2. **Craft/payload readiness:** use current craft and inventory paths; verify ownership, fit/capacity, required assets, and manifest reconciliation.
3. **Finite bootstrap:** establish tracked scenario, satellite release, landing, settlement initialization, and cargo availability; verify persisted state and stop at the handoff.
4. **Manager-owned decision:** prove the AI Manager chooses an available asset/task and creates a real deployment/work assignment after handoff. Inspect the resulting task/job/material-request records.
5. **One real operational effect:** execute one supported deployment or robot operation and verify persisted before/after state, inventory/material consumption, output, and asset location/ownership.
6. **Failure and repeatability:** required-stage failure must fail the run; verify reset/isolation and no duplicate transfers, work, or financial postings.
7. **Later operational expansion:** add local resource acquisition, processing, imports/contracts, construction completion, market activity, and recurring economic cycles after the minimum Manager-controlled chain is sound.

This progression is a review proposal, not an approved implementation sequence. For each stage, compare the legacy pattern with EngineV2 and the real application path, classifying it **preserved, improved/replaced, missing, or intentionally deferred**. Keep bootstrap setup distinct from Manager decision-making and operation.

## Economic responsibility — LDC must have finite, evidenced costs and revenue
The construction-economics source further specifies that Development Corporations must cover operating costs; financial stress reduces operations, robot workforce, and imports. Revenue can include player-market sales/contracts, Earth exports (He-3, lunar samples, scientific data), and refueling/services; expenses include imported inputs, infrastructure/maintenance, and virtual-ledger repayments to LDC. Sourcing order is local resources + robot labor, then player buy orders/contracts, then NPC imports. LDC is the documented GCC mint; virtual ledger credits are bootstrap funding that should be replaced by real revenue. The older Luna profile's transaction table and the construction-economics currency guidance are not fully aligned on GCC/USD for LDC↔AstroLift legs. Treat payer, payee, currency, transport charge, and ledger posting as an explicit unresolved contract until verified against current ledger code and owner policy.


The AI Manager's operational decisions must account for the Luna Development Corporation's actual financial position. The review should trace existing account/ledger and procurement paths rather than inventing a parallel budget. Earth-side purchases, invoices, and freight are initially USD-facing; LDC's space-side activity uses GCC under the initial 1:1 bootstrap peg. LDC costs include imported goods/equipment, AstroLift transport, construction inputs, operations, and maintenance. Revenue must come from evidenced customers/contracts and viable exports or services (for example, lunar samples/scientific data and refueling), not an assumed unlimited Earth subsidy. Local resources and robot labor should be preferred when feasible; market/player supply and constrained NPC imports are alternatives. Treat historical fee percentages as unapproved examples, and verify current owner-approved settlement-charge policy before using import fees or other charges. See the economics sources linked in the parent README.

## Two connected responsibility areas

### A. Bootstrap and mission setup

Owns the bounded scenario setup needed to reach a valid landed state:

- validate required Earth/Cape/Luna prerequisites;
- create and track the HLT at Cape rather than spawning it already on Luna;
- represent the selected flight legs and satellite release without claiming unsupported physics;
- land the HLT and establish the named Luna settlement;
- transfer/seed the approved payload into settlement inventory with required metadata;
- establish the handoff boundary and evidence.

This area must reuse the existing craft, inventory, location, settlement, and satellite paths. It must not silently perform Manager-owned surface deployment.

### B. AI Manager-led deployment and operations

Owns the work after landing and settlement initialization:

- take responsibility for deploying the approved equipment from settlement inventory;
- select/configure mission-specific tasks using the actual Mission V2/profile architecture where appropriate;
- invoke the supported deployment/effect path and verify real persisted units and connections;
- direct the initial robot work and prove that robot tasks actually execute;
- consume operational reports and use them to make/record decisions and follow-up assignments;
- continue through the real application simulation/runtime after the finite bootstrap Rake exits.

The review must determine whether Manager calls or coordinates `TaskExecutionEngineV2`, whether an adapter or orchestration layer is missing, and what actually owns Manager ticks in normal runtime. Do not infer these relationships from class presence or a smoke call to `advance_time`.

## Existing work to reuse — do not duplicate

- [Parent HLT Prototype README](../README.md) — mission intent, manifest boundary, integrated validation expectations.
- [HLT Prototype demonstrator mission definition](../2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md) — mission-level capability map and accepted scenario boundaries.
- [Pre-Rake deployment readiness](../2026-12-12-HIGH-HLT-PROTOTYPE-PRE-RAKE-DEPLOYMENT-READINESS.md) — broad deployment audit already consolidated; **do not redispatch or repeat it as a broad audit**.
- [Communications and AI Manager loop readiness](../2026-12-12-HIGH-HLT-PROTOTYPE-OPERATIONAL-LOOP-READINESS.md) — source-to-destination reporting/command loop; consume and reconcile its scope rather than repeat it.
- [2026-12-12 deployment and operations synthesis](../../../../summaries/2026-12-12-SYNTHESIS-HLT-PROTOTYPE-DEPLOYMENT-AND-OPERATIONS-SEQUENCE.md) — prior cross-agent evidence and dependency ordering.
- [2026-12-13 Mission V2 bootstrap capability review](../../../../summaries/2026-12-13-HLT-PROTOTYPE-MISSION-V2-BOOTSTRAP-CAPABILITY-REVIEW.md) — Grok's latest code-path findings and proposed bootstrap sequence. Treat proposed ordering and architecture as review input, not owner-approved design.
- [Inventory-to-unit deployment and robot-dispatch review](../../../../summaries/2026-12-12-INVENTORY-TO-UNIT-DEPLOYMENT-PATH-AND-ROBOT-DISPATCH.md) — known inventory/deployment/runtime constraints.
- [AI Manager workstream README](../../ai-manager/README.md) and its task drafts — broader Manager priorities and parked work. This package asks for the minimum HLT-required operational role; it does **not** authorize unpausing general strategy, teaching, or global Manager integration work.

## Legacy precursor harness — testing/deployment pattern to preserve and compare

The old [starship_integration_precursor_mission.rb](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/integration-tests/starship_integration_precursor_mission.rb) is a reference for the **shape and ordering of an integrated deployment test**: establish seeded Earth-side prerequisites, create the organization and craft, check fit/port capacity, install selected units, load manifest cargo, verify onboard readiness, and traverse an ordered phase/task sequence. Preserve this pattern as a comparison baseline for the new EngineV2 Rake tasks.

The review should map every legacy stage to the new Rake workflow and mark it **preserved, improved/replaced, missing, or intentionally deferred**. Compare not only setup and sequence, but also prerequisite gates, asset-readiness checks, execution of deployment effects, persisted before/after state, failure reporting, repeatability, and the final handoff boundary. This stage-by-stage comparison is an explicit review deliverable; it should show whether the new Rake tasks retain the useful integration-test structure while using current application services and mission architecture.

The legacy harness is incomplete as an executor: its final phase loop prints task descriptions and leaves effect execution as comments, while its availability check only checks required unit names in craft inventory. It therefore does not prove landing, settlement handoff, real deployment, robot work, or LDC accounting. The roadmap's designation of the script as stale means the V2 sequence is the replacement implementation—not that the earlier test/deployment pattern should be thrown away. Do not revive the old script as the current executor, and preserve the owner boundary: bootstrap setup ends at the verified handoff; subsequent asset deployment decisions, work assignments, and operations belong to the AI Manager.

## Key correction to the earlier bootstrap proposal

The earlier proposal placed explicit V2 equipment deployment before Manager handoff. The owner has clarified that the AI Manager is needed after landing to deploy the equipment and run the bots. Therefore, **“V2 deploy everything, then Manager takes over” is not an accepted sequence**.

Reviewers must establish whether V2 is the Manager's execution engine, a lower-level service Manager invokes, or a separate path that requires an adapter. The Manager's authority over equipment deployment and robot operations is the owner intent; the implementation mechanism remains to be verified and recommended.

## Open questions for independent review

1. **Takeover boundary:** What exact persisted conditions mark the moment after landing when the named settlement is initialized and the AI Manager should assume responsibility?
2. **Deployment authority:** Should `AIManager::Manager` select and dispatch equipment deployment through `TaskExecutionEngineV2`? If so, what are the actual callable interfaces and missing links? If not, what existing service is the correct execution path?
3. **Mission V2 selection:** Which mission profile/task inputs are scenario configuration, which are selected by Manager, and how do the reusable `missions/tasks_v2` operations relate to the rollout/tuning definitions under `missions_v2/tasks`? Verify the actual files and loader behavior before describing examples.
4. **Runtime continuity:** What production application runtime owns Manager ticks after the finite bootstrap Rake exits? Identify the concrete caller, scheduler/job, simulation loop, or orchestration lifecycle. A few `advance_time` calls inside Rake prove only a smoke test, not persistent operation.
5. **Robot execution:** What real runtime path dispatches robot tasks and invokes their task handlers? Distinguish task assignment, `BaseUnit#operate`, robot task execution, and persisted task effects.
6. **Communications boundary:** Which parts of initial deployment can be directed locally after landing, and which later report/decision/command stages must traverse the GCC satellite path to Earth? Preserve the intended delay/store-forward model; do not assume instantaneous remote control.
7. **Rake boundary:** What may the finite Rake seed or validate, and what must happen through normal application services/runtime so the same entities continue operating after Rake exits?
8. **Minimum acceptance:** What is the smallest real deployment plus robot operation that proves Manager control without expanding into global AI strategy, teaching integration, or a complete simulation-clock redesign?
9. **Priority reconciliation:** The general AI Manager README parks broad Manager runtime integration until the Luna Rake/domain baseline exists. What minimum HLT-specific Manager capability is nevertheless required by the owner's clarified mission intent, and how can it be bounded without reopening the entire AI Manager workstream?

## Review sequence

1. Grok reviews the code-path claims and the proposed boundary, especially Manager takeover, V2 orchestration, and runtime continuity.
2. Claude and/or Qwen independently challenge the call-path evidence, identify omitted existing work, and suggest a smaller dependency order.
3. Reconcile disagreements in this README or the review task. Keep owner decisions explicit.
4. Only after the independent review should the package go through the normal human task review/final-check process. Do not promote or dispatch implementation work from this draft.

## Guardrails

- Read-only architecture review. No application code, Rake, tests, JSON/blueprints, wiki, API/UI, or task-file implementation changes.
- Do not run the HLT bootstrap or claim end-to-end runtime behavior was exercised.
- Do not commit implementation changes or alter mission data.
- Do not repeat the broad pre-Rake audit or the full communications-loop audit.
- Do not assume the earlier proposed “V2 deploy before Manager” sequence is approved.
- Do not make the Rake a permanent simulation loop.
- Do not treat a successful Manager constructor or one `advance_time` call as proof of ongoing Manager operation.
- Do not reopen global StrategySelector, teaching/pattern knowledge, or AI training integration unless a specific dependency is proven.
- No commit/push to the main branch is authorized by this package.

## Expected result

A concise, source-backed recommendation that identifies:

- the verified post-landing takeover point;
- the actual Manager → task selection → deployment → robot execution call path, or each missing link;
- the actual runtime owner of Manager ticks after Rake exit, or the precise absence of one;
- the finite Rake/application-service boundary;
- a dependency-ordered set of genuinely new bounded tasks, reusing existing drafts wherever possible;
- unresolved owner decisions and explicit non-goals.

This package is a review input, not implementation authorization.

## Legacy integration-test disposition: modernize, consolidate, or retire

Do not preserve stale integration scripts indefinitely. They are historical references for workflow shape and useful assertions, not permanent executables or compatibility contracts. The target is a **maintained integration-test suite that uses current JSON manifests/profiles and current application code**. For each relevant legacy scenario, choose one explicit disposition: **update** the existing test to current conventions, **consolidate** its useful coverage into a maintained test, or **retire** it when its behavior is obsolete or already covered. Do not keep duplicate legacy and modern suites running in parallel without a concrete reason.

For tests being modernized, use the current JSON manifest/profile/task-definition inputs as the source of scenario configuration where supported. Replace embedded/hard-coded scenario data, simulated effects, manual financial postings, rescue-to-zero behavior, and private/direct execution shortcuts with supported factories, domain interfaces, application services, and runtime paths. Assert persisted state transitions, outputs, costs, and failure behavior. Tests should independently verify application behavior rather than merely invoke the Rake task and accept its exit status or console report.

Before implementation tasks are finalized, create a concise migration/coverage inventory containing: legacy test and scenario; valuable stages/assertions; current JSON inputs; current service/domain/runtime path; existing RSpec tests/helpers to reuse; disposition (**update**, **consolidate**, or **retire**); and uncovered acceptance criteria. Keep the first migration bounded to the bootstrap/handoff and one AI Manager-owned deployment or robot operation. Defer broader economic/recurring-cycle modernization until the authoritative ledger and operating paths have been verified. This inventory should prevent both needless rewrites and indefinite retention of stale scripts.


## Distinct purposes: Rake commands versus integration tests

Rake tasks should be built for concrete developer/operator workflows, not as integration-test launchers. Appropriate purposes may include preparing or resetting a named scenario, validating configuration before mutation, seeding/bootstrap of a repeatable world, running a bounded simulation/demo workflow, inspecting current scenario state, or producing an operational report. Each Rake task should have one clear purpose, documented side effects and prerequisites, safe failure behavior, and useful output. This HLT bootstrap has the specific finite purpose of establishing and reporting the landing-to-settlement handoff, then exiting.

Integration tests serve a separate automated verification purpose: exercise current application services/domain behavior and assert success/failure paths, persisted state changes, and repeatability. They should not simply call a Rake task and treat its exit code or console output as proof. Rake tasks and tests may consume the same current JSON manifests/profiles and share supported factories/helpers, but keep operational orchestration/reporting separate from behavioral assertions. A useful Rake command is not itself a test, and a test suite should not be required to operate or inspect a scenario.

## Rake task roles: asset/scenario preparation and game-loop exercise

Treat Rake as a developer-facing simulation workflow tool, distinct from accelerated integration tests. The primary Rake use cases for this workstream are:

1. **Asset and scenario preparation:** create or configure the selected starting conditions from current JSON manifests/profiles and supported application paths. This may include organizations/accounts where appropriate, craft and payload records, equipment/assets, inventories, locations, and settlement/scenario context. Preparation should be explicit about what it creates or changes, support a deliberate reset/rebuild workflow where safe, and report what is ready. Avoid silently inventing missing assets or masking invalid configuration.
2. **Game-loop testing:** advance the actual simulation/game loop in controlled steps or intervals and report observable state so developers can inspect how systems interact over time. Use the real runtime and service paths; do not substitute scripted state changes for simulation behavior. Make duration/step bounds and side effects explicit, and stop/report clearly when required behavior fails.

These purposes may be separate Rake tasks or clearly separated commands/options if repository conventions support that. Do not force asset preparation, bootstrap, and game-loop exercise into one oversized task. The HLT bootstrap remains a finite scenario-preparation/handoff workflow: it establishes the initial landed settlement state and exits. A separate game-loop Rake may be used to exercise the simulation after setup, but it must not assign AI Manager work, deploy assets on the Manager's behalf, or operate robots through a scripted shortcut. Those decisions and operations must occur through the real AI Manager/runtime path.

Integration tests remain the accelerated verification layer: focused automated tests exercise current code paths and assert contracts, failures, and persisted effects without requiring long simulation runs. Rake makes it convenient to prepare a representative world and observe the real game loop; it is not the test oracle. Both may use the same JSON inputs and supported factories, but keep their responsibilities and outputs distinct.


## New focused demonstrator validation drafts

The [demonstrator-validation task set](demonstrator-validation/README.md) decomposes the next validation work into independent drafts:

1. [Preflight profile and manifest](demonstrator-validation/2026-12-25-DRAFT-PREFLIGHT-DEMONSTRATOR-PROFILE-AND-MANIFEST.md) — read-only data/reference validation.
2. [Prepare assets and scenario](demonstrator-validation/2026-12-25-DRAFT-PREPARE-DEMONSTRATOR-ASSETS-AND-SCENARIO.md) — repeatable developer Rake setup with explicit side effects/reset behavior.
3. [Exercise transit and settlement handoff](demonstrator-validation/2026-12-25-DRAFT-EXERCISE-HLT-TRANSIT-AND-SETTLEMENT-HANDOFF.md) — finite bootstrap and persisted handoff, then exit.
4. [Verify the first Manager-owned operation](demonstrator-validation/2026-12-25-DRAFT-VERIFY-MANAGER-OWNED-FIRST-ASSET-OPERATION.md) — one real AI Manager-selected deployment or robot operation.
5. [Exercise the bounded game loop](demonstrator-validation/2026-12-25-DRAFT-EXERCISE-BOUNDED-GAME-LOOP.md) — short smoke and longer bounded interval through the real runtime.
6. [Modernize integration coverage](demonstrator-validation/2026-12-25-DRAFT-MODERNIZE-DEMONSTRATOR-INTEGRATION-COVERAGE.md) — accelerated RSpec coverage, updating/consolidating/retiring stale scripts.
7. [Compare scenario variants](demonstrator-validation/2026-12-25-DRAFT-COMPARE-DEMONSTRATOR-SCENARIO-VARIANTS.md) — same checkpoints across multiple already-approved profiles, only if a second valid variant exists.

The package intentionally does not prescribe seven implementations. Each is independently reviewable; implementation should follow dependency order, reuse existing tests/tasks, and stop where code/data/runtime evidence is missing. All remain drafts pending review and explicit promotion.
