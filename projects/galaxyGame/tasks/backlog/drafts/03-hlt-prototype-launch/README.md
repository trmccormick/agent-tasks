# HLT Prototype Launch


### Luna deployment sequence — two robotic precursors before crew

The HLT Prototype is a separate Phase 03 prototype-launch/validation effort; it is not one of the Luna precursor missions and does not replace them. The intended operational sequence remains **Precursor Landing 1 → Precursor Landing 2 → First Human Mission**. Precursor Landing 1 establishes the early robotic landing and initial ISRU/tank-farm infrastructure; TEU/PVE processing may yield some water, but this is not PSR ice mining. Precursor Landing 2 expands/prepares the habitat and supporting extraction infrastructure and makes the initial occupied habitat safe. The First Human Mission then brings the crew and begins scalable PSR polar-ice mining, commissioning the extraction, power, processing, storage, and safety systems while robotic settlement construction continues. Do not collapse these into a single HLT/bootstrap mission or move scalable PSR mining into either precursor.

**Priority:** Prototype validation after required blueprints and equipment data are complete  
**Status:** Draft organization only; mission details and test entry point require review against current wiki and repository state

**Current planning note:** The December 24 workstreams near the end of this README are the latest decomposed planning for the demonstrator. Earlier dated sections are retained as historical context and must not be treated as a current dispatch sequence where they conflict with the December 24 workstreams or later owner decisions.

**Long-term owner direction (2026-12-25):** The broader GalaxyGame objective is a carefully built-out Earth–Luna settlement with the AI Manager running and directing its operations. Mars expansion follows that Earth–Luna milestone. This HLT Prototype work is a bounded validation step toward the Earth–Luna setup, not authorization to broaden the prototype into Mars work or to treat the prototype itself as the finished settlement.

**Demonstrator scope clarification (owner, 2026-12-25):** The HLT demonstration is deliberately limited. The craft delivers/releases only the selected subset of assets defined by the approved prototype manifest; it does not build the complete Luna settlement. Landing-pad and short access-road preparation are optional stretch work if time and demonstrated capabilities permit. The SMR-500 lava-tube survey/mapping is a site-validation objective, not a full habitat or lava-tube build-out. Do not expand the demonstration Rake into the complete Luna precursor program or a scripted settlement-construction run.

After the satellite is deployed and the craft has landed, the AI Manager must own the operational work: decide/direct which available assets to deploy next, assign work to robots and equipment, and operate them through the real application systems. If pad/road preparation or lava-tube survey work is included, its assignment, execution, and persisted result must be observable; a Rake message or pre-scripted task declaration is not proof that the AI Manager assigned or operated the assets. The AI Manager—not the bootstrap Rake—must subsequently manage infrastructure construction, lava-tube development, production, logistics, and Earth import/export.

Collect the planning and implementation tasks needed to prepare and validate the HLT Prototype launch. Phase 03 is not ready to run until its required equipment blueprints and operational data are complete and the manifest references the finalized IDs. The current equipment naming/blueprint pass must settle before the manifest and mission references are reconciled.

The owner-established mission sequence is:
1. Launch the HLT Prototype from Cape Canaveral with its approved demonstration payload, including the satellite to be released in lunar orbit.
2. Travel from Earth to Luna and enter lunar orbit using the supported/simplified simulation path, while retaining honest craft, location, and mission-state evidence. Do not replace this sequence with an assumed lunar-orbit start or a separate delivery vehicle.
3. Release the GCC-mining/communications satellite as a separate orbital craft while the HLT is in lunar orbit.
4. After satellite release, the HLT descends and lands at the designated lunar location using its landing capability. Initialize/bind the named settlement and make the landed cargo available through settlement inventory.
5. After landing and settlement initialization, the AI Manager takes operational responsibility for deciding/directing deployment of approved equipment and directing the initial robot operations. The SMR-500 surveys the landing area and identifies the preferred pad location; CAR-300s prepare the site; the SMR-500 then continues lava-tube exploration/mapping. These are Manager-owned operations, not pre-deployment steps in bootstrap.
6. The bootstrap Rake is a finite setup/validation instrument and exits after the landing, named-settlement, and cargo-handoff boundary. It does not perform Manager-owned deployment or become the permanent operating loop.

The current manifest and the distinction between the Solar Expansion Rig and its separate four-panel payload requirement are defined in the [HLT Prototype Demonstration wiki page](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md).

## Mission-profile scenario/bootstrap Rake

This milestone needs a purposeful Rake command for preparing and running the bounded HLT demonstrator scenario. Its job is to establish the configured scenario, perform the explicitly permitted bootstrap steps, expose useful operational checkpoints, and produce a clear human-readable scenario report. It is a developer/operator workflow—not the automated integration-test suite and not a substitute for its assertions. The Rake command should not become a wrapper around the integration tests or duplicate their detailed test cases.

Review the existing Rake task and test conventions before choosing the task name or implementation location. Define the mission profile and its test data against the current wiki and code. Include the landing-pad step only as initial site preparation/groundwork unless the selected precursor profile explicitly confirms more. Keep the test safely within the project's simulation/test workflow; it must not trigger a live deployment or imply launch authorization.

The bootstrap Rake is a finite setup/validation harness. It establishes and verifies the tracked craft scenario through landing, named-settlement initialization, and settlement-inventory seeding, then exits after establishing the handoff. It must not perform a standalone V2 pass that deploys all surface equipment before Manager takeover. After landing and settlement initialization, the AI Manager owns the operational responsibility for selecting/directing equipment deployment from inventory and subsequent robot operations. The exact Manager-to-deployment path (including whether it invokes or coordinates TaskExecutionEngineV2) and the production runtime that continues Manager ticks remain open architecture questions; see the [bootstrap and Manager handoff review package](bootstrap-and-manager-handoff/README.md). The satellite-mediated operational feedback loop remains part of the prototype acceptance: verify report generation, transmission/receipt, Manager consumption/decision, command delivery, robot execution, and a subsequent report as distinct evidenced stages. Do not assume the Manager's execution context or remote/local boundary before that review establishes it. Its task description and output should also document the V2 task architecture: `missions/tasks_v2` is the world-agnostic, reusable task library; `missions_v2/tasks` is the gradual rollout and tuning of task definitions for adjusted mission profiles. The Rake examples should show how reusable operations are selected/configured by mission-specific profiles and then executed, rather than presenting the two directories as competing or interchangeable libraries. Keep the examples grounded in task/profile files that actually exist and are built; label any illustrative or incomplete example clearly.

The Rake task's description is the mission intent and validation target, not a pre-decided hardware specification. Inspect the existing Rake task, code, JSON templates, current data, and wiki before defining execution details. Use the Phase 02 manifest/fit review as the source for selected payload contents and the mass/dimension fit status; do not repeat that item-level review in Phase 03. Use the integrated test to expose missing capabilities; do not infer that a capability or a particular hardware design already exists because the task names the desired outcome.

This is the experimental HLT Prototype, not the operational HLT Mk1 or the full Luna precursor run. The prototype scope, manifest, data-first preparation sequence, reuse preference, and separation from later HLT programs are defined in the [HLT Prototype Demonstration wiki page](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md). The operational HLT Mk1/Mk2/Mk3 roles are documented in the [Propulsion Classes & Heavy-Tug Economy page](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/propulsion_and_heavy_tug_economy.md). Use those pages as the design authority; verify mission-specific capabilities against current code and data before writing execution tasks.

## Legacy precursor harness — preserve the pattern and compare it with the new Rake tasks

The old [starship_integration_precursor_mission.rb](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/integration-tests/starship_integration_precursor_mission.rb) is an important reference for the **shape of an integrated deployment test**. Preserve and compare its workflow pattern against the current EngineV2 Rake tasks rather than discarding it because parts of its execution are placeholders. Its sequence establishes prerequisites and seeded Earth-side context, creates the organization and craft, checks craft/port fit, installs selected units, loads manifest cargo, verifies required onboard assets, and walks through an ordered mission-phase/task structure.

The comparison must explicitly map each of those stages to the new Rake workflow and classify it as **preserved, improved/replaced, missing, or intentionally deferred**. Also compare how the new workflow handles stage ordering, prerequisite gates, asset readiness, deployment effects, persisted state, and final handoff. This is how we retain the useful deployment/testing design while validating the new implementation rather than copying legacy code mechanically.

Keep the legacy limitations visible: its final phase loop prints task descriptions and leaves effect execution as comments; its availability check only checks required unit names in craft inventory. Those limitations mean it is not proof that deployment or mission effects execute. The GalaxyGame DEVELOPMENT_ROADMAP.md identifies the script as stale and the V2 precursor-sequence reconciliation as its replacement; that is a reason to compare the replacement against the pattern, not to discard the pattern. Do not revive the old script as the current executor, and do not let the comparison shift AI Manager-owned work into the bootstrap Rake.

## GCC mining satellite integration harness — deployment, operations, and economic-test pattern

The [gcc_mining_sat_integration_production_2.rb](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/integration-tests/gcc_mining_sat_integration_production_2.rb) is a second historical reference, complementary to the precursor mission harness. It shows a broader integrated-test pattern for an economically active deployed asset: establish LDC/AstroLift organizations and currency accounts; seed test funding; load manifest/task inputs; build a satellite from a blueprint; establish its orbital location and deploy it; fit components; calculate construction and launch costs; invoke the launch-payment service; run mission tasks; inspect power and mining behavior; record mining revenue; inspect bond obligations; and simulate an operating day.

Preserve this **testing/deployment pattern** when comparing the new Rake and future AI Manager integration: setup of the economic actors and accounts, manifest-driven asset construction, deployment and fitting, explicit service-mediated payment, mission execution, operational verification, persisted revenue/expense evidence, financial obligations, and a subsequent operating cycle. Map each stage to the current application path and classify it as **preserved, improved/replaced, missing, or intentionally deferred**. Keep this separate from the first harness's Earth/craft/manifest/ordered-phase setup pattern; together they provide complementary mission-deployment and operational-economics precedents.

Do not copy its historical assumptions as approved current behavior. It contains test-only seed deposits, hard-coded launch pricing and construction multiplier, a randomized power-cycle simulation, rescue-to-zero cost fallbacks, manual account deposits for mining output, and historical GCC/USD payment assumptions. These need verification against current ledger, currency, mining, launch, and runtime implementations. In particular, prove that mining revenue is posted once through the authoritative economic path, costs and bonds use the correct currency/account, and repeated runs do not duplicate seed funding, revenue, or charges. The script is a pattern reference, not a current LDC policy or a reliable assertion of production economics.

## Separate maintained integration tests for the planned Rake workflow

Consider adding a maintained integration-test suite alongside the planned demonstrator Rake tasks. The Rake tasks and integration tests have related but distinct responsibilities:

- **Rake tasks** are repeatable scenario/bootstrap tools. They establish the selected test world and, where explicitly intended, run a controlled demonstrator workflow. The HLT bootstrap remains finite and stops at the AI Manager handoff.
- **Integration tests** independently verify the application contracts used by those tasks: profile/manifest loading, craft and payload readiness, deployment and landing state, settlement inventory transfer, Manager decisions, task/job creation, robot execution, persisted effects, failure handling, and repeatability.
- **Legacy integration scripts** are historical pattern references. Their useful stages and assertions should inform the new suite, while obsolete setup shortcuts and simulated effects should be replaced by current application paths.

Avoid simply wrapping the entire Rake task in one integration test. Prefer focused tests around the real service/domain boundaries, plus a small number of end-to-end scenario tests that prove the handoff and the first Manager-controlled operation together. This gives failures a clear owner and keeps routine test runs smaller than a full demonstrator scenario.

A useful initial split to evaluate is:

1. Profile/manifest and blueprint preflight tests (read-only inputs and validation).
2. Craft, fit, payload, and deployment integration tests.
3. Landing, settlement initialization, and cargo-handoff integration tests.
4. AI Manager selection/assignment and task-creation integration tests.
5. Robot or equipment execution and persisted-effect integration tests.
6. Failure-path, reset/isolation, and idempotency tests.
7. One narrow end-to-end HLT scenario test that joins bootstrap handoff to the first Manager-owned operation.

Keep the Rake task's output useful as a human-readable scenario report, but do not rely on console output as the test oracle. Tests should assert persisted records and before/after effects through supported application interfaces. Reuse shared factories/fixtures and service contracts where available; do not create a parallel test-only game model. The exact test locations, framework conventions, and smallest useful test set must be checked against the current repository before implementation.

## Additional integration-test examples — derive the initial test stages

The other scripts in `galaxy_game/integration-tests` add important test patterns beyond craft transit and satellite economics. Use them as **verification-pattern references**, not as current implementation contracts:

- `ai_manager_mission_training_integration.rb` separates mission-profile discovery/analysis, pattern-quality checks, training validation, and report artifacts. This suggests an early, database-light check that the selected mission profile and its equipment/task requirements can be loaded and understood before creating scenario records. Do not assume its historical analyzer or training output is the current Manager runtime.
- `ai_manager_basic.rb` creates a Luna settlement and inventory, loads manifest assets, transfers cargo, submits a construction plan to the Production Manager, and inspects construction/assembly jobs and material requests. Its useful pattern is **inputs → Manager/production request → generated work records → inspectable material requirements**. It does not establish the current AI Manager's end-to-end authority or prove that those jobs execute.
- `construction_integration.rb` checks the chain from initial inventory through material requests, fulfillment, job-state transitions, resulting structure state, and remaining materials. Preserve these checkpoints, but do not copy its manually simulated fulfillment/completion as proof of real robot construction.
- `resource_acquisition.rb` outlines distinct acquisition routes: local harvesting, local processing, Earth import, and contracted supply. These are later operational scenarios; each route needs current service-backed persisted job/output and cost evidence before it can be considered covered.
- `old-integration-test-scripts/starship_integration_test.rb` checks blueprint/operational-data discovery and aggregates component mass, volume, power draw, and heat against craft limits. Its fallback objects, hard-coded limits, and comments about hypothetical creation make it a diagnostic precedent, not a reliable current craft-fit test.
- The GCC mining satellite variants add fitting/effects, power balance, operational output, financial posting, liabilities, and repeated operating-cycle checks. Treat the variants as an evolving historical test family, not multiple independent requirements to revive wholesale.

### Proposed initial test progression

Use these patterns to organize initial validation into small, independently diagnosable stages, with the HLT Rake remaining a finite bootstrap and the AI Manager retaining all post-handoff deployment/work authority:

1. **Profile/data preflight (no scenario mutation):** load the chosen manifest, mission profile, referenced task definitions, and required blueprints/operational data; report missing or inconsistent references. Borrow the mission-training analyzer's separation of analysis from execution, but verify current loader paths.
2. **Craft and payload readiness:** build/resolve the actual craft and payload through current application paths; verify required assets, fit/capacity constraints, ownership, and manifest-to-inventory reconciliation. Borrow the precursor and starship harness checks.
3. **Finite bootstrap and landing handoff:** establish Earth/Luna context, tracked craft/satellite state, landing, named settlement, and cargo transfer. Assert persisted before/after state and a clear successful handoff; do not deploy surface assets or assign robot work here.
4. **Manager decision and work creation:** after handoff, prove the AI Manager selects an available asset/task and creates a real deployment or work assignment through the supported application path. Inspect generated jobs, material requests, and task records. The Manager—not the Rake—owns the decision.
5. **One bounded operational effect:** execute one supported deployment or robot operation and assert persisted state changes, inventory/material consumption, output, and ownership/location. Borrow construction/resource-acquisition verification checkpoints without manually faking completion.
6. **Repeatability and failure behavior:** verify safe reruns or explicit reset/isolation, no duplicate transfers/charges/output, prerequisite failures stop the stage, and a failed required stage cannot be reported as mission success.
7. **Broader settlement/economic cycles (later):** add harvesting, processing, imports/contracts, production, market/export revenue, expenses, and recurring operations only after the initial Manager-controlled deployment/operation path is proven.

For every stage, classify the corresponding legacy pattern as **preserved, improved/replaced, missing, or intentionally deferred**. The first initial milestone should prove a narrow real chain—not the entire Luna economy or complete settlement build-out.

## Luna operational economics — source-backed review boundary
The detailed construction-economics document adds several rules that should govern later AI Manager tasks:

- A Development Corporation has finite operating costs and must cover them; financial stress reduces operations, robot workforce, and imports.
- Revenue includes player-market sales, player contracts, Earth exports (including He-3, lunar samples, and scientific data), and refueling/services to visiting craft. Grants/sponsorships are also described as possible Earth-side revenue.
- Expense categories include imported non-local materials, infrastructure/maintenance, and virtual-ledger repayments to LDC. Bootstrap virtual credits are not a permanent substitute for real revenue.
- Resource/construction sourcing order is local resources plus robot labor first, player buy orders/contracts next, NPC imports last. Import decisions compare acquisition, transport, and overhead against construction value; avoid double-counting transport.
- LDC is documented as the sole GCC issuer/mint, with a virtual ledger used to seed Development Corporation accounts before real revenue replaces those credits. The document describes GCC as preferred for space-side transactions and USD for Earth-side transactions.

**Economic contract conflict to resolve before implementation:** the older LUNA_BASE_ESTABLISHMENT.md transaction table labels several LDC↔AstroLift Luna transactions as GCC, while the construction-economics document distinguishes Earth-side USD and space-side GCC and the older profile contains superseded assumptions. Do not hardcode a currency/accounting rule from one historical table. Current ledger implementation and owner-approved policy must settle transaction currency, payer/payee, transport charge, and ledger posting for each leg.


The AI Manager's Luna operation must account for LDC as a real Development Corporation with finite resources, not as an unlimited bootstrap payer. Use the current GalaxyGame economic sources as evidence and verify implementation before claiming any path is operational:

- Earth-origin procurement, invoices, and Earth-facing corporate trade are initially USD-denominated; space-side transactions and LDC's GCC activity use GCC. The initial 1:1 USD/GCC peg is a bootstrap calibration, not permission to mix currencies or assume unlimited funds.
- LDC revenue candidates documented for the early Luna economy include lunar samples/scientific data and other exports, refueling/services to Earth craft, and actual grants or sponsorships. Revenue must be tied to real customers/contracts and feasible delivery.
- LDC operating expenses include imported non-local materials/equipment, AstroLift shipping, operations/maintenance, infrastructure, and other actual commitments. Earth imports and transport are not free merely because LDC is the customer.
- Construction planning should prefer feasible local resources and robot labor, then available player/market supply, with NPC imports as a constrained fallback. Blueprint total construction cost is a planning estimate; actual acquisition/construction cost must use current material prices and applicable transport/overhead without double-counting delivery.
- Do not treat historical fee tables or illustrative rates as approved policy. Settlement-specific import fees and other optional charges require the current owner-approved financial direction and verified runtime support.

Reference sources: [AI Manager Construction Economics](https://github.com/trmccormick/galaxyGame/blob/main/docs/architecture/services/ai_manager/AI_MANAGER_CONSTRUCTION_ECONOMICS.md), [Luna Base Establishment historical profile and trade relationships](https://github.com/trmccormick/galaxyGame/blob/main/docs/mission_profiles/LUNA_BASE_ESTABLISHMENT.md), [Resource and Market Logistics](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/logistics/resource_and_market_logistics.md), and [Markets, EAP, and GCC/USD Peg](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/markets/markets_eap_and_peg.md). These documents contain a mix of established direction, historical material, and implementation gaps; distinguish them rather than treating every described mechanic as implemented.

## Data and simulation simplicity

Use the shared equipment, inventory, material, fit, and build conventions in [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md), [Inventory Items and Active-Unit Lifecycle](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md), and [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md). The prototype task must inspect and reuse those existing patterns rather than restating or redefining them. Mission-specific requirements and any genuine deviations must be justified by the current data, code, or prototype demonstration need.

The selected manifest defines the equipment package; Phase 03 owns mission sequence and integrated validation. Robot blueprint/operational-data conflicts, battery behavior, power-system behavior, and other hardware redesign are deferred follow-up work. Record a gap if it blocks a mission stage, but do not turn the mission-definition task into a repair of those systems.

## Integrated prototype Rake validation

The mission Rake task must do more than print a report or create mock representations. It should use the existing application creation/build/deployment path as far as it is currently usable and create real persisted game records for the HLT Prototype, satellite, robots, and other confirmed mission equipment. It must exercise the actual lookup, inventory, blueprint/variant, craft/unit creation, attachment/deployment, and relevant operating/game-loop paths rather than substituting a parallel prototype-only data model.

The Rake task may be a dedicated integration/mission harness outside the normal player game loop. That is acceptable: its purpose is to set up and run a controlled mission scenario. But the entities it creates and the state it records must be the same real game entities and state the running game would use, so deployed equipment can be inspected and tracked after the scenario. Record what was deployed, where it ended up, its installed configuration, and the result of each mission stage using the existing persistence/state conventions. Use test isolation and cleanup/reset conventions so repeated runs are safe; do not fake success when a real creation or deployment step fails.

### Required evidence for a productive mission run

Every required mission stage must be validated against real persisted game state, not just task declarations or console output. For each asset or unit, the harness must establish the full evidence chain:

1. **Asset exists:** identify the real persisted craft, unit, equipment, or other game entity created through the normal application path.
2. **Deployment is correct:** record its persisted owner, location, settlement association, and installed configuration as applicable.
3. **Operation actually runs:** invoke the supported operating cycle or task handler used by the application; a scheduled job or assigned task that never executes is not a successful stage.
4. **An observable effect occurs:** compare persisted state before and after execution. For productive operations, verify the actual output is recorded in the authoritative inventory, resource store, or account/ledger. Also verify relevant inputs such as power or materials are consumed once.
5. **The result is evidenced:** retain entity IDs and before/after values or records sufficient for a test assertion and a reviewer to verify the result.

A unit is not required to manufacture inventory if its demonstrated role is not productive. In that case, define and verify the smallest real effect its supported operation should produce (for example, a persisted task completion, location change, or scan result). Do not invent a production capability or synthetic inventory output to make the test pass. Where the mission expects production, however, a modeled yield or success message is insufficient: the produced item/resource/credit must appear in the correct persisted destination.

The harness must not report **PASS** solely because JSON parsed, a task/profile reference resolved, a message was printed, a handler returned `true`, or a modeled output was calculated. Use **PASS** only when the expected persisted effect is verified; **BLOCKED** when a required capability or prerequisite is unavailable; and **FAIL** when an attempted operation produces the wrong result or violates an invariant. A repeated run must not create duplicate assets/jobs or duplicate credits/outputs, nor repeat inventory or energy deductions unexpectedly.

The Rake task is an executable demonstration and diagnostic of the current implementation, not proof that the blueprint values, operational data, mission design, or implementation are already correct. Report failures, mismatches, missing capabilities, and assumptions clearly. The mission and its data remain subject to review and correction.

This folder is not a dispatch queue or authorization to implement or launch. Individual tasks must be reviewed and explicitly approved before dispatch. Its deployment gate is explicit: required blueprints and operational data first; manifest/reference reconciliation second; integrated Rake validation third. Do not start the Rake merely because a manifest exists if its referenced hardware definitions are incomplete.

The readiness review explicitly includes the reachable `missions_v2/tasks` definitions and their profiles/manifests, schemas, loader paths, handlers, and Rake entry points. The goal is to verify that the intended mission files are valid, resolvable, and actually drive the mission stages through the Rake harness—not simply that the files parse or declarations exist. The review is targeted to the selected HLT Prototype mission and its dependencies; it is not a bulk audit of every historical task file. See work package E in [backend-readiness/README.md](backend-readiness/README.md).

## Backend readiness before the next integrated test

The remote code audit has identified backend integration defects and unverified paths in GCC mining/satellite scheduling, robot deployment/task execution, and landing/settlement integration. Prepare and review the bounded package in [backend-readiness/README.md](backend-readiness/README.md) before attempting another integrated demonstrator run.

Mining and robot work may be independently repairable and tested in parallel. The landing/settlement integration and final readiness check depend on the relevant interfaces being reconciled. Communications remains conditional: add only a minimal local capability if the mission demonstrates that it is required. Do not expand this into a full relay network.

The backend package is a planning container, not a dispatch task. Individual implementation tasks must be created only after the local ignored JSON/data and current mission definitions have been inspected and each remote finding has been reconfirmed against the actual working checkout. The existing mission-definition task below remains relevant, but its integrated Rake validation should consume the backend readiness results rather than being treated as proof that these backend paths already work. The robot/backend corrections are separate later work and are not part of the current manifest mass/dimension assessment.

## Entry condition for the prototype Rake

Before starting the integrated Rake work, confirm that the required equipment
blueprints and operational data are present, reviewed, and use the finalized
IDs from the equipment naming pass. Confirm the manifest references those
definitions and that the Phase 02 fit review has supplied the required mass,
dimensions, and mounting/port findings. If a required blueprint is missing or
ambiguous, record the gap and return to the relevant Phase 02 work rather than
mocking the asset or inventing a temporary definition.

**Current owner direction (2026-12-12): HLT Prototype deployment and operations are now the active priority.** The StarSim SPEC-04 review is complete and is not the current blocker for this workstream. Use the existing HLT, Claude, Qwen, and Rake reviews rather than restarting the broad mission-definition audit. The immediate gate is to reconcile the known deployment blockers and owner decisions before attempting another integrated Rake run. Agent availability alone does not authorize dispatch or change dependencies.

## First task: demonstrator mission definition

Start with [2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md](2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md). It defines the minimum mission stages, consumes the Phase 02 manifest/fit result, maps existing capabilities, evaluates communications and deployment support, and derives the bounded follow-up work needed to run the demonstration end-to-end.

Phase 02 owns the detailed HLT Prototype equipment manifest and item-level mass/dimension/fit review, plus the asset-specific data review for the new small Mk1 GCC-mining/communications satellite. Phase 03 consumes those findings and owns the integrated mission profile and Rake validation; do not repeat the Phase 02 component/data audits.

## Out of scope

Phase 03 does **not** include:

- Operational HLT Mk1
- Full robotic Luna precursor missions (beyond the selected sample package and its demonstrator roles)
- PSR ice mining (mining starts at human crew arrival in later Luna work)
- L1 / near-LEO depot construction
- Luna hydrolox + mass-driver logistics for depot materials
- Venus (HLT Mk2) or Titan (HLT Mk3) harvesting
- Robot, battery, power, thermal, or equipment redesign as part of the mission-definition task

Keep the prototype mission concept confined to the GCC-mining/comms satellite, selected sample robots, and initial landing-site preparation. Do not expand this prototype scope.


## 2026-12-12 operational demonstrator work

The current owner-confirmed target includes more than asset delivery. The prototype must establish a working Luna base, deploy and operate the GCC mining/communications satellite in lunar orbit, deploy active surface equipment, and demonstrate the AI Manager's remote feedback loop using base status reports and robot task results. Application logs are the first evidence surface; structured events and an API then expose authoritative simulation state to the separate Space Operations UI. The UI is expected to show the satellite's actual orbit, the Luna settlement and deployed surface assets at their actual locations, and event/report/robot activity in scrollers. See the [HLT Prototype Demonstration wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md).

The next draft reviews are dependency ordered:

1. [Pre-Rake deployment readiness](2026-12-12-HIGH-HLT-PROTOTYPE-PRE-RAKE-DEPLOYMENT-READINESS.md) — first priority; determine what currently blocks an honest integrated deployment Rake run, including launch/orbit/satellite, landing, settlement, and active-unit deployment paths.
2. [Communications and AI Manager loop readiness](2026-12-12-HIGH-HLT-PROTOTYPE-OPERATIONAL-LOOP-READINESS.md) — define and verify the report, communications, AI Manager decision, command, and robot-result chain once deployment prerequisites are understood.
3. [Space Operations live API and spatial data readiness](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md) — separate UI-repository review of the API data needed for orbital, surface, and event views.

All three are drafts only. They authorize no implementation, Rake execution, promotion, or dispatch. The existing deploy-path/robot-dispatch draft remains related evidence and should be reconciled rather than duplicated. The two-depot example and broader Mission V2 generalization remain later work.


## Existing review synthesis and current next steps (2026-12-12)

The existing source reviews have been consolidated in [HLT Prototype deployment and operations synthesis](../../summaries/2026-12-12-SYNTHESIS-HLT-PROTOTYPE-DEPLOYMENT-AND-OPERATIONS-SEQUENCE.md). Do not dispatch the new pre-Rake readiness draft as another broad audit. The synthesis records the known current blockers and distinguishes the named HLT Rake from the Luna mission and GCC satellite subsystem harnesses.

Current dependency order (reconciled with the 2026-12-13 owner clarification):

1. Resolve the HLT flight/start condition, satellite delivery/release arrangement, and which initial conditions the finite bootstrap Rake may seed versus which transitions it must represent.
2. Resolve the canonical inventory-to-active-unit deployment path and robot runtime-class/task-execution requirements recorded in the existing deploy-path/robot-dispatch review.
3. Verify the Manager-to-deployment orchestration path and the normal application runtime that owns Manager ticks after Rake exit. The Manager, not a pre-Manager V2 deployment pass, owns post-landing equipment deployment and initial robot operations.
4. Build/validate the finite bootstrap Rake for tracked craft setup, flight/landing representation, named settlement, inventory handoff, and truthful handoff evidence; it exits.
5. Verify Manager-directed equipment deployment and one observable robot operation through persisted application state.
6. Verify the satellite-mediated report/decision/command/result loop, then expose verified state/events through the GalaxyGame API for the separate Space Operations UI.

The communications/AI Manager readiness draft now covers the satellite-mediated feedback loop after the post-landing Manager takeover boundary is established; it must not assume equipment was pre-deployed by the Rake or that the Manager is necessarily Earth-side. The UI API readiness draft remains a separate work package. The two-depot example and broader Mission V2 generalization remain deferred until the HLT prototype is working. No task in this folder is automatically approved for dispatch.


## Owner clarification — AI Manager takeover after Luna landing (2026-12-13)

The earlier dependency summary above treated the AI Manager loop as a later stage after the surface equipment had already been deployed. Tracy has clarified that the AI Manager is required **after HLT landing and settlement initialization to direct equipment deployment and run the robots**. Therefore, do not assume that a standalone `TaskExecutionEngineV2` deployment pass completes all equipment deployment before Manager takeover.

The exact Manager → V2/deployment → robot execution relationship, and the production runtime that continues Manager ticks after the finite bootstrap Rake exits, are not yet established. They are being reconciled in the [bootstrap and Manager handoff review package](bootstrap-and-manager-handoff/README.md). The package is a read-only review input; it does not authorize implementation or unpark the broader AI Manager strategy/teaching workstream.


## 2026-12-24 demonstrator execution follow-up — parallel workstreams

The RSpec remediation and EngineV2 correctness work are both required for the rake demonstrator. They are parallel workstreams, not alternatives. EngineV2 unit-level correctness tasks may proceed independently of the Rake run-provenance investigation; Rake integration and end-to-end claims remain gated by that investigation and the owner's handoff decision.

### Workstream A — EngineV2 correctness

The seven focused EngineV2 task records below address independently testable behaviors in `TaskExecutionEngineV2`. They are grouped here as one coherent feature workstream, not as a single Qwen assignment or batch dispatch. The unknown-effect correction is complete and integrated into GalaxyGame `develop`; its focused spec passed 24 examples with 0 failures. One exact regression case (`{ 'action' => nil }`) remains deferred in `NEEDS_REVIEW.md`. The remaining workstream tasks stay drafts. Each task must be executable and verifiable by one agent on its own; dispatch one task at a time and review its result before proceeding:

1. [Reject unknown EngineV2 effect actions](../../../completed/2026-12/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md) — completed and integrated; unsupported actions now fail explicitly. No missing effect handlers were added.
2. [Stop on first failed task and return failure context](2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md) — next focused execution-integrity candidate. The owner-approved contract is closed: unprepared, empty, and non-executable plans fail; use only a thin structural gate, preserve failed task identity/reason, return a truthful aggregate outcome, and stop before later tasks.
3. [Add the plan-executability checker](2026-12-31-HIGH-FEATURE-ENGINE-V2-PLAN-EXECUTABILITY-CHECKER.md) — future work after aggregate results, not parallel dispatch and not the next candidate. It provides fuller pre-execution validation callable before AI Manager/callers attempt to run a plan. Its authoritative task form, required effect fields, meaning of requirements at this layer, and caller enforcement point remain open review gates; do not invent answers or treat this draft as ready for Packet A or dispatch.
4. [Load ordered phases from the mission plan](2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md) — gated by the profile → mission-plan contract/loader and verification of the selected cleaned local mission-plan and phase data.
5. [Resolve phase task references](2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md) — depends on ordered phase loading and the approved task-reference/path contract; it loads definitions only.
6. [Resolve generic task parameters](2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md) — evidence-gated. Confirm actual placeholders and binding sources from cleaned data and the approved schema before implementation; do not assume `$target_body` or invent bindings.
7. [Wire the public settle workflow](2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md) — later integration task after the profile/plan, phase, task-reference, parameterization (where needed), aggregate-result, and applicable checker contracts are implemented/reviewed and the Manager execution boundary is approved.

Owner direction recorded 2026-12-28: keep the two data locations distinct. `missions/tasks_v2` is the unproven world-agnostic draft library; only needed tasks are copied into `missions_v2/tasks` and tested there. Correct mission JSON before changing code, and do not add hard-coded craft-name fallbacks. This is a planning record; the corresponding wiki wording remains pending owner approval. The tracked repository snapshot inspected for these drafts has the `precursor_mission_profile_v1.json` example with inline `phases` and some `task_ref` values directly on profile phase entries; it does not establish that profile's use of a separate mission-plan → phase-document structure. The V2 `luna_mission.rake` has a separate `mission_plan_ref` branch that resolves `phase_id` / `reference_file` entries and handles a `tasks_v2/` task-reference prefix with a `_v2.json` suffix. Treat this Rake code as an existing compatibility clue, not as proof that the EngineV2 loader contract is complete or correct. The phase-loader drafts apply only when the selected local profile, mission plan, phase documents, and task references actually establish that structure. If the selected mission is inline-only or the local ignored files do not establish the required schema/references, stop and report the exact gap rather than converting data or inventing a format. Mission-plan, phase, and mission-specific task loaders must use the corresponding `GalaxyGame::Paths::MISSIONS_V2_*` constants, not the legacy `MISSIONS_PATH` by assumption.

The unknown-effect correction will expose unsupported effects rather than treating them as successful; the checked-in arrival-task examples include `add_to_inventory`, `set_status_flag`, and `gate_open`, which are not implemented by the inspected dispatcher. Those are separate effect-capability decisions and must not be smuggled into the unknown-action task. The parameter draft is now required for the placeholders reported in the 2026-12-28 owner note. Exact occurrences and binding sources must be confirmed from cleaned local data and the schema report before implementation; do not invent a parameter map or hard-code craft-name fallbacks.

These EngineV2 correctness tasks do not authorize Rake edits, Rake execution, bootstrap rewiring, or pre-Manager deployment. The HLT bootstrap remains a finite setup/handoff instrument; post-landing deployment belongs to the AI Manager. The existing bootstrap/V2 scaffold conflict remains an architecture item, not a reason to add a parallel executor.

### Workstream B — Rake run baseline and result status

**Current checkpoint (2027-01-01):** The seven prerequisite evidence tasks and the baseline-synthesis task remain drafts; their expected reports are not present in tracked `summaries/`. No dispatch is authorized by this checkpoint. Current GalaxyGame `develop` at `84fe0c82628d963430d810aa1b077e792cdc25dd` contains `galaxy_game/lib/tasks/luna_mission.rake` defining `luna_mission:execute`; it records phase/task outcomes and prints aggregate counts but does not set a non-zero process status from the final aggregate result. This is a current-source candidate, not proof that this revision produced the historical 11-passed / 9-failed / exit-code-0 run. Keep it distinct from the separate `missions_v2:demonstrator` honest-exit correction and the finite `hlt_prototype_bootstrap.rake` scaffold. The owner-confirmed HLT boundary remains finite bootstrap through landing/settlement handoff, then AI Manager-owned post-landing deployment and robot operations. The specific role of `luna_mission:execute` relative to that boundary still needs to be settled after provenance review.

The original broad read-only baseline/triage task is retained as a **non-dispatchable parent record**. It is superseded by seven focused evidence tasks. Keep this work grouped as one demonstrator baseline work package, but make each task independently executable and verifiable by one agent without pairing. Dispatch and review each task independently and sequentially; grouping does not imply batch dispatch.

1. [Run provenance](2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-RUN-PROVENANCE.md) — recover the original command, producing checkout/branch/HEAD, working-tree changes, Rake entry point, and retained output. Do not inspect mission sequence or diagnose failures.
2. [Mission sequence](2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-MISSION-SEQUENCE.md) — consume the provenance report and identify the selected profile/plan, ordered phases, and task references. Do not diagnose failure causes.
3. [Port capacity](2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-PORT-CAPACITY-FAILURES.md) — investigate the PMU/PPMU and PVE internal-port failures.
4. [ISRU stockpile prerequisite](2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-ISRU-STOCKPILE-PREREQUISITE.md) — trace the PVE prerequisite for ISRU stockpile initiation.
5. [Foundation prerequisites](2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-FOUNDATION-PREREQUISITES.md) — compare the volatiles-storage and inflatable-tank foundation predicates.
6. [Inflatable shell LSPU prerequisite](2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-INFLATABLE-SHELL-LSPU-PREREQUISITE.md) — trace the required upstream LSPU deployment state.
   The original combined [prerequisite investigation](2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-PREREQUISITE-FAILURES.md) is retained as a parent record only; do not dispatch it.
7. [Inventory shortages](2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-INVENTORY-SHORTAGES.md) — trace the solar-rig, thermal-extraction, and gas-separator shortages.
8. [Baseline synthesis and handoff](2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-BASELINE-SYNTHESIS-AND-HANDOFF.md) — combine the seven preceding evidence reports, preserve uncertainty, and prepare the owner decision.

The mission-sequence report blocks the five focused failure investigations (port capacity, three prerequisite investigations, and inventory shortages). The synthesis depends on both foundational reports and all five focused failure reports. Every task is read-only; no Rake, tests, database operations, source/data changes, or follow-up task creation are authorized by these investigations.

[Original broad investigation (parent record; do not dispatch)](2026-12-24-HIGH-ARCHITECTURE-DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE.md).

The separate [Rake result-status correction](2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md) remains gated on the completed evidence package and the owner's decision about how the historical `luna_mission:execute` runner relates to the finite HLT bootstrap / AI Manager handoff. The owner-confirmed boundary is that the HLT bootstrap ends at landing/settlement handoff and the AI Manager owns post-landing deployment and robot operations. Do not conflate `luna_mission:execute` with the separate `missions_v2:demonstrator` task or `hlt_prototype_bootstrap.rake`; do not repair deployment prerequisites or change task execution behavior in this result-status correction.

## Modernize or retire legacy integration tests — do not preserve stale scripts indefinitely

The historical integration scripts are references for test/deployment workflow and coverage, not a requirement to keep obsolete Ruby harnesses alive. The intended outcome is a **maintained integration-test suite using current JSON manifests/profiles and current application code**. For each useful legacy scenario, decide whether to update the existing test in place, extract and consolidate its useful assertions into a maintained test, or retire it because the behavior is obsolete or covered elsewhere. Do not leave stale scripts as permanent parallel implementations merely to preserve their historical form.

For tests worth keeping, replace hard-coded or embedded scenario inputs with the current JSON manifest/profile/task-definition paths where those are the supported source of truth. Replace legacy setup shortcuts, fake effects, manual ledger deposits, and direct/private execution calls with current factories, domain objects, services, and runtime interfaces. Assert persisted outcomes and failure behavior, not just printed messages or in-memory counters. Keep the tests independent of the Rake task as correctness oracles; they may share supported fixtures/factories and the same JSON inputs, but should exercise application behavior directly.

Create a migration inventory before implementation: legacy file/scenario; useful behavior and assertions; current JSON input(s); current service/domain path; existing RSpec coverage to reuse; disposition (**update**, **consolidate**, or **retire**); and any uncovered acceptance criteria. Avoid duplicate tests and avoid a broad rewrite of every historical script. Prioritize the smallest set that proves the finite bootstrap/handoff and the first AI Manager-owned deployment/operation. Expand economic and recurring-cycle coverage later when the authoritative ledger and operational paths are verified.


## Keep Rake workflows and integration tests purposefully distinct

Design Rake tasks for useful developer/operator workflows, not as substitutes for integration tests. Depending on the demonstrated need, Rake tasks may prepare or reset a named scenario, validate configuration before mutation, seed/bootstrap a repeatable world state, run a bounded simulation/demo operation, inspect or report scenario state, or support controlled maintenance. Each task should have one clear operational purpose, explicit side effects, safe prerequisites, and useful output. The HLT bootstrap specifically stops at the verified settlement handoff.

Integration tests have a different purpose: automatically verify application contracts and behavior through current code paths, including success and failure cases, persisted effects, and repeatability. They should not merely invoke a Rake task and assert that it exited successfully. Rake may share JSON inputs and supported factories/helpers with tests, but the two should not be coupled so that a working command is mistaken for proof of correctness or a test suite becomes an operator command. Keep scenario orchestration/reporting in Rake and behavioral assertions in the test suite.

## Rake task roles: asset/scenario preparation and game-loop exercise

Treat Rake as a developer-facing simulation workflow tool, distinct from accelerated integration tests. The primary Rake use cases for this workstream are:

1. **Asset and scenario preparation:** create or configure the selected starting conditions from current JSON manifests/profiles and supported application paths. This may include organizations/accounts where appropriate, craft and payload records, equipment/assets, inventories, locations, and settlement/scenario context. Preparation should be explicit about what it creates or changes, support a deliberate reset/rebuild workflow where safe, and report what is ready. Avoid silently inventing missing assets or masking invalid configuration.
2. **Game-loop testing:** advance the actual simulation/game loop in controlled steps or intervals and report observable state so developers can inspect how systems interact over time. Use the real runtime and service paths; do not substitute scripted state changes for simulation behavior. Make duration/step bounds and side effects explicit, and stop/report clearly when required behavior fails.

These purposes may be separate Rake tasks or clearly separated commands/options if repository conventions support that. Do not force asset preparation, bootstrap, and game-loop exercise into one oversized task. The HLT bootstrap remains a finite scenario-preparation/handoff workflow: it establishes the initial landed settlement state and exits. A separate game-loop Rake may be used to exercise the simulation after setup, but it must not assign AI Manager work, deploy assets on the Manager's behalf, or operate robots through a scripted shortcut. Those decisions and operations must occur through the real AI Manager/runtime path.

Integration tests remain the accelerated verification layer: focused automated tests exercise current code paths and assert contracts, failures, and persisted effects without requiring long simulation runs. Rake makes it convenient to prepare a representative world and observe the real game loop; it is not the test oracle. Both may use the same JSON inputs and supported factories, but keep their responsibilities and outputs distinct.


## Research and implementation workflow

Most read-only investigation for this workstream should be assigned as a direct agent prompt, not created as a formal task file and routed through implementation-task review. Keep the prompt lightweight: name the exact question and checkout/source boundary, identify the evidence to inspect, state what must not be changed or run, and give a report destination when a durable report is useful. Do not impose implementation branch setup, focused test commands, or code acceptance criteria on research-only work.

Use formal reviewed task files for code-changing work. Split implementation into small, independently testable behaviors rather than assigning a broad demonstrator or EngineV2 completion task. In particular, keep finite bootstrap, EngineV2 loading, effect execution, aggregate results, Manager handoff, and Manager-owned operations as separate responsibilities. A task should not combine these merely because they contribute to the same end-to-end demonstration.

## Demonstrator validation task set

The focused test and Rake planning tasks are now organized in [demonstrator-validation](bootstrap-and-manager-handoff/demonstrator-validation/README.md). This package covers distinct validation modes: read-only profile/manifest preflight; asset/scenario preparation; finite HLT transit and settlement handoff; one AI Manager-owned first operation; bounded real game-loop exercise; accelerated integration-test modernization; and comparison of approved scenario variants. These remain drafts, not active implementation assignments. The Rake workflows prepare/advance/inspect scenarios; integration tests independently and quickly verify application contracts and persisted effects.

## Separate RH rover family work — not part of the HLT Prototype core

The [RH Rover Family Blueprint Development draft](2026-12-08-MEDIUM-ARCHITECTURE-RH-ROVER-FAMILY-BLUEPRINT-DEVELOPMENT.md) is a separate future design/data workstream. It must not be treated as an HLT Prototype payload or runtime requirement. The focused RH runtime trace found no production path that instantiates the RH rover family and explicitly kept that work separate from the HLT Prototype robot core (CAR-300 ×2 and SMR-500 ×1). RH-200/300/400 consistency work remains deferred until the owner selects a concrete RH operation and the actual current local data is available.

## Additional read-only research candidate — 2026-12-31

[Audit V2 mission inventory pre-seeding against execution resolution](2026-12-31-HIGH-RESEARCH-V2-INVENTORY-PRESEED-RESOLVER-ALIGNMENT.md) — current develop source shows different resolution paths for pre-seeding and execution. Verify the exact local profile/plan/phase/task chain before proposing implementation. Draft only; not approved for dispatch.
