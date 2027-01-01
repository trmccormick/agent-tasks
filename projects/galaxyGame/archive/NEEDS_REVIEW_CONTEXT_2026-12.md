# NEEDS_REVIEW — consolidated historical context (December 2026–January 2027)

The entries below preserve complete current-main source text for items moved out of the active queue because their actionable questions are now represented by consolidated active entries or canonical workstream drafts. Archiving as context is not resolution. Use the current active item and workstream README for the next step.

Source text was taken from current main during the 2027-01-01 reconciliation so later addenda are preserved. The Geosphere entry remains duplicated here as historical context for the shorter active terrain-contract item; the complete Atmosphere dust entry is also preserved here while its concise follow-up remains active.
### 2026-12-10 — AI Manager presented as runtime governor with zero production instance construction
**What happened**: The canonical AI Manager wiki (`docs/wiki/services/ai_manager.md`) records `AIManager::Manager` as Galaxy Game's "automated economy-and-logistics governor" and describes its per-tick decision cycle. However, exhaustive bounded search of the tracked application source found zero production callers for `AIManager::Manager.new`. All 7 construction hits across the repo are in spec files or documentation text. The only production entry into the Manager class is a class method (`fulfill_material_request`, manager.rb:264) called from material request escalation paths, which delegates to Manufacturing and does not invoke strategic evaluation or advance_time. SystemOrchestrator has zero construction hits; ServiceOrchestrator and ServiceCoordinator have dead-chain construction only (inside Manager, which is never constructed).
**What I already checked**: `grep -rn 'AIManager::Manager.new' galaxy_game/app/` returned 0 matches; full repo search returned 7 (all spec/doc). `grep -rn 'SystemOrchestrator\.new' galaxy_game/app/` returned 0. `grep -rn 'ServiceOrchestrator\.new' galaxy_game/app/` returned 1 (inside Manager, dead chain). `grep -rn 'ServiceCoordinator\.new' galaxy_game/app/` returned 3 (all dead chains). `grep -rn 'AIManager::Manager\.' galaxy_game/app/` returned 2 class method calls. No wrapper/callback/concern/indirect path to Manager instance construction found in app/services/, app/models/, app/controllers/, or config/initializers/.
**What needs a second opinion**: Is the absence of Manager instance construction intentional (future work) or an implementation gap requiring a wiring initializer? The wiki treats Manager as the governor but code does not instantiate it. This is a genuine code/wiki conflict: wiki describes Manager as runtime governor; code has no instance construction.
**Status**: OPEN — requires owner decision on whether to wire Manager into production or update wiki to reflect current state.

**Addendum 2026-12-31 — production runtime recheck:** The current `develop` search still finds no production `AIManager::Manager.new` call. The only source construction references are specs, documentation, and the commented-out HLT bootstrap scaffold. The Manager's constructor creates its `StrategySelector` and `ServiceOrchestrator`, but that chain is dormant without a production Manager instance. `StrategySelector#execute_via_task_engine` can call `TaskExecutionEngineV2.execute_resource_task` inside that hypothetical instance path; this is not active production resource coordination. `SettlementManager` constructs its own selector/coordinator, but the current `SystemOrchestrator#initialize_settlement_managers` only logs initialization rather than creating/advancing settlement managers, and no production `SystemOrchestrator.new` call was found. The production class method `AIManager::Manager.fulfill_material_request` remains a separate material-request path and does not invoke `advance_time` or strategic evaluation.

The active wiki `docs/wiki/services/ai_manager.md` already warns not to describe the Manager tick as active production behavior until its runtime entry point is located and verified. The HLT bootstrap Rake still marks Manager construction and `advance_time` as BUILD placeholders. **Status remains OPEN:** the code has an intended Manager runtime design, but no production instance construction or tick scheduling was established in this review. No wiring initializer, scheduler, or code change was created.

### 2026-12-10 — Coordinated simulation direction vs resource-consumption-only tick path
**What happened**: The game-time and simulation loop wiki page (`docs/wiki/engineering/game_time_and_simulation_loop.md`) describes a "coordinated simulation runner" that processes elapsed intervals for participating systems including AI Manager. Current production code shows `GameSimulationJob` (scheduled from `config/initializers/game_background.rb`, self-schedules every 1 minute) -> `Game#advance_by_days` -> settlement resource consumption only. The tick path has no connection to AI Manager strategic decision-making. Exhaustive grep of app/ for any cross-reference between Game/Simulation and AIManager classes returned zero results — no hidden hook reaches AI Manager code.
**What I already checked**: `config/initializers/game_background.rb` schedules GameSimulationJob at boot (excluded in test/Rails::Console). `game_simulation_job.rb:26-40` traces the self-scheduling loop and Game instantiation. `game.rb:42` shows advance_by_days calls process_settlements/process_units/process_planets — none invoke AIManager. Admin controller has no simulation actions. No indirect path found in any inspected directory.
**What needs a second opinion**: Is the missing AI Manager integration in the tick path intentional (DIRECTION page not yet implemented) or an implementation gap? The wiki describes coordinated processing including AI Manager; code does not connect them. This is a genuine code/wiki conflict between DIRECTION intent and current implementation.
**Status**: OPEN — requires owner decision on whether to wire AI Manager into the coordinated simulation path or update the DIRECTION page to reflect that integration is not yet implemented.

**Addendum 2026-12-31 — current simulation scheduler recheck:** There *is* a production startup trigger: `config/initializers/game_background.rb` enqueues `GameSimulationJob` after 10 seconds outside test/console. The job then reschedules itself only after it processes a positive whole-game-day interval. It truncates elapsed time with `.to_i` and returns without rescheduling when paused or when fewer than one whole day has elapsed. At slower speed settings, the initial run can therefore stop the loop before it ever reaches the reschedule line. `GameController#index`, `get_time`, and `state` also call `GameState#update_time!` and reset the timestamp without running corresponding subsystem processing, potentially consuming elapsed time before the job sees it.

The job calls `Game.new(game_state: ...).advance_by_days`, but the source tree still defines top-level `Game` in both `app/models/game.rb` and `app/services/game_service.rb`; the actual loaded implementation needs boot/autoload verification. The service implementation processes settlements, manufacturing jobs, and free deployed craft, but does not call its `process_planets` helper or read `update_planets`. The job separately gives one randomly selected idle body a one-day TerraSim update on only 10% of successful job runs; this is not a coordinated tick of all bodies. The AI Manager runtime remains a separate, unwired concern (see the 2026-12-10 runtime-governor entry).

The active source audit is recorded in `docs/wiki/engineering/game_time_and_simulation_loop.md`. This confirms a background clock trigger, but not a reliable continuous simulation coordinator or the broader AI Manager-driven universe simulation. Keep the architecture open; no scheduler, clock, or simulation code was changed.

### 2026-12-10 — V2 bus-topology registration: historical completion vs current engine behavior

**What happened**: The current `TaskExecutionEngineV2` source contains `register_to_bus_from_effect` and `register_bus_routing_rules`, but the present handler does not appear to establish the complete behavior recorded in the July 1–2 Hub Bus Routing task. The current handler stores registrations in the hub's `operational_data['bus_routing_table']`, hardcodes registered port direction to `in`, does not invoke `register_bus_routing_rules`, and can skip ports with no recognized capacity while still returning success. A missing settlement also returns success. These observations create a potential regression or incomplete-integration risk for blueprint/task work that assumes functional bus registration and routing. They are source observations, not yet a reproduced test failure.

**What I already checked**:
- The June 24 LegacyPortAdapter task and July 1 blocker/synthesis records distinguish the adapter from the missing engine action. The adapter was implemented as a compatibility bridge for legacy port schemas; it was not itself the completed replacement bus system.
- The July 1 Hub Bus Routing task records completion on 2026-07-02: an engine action, a gas-separator task migration, six targeted specs, 19 examples with 0 failures, and a 13/13 Luna Rake result. Its handoff says the action called `register_bus_routing_rules`.
- Current remote `task_execution_engine_v2.rb` has both methods, but the current `register_to_bus_from_effect` body does not call the routing-rule method and records every registration with `direction: 'in'`.
- The current blueprint/mission-data work is in progress locally. No blueprint, operational-data, or mission JSON was changed or treated as reviewed in this check.

**What needs a second opinion**:
1. Compare the July 2 completion commit/task and its targeted specs with the current engine implementation. Determine whether this is a later regression, an incomplete original implementation, or a mismatch between the historical task's intended behavior and current design.
2. Trace the actual consumer of `bus_routing_table` and prove whether power, gas, and data are routed through it during a real operation. Registration metadata alone is not evidence of a functioning bus.
3. Reconcile the current handler's accepted port names/schema projections with the actual blueprint port definitions and task effects once the in-progress local blueprint work is stable. Identify which current mission/blueprint operations depend on this behavior.
4. Establish the smallest safe correction and test/Rake evidence required. Do not redesign the bus, reimplement LegacyPortAdapter, or migrate blueprint/task JSON without a separate approved task.

**Impact**: Blueprint and mission-task work may encode port names, directions, and hub connections that the current engine does not faithfully register or route. Resolve the contract before treating bus-dependent blueprint/task definitions as executable.

**Status**: OPEN — source-level discrepancy identified; historical implementation and current runtime behavior require independent reconciliation before implementation.

## Catalog image path containment — draft created 2026-12-11

The current Admin::CatalogController#catalog_image action still uses a lexical string-prefix check after joining the request path beneath JSON_DATA/images/catalog. This does not prove canonical real-path containment. A focused HIGH security draft now exists at tasks/backlog/drafts/visual-asset-generation-and-presentation/catalog-image-containment/2026-12-11-HIGH-SECURITY-CATALOG-IMAGE-REALPATH-CONTAINMENT.md. It is limited to strict real-path containment, regular-file validation, and isolated controller specs; it does not change routes, authentication, URL behavior, render selection, or asset manifests. The October A task was archived as superseded by this current-path draft. B (symlink regression coverage) and C (HTTP/authentication verification) remain in review/old-drafts and require separate review before their dependencies are updated or they are promoted. No implementation or dispatch is authorized.

## Catalog image containment — symlink follow-up drafted 2026-12-11

The reviewed October B task is now a focused draft at tasks/backlog/drafts/visual-asset-generation-and-presentation/catalog-image-containment/2026-12-11-HIGH-TEST-CATALOG-IMAGE-SYMLINK-CONTAINMENT.md. It depends on the new A real-path containment draft and is test-focused: outside-root symlink, dangling symlink, and valid file beneath a symlinked configured root. It must not reimplement A. The October B file is archived under review/superseded/. C (HTTP/authentication verification) remains in review/old-drafts pending review. No tests were run and no application code changed.

## Catalog image containment — HTTP verification draft 2026-12-11

The October C task has been rewritten as a current-path report-only draft at tasks/backlog/drafts/visual-asset-generation-and-presentation/catalog-image-containment/2026-12-11-HIGH-VERIFY-CATALOG-IMAGE-HTTP-BOUNDARY.md. It depends on A's implemented containment but is independent of B's extra symlink tests. It first checks /admin without credentials and stops immediately if authentication is absent; authenticated checks require a human-supplied shell environment cookie and must never retain cookie values or non-image response bodies. The October C file is archived under review/superseded/. No HTTP requests were made and no code was changed.

The October 16 catalog-image containment parent has been archived under tasks/review/superseded/. Its security finding is now represented by the current A/B/C drafts in tasks/backlog/drafts/visual-asset-generation-and-presentation/catalog-image-containment/. A is the core code fix, B is dependent symlink regression coverage, and C is authentication-first report-only HTTP verification after A. No implementation or HTTP verification has been performed.

## June 17 image-assets task review — 2026-12-11

The old design task mixed corporate logos, object renders, cycler components, terrain tiles, prompt templates, local asset inventory, and a future UI-integration gate. Durable direction is already captured in docs/wiki/ui/06_catalog_blueprint_and_visual_assets.md: blueprint-driven generation, RH-400 comprehensive visual reference, coordinated representations, and the separation of catalog/blueprint/instance state. Later owner direction supersedes the old gate that UI design must wait for minimum asset coverage: the RH-400 prototype sample leads and drives Catalog/Blueprint UI design, while actual visual generation waits for completed blueprints and relevant StarSim data. The old document is preserved as a reference under tasks/backlog/drafts/visual-asset-generation-and-presentation/references/; its specific style rules, cycler ratios/scale, asset statuses, logo inventory, and prompt templates are historical proposals, not canonical decisions. No images were generated and no local assets were touched.

## Generic terrain-improvement sprite task review — 2026-12-11

The July 13 proposal is unfinished visual/UI work and has been moved into tasks/backlog/drafts/visual-asset-generation-and-presentation/references/ as a reference-only candidate. Its generic improvement inventory, tile sizing/stacking, Layer 3.5, faction tinting, asset paths, and terrain_data.improvements schema are not approved current contracts. The current Celestial Body View wiki assigns initial terrain/geographic preparation to Map Studio and presentation to the view; any future overlays must reflect authoritative structure/facility/unit data rather than create a parallel gameplay model. The visual asset workstream remains paused pending completed blueprints and relevant StarSim data. No code or images were changed.

## July 19 Icon Bible task review — 2026-12-11

The Icon Bible is unfinished visual-language proposal material and has been moved into tasks/backlog/drafts/visual-asset-generation-and-presentation/references/ as reference-only. Its exact color/shape semantics, lighting, material library, tech-level appearances, manufacturing-origin treatments, animation/damage rules, complexity levels, and prompt templates are not owner-approved current standards. The companion July global Asset Registry spec was superseded by the narrower blueprint/operational-data/visual-definition architecture. No new Icon Bible task or asset generation is created now; the visual workstream remains paused pending completed blueprints and relevant StarSim data, with the RH-400 prototype sample leading Catalog/Blueprint UI design.

## July 19 unit-sprite generation task review — 2026-12-11

The old task has been moved into tasks/backlog/drafts/visual-asset-generation-and-presentation/references/ as a historical proposal. Its fixed 16-sprite mapping, 256px outputs, direct replacement of sprite_00–sprite_15, and dependency on the superseded Icon Bible/Asset Registry are not current. The current surface direction is B3's manifest keyed by unit identity; the existing legacy sprites remain placeholders and must not be re-cropped or enabled as production assets. Actual sprite generation waits for completed blueprints, operational data, relevant StarSim inputs, and a ready manifest consumer. No images or code were changed.

## Review closeout — 2026-12-11 (asset-ui and design groups)

The targeted review groups are now cleared:

- tasks/review/tasks-that-were-in-active-needs-review/ — empty after portal consolidation disposition.
- tasks/review/asset-ui/ — empty after C2 duplicate cleanup and disposition of D1/D2/D3/C5, catalog index resolution, identity research, and C3b.
- tasks/review/design/ — empty except this README/holding-area note after task-by-task review.

**Current visual/UI workstream:** tasks/backlog/drafts/visual-asset-generation-and-presentation/ is the maintained planning area and is explicitly paused, not stale. Completed blueprints and relevant StarSim data come first; the RH-400 prototype sample leads Catalog/Blueprint UI design. Historical image/style/icon/sprite/terrain-overlay material is kept under references/ and is not a current specification. The nested catalog-image-containment A/B/C drafts address the separate catalog asset-serving security concern; they remain drafts only and have not been dispatched.

**Important unresolved findings:**
- Catalog image serving still uses a lexical path-prefix check; the new A draft proposes strict real-path containment. B adds symlink coverage after A; C is authentication-first HTTP reporting after A. No HTTP requests or code changes were made.
- AssetRegistry's current Rails service/catalog call path conflicts with B1's development-time-only boundary; D1 is deferred.
- The I-beam Component contract is present at the service level, but the generic blueprint-to-asset lookup is missing at the controller/view boundary; D2 is deferred and the C4 task history is ambiguous.
- SurfaceView still uses placeholder legacy sprites and does not consume the B3 manifest; C5/D3 remain deferred.
- Catalog index image resolution remains blocked on identity mapping, runtime metadata, canonical representation selection, and safe serving.

Other design outcomes and open questions are recorded in the corresponding wiki pages and review/deferred-cleanup or review/superseded archives. No application code, RSpec suite, JSON, blueprints, operational data, or generated image assets were changed in this review. No task was promoted to backlog/current or dispatched.

The separate tasks/review/old-drafts/ archive was not broadly scanned as part of this targeted pass.

### 2026-11-30 — GalaxyGame StarSim task snapshot is stale

**What happened**: The GalaxyGame project status snapshot is dated 2026-11-28 and reports one file in `tasks/backlog/current/`, listing only the portal wiki-consolidation task. The StarSim SPEC-02 task now also exists in `tasks/backlog/current/` with YAML `status: backlog`. The 2026-12-01 commit `4c25be2` records its reviewer GO / human landing policy and says the status row was fixed, but the top-level Current Snapshot still has the older date and count.

**What I already checked**: Fetched `projects/galaxyGame/status.md`, `projects/galaxyGame/tasks/backlog/current/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-02-TEMPLATE-PATH.md`, and the latest agent-tasks commit history. SPEC-02 remains in backlog, not active. Its dispatch readiness checklist is still unchecked; the documented decision authorizes committing the intentional failing-by-design contract examples after reviewer GO and explicit commit authorization, not dispatching the task or fixing the generator. SPEC-03 remains a draft blocked by SPEC-02.

**What needs a second opinion**: Reconcile the complete current GalaxyGame task tree (active, backlog/current, drafts, completed, superseded, and untracked/paused items) against the top-level status snapshot. Update the snapshot counts and list only after verifying the actual tree; do not infer counts from commit messages or move tasks as part of this review.

**Status**: OPEN — tracking-only discrepancy. No StarSim application code or wiki design intent changed.

**Addendum 2026-11-27**: Corrections and new owner direction from the 2026-11-24 to 2026-11-27 web review sessions. (1) Superseded: "not enough ports for both" and "gas_handling_policy applies only to advanced craft, not the Mk1" were owner recollections that the owner's local draft files do not support (REPORTED, Tracy, 2026-11-24: "may have misremembered"). The wiki was reworded in galaxyGame `0b6ac3b` (VERIFIED on origin/main, 2026-11-27); the statements under "Owner decisions now in the wiki" and item 3 above no longer stand. (2) The harvester fits and other HLT data files are local concept data, not in the repo, and still evolving (REPORTED, Tracy). From the owner's attached copies (VERIFIED 2026-11-24/25, not re-checkable in the repo): the Venus fit lists two co2_splitter, six solar_array and no gas separator; the Titan fit lists three gas_separator and no splitter; a gas_handling_policy block appears in every HLT variant file (empty in base, cargo, lunar and landing). Whether one Mk1 fit can carry both splitters and separators is OPEN: the Venus fit as drafted fills all 10 internal module ports if the solar arrays count as internal (inference; the Mk1 blueprint has 3 external module ports). (3) Mission direction (REPORTED, Tracy, 2026-11-25 to 2026-11-27): the Mk1 is built on Earth, sent to Venus carrying extra methane (in the multi-purpose tanks, transferred before harvesting starts), makes LOX at Venus with more processing en route, lands on Luna, then runs an automated Luna-Venus loop; it does not return to Earth; Luna later makes methane and LOX; the Mk1 runs this loop even if it must be redesigned; a Titan harvester is assumed impractical because of boil-off; a Mars harvester for early stations is undecided; design principle: simplified realism, real values first. (4) Local data problems found, all OPEN, nothing changed (VERIFIED from the owner's attachments): invalid // comments in the Mk1 multi-purpose tank blueprint; raptor_engine still in four fits (renamed methane_engine); id mismatches between fits and blueprints (for example lox_tank and methane_tank against lox_storage_tank_mk1 and methane_storage_tank_mk1); the co2_splitter operational output (106.7 O2 and 93.3 CO per 200 kg/hr CO2) does not match 2CO2 giving 2CO plus O2 (about 72.7 and 127.3 by mass); fits labelled template v2.1 against a current v1.8; Mk1 hull compatible lists omit the harvester, splitter and solar families; solar figures above physical limits (solar_panel 500 kW, compact_solar_panel 150 kW, solar_panel_array 10 kW against its own 2.5 kW peak); LOX Mk1 tank volume 129 m3 against its 6 x 2.5 x 2.5 m size; tank capacities far below Starship scale (Block 2 is about 1,170 t LOX and 330 t methane per Wikipedia); Mk2 and Mk3 tank blueprints lack the storage_properties block (requires_cooling) that the wiki boil-off rule depends on; boil_off_enforcement_phase fields in the Venus and Titan fits, which the owner says were agent-invented and should go. (5) Wiki items for the owner: pre_player_era_logistics_architecture.md (unchanged since 2026-11-24) still lists the Mk2 build site as L1 Shipyard and the Mk3 as L1 Shipyard / Mars Orbit, while the owner says a build site is a default not a rule, the Mk2 and Mk3 are most likely Earth-built, and a new, not yet designed craft without atmospheric landing would haul Luna material to L1 and LEO (REPORTED, Tracy, 2026-11-26); and propulsion_and_heavy_tug_economy.md (galaxyGame `21da6ec`, 2026-11-25) says the Mk1 is not efficient for long-haul bulk gas and points long hauls to a tanker with a cycler, which needs reconciling with the owner's statement that the Mk1 runs the Luna-Venus loop (REPORTED, Tracy, 2026-11-27).

**Superseded-note 2026-12-01 (Claude, planning session)**: Addendum 2026-11-27 above predates the owner direction recorded in "2026-11-28 — HLT class progression…". Where they differ, the 11-28 entry governs.
- **Item (3), Mission direction — partly superseded (REPORTED, Tracy, 2026-11-28).** The Mk1 is now the early operational logistics and tanker/supply craft, not the Venus harvester that then runs a Luna–Venus loop. Venus harvesting is Mk2's role and Titan harvesting is Mk3's, so "a Titan harvester is assumed impractical" no longer stands. The HLT Prototype is the technology demonstrator, with a likely Luna landing. The 11-25 to 11-27 statements stay in this file as history only.
- **Item (5), wiki items — status unknown.** The 11-28 entry does not address the Mk2/Mk3 build-site wording or the Mk1 long-haul wording. They are not rechecked against the current wiki (not verified in this session).
- **Items (1), (2), (4) — unchanged.** One addition to (4): `raptor_engine` is deprecated and is to be replaced by `methane_engine` (REPORTED, Tracy, 2026-12-01). No data files have been changed.
- **Status**: OPEN. Nothing here changes any file or design.

### 2026-12-28 — `fix/factory-before-build` merge follow-ups and review carry-forward

**What happened**: Tracy reports that `fix/factory-before-build` was merged into `develop` at `5a0d04b6`. The final read-only review at that commit returned **GO**. The transit dynamic-path coverage gap (F-03) was closed by asserting positive `transit_days` and that `arrival_date` equals the launch date plus the transit duration. The focused `transit_engine_spec.rb` result was reported as 53 examples, 0 failures. The reported full-suite result of 5,065 examples, 0 failures, 55 pending predates the two final transit-spec-only commits and was not rerun by the reviewer.

**Open follow-ups accepted by Tracy**:
- **F-01 — Volatile release accounting**: the volatile-release path updates atmospheric composition/percentages without consistently reconciling gas mass inventory and total atmospheric mass. Review and correct the mass-conservation/accounting contract; do not treat the focused passing Game spec as architectural/accounting validation.
- **F-02 — Sabatier pricing regression coverage**: three Sabatier pricing assertions were removed without replacement coverage. Restore appropriate coverage for the established local-production/landed-input-cost behavior. Keep this as a follow-up, not a merge blocker.
- **Transit fallback fixture coverage**: the seeded `EARTH-01` and `VENUS-01` records used by `spec/services/mission/transit_engine_spec.rb` take the transit fallback path. The passing dynamic-path example uses dedicated synthetic test bodies; the seeded-body fallback behavior remains an explicit follow-up to understand and cover. Do not silently rewrite the seeds or weaken the fallback contract.

**Remaining optional review findings** (low priority; not GO blockers):
- The robot unit lookup spec no longer demonstrates actual data-file discovery; restore a meaningful discovery-path assertion if that behavior remains part of the contract.
- The terrain spec no longer demonstrates the public asset-mount/path contract; add coverage only after confirming the intended public asset path.
- The oldest-first shipyard test should prove ordering independently of insertion order, rather than relying on records being created in the expected order. The implementation uses `created_at` and `id` ordering.

**Addendum 2026-12-30 — public asset-path spec follow-up reconciled:** The optional terrain-spec finding above is now captured in the existing `tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-06-HIGH-BUG-FIX-TERRAIN-BIOME-ASSET-PATH-CONTRACT.md` task. Its scope requires confirming the intended public path/mount first, then adding a meaningful focused test; it does not revive the stale `public/assets` assumption. Do not create or review a separate task for this item. The other optional findings and merge follow-ups in this entry remain open.
- The Rails test guard should explicitly establish `Rails.env.test?` if the guard is intended to be test-environment-only.

**Already-known context from the first review prompt / prior project decisions** (carry forward as context, not new findings):
- NPC logistics contracts are intentionally direct; do not broaden this cleanup into a generalized NPC-to-NPC market/contract redesign.
- Life-support water and oxygen consumption values were deliberately tuned to ISS reference figures; do not reopen those values as incidental RSpec cleanup.
- Shipyard scheduling is intended to select the oldest project first; the current implementation orders by `created_at`, then `id`.
- The Sabatier/local-production pricing concern predates this branch review (recorded in the 2026-12-11 economy direction): eligibility must account for the complete supply and production chain, including the landed cost of imported feedstocks. The optional material-level `pricing.lunar_production.available` and `facility_required` flags are not canonical.

**Separate repository security follow-up**: GitHub's default branch has **5 Dependabot alerts (3 high, 2 low)**, as reported by Tracy. Review and triage these separately; they are not part of the RSpec branch's GO disposition.

**What I already checked**: Read this file before editing and checked for an existing `fix/factory-before-build` dated entry. No matching dated entry existed. The existing RSpec-remainder entry already records the volatile-phase mass-conservation concern and the historical Sabatier pricing context; this entry links those concerns to the accepted F-01/F-02 follow-ups rather than replacing or editing the older entry. The existing file also records the older TransitEngine fallback diagnosis; this new note is limited to the seeded `EARTH-01`/`VENUS-01` fixtures taking that fallback in the current spec.

**What needs a second opinion**: Track F-01, F-02, the seeded-body transit fallback, the optional spec-contract gaps, and the five default-branch Dependabot alerts as separate follow-ups. Preserve the accepted GO and do not reopen F-03, expand this into architecture redesign, or treat the full-suite result predating the final spec commits as a post-merge full-suite run.

**Status**: OPEN — merge accepted; F-01 and F-02 are owner-accepted follow-ups; remaining optional findings and the seeded-body fallback require separate triage; Dependabot alerts require security review.


**Additional already-known open follow-ups from the first review prompt** (reported in the original prompt; not independently re-verified in this update):
- `calculate_maintenance_drain` appears to unpack its returned hash incorrectly; verify the expected shape and its consumers.
- Insurer settings appear to have no persistence/storage, and the `solvency_ratio` query appears broken; trace the intended settings source and query contract.
- `system_builder_service.rb` appears to read some planet-data keys only as symbols; verify behavior against the actual data key types and preserve the established data contract.
- Older life-support constants may still have active readers; trace all readers before removing or treating those constants as obsolete.

**Items intentionally not repeated**:
- The concern that dynamic transit math is incorrect and gets bypassed by the fallback is already recorded in the 2026-12-11 TransitEngine entry above, including the orbital-key normalization/fallback diagnosis and the Hohmann transfer-time formula check.
- The concern that specs depend on local, uncommitted `data/` files is already represented by the 2026-12-26 data-file entry above, including the work-machine-only `unit_lookup_service_spec.rb` result and the explicit note that `data/` is not in Git. Keep that existing record as the tracking location; do not duplicate it here.

**Addendum 2026-12-31 — task crosswalk and current-source recheck:**
- **F-03 dynamic transit coverage:** The reported merge commit `5a0d04b6d84d17826655886c60cbaad509d05a40` exists. Its checked-in diff changes only `transit_engine_spec.rb`, replacing a generic Hash assertion with `transit_days > 0` and `arrival_date == launch_date + transit_days`. This verifies the focused assertion change and the recorded closure of F-03. The 53-example focused pass remains owner-reported; no new test run was performed here.
- **F-01 volatile-release mass accounting:** This remains the same open architectural/accounting concern already tracked in the December 24 RSpec remainder entry. Do not create a duplicate task from this merge note.
- **F-02 Sabatier pricing coverage:** The existing `tasks/backlog/drafts/market-local-production/2026-12-11-MEDIUM-REFACTOR-MARKET-LOCAL-PRODUCTION-CAPABILITY.md` is the relevant bounded draft. It explicitly covers reconciling `NpcPriceCalculator`, moving misplaced material-schema assertions out of the Sabatier operation spec, and testing public pricing behavior for local and imported feedstocks. The draft README says it is not dispatch authorization. Do not create a second Sabatier pricing task.
- **Terrain spec contract:** Already reconciled into the existing terrain/biome asset-path draft; do not duplicate it.
- **Seeded-body transit fallback:** This remains separate from the completed topology-containment task and from F-03's synthetic dynamic-path assertion. No distinct current draft surfaced in the targeted search; keep it open for evidence/review rather than assuming it is covered.
- **Robot lookup assertion:** The December 12 JSON/HLT drafts concern deployment-path and robot-runtime behavior; they do not by themselves restore the optional unit-lookup spec's actual data-file-discovery assertion. Keep the distinction.
- **Maintenance drain:** Re-read the current `LunaOperationsSimulationService#calculate_maintenance_drain` on `develop`. Its `daily_per_panel` Hash is iterated as `|(resource, amount), _|`, which destructures the key rather than the key/value pair; `amount` is therefore nil for the string keys and the subsequent addition can raise the reported `TypeError`. This is a verified current-source defect, but no matching implementation draft was found. Keep it as a separate review candidate; do not create or dispatch a task from this pass.
- **Other carry-forwards:** The targeted current-source search did not surface `solvency_ratio` or a `defined?(RSpec)` guard. The insurer-settings, `SystemBuilderService` key-type, life-support-constant reader, shipyard-ordering, and Dependabot items remain reported/optional and have not been independently resolved by this pass.

The merge remains accepted. F-01, F-02 (through its existing draft), seeded-body fallback, maintenance drain, and the remaining optional/security items are not merge blockers and remain separate follow-ups. No code, tests, branch, task status, or dispatch was changed.

**Addendum 2027-01-01 — maintenance and follow-up inventory recheck:** GalaxyGame `develop` still contains the `calculate_maintenance_drain` implementation at service blob `d2e664845e03cba04b400c05c1a7c8d5f1e0c576`. Its Hash iteration block destructures each string key as `(resource, amount)`, leaving `amount` nil, then adds that nil value to the accumulator. The method is called during the simulation tick; when a settlement has at least one `solar_panel`, this path can raise rather than produce the intended maintenance drain. The current `luna_operations_simulation_service_spec.rb` does not contain a direct `calculate_maintenance_drain` example. This remains a verified, small, independent fix candidate, but no matching implementation draft was found in the targeted task search. Preserve it in review; do not create or dispatch a task from this pass.

The F-02 Sabatier/local-production pricing follow-up remains covered by the existing `market-local-production/2026-12-11-MEDIUM-REFACTOR-MARKET-LOCAL-PRODUCTION-CAPABILITY.md` draft. It is still draft-only and already owns the relevant public pricing, landed-feedstock-cost, and Sabatier spec-boundary work; do not duplicate it. The seeded-body transit fallback remains distinct from the completed synthetic dynamic-path assertion, and no separate current draft surfaced in the targeted search. The terrain-path follow-up remains in the existing terrain/biome task.

No source code, tests, task status, mission data, or branches were changed.

### 2026-12-11 — Claude review questions: canonical inventory-to-active-unit deployment path and HLT demonstrator readiness

**What happened**: The inventory/active-unit lifecycle is now documented in GalaxyGame's engineering wiki. The owner-confirmed contract is: a robot or battery pack exists as an inventory item until deployment/installation; that inventory quantity is consumed; a separate active unit record is created and attached to its host/location. Source inspection found several competing or incomplete code paths, and the existing `missions_v2:demonstrator` Rake appears unable to execute its intended task flow as currently written. A dated findings summary is available at `projects/galaxyGame/summaries/2026-12-11-REVIEW-INVENTORY-ACTIVE-UNIT-LIFECYCLE-AND-HLT-READINESS.md`.

**What I already checked**: The wiki page `docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md` records the owner-approved lifecycle and source-level observations. The strongest apparent implementation match is `TaskExecutionEngineV2#deploy_unit_from_effect` because it transactionally consumes settlement inventory and creates an active `BaseUnit`; however, it initializes operational data from blueprint physical properties, expects `unit_type` metadata, and its connection to the actual mission execution flow has not been proven. `FittingService` appears not to consume inventory. The demonstrator Rake seeds `hardware_type`, invokes the V2 engine with a mission ID despite its target-body/manifest constructor, then calls `execute_next_task`; its rescue can allow a completion message despite the exception. These are source-inspection findings, not runtime test results.

**What needs a second opinion — Claude review requested**:
1. **Trace the real execution path end to end.** Starting from the actual `missions_v2:demonstrator` Rake, identify the engine and methods that are really invoked, how tasks/effects are selected, and whether `deploy_unit_from_effect` is reachable in a normal mission run. Cite exact file paths and line ranges. Distinguish live code from dormant helpers and historical implementations.
2. **Identify the canonical inventory-to-active-unit service/path.** Compare `TaskExecutionEngineV2#deploy_unit_from_effect`, `UnitModuleAssemblyService.process_units`, `FittingService.fit!`, `Manufacturing::UnitDeployment.deploy_from_inventory`, and any other relevant path. Which one best implements the owner-approved contract? What is missing or unsafe in each? Do not choose based only on method names or isolated specs.
3. **Verify active-unit identity and runtime behavior.** Determine when a deployed robot is actually instantiated/persisted as `Units::Robot` versus `Units::BaseUnit`, whether STI is disabled or otherwise relevant, and what code dispatches robot behavior after deployment. Show whether the simulation loop invokes that behavior. Identify the minimum missing link between a deployed robot record and observable work (e.g. a demonstrator task), without proposing a broad runtime redesign.
4. **Resolve the demonstrator Rake blockers.** Verify the V2 constructor signature, available execution methods, task/effect contract, cargo metadata schema (`hardware_type` versus `unit_type`), and operational-data lookup. Determine the smallest set of changes needed for a Rake that actually deploys a robot from inventory, creates the correct active unit with unit operational data, assigns/executes one observable task, and reports success only after verifying the result.
5. **Check the evidence.** Locate existing focused specs and Rake/integration examples that demonstrate inventory decrement, active-unit creation, host association, operational-data initialization, and observable robot work. State exactly what each test proves and what remains untested. Do not report tests as passing unless they were run in the current review environment; distinguish source/spec inspection from executed verification.
6. **Reconcile the direct-creation exception.** Review `EscalationService.create_automated_harvester` and its March task history, which directly creates `Units::Robot` for Earth-delivered equipment. Does that represent a deliberate pre-installed/starting-world exception, or does it conflict with the now-confirmed inventory lifecycle? Identify the owner decision needed; do not silently change the design.
7. **Give a dependency-ordered, minimal readiness assessment.** What must be fixed first to make the HLT demonstrator Rake genuinely execute and prove the inventory-to-active-unit lifecycle? Separate hard blockers from follow-up improvements and unrelated defects. Do not expand scope into a global simulation-clock rewrite or general cleanup.

**Review boundaries**: Read-only review only. Do not edit application code, Rake files, specs, mission data, JSON/blueprints, templates, or wiki pages. Do not promote or dispatch tasks. The battery-unit draft and other existing tasks remain separate; recommend cross-links or a narrowly scoped follow-up only if evidence shows one is necessary. The owner will decide implementation and task dispatch after this review.

**Expected output**: A concise Claude findings report with file/line evidence, an execution-path trace, a clear distinction between verified behavior and assumptions, the smallest dependency-ordered blocker list, and explicit owner decisions. Update this entry only after the review is complete.

**Status**: OPEN — awaiting Claude's independent read-only review.

**Addendum 2026-12-31 — independent lifecycle review:** The current source recheck and findings report are now recorded in `summaries/2026-12-11-REVIEW-INVENTORY-ACTIVE-UNIT-LIFECYCLE-AND-HLT-READINESS.md` and `docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md`. The canonical inventory-item → active-unit → host/location → ongoing Manager/robot behavior path is still not established end to end.

Important correction to the earlier Manager integration wording: Inside the intended `AIManager::Manager` instance path, `StrategySelector#execute_via_task_engine` can call `TaskExecutionEngineV2.execute_resource_task` for resource acquisition/imports. However, no production Manager instance construction/caller was found, so this internal chain is dormant, not active production behavior. It does not call `run_next_task` or provide mission-plan/robot deployment behavior. `run_next_task` has no caller; `settle` still uses the legacy `execute_tasks` loop. The aggregate-results task remains current and undispatched.

The current demonstrator Rake now fails honestly (stderr + nonzero exit; zero-task runs rejected), but remains incompatible with the engine constructor and calls nonexistent `execute_next_task`. The actual HLT bootstrap Rake is still a scaffold. Unsupported V2 effects return false; however, `deploy_unit_from_effect` can report success when no settlement exists, expects inventory metadata `unit_type` while the demonstrator seeds `hardware_type`, and can create a minimal BaseUnit after blueprint lookup failure. The main deployment paths create `Units::BaseUnit` while STI is disabled; `Units::Robot#execute_current_task` has no caller and the simulation loop does not run a robot task queue.

Frozen `/docs` review did not establish a confirmed owner exception for `EscalationService.create_automated_harvester` to bypass inventory: the old resupply architecture defines Earth as supplier of last resort and the mission JSON as a seed pattern, while the task overview still records the water-escalation task as pending precursor-architecture review. The code comment “Earth-delivered for MVP” is not an owner decision. Keep the exception open. **Status remains OPEN; read-only review only.** No application code, operational JSON, mission data, or task dispatch was performed.

### 2026-12-12 — Claude response: inventory-to-active-unit lifecycle and HLT demonstrator readiness

**Status**: ANSWERED (read-only review complete; no code, Rake, specs, JSON or templates changed; no tests run). Owner decisions pending (see below).

**Evidence labels:** VERIFIED = read in `galaxygame` clone at commit e340824. CALCULATED = reasoned from Ruby/Rails behavior, not run. PROPOSED = recommendation.

**Q1 Rake path (VERIFIED).** `lib/tasks/missions_v2_demonstrator.rake`:
- L45 builds `TaskExecutionEngineV2.new(mission_id)` before Earth/Luna/settlement exist (L52-109); the engine resolves its settlement at construction (engine L18), so it cannot see the Rake's settlement.
- No manifest/phases are passed, so no mission tasks load.
- L215 calls `execute_next_task`, which exists only in V1 (`task_execution_engine.rb:62`). NoMethodError is rescued at L218; output still reads "Executed 0 tasks" and "Mission Complete!".
- L146-166 create `Units::BaseUnit` straight from the manifest (no inventory, never `Units::Robot`).
- L176-181 store cargo with `metadata['hardware_type']`; V2 reads `metadata['unit_type']` (engine L395).
- L192-198 copy cargo to the settlement by name only; metadata is dropped.

**Q2 Deploy paths (VERIFIED).** Five, not four. Additional: `Craft::Transport::HeavyLander.deploy_units` (`heavy_lander.rb:28-72`). It is the only path that decrements inventory in a transaction, uses `UnitLookupService` data, and creates `Units::Robot`. Defects: matches items by `where(name: unit_type)` (so the `'CAR-%'` call at L115 cannot match); L65 `assign_task(:deploy_from_craft, location:)` vs `Robot#assign_task(task)` (robot.rb:30) is an arity mismatch (CALCULATED: ArgumentError); no caller of `handle_deploy_effect` and no spec found. `deploy_unit_from_effect` (engine L368-439) consumes correctly but builds from blueprint `physical_properties`; `BaseUnit#load_unit_info` only merges lookup data when `operational_data` is blank (base_unit.rb:451), which it never is here. `Manufacturing::UnitDeployment.deploy` references `UnitBlueprint`/`Unit` (likely dead); `deploy_from_inventory` has no callers.

**Q3 Robot dispatch (VERIFIED + CALCULATED).** `BaseUnit` disables STI (base_unit.rb:10), so records reload as `BaseUnit`. Live loop: `GameSimulationJob` L25 -> `Game#advance_by_days` (game.rb:42) -> `process_units` (L104) -> `BaseUnit#operate` (base_unit.rb:159, resource inputs/outputs only). `GameService` and `GameSimulation` do not tick units (resolves the earlier discrepancy). Nothing calls `Robot#execute_current_task`. Minimum link: real STI `type` or `becomes(Units::Robot)` in `process_units`, plus a robot tick (task + battery).

**Q4 Smallest honest Rake (PROPOSED).** Build settlement first, then engine for that body; deploy through one effect with lookup data and correct class; key cargo by `unit_type` and preserve metadata on transfer; add one robot-task action (or tick the robot from the Rake); exit non-zero on any failed effect (engine L362 currently returns true for unknown actions). See draft task `2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md`.

**Q5 Evidence.** `task_execution_engine_v2_spec.rb`: first 30 lines read show imports/resource tasks, no deploy examples (file not read in full). No spec references `missions_v2` or `demonstrator`. `HeavyLander.deploy_units` has only a factory. `robot_spec.rb` exists, not run.

**Q6 EscalationService (VERIFIED).** Direct `Units::Robot.create!` at L358 (HRV-400) and L380 (smelter, generic `unit_type: "robot"`, hand-built data). Owner decision needed. Recommendation: imports land in inventory and deploy via the canonical path; documented exception until then.

**Q7 Order.** Hard blockers: (1) choose canonical path, (2) operational data and class on deploy, (3) metadata contract and transfer, (4) robot dispatch plus tick, (5) battery contract (existing task), (6) Rake rewrite with failure propagation. Follow-ups: Escalation, retire `UnitDeployment`, `fit!` does not decrement, assembly spec fixture.

**Owner decisions:** (a) canonical path (recommend V2 `deploy_unit_from_effect`, fixed; retire or delegate `HeavyLander.deploy_units` and `UnitDeployment`); (b) STI column vs `becomes`; (c) Escalation exception yes/no.

**Data note:** `Units::Robot` validates top-level `mobility_type`. CAR-300 and SMR-500 data have it; RH-100 data still has it under `operational_properties` (data fix pending on the JSON side).

### 2026-12-13 — HLT Prototype missions_v2 bootstrap → AI Manager handoff

**Status**: OPEN — research complete; implementation not started  
**Branch baseline**: `upgrade/rails-8.2` (WIP; Gemfile `rails ~> 8.1.4`) + parallel `main` domain patterns  
**Summary file**: `agent-tasks` / artifacts — `2026-12-13-HLT-PROTOTYPE-MISSION-V2-BOOTSTRAP-CAPABILITY-REVIEW.md`  
**Scaffold Rake**: `missions_v2:hlt_prototype_bootstrap` (scaffold only; see annotated rake file)

#### Intent (owner)

Establish the HLT Prototype demonstrator as a **tracked craft path** from Cape Canaveral through sat release and Luna landing, seed settlement inventory, run **missions_v2 / TaskExecutionEngineV2** deploy tasks, then **hand control to AIManager::Manager** (`advance_time`) for unit dispatch and base-ops monitoring. Bootstrap Rake is a **test instrument** and must **exit** after handoff — it must not become the AI Manager’s permanent script.

#### Scope in

- Cape-origin craft create and cargo load  
- Simplified but logged flight spine (status/location)  
- GCC/comms sat as **separate** orbital craft  
- Inventory seed with `metadata['unit_type']`  
- Explicit V2 deploy tasks + fail-hard verification  
- Bounded Manager handoff (N × `advance_time`) then Rake exit  

#### Scope out

- Full Δv / high-fidelity burns  
- Operational HLT Mk1, robotic precursors, PSR ice mining  
- L1 / near-LEO depot construction  
- Venus (Mk2) / Titan (Mk3) harvesting  
- Claiming V2 is integrated into AI training  

#### EXISTS (code — do not re-invent)

| Piece | Notes |
|-------|--------|
| Cape seed | EARTH-01 + Cape Canaveral location + Spaceport settlement |
| `TaskExecutionEngineV2` | `new(target_body, manifest_hash_or_path)`; effects include `deploy_unit`, connect, set_state, … |
| Deploy inventory key | Prefer `metadata['unit_type']` (luna_mission pattern); do not rely on `hardware_type` alone |
| `AIManager::Manager` | `new(target_entity:, system_orchestrator: nil)`; **`advance_time`** is the handoff surface |
| Sat orbital deploy pieces | Factory + `deploy('orbital')` patterns (compose; no dedicated carrier-release service) |
| Reference Rake | `luna_mission:execute` — best structural reference |

#### BUILD-OUT / OPEN (blockers for honest complete path)

1. **Tracked craft lifecycle** — create only at Cape; documented states (`grounded_cape` → `in_transit` → `lunar_orbit` → `landing`/`landed`); never spawn already on Luna.  
2. **Manifest ↔ BP/OD lock** — every deployable cargo id resolves on disk; mass under payload where known.  
3. **Inventory transfer** — craft → Luna settlement with `unit_type` preserved.  
4. **Sat release composition** — remove from HLT cargo; create/deploy separate orbital craft.  
5. **Explicit tasks_v2 surface list** — prototype-only deploy/connect; abort on failed effect; post-verify units.  
6. **Settlement binding** — find/create **named** Luna settlement before V2; avoid relying on V2 temporary base alone.  
7. **Manager handoff contract** — bootstrap flag; N × `advance_time`; summary; Rake exit.  
8. **Residual (non-blocking for first Rake)** — inventory→Robot STI consistency; FittingService vs deploy_unit consume path; Game vs GameSimulation dual-class; full tank/propellant OD.

#### Acceptance criteria (when implementation is claimed done)

- [ ] HLT never created already on Luna  
- [ ] Sat exists as separate orbital craft after release  
- [ ] Deploy path uses inventory + `unit_type`; verification fails the Rake on miss  
- [ ] No false “Complete” when effects fail  
- [ ] Manager `advance_time` runs at least once after deploy  
- [ ] Rake exits; does not loop as the operating brain  

#### Related

- Inventory / active-unit lifecycle wiki + prior NEEDS_REVIEW (2026-12-11 addendum)  
- Phase 03 HLT Prototype out-of-scope (drafts README)  
- Owner-confirmed progression (precursors enable only; PSR at human arrival; Mk2 timing OPEN)

**Action**: Owner dispatches implementation only after JSON lock (manifest/tasks) and branch boot/seed verify on `upgrade/rails-8.2` (or chosen runtime). Prefer scaffold Rake with BUILD markers over silent partial success.

**Addendum 2026-12-13 — owner sequence correction**: The earlier wording above ("run missions_v2 / TaskExecutionEngineV2 deploy tasks, then hand control to AIManager::Manager") must not be read as a standalone V2 deployment pass before Manager takeover. Tracy clarified that after HLT landing and named-settlement initialization, the AI Manager takes operational responsibility for directing equipment deployment from settlement inventory and subsequent robot operations. The bootstrap Rake is finite setup/validation and exits. Whether Manager invokes or coordinates TaskExecutionEngineV2, what service bridges the path, and what production runtime continues Manager ticks remain open architecture questions. See the focused draft package at `tasks/backlog/drafts/03-hlt-prototype-launch/bootstrap-and-manager-handoff/README.md`. The Grok capability summary remains source-backed review input for the bootstrap mechanics, not authority to override this owner sequence.

**Addendum 2026-12-31 — current EngineV2/Manager wiring check:** Current `develop` now contains `TaskExecutionEngineV2#run_next_task` (the separate completed one-task-outcome slice), but no call site for that method was found. Inside the Manager's intended instance path, `advance_time` uses `StrategySelector`, whose `execute_via_task_engine` can call `TaskExecutionEngineV2.execute_resource_task` for resource acquisition/imports. However, no production `AIManager::Manager` instance construction/caller was found, so this internal chain is not active production behavior. It is not mission-plan execution or active-unit deployment. The engine's `settle` still calls the legacy `execute_tasks`, whose implementation simply iterates `@task_plan.each`, prints per-task success/failure, and does not return a truthful aggregate result or stop on first failure. The separate aggregate-results task is now promoted to `tasks/backlog/current/` and remains necessary; it is not the same as `run_next_task` and is not dispatched. The plan-executability checker is a later, separate draft. Thus the one-task primitive exists, but Manager-to-engine deployment ownership and the finite HLT bootstrap → named settlement → Manager handoff are **not integrated**. No code or task was changed by this review.

### 2026-12-23 — Claude open items, consolidated (replaces my addenda of 2026-12-13 (a), (b), (c), 2026-12-18, 2026-12-19, 2026-12-21 and 2026-12-22) (Claude review/planning)

Open items only. History, decisions and placed-file lists are in `summaries/` and git. Labels: VERIFIED / REPORTED / CALCULATED / ASSUMPTION / PROPOSED. Code items were read on `galaxy_game` `upgrade/rails-8.2` or `main`, never run; the owner states the engine will be updated to match the JSON. Remove each item when it is closed.

**Code (for the engine and the 2018 laptop)**
1. `TaskExecutionEngineV2#parameterize_task` replaces only `$target_body`, and only inside `steps`. Phase `parameters` never reach a task, so the `$placeholder` values in the generic tasks (`task_deploy_unit`, `_deploy_power_source`, `_deploy_radiator`, `_release_satellite`, `_install_module`, `_survey_area`, `_work_area`) are not substituted into effects, preconditions or completion criteria. Draft (investigation only, no implementation task): `tasks/backlog/drafts/missions-v2-profile-loading/2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md`, `tasks/backlog/drafts/missions-v2-profile-loading/2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md`.
2. `connect_units` also treats `port1`/`port2` as descriptive labels and picks `internal_unit_ports` for any unit that is not propulsion, rig or storage (`determine_port_category`), but the radiator and fission unit list only external ports (`internal: 0`), so that connection would find no port. Actions unknown to code: `release_satellite`, `connect_units` on a radiator `heat_rejection` port (PROPOSED), `install_module`, `survey_area`, `work_area`, and a `status_flag` precondition with `optional`. No code releases a satellite from a carrying craft. No task covers the new actions or external ports.
3. `luna_mission.rake` turns `tasks_v2/<name>.json` into `tasks/<name>_v2.json`, so `initial_hlt_landings_v2.json` (which writes `tasks_v2/<name>_v2.json`) would look for `<name>_v2_v2.json`. Partly covered: the profile loader draft above and `tasks/backlog/drafts/missions-v2-profile-loading/2026-12-10-HIGH-ARCHITECTURE-TASK-EXECUTION-ENGINE-V2-READINESS-AUDIT.md` (this rule is not named).
4. `mobility_type` reads only wheels and legs. `chassis_blueprint_id` is not read (satellites use a hard-coded `default_blueprint_id`). `UnitLookupService` had no `thermal` path when read at `24bc606` (status on the Rails 8 branch unknown).
5. The inventory-to-active-unit deploy path is still open (see the 2026-12-11 entry). Draft: `tasks/backlog/drafts/02-json-data-review/2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md`; related: `tasks/backlog/drafts/02-json-data-review/2026-12-11-MEDIUM-ROBOT-AND-CRAFT-BATTERY-UNIT-SUPPORT.md`.

**Mission and craft data**
6. The Luna precursor plan does not schedule `isru_deployment` or `gas_processing`, so tank deployment and shell printing never run. No task prepares tank-farm ground. `task_print_inflatable_tank_shells_v2` hard-codes "Surface Prep Unit LSPU". `deploy_lspu` is obsolete now that the RS-100 exists. The precursor needs a rework: robots and charging ports inherited from the demonstrator, two crafts, new storage options.
7. Early generic tasks hard-code units and counts (`task_deploy_car_robots`, `task_deploy_comms_equipment`, `task_deploy_robot_charging_port`, `task_deploy_puh_and_ppmu`, `task_deploy_solar_rig`). `phases/gcc_mining_v2.json` uses `earth_l1_orbit` and an old `manifest_ref` path. Continuous comms coverage needs an L1 relay or L1 stations. `templates/missions/v2/luna_precursor_mission_plan/` is an unreviewed second copy.
8. Five HLT variant data files (base, lunar, landing, cargo, landing_cargo) need a review. `landing_cargo` differs (methane engine, no navigation unit or power distribution unit, no flags or resources). Fuel-balance names `lunar_tank`, `landing_tank`, `main_tank` do not exist (owner confirmed). Several module ids have no files (base, lunar, landing and autonomous control modules, lunar surface system, landing gear system, cargo management system). Hull blueprint empty mass 163,000 kg against 85,000 kg in the early record is undecided.
9. `navigation_unit` is not in the HLT Prototype fit and the live hull was not checked. The navigation computer L1 data id (`navigation_computer_l1_v1_data`) may not match its blueprint id (not confirmed). Whether probes should keep the 5 kW `long_range_comms_unit_mk2` or use a smaller class is open. Likewise the probes, the Mk2 to Mk5 satellites and the thruster expansion rig now use the large `basic_ion_thruster_mk2` (300 kg, 50 kW) and `fuel_tank_s_mk2` (1,000 L, not xenon); whether any should use the small Mk1 units is open, and `basic_ion_thruster_mk2_data.json` still uses the craft template, not the unit template.
10. `check_json.py` does not scan `missions_v2`; `check_mission_v2.py` (owner's home folder) checks the demonstrator plan's files, manifest ids, task refs, placeholders and fit ids (0 errors, 2026-12-23) but no other plan. Neither catches the `_DRAFT_bp.json` form (live `generic_satellite_mk3/4/5_DRAFT_bp.json`). Stray `car_300_deployment_robot_mk1_bp.json.bak.2026-12-11` in live blueprints.

**Status not verified against live data (check each, then remove or keep)**
11. From 2026-12-13: harvester waste heat 822 kW against 1,470 kW; Titan harvester `policy_mode`; harvester fits using plain `lox_tank`/`methane_tank`; Mk3 hull without cooling ports; Mk2 variants still using the old `solar_panel`/`compact_solar_panel`; `compact_solar_panel_mk1` volume and empty URLs; `solar_expansion_frame_mk1` value and compatibility; the three inflatable tank blueprints (`inflatable_cryo_tank_bp.json` invalid JSON and -196 C minimum, `inflatable_pressure_tank_bp.json` 667 kg/m3, `inflatable_gas_storage_bp.json` mixed fuel and oxidizer); wiki `pre_player_era_logistics_pipeline.md` L91 (Earth-Venus 584 h against about 146 days).
12. From 2026-12-18 and 2026-12-19: hub Mk1 versus Mk2 relationship; charging port id spelled three ways; 27 blueprints with no data file; `solar_panel` blueprint (500 kW from 35 m2, broken data path); `advanced_computer` materials and power; `gpu_coprocessor_rig` with no files and a 1,000 GCC/hr rate with no basis; stabilization fit unsized and `wormhole_stabilizer*`/`advanced_sensor` with no files; `radiator_array` listed as a unit though it is a module; `basic_sensor`/`advanced_sensor` unit-versus-module; `hlt_prototype_demonstration_profile_v2.json` `payload_capacity_kg` 800 and `craft_id` unchecked; radiator panel leftovers (`item_produced.id`, empty dimensions and cost).
13. Owner decisions from the 2026-12-12 addendum, (a) deploy path, (b) robot dispatch, (c) EscalationService, (d) Prototype flight profile; staging hub BOM asking for 50 `power_controller` units (module or unit). Draft for (a)-(c): `tasks/backlog/drafts/02-json-data-review/2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md`.

**Design and numbers (owner)**
14. Optional solar frame (passive, needs no data file) and panels: is installing the frame a robot task? Does the Prototype keep `hull_solar_band_mk1`? Prototype hull dimensions are not in the data.
15. Sizes for the pad, roads, tank-farm pad and lava-tube floor are open; only the 15 m disc x 25 mm landing pad is provisional (timing of HLT Mk1 launch undecided; resupply about every 6 months is the owner intent).
16. Robots in transit: confirmed for Luna (launch charged, stowed unpowered). Destinations further away probably need powered or trickle-charged robots; not designed.
17. Mk2 Venus harvester needs 20 battery packs but the hull has 8 unit ports; no cryocooler-class radiator sizing for Mk2 (about 1,700 to 3,500 m2, CALCULATED); liquefaction power per kg is unsourced; lunar-night keep-alive undecided.
18. Design idea (owner, 2026-12-19): the AI manager needs a "what is this fit for" tag or capability data on each chassis and fit; not scoped.

**Status**: OPEN. Items 1-5 await the code owner; 6-10 and 14-18 the owner; 11-13 need a check against the live data first.


**Addendum 2026-12-31 — Precursor Landing 1 mission boundary cross-check (read-only)**: Re-read GalaxyGame `galaxy_game/data/json-data/missions_v2/guides/luna_settlement_establishment.md`, `galaxy_game/data/json-data/missions_v2/profiles/precursor_mission_profile_v1.json`, and the current mission-intent/wiki references. The guide is explicit that Precursor Landing 1 establishes initial surface, power/comms, regolith handling, TEU/PVE, gas separation and storage/buffering; Precursor Landing 2 handles lava-tube/habitat preparation; the First Human Mission starts PSR ice mining. The guide also identifies three current package conflicts: Landing 1 includes `habitat_module_deployment` (belongs to Landing 2 unless a specific early external habitat is deliberately confirmed); Landing 2 includes `water_extraction_setup` / `psr_ice_mining_v2` (must not execute before the First Human Mission); and Landing 1's `tank_farm_infrastructure` uses a broad `gas_processing_v2` reference whose actual effects must be checked.

The tracked `precursor_mission_profile_v1.json` is an older combined profile with a concurrent Venus skimmer launch/arrival and early N₂/CO₂ delivery gates. The current guide explicitly treats it and `luna_base_profile_v2` as a shared legacy compatibility/validation path, not as two independent current missions or authority for the split sequence. Do not use that profile as the Landing 1 implementation target without a current package/manifest reconciliation. The current guide reports a Landing 1 manifest filename mismatch and content mismatch, but this read did not establish the exact corrected profile/plan/manifest filenames or inspect their complete live contents.

**Review disposition:** keep this as an unresolved mission-data/package reconciliation item, separate from the HLT Prototype demonstration. Before proposing code changes, identify the exact Landing 1 profile → plan → phases → task definitions → manifest references in the current checkout; verify the task effects and manifest content against the guide; then isolate any actual runtime/API defects from stale data. No task was promoted or dispatched, and no GalaxyGame files were changed.
**Addendum 2026-12-31 — tracked Missions V2 directory inventory**: Inspected the GitHub `main` directory contents directly, not just code-search matches. In the tracked `galaxy_game/data/json-data/missions_v2/profiles/` directory, the only file is `precursor_mission_profile_v1.json`; the tracked `missions_v2/tasks/` directory contains only `task_titan_harvest_arrival_v2.json` and `task_venus_harvest_arrival_v2.json`. There are no separate tracked Landing 1, Landing 2, or First Human Mission profile JSONs in that directory snapshot, and no task definitions for the guide's Landing 1-specific phase references there. This materially conflicts with the wiki's inventory table, which says the split mission profiles/plans/manifests and shared phases are present, and with the guide's statement that the split sequence is authoritative.

The exact plan/manifest/phase files may live in a different tracked directory or in local ignored operational data; neither possibility is established by this directory listing. The earlier `precursor_mission_profile_v1.json` is demonstrably a combined legacy profile and cannot stand in for a Landing 1 profile. The profile's absent `manifest` reference remains a confirmed issue in that legacy file, but it is not yet evidence about a separate Landing 1 profile.

**Disposition:** do not create or repair Landing 1 mission JSON from this partial public snapshot. Next evidence step is to inspect the actual GalaxyGame working checkout, including ignored/local mission JSON and its current branch/status, then map every discovered profile/plan/phase/task/manifest reference. If the split packages are absent locally too, return to owner/wiki reconciliation before inventing replacement package files. If they exist locally, compare those exact files to the guide and tracked wiki. No local checkout was available in this read-only GitHub pass; no application data or code was changed.

**Addendum 2026-12-31 — `manifest_ref` consumer cross-check:** A targeted search of current GalaxyGame `develop` returned no `manifest_ref` consumers under either `galaxy_game/app` or `galaxy_game/lib`. The P1/P2 manifest JSON files available in the Library contain self-referential `manifest_ref` values, but this does not establish a runtime consumer. The later handoff's report that the Luna precursor plan points at a DRAFT manifest in an old folder remains a local-data finding, not independently inspectable from the current Library/repository snapshot. Keep the package reconciliation open: locate the exact current profile/plan/phase/manifest files and decide the intended reference contract before adding code or editing mission data. The LTR-100/200 mismatch in the P2 draft manifest is tracked separately in the LTR review entry.

### 2026-11-28 — HLT class progression, mission fits, and depot contribution (Claude review)
**Owner intent / design direction (Tracy, 2026-11-28)**: The HLT Prototype is an experimental technology demonstrator, broadly analogous to early reusable launch-vehicle test articles. Its likely demonstration is a Luna landing, with limited early cargo as a secondary benefit; it is not an operational Mk generation or a production harvesting fit. The numbered HLT Mk versions are platform classes / technology generations, while the fit is the selected application. A fit configures harvesting equipment, processing, storage tanks, cargo, propulsion/refueling arrangements, and mission-specific systems. Marks are not exclusive destination labels.

**Agreed HLT family roles**:
- **HLT Prototype** — test vehicle to validate the platform, landing/recovery/reuse, and cargo handling; likely demonstrates lunar landing and may deliver limited early cargo. Whether it already has a separate blueprint is not established here.
- **HLT Mk1** — early operational logistics and dedicated tanker/supply craft; establishes and supports the initial depot network. It remains useful for suitable local logistics after later generations appear.
- **HLT Mk2** — platform generation intended to make Venus harvesting economical and capable; its fit can be changed for compatible work, including Titan, when technically and economically appropriate. Its initial Earth-built Venus deployment may use spare capacity in otherwise mostly empty multi-use tanks to carry **methane cargo to the LEO Depot**, transfer that cargo into depot storage, then receive **Luna-supplied LOX** through the depot network before departing. This methane is depot cargo, not Mk2's own LEO-loaded mission fuel.
- **HLT Mk3** — later platform generation intended to make Titan harvesting economical and capable; its fit can also be configured for Venus or other compatible work. Titan's primary resource objective is **nitrogen**; methane is a valuable secondary resource. The Titan craft requires LOX, intended to be supplied from Luna. Mk3 deployments can similarly deliver surplus methane to LEO in spare multi-use tank capacity when useful, unless Luna's methane production is already sufficient.

**Fuel and depot context**:
- The HLT is built and initially fueled on Earth. LEO resupply is an opportunity to maximize otherwise unused tank capacity and contribute supplies to the depot network; it is not the assumption that the craft arrives at LEO empty or obtains its entire mission fuel there.
- The early Mk1 tanker role remains necessary to establish and maintain the depot supply network. Mk2/Mk3 methane deliveries supplement, rather than replace, Mk1 tanker operations.
- Luna is intended to produce LOX from PSR water-ice resources. Luna can also produce methane using imported CO₂ and hydrogen derived from lunar water ice. Earth remains a fallback source for methane / CO₂ imports while lunar production scales. Titan can supplement Luna's methane supply, but Titan's strategic economic case is primarily nitrogen.
- Venus Mk2 harvesting can produce LOX from atmospheric CO₂ processing but still requires methane. Titan Mk3 harvesting can collect methane and nitrogen but requires an external LOX supply.

**What needs a second opinion from Claude**:
1. Review the existing HLT class and harvesting documentation against this owner intent. Keep the prototype distinct from Mk1 production operations, and make sure Mk1/Mk2/Mk3 are described as class/generation rather than single-purpose destination labels.
2. Assess how the platform capability progression and configurable fits should be represented in the existing craft definitions and mission profiles. Do not assume a Mk3 Venus fit is invalid merely because Mk3 is Titan-optimized; compare compatible configurations on capability and delivered-cost grounds.
3. Reconcile the proposed depot cargo transfer with each craft's existing tank roles and transfer capabilities: spare multi-use tank capacity carries methane **as cargo to LEO**, transfers it to depot storage, and is distinct from operational propellant reserves. Check mass, tank capacity, plumbing/isolation, and mission-reserve implications against the actual mounted JSON data.
4. Evaluate the economic/use-case distinction: Mk1 as early dedicated tanker; Mk2/Mk3 deployment cargo as supplemental depot resupply; Luna-sourced LOX; methane supplied by Earth initially and increasingly by Luna, with Mk3 methane cargo optional once lunar output is sufficient.
5. Check whether the HLT Prototype exists as a separate blueprint or only as a visual/design reference, and advise whether a distinct experimental definition is warranted. Preserve its demonstrator-first purpose and do not silently treat it as a production Mk1.

**Scope / guardrails**: This is a Claude planning/design review note, not authorization to implement or alter blueprints, mission JSON, application code, or runtime behavior. Claude has been investigating the craft data separately; use the mounted JSON and source files for verification. Treat the points above as owner design intent / proposed use cases, not proof that current blueprints already support them. Record conflicts and recommendations before changing source data. No blueprint or mission data was changed by this review-queue entry.

**Status**: OPEN — owner direction recorded; awaiting Claude's review of craft capability, fit flexibility, prototype representation, and depot-transfer feasibility.

### 2026-12-09 — HLT Prototype hull fit, manifest v2.3, and deferred Rake blockers

**What happened**: Review of Claude's 2026-12-08 handoff found additional unfinished Prototype work beyond the robot physical-data conflicts. Claude drafted a working `heavy_lift_transport_prototype_bp.json` from the earlier HLT blueprint, but did not complete the craft fit. The latest located manifest artifact is v2.3: it adds four separate `solar_panel_mk1` entries to the Solar Expansion Rig (four mounts), but its notes refer to three `landing_gear_system` units. That identifier conflicts with the owner's established correction: the craft uses three units of singular `retractable_landing_leg`. The actual current local JSON files still need verification; Library copies and Claude handoff statements are not proof of the active working-copy state.

**What I already checked** (Claude handoff, read-only; no tests run):
- The prototype hull draft reportedly retains 163,000 kg empty mass, leaves payload capacity/internal ports unchanged, increases external unit ports from 1 to 5, and lists compatible units for landing legs, landing radar, navigation, and power distribution.
- It adds an `external_equipment_mounts` field that Claude reports is not consumed by current code. Rig ports remain 0 because the solar assembly is modeled as a unit.
- Claude could not find a solar expansion unit blueprint or a `landing_radar` blueprint.
- It is unknown whether the 163,000 kg empty mass includes the reported 16,500 kg landing-leg mass.
- The modules list remains pending the original-IDs decision.
- The local `find` output enumerating engine, tank, navigation, power, landing-control, landing-gear, and cargo-management source files was not supplied, so the fit review stopped before checking the complete craft configuration.
- Claude reports robot creation requires `mobility_type`; CAR-300 and SMR-500 operational data lack it. This was inferred from code/data inspection, not reproduced by a test.
- The identified `charging_ports_module` is not the manifest's `robot_charging_port_mk1`; its reported charge rate is zero in every mode and the file contains a `//` comment, making it invalid JSON. Claude reports the Prototype maps to `BaseCraft`, while robot docking methods are on `Craft::Transport::HeavyLander`. No tests were run.

**What needs a second opinion / next review**:
1. Verify the actual current local v2.3 manifest, prototype hull blueprint, operational data, and all referenced engine/tank/navigation/power/landing files.
2. Correct the manifest's landing-leg wording to the owner-confirmed `retractable_landing_leg` ×3 when the local file is reviewed; do not adopt `landing_gear_system`.
3. Verify whether the 163,000 kg empty mass includes the three landing legs before calculating craft mass.
4. Verify solar-panel and Solar Expansion Rig blueprint identifiers, masses, packed dimensions, mount compatibility, and the reported four-panel fit. Verify whether landing radar is actually required for this demonstrator before adding it to the manifest.
5. Complete the manifest mass and packed-dimension fit assessment against the Prototype's actual payload capacity, cargo envelope, and port configuration. Keep mass fit separate from dimensional/port fit.
6. Preserve the robot `mobility_type`, charging-module identity/JSON/zero-rate, and BaseCraft-vs-HeavyLander docking findings as later data/runtime follow-ups. Determine whether these block the next Rake test, but do not expand the current manifest-fit task into robot/battery redesign or code refactoring.

**Scope boundary**: Current work remains JSON/blueprint inspection and manifest/craft-fit planning. No code refactor, robot redesign, battery redesign, charging redesign, or live deployment is authorized. The wiki page `docs/wiki/engineering/hlt_prototype_demonstration.md` and Phase 02 draft `tasks/backlog/drafts/02-json-data-review/2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md` now record the findings and bounded next steps.



**Addendum 2026-12-09 — proposed unit operational-data template v1.5**: Tracy supplied Claude's proposed `unit_operational_data_v1.5.json`. Treat it as a proposal for review, not an approved replacement or proof that local unit records have been migrated. Its stated direction is a common unit pattern of inputs + power → heat + outputs, with optional additions for heat dissipation, efficiency, power generation, variable output/environmental dependency, operating-mode heat, physical properties, performance, real-world basis, aliases, and battery fields. It retains `resource_management` as a legacy location because current code still reads `resource_management.generated.mining_gcc.rate`; moving that content to `input_resources`/`output_resources` is deferred until code is adjusted. The template changelog says these additions are optional, v1.4 records remain valid, and code changes are deferred. Review the proposal against existing operational-data records and actual readers before approving or applying it. This is separate from the current HLT Prototype manifest mass/dimension pass; do not expand that task into template migration or unit-data repairs.



**Clarification 2026-12-09 — template-version code compatibility**: The v1.5 proposal is not merely a JSON-format cleanup. Any adopted operational-data template version must be supported by the code that loads, validates, interprets, writes, and uses those records. The JSON-data workstream should compare v1.5 with v1.4 and current records, identify each new/changed field and its intended meaning, inspect current code support, and record a compatibility gap list. If code changes are required, create separate bounded draft code tasks from those findings; do not implement code changes inside the current JSON-only review. Do not assume that optional fields are runtime-supported or that a template version is ready for adoption until compatibility is verified. Also define the intended handling of existing v1.4 records (continued support, migration, or explicit deprecation) before adoption.

**Status**: OPEN — craft fit not completed; local file inventory and mass/dimension reconciliation still required; runtime issues deferred.

### 2026-12-09 — HLT Prototype hardware: hull ports, robot data, charging and code follow-ups

**What happened**: A review of the 12 HLT variants, the early Starship records, the Prototype hull, the solar expansion rig and the 13 robot designs found data gaps and some code behavior that affects the HLT Prototype demonstrator. Today's scope is JSON data only; the code items below are recorded for later and are not authorized. Detail is in `summaries/2026-12-09-HANDOFF-HLT-PROTOTYPE-HARDWARE-AND-ROBOTS.md` and `summaries/2026-12-08-REVIEW-HLT-VARIANT-DATA-ALL-TWELVE.md`.

**Data gaps (draft fixes exist on the owner's side, not in git)**
- The Prototype hull has 1 external unit port and 0 rig ports. The design needs 3 landing legs (external port type), a landing radar and a solar expansion unit, so a draft raises `external_unit_ports` to 5. Solar expansion and legs are units, not rigs (owner decision 2026-12-09).
- `landing_radar` has no blueprint found. `landing_control_module`, `landing_gear_system` and `cargo_management_system` have no files; the early Starship Landing Cargo record used `autonomous_control_module`, `landing_guidance_system`, `retractable_landing_legs` and `landing_radar` instead.
- The early Starship crew-support items (life support, CO2 venting, emergency power, water recycling and others) are missing from the current `lunar` and `base` variants. The wiki says not to drop them silently.
- Robot operational data: only 5 of 14 files contain `mobility_type`; robot template v1.1 dropped `physical_properties`; CAR-300 has a 0 kWh battery and an id mismatch (`car_300_deployment_robot_mk1` vs `car_300_lunar_deployment_robot_mk1`); the MRR-300 data file is a blueprint; the charging ports module file is not valid JSON and has charge rates of 0.
- Compact and standard solar panels give about 14 to 15 kW/m2, roughly 38 times real-world output. Owner decision pending on game scale versus real scale.

**Code observations (not authorized)**
- `Units::Robot` requires `operational_data['mobility_type']`, so unpacking CAR-300, SMR-500, HRV-400 and others from current data would fail validation (read from code, not run).
- Charging docks exist on `Craft::Transport::HeavyLander`, not on the Prototype, which maps to `BaseCraft` like all 12 HLT variants.
- Hull `mounting_points` is not read by Ruby code. `LegacyPortAdapter` lists internal and external unit ports, propulsion, rig and storage ports but not module ports.
- `HasRigs#add_rig` applies processing and mining boosts only; it is not a mounted-power-hardware path.
- Robots stay units per owner decision; a separate robot type or craft-side charging for the Prototype would be a later code task.

**What needs a second opinion**: The real demonstrator hardware list and quantities (the wiki's draft manifest is not the plan); whether the Prototype fit should start from early Landing Cargo ids; panel scale; the CAR-300 id, mass and payload (data 1,200 kg, wiki 4,500 kg); whether the 163 t empty mass includes legs; and any code follow-up for robot creation and Prototype charging. Related: 2026-12-07 HLT Mk1/Mk2/Mk3 entry.

**Status**: OPEN — draft only; no code, live data, manifest or Rake change authorized. Demonstrator work proceeds by JSON data and template changes; code items wait for a later task.

### 2026-12-11 — HLT Prototype power, batteries, robots and template alignment: decisions, data issues and code follow-ups

**What happened**: A Claude review and data-draft session (JSON only; owner-saved drafts live on the owner's side, not in git) revised the Prototype power plan, the demonstrator robots and the unit/module/battery conventions. It supersedes parts of "2026-12-09 — HLT Prototype hardware: hull ports, robot data, charging and code follow-ups" (panel scale, robot batteries, `mobility_type`, charging port). Code items are recorded only; none is authorized. The code task is drafted at `tasks/backlog/drafts/02-json-data-review/2026-12-11-MEDIUM-ROBOT-AND-CRAFT-BATTERY-UNIT-SUPPORT.md`.

**Owner decisions recorded (2026-12-09 to 2026-12-11)**
- Prototype keeps the Mk1-class body (Option A): 50 t payload limit, 1,000 m3 cargo, 6 engines, first-generation tank sizing; 3 landing legs (Mk1 should have 4); umbilical port expected on all HLTs.
- Power: the craft carries its own primary solar (proposed 4 deployable wings of about 35 kW, `craft_solar_wing_mk1`) plus a battery unit; the cargo solar frame and 4 compact panels are additional power. The RTG (MMRTG class, about 100 W) is surface cargo on the hub and only keeps the craft and equipment alive at night; no activity at night.
- Charging port should be generic (robots and RH craft), hosted as 2 module ports on the hub.
- Batteries are generic, separate units with life and damage metadata (cycle life, cycles used, condition), including on robots (standard design).
- A communication device is a module (small device inside a craft); only a very large transmitter would be a unit containing one. The Mk1 radio is drafted as a module.
- SMR-500 moves on legs, about 90-minute tube sorties; RH-100 is a small bulldozer (about 60 kW, loader and rare minerals removed). RH-200 to RH-400 remain unreviewed Grok drafts.
- Every data value should carry its source (`real_basis` in unit templates, notes elsewhere).

**Data issues found (draft fixes exist on the owner's side)**
- `compact_solar_panel` changed from 150 kW to about 3 kW (real basis); the Prototype's 130 kW listed draw has no stated basis, and its power 130 / heat 210 disagree with the heat-equals-power rule.
- RTG: two blueprints and a conflicting 5 kW operational file; canonical Mk1 about 100 W was set on the owner's side. Hub and charging port ids differ between files and the manifest (`planetary_umbilical_hub_mk1`, `robot_charging_port_bp` / `robot_charging_port` / `robot_charging_port_mk1`). Two hub data files exist (`structures` and `units`).
- Charging port blueprint is on an older layout than `base_module_blueprint` v1.2; hub blueprint was v1.0 against `unit_blueprint` v1.5; compact panel data still has `base_cost_eap` and `usd_import_fee` (removed from the template in v1.4).
- `battery_cells` is 0.5 kg for 9.25 Wh (18.5 Wh/kg), about ten times heavier than real cells; pack recipes using it do not close.
- Old `communication_module` duplicates `communication_module_mk2`. `satellite_battery_mk1` has no wear fields. The craft data template has no night or keep-alive field; `unit_operational_data` has `operational_modes` that could hold it.
- The wiki has no written definition of unit versus module versus rig; owner intent is size and port based.
- Mk2 and Mk3 hulls still need an umbilical port check; Mk1 needs 1 umbilical port and 4 or more external ports.

**Code observations (read from code, not run; not authorized)**
- `Units::Robot` keeps its battery in `operational_data['battery']` (`BatteryManagement`) and has no way to use an installed battery unit; a missing block defaults to 100 kWh capacity. `mobility_type` is read at the top level of operational data; `battery_drain` knows only `wheels` and `legs`.
- Only `BaseSatellite#process_tick` was seen reading a battery unit (matched by `unit_type == 'satellite_battery'`); it adds kW to charge with no time factor. `Units::Battery` falls back to 50 kW charge and 75 kW discharge.
- The loop steps in game days (`advance_by_days`); a 90-minute trip is below one step, so robot output must be per game day (trips per day, survey area, duty cycle). The 2026-12-10 entry says the tick calls `process_units`; the `game_service.rb` read here calls `process_settlements`, `process_manufacturing_jobs` and `process_free_crafts`. Verify which is current.
- Whether a unit can hold module ports (for hub charging module ports) is unverified. Units attach to a craft or settlement (polymorphic), so panels attaching to a frame may need a check.

**What needs a second opinion**: Confirm each code observation in the local workspace; decide the battery standard (units everywhere, per the draft task); decide time handling for power and battery in the day-stepped loop; reconcile the charging port, RTG and hub ids and duplicate files; decide the template home for night keep-alive and survey rate; whether the Prototype's 163 t empty mass includes engines, tanks, legs, 4 wings (about 6 t) and a 750 kg battery.

**Status**: OPEN — draft only; no code, live data, manifest or Rake change authorized. Demonstrator work continues by JSON data and templates; code items wait for the drafted battery task.

**Addendum 2026-12-11 — inventory/active-unit lifecycle review:** The owner-confirmed intent is now documented in GalaxyGame `docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md`: robots and battery packs are equipment inventory items until consumed; deployment/installation removes the item quantity and creates a separate active unit record. The wiki also records the competing code paths and their limitations. Important additional findings: `FittingService` loads operational data but does not consume the inventory item; `TaskExecutionEngineV2#deploy_unit_from_effect` consumes an item transactionally but builds active-unit operational data from blueprint physical properties rather than the unit operational-data lookup; its item lookup expects metadata `unit_type`, while the current `missions_v2:demonstrator` Rake seeds cargo metadata as `hardware_type`. The same Rake constructs `TaskExecutionEngineV2` with a mission ID although the class expects a target body plus manifest, then calls a nonexistent `execute_next_task`; it rescues the exception and continues to a completion message. Thus its current completion output is not evidence of task execution. A separate existing issue remains: robot-specific behavior lives on `Units::Robot`, but several active-unit creation paths persist `Units::BaseUnit`; actual runtime dispatch must be proven.

Task review: keep the battery-unit task, UnitModuleAssemblyService inventory/storage fixture diagnosis, HLT ID-touchpoint task, and manifest/fit review separate. They address distinct concerns and should cross-reference the wiki rather than be merged. Historical robot-logistics task completion and the September GCC satellite battery investigation do not prove the current generic robot/craft battery contract. The March EscalationService task/code path directly creates `Units::Robot` for Earth-delivered equipment; this is a lifecycle bypass to reconcile, not an instruction to edit it in this review.

**Status remains OPEN.** No application code, JSON, templates, mission data, or Rake files were changed.

### 2026-12-07 — HLT Mk1/Mk2/Mk3 hulls and the Venus and Titan harvester variants (draft rename)
**What happened**: Owner confirmed the HLT Mk1 hull does not suit Venus or Titan. Venus harvesting uses an HLT Mk2 hull and Titan harvesting an HLT Mk3 hull, tailored to each job; the existing HLT stays Mk1. The Mars harvester is a concept to supply Mars stations with Mars atmospheric gases; the Mk1 design is adequate, so it stays on Mk1 and is not renamed. Mk2 and Mk3 craft could also carry Titan gases to Mars later (owner; not planned in any file yet). Draft renamed variant files were delivered as downloads, not written to any repo: `heavy_lift_transport_harvester_venus_mk2_data.json` (chassis_blueprint_id `heavy_lift_transport_mk2`) and `heavy_lift_transport_harvester_titan_mk3_data.json` (`heavy_lift_transport_mk3`). Content is unchanged except id, name, `chassis_blueprint_id` and a changelog; the old files stay until the code and manifests stop using them. Outside the Phase 03 demonstrator boundary, which excludes Venus and Titan harvesting. All JSON is draft on the separate working copy.
**What I already checked**: (VERIFIED by reading attached files, not run)
- Hull blueprints `heavy_lift_transport`, `heavy_lift_transport_mk2` (175 t, 160 t payload, 8 propulsion ports, 2 cooling ports, tier release Phase 7-8) and `heavy_lift_transport_mk3` (185 t, 170 t payload, 8 propulsion ports, tier release Phase 12+). The Mk2 and Mk3 step sizes look like round numbers rather than values derived from need (CALCULATED).
- Twelve HLT variants exist (base, cargo, Mars, Titan, Venus, icy lander, interplanetary crew, landing, landing cargo, lunar, prototype, tanker). None names a hull.
- Duplicate hull id: `heavy_lift_transport_bp.json` and `heavy_lift_transport_mk1_bp.json` both carry `id: heavy_lift_transport`. The Mk1 file adds `max_payload_kg` and lists Mk1 and Mk2 cryogenic tanks as compatible.
- Hull `compatible_units` omit `harvester_unit`, `navigation_unit`, `power_distribution_unit`, `cryogenic_storage_unit` and `rtg_power_unit`; `compatible_modules` list only the habitat module and landing legs, while the harvester fits use harvester, splitter, solar_array, landing and cargo modules. The HLT Prototype hull also omits `navigation_unit` and `power_distribution_unit`, which its own fit uses.
- Mk3 has no `cooling_ports` and no `cooling_system`, which Mk2 has.
- Venus fit has 6 `solar_array` modules against 4 external module ports on Mk2, if arrays mount externally (CALCULATED; port types unconfirmed).
- Venus outputs O2, CO, N2 and 613.4 kg/hr exhaust (61 percent of intake) and lists CO2 only under `process`; Titan outputs CH4 and N2 plus 70 kg/hr exhaust. Planning drafts intend retain-as-cargo and CO2 delivered to Luna.
- Mars (concept; stays on Mk1) still uses `oxygen`, `nitrogen` and `carbon_monoxide` where the July correction task asked for chemical formulas, and its outputs sum to 735.8 kg/hr against 800 kg/hr in (CALCULATED).
- Engine id split: `raptor_engine` in the base, cargo, landing and lunar variants; `methane_engine` in the others and in every hull's compatible list.
- Heat: only Titan has waste heat equal to power (235 kW). Venus has 822 kW heat at 1470 kW power; the other variants have more heat than power (for example 200 against 120 kW).
- Templates: hull files v1.4 (Mk2 and Mk3 labeled v1.0), prototype hull v1.6, Venus and Titan labeled 2.1 against template v1.8, Mars and most others v1.7. The icy lander has no metadata.
**What needs a second opinion**: Which hull file the code loads for id `heavy_lift_transport`, and whether the duplicate is intentional. How the code chooses an HLT hull for a variant (not traced; for satellites a hard-coded default hull drives mass and ports, see the 2026-12-06 chassis identification entry). Whether Venus and Titan data should be corrected to the retain-as-cargo intent before or after the hull rename. Related entries: 2026-11-10 (Venus mass balance) and 2026-11-28 (HLT class progression).
**Status**: OPEN — draft only; no code or live data change authorized; Phase 03 excludes Venus and Titan harvesting.

### 2026-12-08 — HLT Prototype landing-leg unit identifier should be singular

**What happened**: The HLT Prototype blueprint currently refers to the compatible unit as `retractable_landing_legs`. The intended item is one retractable landing leg; the plural identifier is therefore likely incorrect. The craft requires three units, one per landing leg.

**What I already checked**: The uploaded HLT Prototype blueprint lists `retractable_landing_legs` under `compatible_units`. The owner clarified that the item name should be singular, while the required quantity remains three. No `landing_gear_system` component is established; that identifier was introduced incorrectly during discussion.

**What needs review**: Rename the unit identifier to `retractable_landing_leg` in the appropriate blueprint/data references when the naming change is picked up, and ensure the HLT fit specifies quantity 3. Trace references before renaming so the old identifier is not left in use. This is a small deferred naming correction, not a request to change today's mission work.

**Status**: OPEN — document the intended singular item name and quantity; no blueprint or operational JSON changed.

### 2026-12-20 — AccessPoint legacy enum remediation and follow-on authorization
**What happened**: The promoted read-only investigation task `projects/galaxyGame/tasks/backlog/current/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md` received an independent Grok recheck verdict of PASS WITH NOTES. Grok compared the task and linked review summaries with `trmccormick/galaxyGame` branch `upgrade/rails-8.2` at `87dcff80a915c639de8f11a9a5f56988ba840bfd` and found the Rails 8.1.4.1 compatibility claims and scope boundary technically supported. No mandatory task-content revisions were identified. The task is ready to be considered for read-only dispatch; this is not dispatch or implementation authorization.
**What I already checked**: Grok confirmed the Rails `~> 8.1.4` Gemfile constraint and 8.1.4.1 lockfile resolution; the legacy `Structures::AccessPoint` enum lacks a matching checked-in schema column or explicit typed attribute; the feature-model `CelestialBodies::Features::AccessPoint` is distinct; the task accurately states that runtime behavior has not been re-run; and the task defers lifecycle/storage decisions. The Rails 8.1 workstream README and project status snapshot were updated to reflect promotion and dispatch readiness.
**What needs a second opinion / owner decision**:
1. Tracy must decide whether the legacy enum is non-persisted with an explicit type, schema-backed, or deferred/otherwise handled. The investigator may recommend a compatibility remedy but must not make this domain/storage decision.
2. Tracy must explicitly authorize any separate implementation task after reviewing the investigation report. The current task does not authorize code or schema changes.
3. The investigator must establish full consumer reachability and whether the legacy class is on the required production/compatibility load path, using static evidence within the task's read-only limits.
4. Any residual eager-load/Zeitwerk issues outside this narrow task must be reported and scoped separately; do not silently expand the investigation.
**Status**: OPEN — the original read-only investigation is completed and must not be dispatched again; compatibility remediation was deferred. The later consolidated AccessPoint lifecycle migration draft is the current future-work path and awaits separate owner dispatch. Current `develop` still has stale legacy consumers, but no enum or schema restoration is authorized.

**Addendum 2026-12-31 — current develop recheck:** Current `develop` still contains `conversion_status` reads/writes in the production-manager and AccessPoint installation paths, while the checked-in `access_points` schema has no `conversion_status` or `notes` columns. This reinforces the need for the existing read-only consumer/load-path investigation; it does not authorize restoring the legacy lifecycle, adding columns, or changing the feature model. The task remains ready for explicit owner-authorized read-only dispatch and has not been dispatched.

**Addendum 2027-01-01 — investigation/task lifecycle reconciliation:** The original `2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md` is now in `tasks/completed/2026-12/`. Its closure record dated 2026-12-24 says the read-only investigation is complete, compatibility remediation was deferred, and the task must not be dispatched again. Its investigation report remains the historical evidence record.

The later `access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md` is the consolidated future implementation specification; its folder README makes it the first step in the AccessPoint/Worldhouse workstream. It remains `status: draft`, awaiting Tracy's explicit dispatch authorization. It includes the stale ProductionManager and AccessPointInstallationService consumers and prohibits reviving `conversion_status`. Do not treat the completed investigation as the active task, and do not dispatch the new migration merely because its specification is final. The sentence in the 2026-12-31 addendum saying the old investigation remained ready for dispatch is superseded by this 2027-01-01 lifecycle correction.

### 2026-12-09 — AI Manager runtime integration and decision-loop gaps

**What was reviewed**: Current tracked GalaxyGame AI Manager services, selected specs, Sidekiq location-operation jobs, task execution paths, acquisition/escalation services, and related review tasks. Findings are consolidated in `galaxyGame/docs/wiki/services/ai_manager.md`. No GalaxyGame code, schema, mission JSON, or operational data was changed.

**Source-verified gaps**
- `AIManager::Manager#advance_time` exists, but a production Manager constructor/tick caller was not found in the tracked source search. Confirm runtime/deployment scheduling and intended object lifetime before wiring it.
- `SystemOrchestrator` is optional and not injected by the default Manager path. Its current dependencies/opportunity/economic coordination helpers include empty or no-op implementations; `SettlementManager` still supplies mock values.
- `StateAnalyzer` does not return several fields consumed by `StrategySelector` and `MissionScorer`. Existing selector specs stub those fields, so they do not prove the real analyzer/selector contract.
- `ServiceCoordinator` starts the legacy `TaskExecutionEngine`; the V2 engine is used by other paths. Mission queues and active engine instances are held in in-memory `SharedContext`.
- Strategy expansion/infrastructure handlers can log and return success without executing domain work. Mission dependency updates are placeholders.
- Local GCC acquisition calls a player-contract method that only logs; external import contract creation does not prove delivery. EAP/player-price checks and several escalation/mission/manifest paths remain placeholders.
- The V2 profile-loader draft is separate from V2 effect execution and should remain so.

**Task disposition**
- Created `tasks/backlog/drafts/ai-manager/` with focused drafts for runtime lifecycle review, decision-state contract alignment, Luna V2 task execution, and acquisition/escalation review.
- Moved the Luna worked-example and multi-system coordination items into a deferred subfolder with explicit prerequisites.
- The old AI Manager review README now points to the draft workstream. Related May expansion tasks and the June training audit remain in their original review locations because their assumptions are superseded or require fresh source review.

**Owner review still needed**
1. Confirm the intended production owner and lifecycle for Manager ticks and system-wide orchestration.
2. Confirm the authoritative state inputs and policies for selector/scorer decisions; do not invent missing metrics or thresholds.
3. Confirm the intended persisted/player-visible contract path for local GCC acquisition and the delivery proof required for external imports.

**Status**: OPEN — drafts only; no dispatch or implementation authorized.

### 2026-12-09 — TerraSim runtime and task consolidation findings

**What was reviewed**: Active TerraSim and sphere-model wiki pages, shared game-time direction, current TerraSim simulator/jobs, game simulation job and initializer, Game/GameSimulation paths, PlanetUpdateService, Admin simulation controller, and historical TerraSim-related task files. Source inspection only; no application code or tests changed or run.

**Source-backed findings for planning**
- `TerraSim::Simulator#calc_current` currently accepts no elapsed-time argument, but `GameSimulation#simulate_body` and several Rake/demo callers pass one.
- `PlanetUpdateService` invokes sphere services with elapsed-time values through a separate sequence that differs from `TerraSim::Simulator`.
- `GameSimulationJob` is initially enqueued by `config/initializers/game_background.rb`. Its current `Game#advance_by_days` implementation in `app/services/game_service.rb` does not call the defined `process_planets` helper, and the `update_planets` argument is unused.
- Both `app/models/game.rb` and `app/services/game_service.rb` define a top-level `Game` class. The actual loaded implementation used by the background job needs boot/autoload verification.
- `TerraSimJob` and `IdleTerraSimJob` exist, but no enqueue/scheduling caller was found in the initial tracked-source search. Deployment-side configuration was not inspected.
- Admin/controller, Rake, spec, and direct-service paths must remain distinct from normal production simulation. Pre-player pause/resume, acceleration, and manual time jumps are Admin/operator buildout controls, not ordinary player controls.

**Task disposition**
- Created `tasks/backlog/drafts/terrasim/` with thin drafts for (1) production entry-point and elapsed-time reconciliation, (2) biome/terrain classification dataflow, and (3) deferred reference-world calibration/process evaluation.
- Added `tasks/review/terrasim/README.md` to record the disposition of older material.
- Rewrote the stale 2026-07-28 biome-dataflow proposal as draft 02. Its stale path/lifecycle instructions and assumption that TerraSim already owns all terrain classification were not carried forward.
- The old broad biome-placement/terraforming proposal and PlanetBiome bridge proposal are superseded as task plans; their useful questions are covered by current wiki intent and draft 02.
- Digital Twin schema/service proposals remain separate because Digital Twin is an Admin/developer workspace that uses TerraSim, not part of the environmental engine.
- Atmospheric transfer/skimmer tasks remain separate operational resource-transfer work. Old manual test instructions and fixed thresholds remain historical only.

**Owner review / later decisions**
1. Establish the authoritative production simulation entry point and resolve the duplicate `Game` definitions before any runtime change.
2. Decide how elapsed game time is passed into TerraSim and which sphere orchestration sequence is authoritative.
3. Confirm whether any deployment-side scheduling exists for the separate TerraSim jobs.
4. Review the biome/terrain dataflow findings before deciding whether classification ownership or a PlanetBiome bridge needs adjustment.

**Status**: OPEN — planning drafts only; no dispatch, implementation, code changes, or test execution authorized.

### 2026-12-09 — Atmospheric escape implementation and cadence reconciliation

**What was reviewed:** The August 2 atmospheric-loss task, the completed magnetosphere calculation and parent-influence research, current `StarSim::AtmosphereGeneratorService`, `TerraSim::AtmosphereSimulationService`, and the active atmospheric escape and atmosphere-inventory wiki pages.

**Source-backed findings:**
- The August 2 task's premise that runtime atmospheric loss did not exist is stale. `TerraSim::AtmosphereSimulationService#simulate_atmospheric_loss` already reduces the existing per-gas records and updates aggregate atmospheric mass.
- Runtime loss is currently a simple heuristic: binary `has_magnetosphere` gate; inverse-square scaling from the first stellar distance when unprotected; fixed gas-name multipliers; default factor for unknown gases. A flagged body effectively skips loss because the returned factor is at the method's skip threshold.
- The service's `days` argument is unused. The factor is therefore per invocation, while the production cadence and regular invocation of planetary simulation remain unresolved in the TerraSim runtime review.
- Loss writes use `update_columns`, so the normal percentage/ppm refresh path and immediate pressure update are bypassed. The aggregate mass is recalculated from remaining gas records.
- StarSim separately applies a generation-time thermal-escape approximation to H₂ and He. The completed parent-magnetosphere work is a static generation heuristic, not orbital-position/time-aware runtime protection.
- The active wiki now documents these distinctions and separates present-day loss from geological history.

**Options, not decisions:** Retain aggregate species-level loss as the game-scale basis and first establish cadence/accounting. If later justified by gameplay, refine into a small number of mechanism groups; let magnetic environment modify only relevant mechanisms rather than switching all escape off. Keep historical atmosphere evolution separate from current loss rates. Keep upper-atmosphere/exosphere recovery optional and use existing craft/facility inventory paths.

**Owner review still needed:** Confirm the authoritative atmosphere simulation cadence and elapsed-time contract; determine whether immediate percentage/ppm and pressure refresh is required; identify player/AI decisions that materially consume these outcomes; and decide whether any refinement beyond validating the existing heuristic is worthwhile. No rates or technology effectiveness values are proposed.

**Disposition:** Documentation and planning only. Do not reopen the August implementation recipe as a new task. No code, tests, data, or task status changed; no implementation was dispatched.

### 2026-12-24 — GalaxyGame RSpec remainder: review and ownership boundary

**Purpose**: Track the remaining test failures as a planning/review concern while the implementation work remains with Claude/Grok. ChatGPT's role in this thread is to review the reported failures, identify likely shared causes or architectural risks, and help plan a safe order of work. Do not take over the implementation or make speculative code changes.

**Ownership and workflow**:
- Claude/Grok remain the primary implementation agents for the RSpec remediation work.
- The user coordinates their work and runs the local/Docker test suite.
- ChatGPT provides independent review/planning support: examine a specific failure or completed change, distinguish a local symptom from a shared root cause, flag scope creep or architectural conflicts, and recommend the next review target.
- Do not dispatch another agent, change application code, alter branches, or merge/promotion work unless the user explicitly asks.
- Keep the repair branch isolated. Do not move work to `develop` or `main` until the user's established review and approval process is complete.

**Addendum 2026-12-24 — fresh full-suite result (REPORTED, Tracy, local Docker run)**

The latest full-suite run completed in 20 minutes 15 seconds (files took 59.3 seconds to load): **5,064 examples, 14 failures, 55 pending**. The 14 failures below are the current reported baseline.

**Remaining failures and diagnostic evidence**:

| Area | Count | Current evidence from the failure output |
|---|---:|---|
| Logistics contracts | 2 | Both fail at `Logistics::Contract.create!` with `PG::InFailedSqlTransaction`. This is a secondary transaction-aborted error; the initiating SQL/database error is not present in the supplied excerpt and must be captured before assigning a root cause. |
| Craft lookup | 3 | Invalid-path handling raises `Errno::ENOTDIR`; initialization does not contain an injected `StandardError`; folder-structure lookup returns nil where data files are present. Review path validation, exception boundaries, and the actual data-file discovery convention. |
| Unit lookup | 1 | The test's direct JSON parse reports duplicate key `interfaces`. Determine whether the source JSON is malformed or the test is selecting/reading an unexpected file. |
| Luna operations | 2 | I-beam production yields zero items despite the expectation of production; import-gate test expects `IMPORT` but receives `LOCAL_ONLY`. The output establishes expectation mismatches, not their shared cause. |
| Manufacturing component production | 2 | Both fail material availability checks for regolith (150 kg and 75 kg). Compare test inventory setup, material identifiers, and the service's material lookup before changing production behavior. |
| TransitEngine | 2 | MVP transfer-window test expects true but receives false; topology characterization unexpectedly invokes `fallback_transfer_window`. Keep these as a separate deferred review area unless the owner reprioritizes them. |
| Procedural generation | 2 | Hybrid output leaves Proxima Centauri b and c without identifiers; integration output has an atmosphere field but the failing assertion checks a symbol key against a hash shown with string keys. Verify the intended output-key contract before changing generation behavior. |

**Exact failing examples**:
1. `spec/services/logistics/contract_service_repro_spec.rb:8` — repro: `create_internal_transfer` returns nil.
2. `spec/services/logistics/contract_service_spec.rb:23` — valid settlements should create an internal-transfer logistics contract.
3. `spec/services/lookup/craft_lookup_service_spec.rb:185` — invalid path errors.
4. `spec/services/lookup/craft_lookup_service_spec.rb:221` — initialization with filesystem errors.
5. `spec/services/lookup/craft_lookup_service_spec.rb:257` — finding crafts by folder structure.
6. `spec/services/lookup/unit_lookup_service_spec.rb:80` — finding robot units by ID.
7. `spec/services/luna_operations_simulation_service_spec.rb:142` — daily tick produces I-beam via printer when regolith is available.
8. `spec/services/luna_operations_simulation_service_spec.rb:203` — import-gate decision when stockpile covers the transit window.
9. `spec/services/manufacturing/component_production_integration_spec.rb:82` — creates a production job from the real I-beam blueprint.
10. `spec/services/manufacturing/component_production_integration_spec.rb:94` — consumes depleted regolith from inventory.
11. `spec/services/mission/transit_engine_spec.rb:107` — MVP `transfer_window_open?` always returns true.
12. `spec/services/mission/transit_engine_spec.rb:238` — eligible parentless same-system planet pair stays on the dynamic path.
13. `spec/services/star_sim/procedural_generator_output_contract_spec.rb:134` — hybrid completion gives every terrestrial planet a non-empty identifier.
14. `spec/services/star_sim/procedural_generator_spec.rb:474` — integration generates a complete, valid system.

**Review notes / next steps**:
- Treat the supplied full failure output as the diagnostic baseline. For Logistics, obtain the first database error before the transaction becomes aborted; do not treat `InFailedSqlTransaction` itself as the root cause.
- Review CraftLookupService and UnitLookupService alongside their actual JSON/file layout, distinguishing code error handling from malformed or unexpectedly selected data.
- Compare Luna production and Manufacturing inventory/material lookup paths, but do not assume the two clusters share a root cause until traced.
- Check whether the ProceduralGenerator symbol/string key discrepancy is a test-contract mismatch or a production output defect; preserve the established output contract rather than normalizing keys speculatively.
- Keep TransitEngine deferred as previously agreed.
- Claude/Grok remain the primary RSpec implementation agents. ChatGPT may implement a clear, minimal fix when appropriate, particularly when those agents are unavailable, subject to Tracy's approval. Any redesign or change to architecture, responsibilities, interfaces, schema, or broader behavior must go through the draft/review process.

**Claude review 2026-12-24**:
- CALCULATED: the earlier snapshot had 37 failures, 23 of them HangarService. The other groups are unchanged, so the whole drop is the HangarService group. The AccessPoint enum and factory commits (`1878b49a`, `b1ac9c2e`) are the likely cause (not proven by a run). The HangarService priority is closed and removed.
- VERIFIED: commit `459d88b2` (14:55, after this report) changes `craft_lookup_service.rb`. The three craft lookup failures need a new run (not run by Claude).
- VERIFIED: the unit lookup spec parses the first file under `ROBOTS_DEPLOYMENT_UNITS_PATH`, so the duplicate `interfaces` key is in robot data (gitignored). ASSUMPTION: `check_json.py` misses it because Python's `json` accepts duplicate keys.

**Status**: OPEN — the 14-failure baseline is historical and superseded by the later reported `develop` full-suite result of 5,099 examples, 0 failures, 56 pending. Remaining review concerns are volatile-phase mass accounting, the existing Sabatier pricing draft, and separately deferred TransitEngine work; do not treat the old failure list as current.

**Addendum 2026-12-24 — Qwen focused closeout and current branch state**

The user authorized a narrow closeout rather than completing all remaining failures in one session. Qwen completed the bounded assignment and reported local commit `a145c95e` (`Fix logistics transfer fallback and StarSim identifiers`), with exactly these four files committed:
- `galaxy_game/app/services/logistics/contract_service.rb`
- `galaxy_game/app/services/star_sim/procedural_generator.rb`
- `galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb`
- `galaxy_game/spec/services/star_sim/procedural_generator_spec.rb`

Qwen reported focused results: logistics contract spec 8 examples/0 failures; reproduction example `contract_service_repro_spec.rb:8` 1/0; StarSim output-contract spec 11/0; StarSim procedural-generator spec 51/0. These are reported local results, not independently rerun here. Qwen did not push. The commit SHA was not found in the GitHub commit search, so the reported commit remains local/unpublished until the user pushes it and the remote branch is refreshed.

**Identifier-contract caveat:** the generator currently fills an identifier only when the key exists and is empty. The fixtures were changed to add empty identifier keys, so the passing specs do not establish behavior when the identifier key is absent. Preserve non-empty identifiers, but revisit the missing-key case before declaring the full identifier contract resolved.

**Reported working-tree remainder:** only `galaxy_game/app/services/mission/transit_engine.rb` and `galaxy_game/spec/services/mission/transit_engine_spec.rb` remain modified and uncommitted. Qwen reports these were deliberately excluded from commit. Transit had a focused 51-example/0-failure run, but the behavior/spec changes still need review before commit.

**Still open after this closeout:**
- Re-run the three CraftLookupService examples after the earlier code change; do not assume the earlier fix cleared them without a test.
- Diagnose UnitLookupService robot lookup (one failure); verify the exact selected robot data file and duplicate-key behavior rather than guessing from the earlier incomplete diagnosis.
- Diagnose the two Luna Operations failures: I-beam production and import-gate decision.
- Diagnose the two Manufacturing component-production failures: blueprint/material identifiers and inventory setup.
- Review the volatile-phase atmosphere calculation separately for mass conservation/composition correctness. Its earlier focused Game spec pass is not sufficient architectural/accounting validation.
- Do not infer a new full-suite failure count from focused runs. The last full-suite baseline remains 5,064 examples, 14 failures, 55 pending; no full rerun has occurred after the latest fixes.

**Qwen workflow correction:** Claude's earlier assignment bundled too many unrelated objectives and an unfinished diagnostic phase. The updated direct-session template now requires one prompt, one bounded area/objective, its own verification, and a stopping point. Continue sequentially with review between tasks; do not place multiple simultaneous tasks in `tasks/active/`.

**Status**: OPEN — focused closeout committed locally; branch remains isolated; remaining diagnostics and reviews are deferred. No push, merge, or promotion is authorized by this addendum.

**Addendum 2026-12-31 — full-suite baseline superseded:** The December 24 **5,064 examples / 14 failures / 55 pending** snapshot is no longer the current test baseline. The later `WEB-SESSION-HANDOFF` reports **5,099 examples / 0 failures / 56 pending** on GalaxyGame `develop`, after the separate four-failure repair and after the demonstrator honest-exit fix was integrated. Treat the old failure list as historical diagnostics, not current open test failures. The reported local Qwen commit `a145c95e` still has no matching GitHub commit, so do not claim that exact commit was pushed or merged; the passing develop suite does not establish its provenance.

The volatile-phase mass-conservation review remains an independent design/accounting concern even with passing specs (also cross-referenced by the 2026-12-28 F-01 entry). Sabatier pricing/spec reconciliation is covered by the existing `market-local-production` draft (F-02). TransitEngine remains separately deferred/reviewed. Do not reopen or recreate the old 14-failure backlog from this historical snapshot; use current code/test evidence for any specific remaining concern.

### 2026-12-26 — Findings from the demonstrator session (review before drafting tasks)

**Status**: OPEN

Code read on `fix/missions-v2-phase-ref-and-v2-suffix`, not run:
- Two `class Game` definitions: `app/models/game.rb` (does not tick deployed craft) and `app/services/game_service.rb` (does). The second appears not to be loaded by that name. Blocks mining through the game loop.
- `CraftFactoryService` is still referenced by the admin celestial bodies controller and `ai_manager_sol_test.rake`; the current class is `Manufacturing::CraftFactory`.
- `HasMassCalculation#calculate_mass` returns 340.0 on any lookup failure, only logging it.

Gaps in the demonstrator, seen in its output or data:
- Launch mass is cargo only; the HLT and propellant are excluded.
- RS-100 is counted as a bare 3,200 kg; its manifest note gives 3,680 kg plus a 750 kg battery. Rovers need fitting, as the satellite does.
- Each rake run charges another launch.

**Addendum 2026-12-31 — current wiki/Rake boundary rechecked (read-only)**: Re-read GalaxyGame `docs/wiki/engineering/hlt_prototype_demonstration.md`, `docs/wiki/technical/missions_v2_current_plan_and_intent.md`, `docs/wiki/technical/precursor_mission_deployment.md`, and `galaxy_game/data/json-data/missions_v2/guides/README.md` at repository snapshot `8f3ee802`. The wiki confirms the HLT Prototype is an experimental demonstrator distinct from operational HLT Mk1 and from the full Luna precursor sequence. Its finite bootstrap must establish tracked craft/satellite/landing/settlement/inventory handoff and exit; the AI Manager owns post-landing equipment deployment and robot operations. The separate Luna progression remains Precursor Landing 1 → Precursor Landing 2 → First Human Mission, with PSR ice mining beginning at the first human mission.

The same snapshot contains two similarly named Rake paths that must not be conflated. `galaxy_game/lib/tasks/missions_v2_demonstrator.rake` still directly constructs a `Craft::Transport::HeavyLander`, seeds a settlement, transfers cargo, calls the private `execute_next_task`, rescues execution errors, and prints a completion message; its implementation therefore does not match the current finite-bootstrap/Manager-handoff boundary. `galaxy_game/lib/tasks/hlt_prototype_bootstrap.rake` is separately present as a scaffold, with build markers and a manifest path, but its presence is not evidence of a complete working path. The Phase 03 README already records the correct boundary and requires the exact producing Rake/source revision to be identified before any result-status task is retargeted.

This is a source/wiki reconciliation only. No Rake was run; no code, JSON, manifest, profile, task status, or mission data was changed. The previously reported launch-mass, RS-100 mass, rover fitting, repeated launch-charge, and related findings remain unverified against this current snapshot and are not resolved by this read. **Next review gate:** identify which Rake produced the reported mixed task outcomes and reconcile its exact branch/revision with the finite-bootstrap design before drafting or dispatching any Rake correction. Do not repair the legacy `missions_v2:demonstrator` path by assumption, and do not treat the scaffold as the intended final entry point.

**Addendum 2026-12-31 — provenance task crosswalk:** The December 26 `status.md` session logs record commit hashes and next steps, but do not preserve the original Rake command, complete output, producing checkout/HEAD, or working-tree state. The current branch HEAD (`46d5c221`) is not evidence that it produced the reported run. The existing read-only `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-RUN-PROVENANCE.md` draft is the correct next investigation; it blocks the mission-sequence report, which in turn blocks the three failure-family reports and final baseline synthesis. The broad `DEMONSTRATOR-EXECUTION-BASELINE-AND-FAILURE-TRIAGE` parent is marked `superseded_by` those focused reports and must not be dispatched. The separate Rake result-status task remains blocked by the baseline synthesis and the owner's bootstrap/AI Manager boundary decision. No new task is needed; all these tasks remain draft-only, and no Rake, tests, or dispatch was performed.

**Addendum 2027-01-01 — retained-run-evidence search:** A fresh Library search for the original demonstrator command, terminal output, and producing checkout did not surface the run log or shell-history evidence required by the provenance task. The available `review_bundle_dec31.txt` and `review_bundle2_dec31.txt` are reviews of the later EngineV2 one-task API change, not the reported nine-phase/20-task demonstrator run. `Pasted text(1).txt` is an RSpec pending-example listing, not the original Rake output. The HLT manifests in the Library are mission inputs, not proof that they were selected by the reported run.

The existing read-only `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-RUN-PROVENANCE.md` remains the correct first investigation, but its stop condition is still unmet: the original command, producing 2014-laptop checkout/HEAD, working-tree state, and exact Rake entry point cannot be established from the material currently available here. Do not substitute the current `develop` or `fix/missions-v2-phase-ref-and-v2-suffix` snapshot, and do not proceed to mission-sequence reconstruction until provenance is established. No Rake, test, application command, or database operation was run.

### 2026-12-27 — V2 mission inventory pre-seeding and KEEP=1 failure handling

**What happened**: Read-only review of `trmccormick/galaxyGame` branch `fix/missions-v2-phase-ref-and-v2-suffix` at HEAD `60ee9366a273c21488558e711e9fa4510fb3fe03` found two issues in recently added execution support:
- In `galaxy_game/lib/tasks/luna_mission.rake`, `ensure_deploy_inventory_from_v2_tasks` (approximately lines 227–283) iterates `profile_obj["phases"]`, resolves phase files through `MISSIONS_PATH`, and resolves task references through `MISSIONS_PATH`. It does not follow a V2 profile's `mission_plan_ref` or resolve `tasks_v2/` references through `MISSIONS_V2_TASKS_PATH`. The later execution path in the same file does handle mission-plan phases and V2 task references, so the pre-seeding and execution paths are inconsistent. A V2 mission can therefore miss inventory requirements derived from its task effects when those requirements are not already supplied by the manifest.
- In `galaxy_game/integration-tests/support/scenario.rb`, `ScenarioHelper.run` commits the transaction whenever `KEEP=1`, then evaluates the accumulated checks and exits with failure if any check failed. A failed scenario can therefore leave its test data committed despite reporting FAIL.

**What I already checked**: Read both files directly from the branch at the HEAD above. The scenario helper's transaction/check ordering is explicit in the source. The V2 pre-seeding helper and the later execution resolver use different reference-resolution logic. This was a source review only; no local runtime, Rake, or RSpec execution was performed. GitHub reports no check runs/statuses for this branch HEAD.

**What needs a second opinion**: Confirm the intended V2 profile and task-reference shapes against the current local mission data, then make the pre-seeding helper use the same mission-plan/phase/task resolution rules as execution. Add focused coverage for V2 inventory pre-seeding when required deploy items are absent from the manifest. Change scenario handling so checks run before preservation is committed: failed scenarios must roll back even with `KEEP=1`; successful scenarios may commit only when `KEEP=1`. Add focused tests for default rollback, successful KEEP preservation, and failed KEEP rollback. Re-run the targeted checks in the prescribed Docker environment and report exact results. Do not alter mission JSON or infer missing blueprint IDs/counts as part of these fixes.

**Status**: OPEN — implementation corrections and targeted verification needed before relying on this branch's V2 mission execution/scenario helper for follow-on mission rake work.

**Addendum 2026-12-31 — current branch recheck and task crosswalk:** The named branch has advanced from the recorded `60ee9366` to `46d5c221` (2026-12-30). Re-reading the current branch and `develop` confirms the pre-seeding defect remains: `ensure_deploy_inventory_from_v2_tasks` still iterates only `profile_obj["phases"]` and resolves task references through legacy `MISSIONS_PATH`; the later execution path separately resolves `mission_plan_ref`, mission-plan phase files, and `tasks_v2/` references. V2 execution and V2 inventory pre-seeding therefore still use different reference-resolution paths.

The branch's `galaxy_game/integration-tests/support/scenario.rb` still commits its transaction whenever `KEEP=1`, then checks accumulated results and exits nonzero on failure. A failed KEEP=1 scenario can still leave committed data. That file was not found at the same path on current `develop`, so this helper finding is branch-specific until its merge/lifecycle is established. The same branch's `missions_v2_demonstrator.rake` already contains the honest exception-to-stderr/exit-1 loop and zero-task failure check; no separate port of that fix is needed. This does not resolve the inventory pre-seeding mismatch or KEEP=1 commit behavior.

The existing `missions-v2-profile-loading` workstream contains focused profile/phase/task loader drafts, but its README explicitly keeps Luna Rake delegation separate. Those drafts do not fix Rake inventory pre-seeding or the scenario helper's KEEP semantics. Keep both findings OPEN and separate; no duplicate task was created, no code/tests were changed, and no branch was dispatched.

**Addendum 2027-01-01 — branch and resolver recheck:** GitHub still lists `fix/missions-v2-phase-ref-and-v2-suffix` at HEAD `46d5c221615757b9d53de1e406ca49bc62897cbf`; no pull request for that head branch was found. The branch's `luna_mission.rake` still builds the main execution phase index from either inline profile phases or `mission_plan_ref` / mission-plan phase references, and its execution loop resolves `tasks_v2/` task references through `MISSIONS_V2_TASKS_PATH`. In contrast, `ensure_deploy_inventory_from_v2_tasks` still reads only `profile_obj["phases"]`, resolves task files through legacy `MISSIONS_PATH`, and therefore does not mirror the actual V2 execution resolver. The same pre-seeding helper is present on `develop`.

The branch's `integration-tests/support/scenario.rb` still commits the `KEEP=1` transaction before evaluating accumulated checks; a later failed check cannot roll that commit back. That helper remains absent at the same path on `develop`, so this transaction finding remains branch-specific. No test/check run was performed in this review, and the selected local Luna profile → plan → phase → task data was not available for shape validation. The separate missions-v2-profile-loading workstream explicitly excludes converting the Luna Rake into a permanent operating model; keep these Rake/scenario findings separate from generic EngineV2 loader tasks.

**Disposition remains OPEN:** do not merge or dispatch the branch. Reconcile against the exact local selected data and add focused pre-seeding and failed-`KEEP=1` rollback coverage before any later integration decision. No code, tests, mission JSON, or branch was changed.

### 2026-12-28 — EngineV2 work options and current `missions_v2` blockers

**Purpose**: Shareable review shortlist for independent agents. This records current blockers and prepared review options; it does not approve implementation dispatch or branch integration.

**What I already checked**: Static read of `fix/missions-v2-phase-ref-and-v2-suffix` Rake and EngineV2 source, plus corresponding `develop` EngineV2/Rake source. Also read the profile-loading workstream README, authoring-schema research draft, Luna V2 task-effect coverage draft, and focused EngineV2 task drafts. No local Rake/RSpec execution was performed; ignored local mission JSON was not available.

**Current code blockers observed** (static findings; re-verify against the exact producing checkout before implementation):
1. **Demonstrator false success / no task execution**: the Rake calls `engine.send(:execute_next_task)`, but the inspected `TaskExecutionEngineV2` does not define that method. The exception is rescued, and the Rake can continue to print mission completion with zero tasks executed. This is a critical false-positive validation path.
2. **Wrong constructor context**: the Rake passes `profile['profile_id']` as the first constructor argument, while EngineV2 treats that argument as the target-body identifier. This does not load the selected profile or mission plan.
3. **Disconnected mission-plan loading**: public `plan_tasks` / `settle` do not compose profile → mission plan → ordered phases → phase task references. `load_phase_tasks` is a separate helper using a legacy hardcoded path and is not connected to the public workflow. Phase metadata must not be mistaken for executable task definitions.
4. **Unknown effects can report success**: the inspected effect dispatcher returns success for an unrecognized action, allowing unsupported task effects to appear complete.
5. **No truthful aggregate result**: `execute_tasks` does not return a meaningful mission success/failure result. Correction to the related draft's rationale: the inspected method ends with `@task_plan.each`, which returns the iterated hash in Ruby, not `nil`; the defect is the absence of a defined aggregate outcome.

The current Rake output is therefore not evidence that the V2 mission plan or task effects ran. The constructor and loader gaps are broader than a Rake-only status correction. Keep these responsibilities separate.

**Prepared review options — recommended order**:

1. **Review now — V2 authoring-schema research**: [`2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md). Upstream, read-only evidence task. Review source coverage, actual profile/plan/phase/task reference shapes, consumer/validator/test inventory, legacy compatibility, and separation of evidence from owner policy. Its recorded next step is independent draft review and owner approval. **Best first review.**
2. **Review now — reject unknown EngineV2 effects**: [`2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md`](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md). Narrow, independently testable defect. Check explicit failure for unknown actions, preservation of supported actions, and focused regression coverage. This does not establish that existing handlers are correct.
3. **Conditional review — Luna V2 task-effect coverage**: [`2026-12-25-HIGH-RESEARCH-LUNA-V2-TASK-EFFECT-COVERAGE.md`](tasks/backlog/drafts/ai-manager/2026-12-25-HIGH-RESEARCH-LUNA-V2-TASK-EFFECT-COVERAGE.md). Read-only task-to-handler-to-persisted-effect audit. First establish the exact prepared local profile → plan → phases → task chain. If unavailable, stop and record the evidence gap; do not substitute guessed or remote data.
4. **Review after unknown-effect contract — aggregate task results**: [`2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md`](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md). Define success/failure, empty plans, skipped tasks, and exceptions. Correct the return-value rationale as noted above. The workstream plan sequences this after unknown-effect handling.
5. **Hold behind schema evidence and owner contract — profile/plan and phase loaders**: review the [profile → mission-plan loader](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md), then [ordered phases](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md), then [phase task references](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md). The profile-loading README's dependency sequence takes precedence over draft metadata that may imply no prerequisite. Do not promote downstream loaders before schema evidence and owner contract approval.
6. **Hold pending evidence — generic task parameters**: proceed only if selected mission task definitions demonstrate actual placeholders (such as `$target_body`) and the authoring contract defines their meaning. Do not invent a general parameter framework.
7. **Hold — public `settle` integration**: downstream of reviewed loaders and the unresolved AI Manager / deployment ownership boundary. Do not turn the Rake into a second post-landing mission executor.

**Separate demonstrator decision**: The [Rake failure-status task](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md) remains gated on the demonstrator execution-baseline synthesis and the owner's decision about finite bootstrap versus post-landing Manager operation. It should make Rake failure reporting truthful; it must not silently repair EngineV2 loading, task dispatch, or domain prerequisites.

**Branch boundary**: `fix/missions-v2-phase-ref-and-v2-suffix` is separate missions_v2 work and is divergent from `develop`. Do not merge it wholesale or confuse it with the separate proposed migration/RSpec isolation branch. Any implementation should use a narrow, reviewed change set and preserve existing specs. This entry authorizes no branch creation, cherry-pick, merge, mission JSON edit, or dispatch.

**What needs a second opinion**:
- Review the authoring-schema research and unknown-effect task separately; report GO / REVISE / HOLD with reasons and missing evidence.
- Confirm constructor arguments, Rake exception handling, public loader path, and effect dispatch against the exact producing checkout before implementation.
- Establish whether the prepared local Luna V2 profile/plan/task chain exists and is internally consistent; do not assume ignored runtime data is on GitHub.
- Reconcile task dependency metadata with the profile-loading README before promoting loader drafts.
- Keep handler correctness, task-result aggregation, mission loading, and Rake exit-status reporting as distinct responsibilities.

**Status**: OPEN — review candidates 1 and 2 can enter independent draft review now; candidate 3 is conditional on local data evidence. Loader and integration tasks remain gated. No successful V2 mission execution should be claimed from the current demonstrator Rake output until the false-success path is fixed and independently verified.

**Addendum 2026-12-28 — authoring-schema research completed and independently reviewed**

The read-only Missions V2 authoring-schema research has now been completed. Grok's independent repository-backed review returned **GO** for the report's scope, evidence discipline, completeness, and conclusions. This is approval of the research deliverable only; it does **not** approve an authoring contract, establish implementation readiness, or authorize promotion/dispatch. Grok noted that focused specs/fixtures/validators were not deeply inspected, and the report preserves that limitation. Qwen is handling the separate task-lifecycle closeout; do not assume that closeout or its local path/status changes are complete until his report is checked.

**Research findings to carry into owner review**:
- Five V2 file roles are evidenced: profile, mission plan, phase (referenced but not found in the inspected inventory), manifest, and task.
- The current EngineV2 public path does not resolve the full profile → mission plan → phase → task chain. It consumes inline phases from a manifest Hash or falls back to capability-based planning; the phase/task helper is disconnected from that public flow.
- The generic task-library loader points at the legacy `missions/tasks_v2/` location, which was absent in the inspected checkout. Keep this distinct from mission-specific `missions_v2/tasks/`; do not treat the two collections as interchangeable.
- Referenced phase files were not found in the inspected inventory. This is an evidence gap, not proof that they should be generated or that inline phases are invalid.
- `manifest_ref` examples use inconsistent forms, and no resolver was found that normalizes them.
- Some effects named in task examples (including `add_to_inventory`, `set_status_flag`, and `gate_open`) are not handled by the inspected dispatcher; unknown actions currently report success. The existing unknown-effect draft addresses only truthful rejection, not implementation of those handlers.
- The wiki describes intended resolution behavior that the inspected EngineV2 path does not implement.
- The report did not establish a real selected mission use of `$target_body`; keep generic parameter substitution conditional on actual task data. The separately noted CargoManifestLoader control-character issue remains unverified and outside this schema task.

**Owner decisions for Claude / Tracy**:
1. What is the authoritative profile-to-mission-plan relationship and which file owns that reference?
2. What is the canonical `manifest_ref` representation and resolution rule?
3. Are phases authored inline, as separate files, or both under an explicit compatibility rule?
4. What does a referenced-but-missing phase file mean: incomplete data, optional phase, or invalid mission?
5. How do the reusable `missions/tasks_v2/` library and mission-specific `missions_v2/tasks/` definitions relate, and is legacy-library compatibility required?
6. Which effect actions are supported by the V2 execution contract, and should unknown/malformed actions fail the task/mission explicitly?

**Reconciled review order (no promotion implied)**:
1. The schema research is complete and independently reviewed; Qwen's lifecycle closeout remains a separate pending operation.
2. The unknown-effect-failure draft is the narrowest implementation candidate for review; it must continue to reject unsupported actions without adding handlers.
3. The Luna task-effect coverage research remains conditional on inspecting the exact prepared local profile → plan → phase → task chain; if that chain is unavailable or ambiguous, stop and report the gap.
4. Aggregate task results follow the unknown-effect contract and still need an owner-backed empty-plan outcome where no existing contract is established.
5. Profile/plan loading, ordered phase loading, and phase task-reference loading remain sequenced downstream of the owner contract and verified selected mission data. The package README's dependency sequence governs; draft metadata does not remove those gates.
6. Generic parameter substitution remains on hold unless the selected mission data demonstrates a current placeholder use and the owner contract defines it.
7. Public `settle` integration remains downstream of reviewed loaders and the AI Manager execution boundary. Tracy's 2026-12-28 direction is that the **AI Manager should run the tasks**; the concrete Manager-to-engine/deployment caller and runtime handoff still require reconciliation, so do not assume that this alone clears the public-settle architecture gate.
8. Bus-routing reconciliation remains a separate evidence workstream, not an automatic prerequisite for profile/plan loading.

No implementation task was promoted or dispatched by this addendum. No GalaxyGame application code, specs, wiki, mission JSON, ignored local data, or branches were changed.

**Addendum 2026-12-29 — unknown-effect correction verified; nil-action coverage deferred**

The unknown-effect correction has now been implemented and integrated into GalaxyGame `develop` in commits `8239e5ae` (fallback behavior) and `c893ef0f` (diagnostic regression assertion/spec cleanup). The change is limited to the EngineV2 service and its focused spec. The focused command was run by Tracy from the GalaxyGame Docker environment and returned **24 examples, 0 failures**. Coverage includes an arbitrary unknown action, `add_to_inventory`, an omitted `action` key, a supported `deploy_unit` dispatch, and the unsupported-action diagnostic. The Active Storage `image_processing` warning appeared during startup but did not prevent the spec from passing.

The implementation routes a present-but-`nil` action through the same unsupported-action fallback, but the spec does not explicitly exercise `{ 'action' => nil }`. This is a **deferred regression-coverage follow-up**, not an observed runtime defect. Add the explicit nil-action example during later direct work or the next related task; do not reopen or broaden the completed correction solely for this item.

**Next EngineV2 work in drafts**: the existing `2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md` is the next focused implementation candidate. Current `execute_tasks` returns the value of `@task_plan.each` (the iterated collection), not a truthful aggregate execution outcome. Before promoting that draft, settle the empty-plan result from existing callers/documentation or obtain an explicit owner decision; the task must not guess. Preserve the draft's boundary: stop at the first failed task, expose the failed task and available reason, and leave pausing/reporting/retrying that same task to the AI Manager.

**Owner-decision progress**: the distinction between `missions/tasks_v2/` (world-agnostic reusable task library) and `missions_v2/tasks/` (mission-facing task definitions) is now clarified by owner direction; whether legacy-library compatibility is required remains open. Unknown actions now fail explicitly in the implementation. The complete supported-action contract and the remaining profile/manifest/phase reference decisions still require owner review. The schema research report is now present at `summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md` and has Grok's research-deliverable GO; that GO does not approve the authoring policy or clear the data-first implementation gate.

**Addendum 2026-12-31 — one-task API and aggregate-results reconciliation:** The separate `run_next_task` task is now completed and merged into GalaxyGame `develop` as `b8673be4`. The current `develop` source confirms that `run_next_task` processes one plan entry per call and returns a three-key Hash (`:status`, `:task_key`, `:reason`); an unprepared Array returns `:failed`, while an empty prepared Hash or exhausted cursor returns `:nothing_left`. The implementation and its completion report explicitly leave `execute_tasks` unchanged. A targeted repository search surfaced the `execute_tasks` definition and historical documentation, but no current code call site.

The aggregate-results task remains a distinct proposed batch helper: it would preflight the whole plan and execute entries in one call, whereas `run_next_task` handles one entry per call. However, the completed one-task task explicitly left open whether it precedes, replaces, or remains separate from aggregate-results. The current HLT workstream README now places aggregate-results next, but that sequencing statement does not by itself establish that the unused batch helper still has a required caller or purpose. There is also a semantic difference to preserve deliberately: the aggregate task requires an empty plan to fail, while `run_next_task` returns `:nothing_left` for an empty prepared Hash. These may be appropriate for different APIs, but the distinction needs confirmation.

The aggregate task was promoted to `tasks/backlog/current/` on 2026-12-31, but its dispatch interface still pointed to the old drafts source path and its progress/handoff text still said to keep it in drafts. Those lifecycle instructions have been corrected to use the current-backlog source path and await separate human dispatch authorization. No code, tests, mission data, branch, or dispatch was changed.

**Owner decision needed before dispatch:** Should `execute_tasks` remain as a separate batch/aggregate API with its own whole-plan preflight and empty-plan-failure semantics, or should that task be superseded in favor of the Manager-facing `run_next_task` API? Keep the task in current backlog but do not dispatch it until this distinction is confirmed.

**Addendum 2027-01-01 — one-task API and checker cross-check:** GalaxyGame `develop` at `c16697370b10e3be62dfc061d0424e1673ce7bb4` contains the implemented `TaskExecutionEngineV2#run_next_task` one-entry outcome API. The active AI Manager wiki says no game code calls it yet; its cursor is in-memory, and `execute_tasks` ignores that cursor. `settle` still calls the unchanged batch `execute_tasks` method. The owner decision remains open: retain `execute_tasks` as a separate batch API with aggregate/stop-on-first-failure semantics, or supersede that work in favor of the Manager-facing one-task API. The aggregate task remains in `tasks/backlog/current/` but is not dispatchable until that decision is made.

The 2026-12-31 plan-executability-checker draft is a distinct later capability, not a replacement for aggregate results. Its thin-versus-full validation boundary is clear in the draft, but supported task forms, action-specific required fields, and the enforcing public caller remain review gates. Keep it in drafts and do not merge its scope into the aggregate task.

The missions-v2-profile-loading README has been reconciled to state these holds and to keep the separate Luna Rake pre-seeding / `KEEP=1` findings outside this generic EngineV2 workstream. No application code, specs, mission data, branches, or task lifecycle state were changed.

### 2026-12-23 — RS-100 / microwave unit material ids and alumina-silica liner: review result and open items (Claude review/planning)

**Review result**: The id fix is correct. VERIFIED against the live materials listing and the attached files: `aluminum`, `electronics`, `steel`, `copper` and `alumina` exist; `high_temperature_ceramics` did not and is replaced by 2x `alumina_silica_liner` (component, `blueprints/components/specialized`). The liner file matches `component_blueprint_v1.4`. REPORTED (Tracy, 2026-12-23): `check_json.py` shows 502 files, 0 parse errors, nothing unresolved. The 2026-12-22 entry on this topic is answered by this review and removed. Nothing below is closed until the owner or the code owner says so; remove each item when it is.

**Open, code (CALCULATED from reading origin/main, nothing run; owner states the engine will be updated to match the JSON)**:
1. `manufacturing/cost_calculator.rb`: every `required_materials` key needs a price in the EAP hash from `Tier1PriceModeler`, which reads a material file's `pricing` block, then config, then rarity. A component blueprint has no `pricing` block, so the liner has no price source; a missing price makes the COGS infinite. The code also multiplies `amount` by a per-kg price, so `2` with `unit: "unit"` is priced as 2 kg, not 56 kg. Partly covered (BOM rollup, not component units): `tasks/backlog/drafts/06-gameplay-economy-and-ui/2026-12-14-MEDIUM-REFACTOR-EAP-EARTH-PRICE-BOM-AND-TRANSPORT-ALIGNMENT.md`.
2. `manufacturing/assembly_service.rb` `check_material_availability`: matches inventory items by `name` and ignores `unit`. A component works only if an inventory item is named exactly `alumina_silica_liner`. No task covers this.
3. `models/blueprint.rb` (lines 15-16) reads `amount` only and ignores `unit`.

**Open, convention (owner and code owner)**:
4. Materials should be raw; finished things should be items or components. Several blueprints list both in one assembly list (`electronics` is a component counted in kg; the unit now counts a component in units). Decide the rule, then review how code resolves each kind. Grok's entry cited `planetary_i_beam_printing_unit` as a precedent for listing components; REPORTED, not checked.

**Open, data (owner decisions)**:
5. `alumina_silica_liner` requires Surface Harvesting Technology although it is made on Earth. Keep as a gate or clear it?
6. Liner waste is 5 percent (1.5 kg) but 2 kg is lost between 30 kg in and 28 kg out (efficiency 0.93); one number should change.
7. Liner production time (12 h), efficiency, quality scores and the 60:40 alumina:silica ratio carry no ASSUMPTION label; the ratio is unverified. The liner is dense (about 2.3 g/cm3), not fiber.
8. NASA's public records (NTRS 20205010871, 20230014145, the LSIC poster) name no lining material, so the liner is not tied to a real prototype.

**Status**: OPEN. Items 1-4 await the code owner; items 5-8 await the owner.

**Addendum 2026-12-31 — unit-aware material handling recheck:** Current GalaxyGame `develop` still has the three recorded limitations: `CostCalculator#calculate_cogs` multiplies every `required_materials.amount` by a price keyed only by material name and prints every quantity as kg; `AssemblyService#check_material_availability` matches inventory by item name and compares raw amounts without checking units; `Blueprint#materials` returns only each material's `amount`, dropping `unit`. The existing EAP draft addresses Earth-price/BOM/transport alignment but does not define component-unit conversion or inventory matching, so it is not a duplicate resolution for items 1–3. The specific liner JSON was not available in the Library during this check. Keep code items 1–3 and owner data decisions 5–8 OPEN; no code or material data was changed.

### 2026-12-27 — Printer family roles, shell-printer rename, craft/surface power bridge

**Status:** Owner direction captured in planning session; JSON/manifests still draft.

**Printers**
- Early missions: one general printer, preferably `3d_printed_fabricator_mk1` (I-beams, panels, mixed structural pieces).
- `planetary_i_beam_printing_unit` is later industrial mass production of I-beams when demand is continuous — not Demo/P1/P2.
- `regolith_shell_printer_mk*` is a separate large-format/boom construction printer. Its first job remains tank protective shells; its intended role extends beyond tanks. The current working name/description is too narrow: **rename PENDING**. Keep the current ID until a rename task defines the final name/ID.

**Power (craft vs settlement)**
- RTG is craft backup power, not the permanent settlement-grid source.
- Hull solar is for craft that do not enter an atmosphere. Use a deployable solar wing when hull solar is inappropriate.
- HLT hop/return uses battery power.
- Initial landed surface boost: fitted hull solar (where applicable) plus 4× compact solar panels on the craft frame, until fission is deployed.
- Owner settlement allocation remains P1 second fission and P2 third fission. Prototype retains RTG standby plus the compact-frame solar bridge. Live P1/P2 profiles or manifests may still say `solar_primary` or omit fission; that is data lag, not a change to owner intent.

**OPEN**
- Final working name/ID for the large-format boom construction printer.
- Whether the solar farm and early general printer stay on P1 or move together to P2 (power audit).
- P1/P2 manifest/profile reconciliation when the drafts are ready for update.

**Boundary:** Do not finalize rough mission JSON, assign the later industrial I-beam unit to Demo/P1/P2, close the power audit, infer hull-solar night output, or merge the large-format printer with the general fabricator. Do not block the demonstrator Rake work on these planning items.

**Addendum 2026-12-31 — frozen documentation cross-check:** The frozen `/docs` references are useful historical evidence, not current authority: `docs/architecture/units/initial_3d_printer.md` and `docs/architecture/units/3d_printed_fabricators.md` describe the early general fabricator family and its panels/I-beam outputs; `docs/reference/DESIGN_INTENT_ART_BIBLE_BLUEPRINT_VISUALIZATION.md` records the separate `regolith_shell_printer_mk1`–`mk3` sequential blueprint family and its technology/facility gates. These records support keeping the early general fabricator distinct from the boom-mounted shell/construction printer. They do not select a new name or ID for the latter.

The current active wiki (`docs/wiki/infrastructure/regolith_construction_and_printed_enclosures.md`, `docs/wiki/astronomy/sol_system_reference.md`, and the Sol buildup reference) already records the three separate roles, the first tank-shell job after partial tank fill/inflation, the P1 second/P2 third fission allocation, and the craft/surface power bridge. A targeted agent-tasks search found no existing rename task. Therefore the rename remains genuinely pending; retain `regolith_shell_printer_mk*` until the owner selects a name/ID and a reviewed rename task exists. The general printer and additional solar-farm P1/P2 allocation remains with the power audit. No JSON, manifest, blueprint, or operational-data files were changed.

**Addendum 2027-01-01 — power-audit and task-inventory cross-check:** The frozen printer references and current active wiki were compared again. The historical `docs/architecture/units/initial_3d_printer.md` and `docs/architecture/units/3d_printed_fabricators.md` describe the early general fabricator and its structural outputs; the frozen `docs/reference/DESIGN_INTENT_ART_BIBLE_BLUEPRINT_VISUALIZATION.md` records the separate `regolith_shell_printer_mk1`–`mk3` blueprint family and its named technology/facility gates. These reinforce the three-way distinction already captured in the active wiki: early general fabricator, large-format boom construction printer, and later industrial I-beam production unit. Historical power or performance descriptions in frozen documents must not be substituted for current mounted operational data.

A targeted search of the agent-tasks repository and directory review of the Luna mission-capability-map and relevant review folders found no separate shell-printer rename task and no standalone P1/P2 power-audit task in those inspected locations. The mission-capability-map README already contains a detailed power-audit evidence checklist, including P1/P2 fission representation, current printer identity and load, phase-specific time-aligned balances, and lunar-night storage/availability. Treat that checklist as the existing audit scope; do not create a duplicate audit task or assume its result. The final printer name/ID remains owner-pending. No JSON, manifests, blueprints, operational data, code, or wiki files were changed.

### 2026-12-27 — P1 minimum, printer roles, tank-shell sequence, and P2 tube tank farm

**Status:** Owner direction captured; mission JSON/manifests remain drafts.

- **P1 minimum:** PVE + TEU (gas conversion as needed), surface tank farm, tanks partially filled/inflated by the process chain, protective shells printed around those tanks, and enough power to run the chain. P1 receives the second fission unit; hull solar + 4× compact frame panels are the early surface bridge. A settlement solar farm and the general fabricator are not P1 minimum requirements; their joint P1/P2 placement remains open pending the power audit.
- **Sequence:** deploy inflatable tanks → partially fill/inflate through PVE/TEU → print protective shells around the tanks. Raw regolith is the bootstrap fallback; conditioned fine feed is preferred, but depleted feed is not mandatory.
- **Printers:** early general = `3d_printed_fabricator_mk1`; later industrial I-beam line = `planetary_i_beam_printing_unit` (not Demo/P1/P2); separate large-format boom printer = `regolith_shell_printer_mk*`, first job tank shells, broader role intended, rename pending.
- **P2:** print tube tank-farm mounts on P2; Mk1 multi-purpose cryo tanks (including N₂) fly as cargo and move into the farm after mounts are printed. Full tube sealing is later intent, not a P2 success criterion.

**Boundaries:** Do not rewrite P1/P2 manifests, invent the shell-printer name/ID, change P1 second/P2 third fission allocation, or close the power audit.

**Addendum 2026-12-31 — draft index consistency:** The active wiki already distinguishes the three printer roles and records the tank sequence: deploy tanks, partially fill/inflate through PVE/TEU, then print protective shells. The detailed Luna workstream READMEs also correctly leave the main general 3D printer and additional settlement solar farm's P1/P2 placement subject to the power audit. The top-level `tasks/backlog/drafts/README.md` had contradicted that direction by listing the main 3D printer as a fixed P1 payload and then saying its allocation was open. I corrected that summary: P1 now states the PVE/TEU power chain, tank-farm/shell sequence, boom-mounted large-format printer, and second fission unit; the main general printer and additional settlement solar farm are explicitly not P1 minimum requirements and remain jointly audit-dependent. No mission JSON, manifest, blueprint, operational data, or power-audit result was changed.

### 2026-12-08 — Luna Worldhouse construction sequence and legacy construction references

**What happened**: A current review of the Worldhouse wiki, construction code, and lunar construction references found older sequencing statements that need reconciliation with the current owner-confirmed Luna baseline. This is a documentation/implementation alignment item, not approval for code or mission-data changes.

**Current owner-confirmed direction**
- The initial crew occupies independently life-supported inflatable habitats inside the Marius Hills lava tube.
- Robotic sealing and development of the larger lava-tube Worldhouse continue alongside crew operations; the whole tube does not need to be sealed, pressurized, or made habitable before crew arrival.
- Initial Luna printing supports the lava-tube settlement first. Later manufacturing growth can support orbital I-beams, panels, and larger structures.
- The Worldhouse uses selective enclosure functions: opaque/regolith structural panels, selected transparent glazing, photovoltaic generation, and separate optical daylight collection/distribution with artificial-light supplementation.

**Evidence reviewed**
- `galaxy_game/lib/tasks/multi_mission_lunar_base_pipeline.rake` includes a legacy sequence that reports the lava tube sealed/pressurized before crew arrival. Its own output labels construction actions as simulated; it is an exploratory/demo Rake, not evidence of mission-complete runtime behavior or a current crew-arrival prerequisite.
- `docs/architecture/isru/3d_printing.md` says the first printed structure is solar-panel support and describes that as canonical across all worlds. This needs reconciliation with the newer Luna direction that initial printing supports the lava-tube settlement first and orbital structural production follows as the industrial base grows.
- `docs/architecture/simulation/construction_system.md` contains generic Worldhouse and construction descriptions that should be checked against the active Worldhouse wiki before being treated as current Luna sequencing requirements.
- Current code has partial transparent/solar panel type and covering workflows, but a `solar_cover_panel` or `solar_panel_array` material recipe does not demonstrate a complete electrical-generation/storage/distribution path. A focused search did not locate fiber-optic daylight collection/distribution behavior.
- `Structures::WorldhouseSegment#required_materials` and `Manufacturing::Construction::SegmentCoveringService` contain separate generic material/equipment requirement paths; these should be reconciled before either is treated as the canonical construction recipe.

**What needs review**
1. Confirm the active wiki direction supersedes the older generic solar-array-first sequence for Luna, while allowing other worlds to have different local priorities.
2. Ensure the Rake's simulated crew-arrival and pressurization order is not copied into mission profiles or tasks as a hard prerequisite.
3. Reconcile generic construction documentation with current owner intent and the actual Worldhouse/segment code paths.
4. Identify whether the panel/material workflow needs only tuning/integration or a real representation gap; do not invent panel recipes, equipment counts, or engineering values.
5. Keep photovoltaic electricity generation, fiber-optic daylight collection, transparent glazing, and artificial lighting as distinct functions even if some future assemblies integrate more than one.

**Status**: OPEN — current direction is recorded in `docs/wiki/infrastructure/worldhouse_engineering.md`; the conflicting/older references need review. No code, mission JSON, blueprint, operational-data, or Rake changes authorized.

### 2026-11-23 — Game loop, time-dependent checks, AI task dispatch, Sidekiq, TerraSim, and maintenance wiring
**What happened**: A source-level audit found several existing simulation, AI Manager, Sidekiq, TerraSim, and maintenance components, but their presence does not establish that the intended in-game operating loop is connected or complete. This is explicitly unfinished work and needs a focused implementation/reality review before anyone treats the runtime as operational.

**Important design clarification (Tracy, 2026-11-23)**: Not every operation should become a Sidekiq job. Many operations are lightweight checks against simulation time or world state — for example, whether a launch window has opened, a transit/production interval has elapsed, a shipment has arrived, or maintenance is due. These checks should be driven by the simulation/game-time mechanism (or appropriate event processing). When a check identifies work or a decision, the AI Manager evaluates what should happen; substantive work can then be dispatched asynchronously through Sidekiq. Independent work should be able to run concurrently. Do not convert every timer/check into a job, and do not make missions mutually exclusive execution slots.

**What I already checked** (read-only source inspection on `trmccormick/galaxyGame` main; no runtime execution or tests):
- `GameSimulationJob` is initially scheduled from `config/initializers/game_background.rb` and self-schedules after processing elapsed whole game days. Its pause/no-whole-day return paths appear to stop that chain. Pause/resume is an Admin testing/control facility, not a production player-facing time-control feature; review whether the test harness restarts the simulation job as intended, but do not treat player-facing pause/resume as a gameplay requirement.
- The simulation job calls `Game.new.advance_by_days`. Two separate files define a `Game` class (`app/models/game.rb` and `app/services/game_service.rb`); which definition Rails actually loads on the active path, and the complete subsystem call path, still need resolution.
- Game time is also updated from controller read/state paths. Establish whether those reads can advance or reset the time baseline without the corresponding simulation checks and subsystem processing.
- `config/sidekiq.yml` lists `critical`, `default`, and `low`, while inspected job classes declare other queue names (including `simulation`, `low_priority`, `coordination`, `operations`, `logistics`, `scheduling`, and `construction`). Runtime worker launch/configuration has not yet been checked, so the actual impact is unresolved.
- `LocationOperationsCoordinatorJob` exists and self-reschedules, but repository search did not identify a production startup caller. `LocationOperationsJob` attempts to dispatch multiple specialized jobs; their definitions and actual execution paths have not all been reconciled.
- `TaskExecutionEngine#start` currently describes and implements synchronous task execution. The inspected engine did not dispatch `ConcurrentTaskWorkerJob` or `TaskExecutionWorker`; repository search found no production caller for those workers. Existing specs alone do not demonstrate operational dispatch.
- `TerraSimJob` and `IdleTerraSimJob` exist, but no production invocation was found in the searches performed. Their scheduling, simulator persistence, simulation-time relationship, and connection to authoritative world state remain to be traced.
- `MaintenanceMonitorService` contains logging/stub behavior in the inspected methods rather than a demonstrated end-to-end condition-check → maintenance-task creation → assignment/execution → completion/next-due cycle. Other maintenance paths and callers remain to be inspected.
- `WormholeMaintenanceJob` self-reschedules, but its entry in `config/schedule.rb` is commented out. The scheduler plugin/runtime activation has not been established.

**What needs a second opinion / follow-up investigation**:
1. Map the authoritative simulation-time progression and event/check cadence. Identify which checks run on game-time advancement, which are event-triggered, and which (if any) need recurring wall-clock scheduling. Verify the Admin testing pause/resume behavior separately from normal production simulation, and ensure reading game state does not silently skip required processing. Do not add player-facing pause/resume controls or make them a production gameplay requirement.
2. Resolve the active `Game` class and trace the actual runtime call path from time advancement through world updates, AI Manager evaluation, and resulting operations. Identify duplicate/obsolete paths without assuming which one is authoritative.
3. Verify Sidekiq runtime configuration and worker startup (initializer, ActiveJob adapter, Docker/Procfile/deployment commands, scheduler activation, queue subscriptions). Reconcile declared queues with queues actually consumed.
4. Trace how AI Manager creates, prioritizes, sequences, defers, cancels, and dispatches work. Verify that independent tasks can execute concurrently while respecting shared resources and prerequisites. Distinguish task/mission planning from the execution workers.
5. Trace TerraSim scheduling and execution, how simulation intervals are selected, how results persist to authoritative celestial-body/environment state, and how TerraSim relates to (rather than duplicates or bypasses) the game-time loop.
6. Trace maintenance from time/state-based due checks through condition assessment, task creation, resource/parts availability, repair execution, completion, and rescheduling. Separate routine due checks from substantive repair work.
7. Reconcile all findings with existing specs and tests. Add or identify integration coverage for the real dispatch and feedback paths; do not treat inline job specs or synchronous service tests as proof of production wiring.

**Scope guardrails**: This is an audit/review item, not authorization for a redesign or immediate code changes. Preserve existing working mechanisms. Classify each path as working, partial, stubbed, disconnected, outdated, or unverified based on source and runtime evidence. Keep lightweight simulation-time checks out of Sidekiq unless a concrete reason requires asynchronous scheduling. Rake tasks and integration tests remain setup/validation tools, not the normal in-game operating sequence.

**Status**: OPEN — implementation wiring and runtime behavior are not yet verified; no code changes or tests performed in this audit.

### 2026-11-21 — Geosphere terrain layers, GeoTIFF/biome data, and hydrosphere integration
**What happened**: During wiki archaeology, the existing terrain documentation and implementation references were found to describe overlapping but inconsistent versions of the terrain data model. Owner clarification (Tracy, 2026-11-21): the geosphere terrain is a shared, layered data foundation consumed by all three player views — Planetary, Surface, and Settlement. Elevation has GeoTIFF-derived data; biome information is also part of the terrain data/design, and hydrosphere data participates in the terrain presentation. The geosphere model is already in place and TerraSim manages environmental evolution; this review is about documenting and verifying the existing terrain layers and their integration, not proposing a new terrain system. This remains a work in progress; some layers or connections may be incomplete.
**What I already checked** (documentation/search inspection only; no runtime validation):
- `docs/architecture/terrain/generation_and_rendering.md` describes NASA GeoTIFF as ground truth for Sol elevation, but says the generation layer produces pure elevation only with no biome classification, and describes `geosphere.terrain_map` as containing `elevation` plus metadata. It separately describes a Hydrosphere rendering layer using hydrosphere liquid information and elevation-based bathtub logic, regional biome grids, and geological features as distinct from biomes.
- `docs/developer/ADMIN_SYSTEM.md` describes `geosphere.terrain_map` as containing `elevation`, `biomes`, and `resource_grid`; it describes a NASA-derived biome layer and a hydrosphere-based water layer using hydrosphere state plus elevation.
- `docs/developer/MAP_SYSTEM.md` describes storing elevation, terrain, and biomes in the geosphere, while its integration checklist still marks the full import-to-render pipeline as needing integration tests.
- `docs/wiki/technical/sphere_models_and_interactions.md` assigns `terrain_map` to the Geosphere and describes biome relationships under the Biosphere. This creates a terminology/ownership question when biome grids are also represented in or alongside terrain-map data.
- Existing search results identify `TerrainSeeder` with a placeholder comment for storing decomposed terrain pending integration with the planet model, and older decomposition/import references describe separate geological, hydrological, and biological layers. These references need current-code verification before being treated as active architecture.
**What needs a second opinion**:
1. Establish the current canonical `geosphere.terrain_map` schema from the model, generators/importers, persisted examples, and consumers. Identify actual keys, grid dimensions/resolution, units, null/unknown conventions, metadata, and whether layer data is nested, stored separately, or derived at read/render time.
2. Reconcile the GeoTIFF/elevation and biome descriptions. Confirm which source files/datasets provide elevation and biome classifications, how biome data is associated with the geosphere terrain map and Biosphere regional biome relationships, and whether any generator still derives/fabricates biomes from elevation when source biome data exists. Preserve the distinction between geological surface features and ecological biomes.
3. Trace hydrosphere integration. Determine what is stored in the Hydrosphere model, what is stored in `terrain_map`, and what is derived for display from elevation, liquid composition, coverage, and distribution. Verify whether the documented bathtub logic is current and how it handles non-water liquids and bodies without surface liquids.
4. Inventory the other terrain-related layers and their ownership/status (for example geological features, resource deposits, temperature/climate, infrastructure/civilization, and units). Do not assume every visual overlay is a persistent geosphere layer; distinguish physical world data, sphere-owned state, derived overlays, and view-only presentation.
5. Trace the shared-data contract for all three player views: Planetary, Surface, and Settlement. Confirm that they consume the same authoritative terrain/world data while presenting different scales and interaction contexts; identify any duplicated data paths or view-specific transformations that risk creating divergent terrain state.
6. Classify each layer and pipeline segment as implemented, partially integrated, draft/design intent, or unverified. Identify missing tests and incomplete persistence/rendering connections. Do not treat old task-archive claims or documentation checkmarks as proof of current behavior without checking current code.
7. Recommend the smallest documentation reconciliation and any follow-up code investigation needed. Do not redesign the geosphere, TerraSim, or the three views as part of this review; do not implement changes in this review.
**Status**: OPEN — documentation archaeology and source/code verification needed. The active wiki should record confirmed architecture and clearly label incomplete or conflicting integration; unresolved questions remain here. No code or wiki changes authorized by this entry.

### 2026-11-24 — Evidence-based game-start snapshot and StarSim initial celestial positions

**Owner clarification**: A new universe should start from known real-world information as of the actual game-creation date/time, then advance on the accelerated game clock. Use authoritative data where available; derive constrained values where possible; generate only unavailable information. Preserve the source, epoch, assumptions, and generation seed. This same baseline principle applies to markets and other real-world starting information where it can be mapped meaningfully to the game economy.

**Current source findings (read-only inspection of `trmccormick/galaxyGame` main)**:
- `StarSim::SystemBuilderService` imports star and celestial-body records but does not calculate current astronomical positions.
- `CelestialBodies::CelestialBody` creates a `Location::SpatialLocation` record at `(0,0,0)` when one is absent. That is a placeholder, not an ephemeris result.
- `CelestialBodies::Star` does not currently have a matching spatial-location association/callback.
- The current `Location::SpatialLocation` schema/model has no explicit position-validity marker or calculated-at/source metadata. Record existence and finite coordinates therefore cannot distinguish a placeholder from a genuine valid origin.
- Sol source JSON contains orbital elements for many bodies but no current Cartesian coordinates. Generated-system JSON contains orbit definitions and may omit phase information. The importer does not currently turn these inputs into initial positions or persist a coherent current spatial state.
- Existing source data is heterogeneous: curated Sol may use meter-based `orbital_elements`; generated records may use AU-based `orbits`; distance-only fields also exist. Parent-body references must be respected for moons.
- The UI prototype now derives temporary display-only starting positions from available orbital distance, using a stable body/system-derived pseudo-random phase when phase is absent. This is a presentation fallback, not StarSim implementation and must not be mistaken for authoritative simulation state.

**What needs review / implementation planning**:
1. Define the new-universe initialization snapshot and epoch: default to the real-world current date/time at game creation, store it explicitly, and advance from that baseline using the accelerated game clock. Clarify how users may choose a historical/future start date if that becomes supported, without changing the default.
2. For Sol, identify and ingest authoritative ephemerides for the game-start epoch (Sun, planets, and available moons). Record source/provider, retrieval/validity epoch, coordinate frame, origin, units, precision, and transformations. Known current positions always take precedence over randomized phases.
3. For bodies without valid current coordinates, calculate a starting position on the available orbit. Use the orbit around the star/system reference for planets and the orbit around the parent planet for moons. If orbital phase/epoch is known, calculate phase for the game-start epoch. If genuinely unknown, select a random phase within the valid orbit and retain the seed/phase for reproducibility. If only orbital distance is known, use a clearly marked circular-orbit approximation; do not invent a period or dynamics without sufficient central-mass/other inputs.
4. Reconcile supported source schemas and units (`orbital_elements`, `orbits`, `distance_from_star`, `star_distances`, parent/moon nesting). Confirm which distances are heliocentric, which are parent-relative, and their units before converting. Do not mistake a star-distance measurement for a complete orbital solution.
5. Establish an explicit validity/provenance contract for `Location::SpatialLocation` and its API representation. Distinguish uninitialized placeholders from calculated coordinates, including a genuine valid origin position. Include calculated-at game time, frame/origin/units, and source/derived/generated status as appropriate.
6. Define runtime position advancement from authoritative game time. Initial snapshot values and evolving current positions must remain distinct from immutable source JSON/orbital inputs. Browser clients consume current positions and frame metadata; they do not calculate authoritative ephemerides.
7. Apply the same known → derived → generated initialization policy to market/economic starting data where a meaningful real-world mapping exists. Identify defensible sources and normalization for commodity prices, FX, and other indicators; preserve provenance; do not let external feeds continuously overwrite a running universe's simulated markets.
8. Add tests for source precedence, epoch/phase handling, unit conversions, parent-relative moon placement, reproducible random fallback, explicit position validity, and game-clock advancement. Verify runtime persistence/API behavior rather than relying only on importer unit tests.

**Scope guardrails**: This is a review/planning item for the main GalaxyGame implementation. Do not implement StarSim ephemeris ingestion, spatial schema changes, runtime position updates, or market-data ingestion as part of the UI prototype task. Keep the UI's temporary orbit-derived starting positions clearly display-only. Do not treat a randomized UI phase as a physical Sol position.

**Status**: OPEN — current importer creates zero placeholders and does not establish authoritative initial/current celestial positions; no main-app implementation changes or tests performed for this item.

### 2026-12-06 — Craft chassis identification, variant ids, and the Mk2 rename

This entry records code behavior that blocks the generic satellite Mk1/Mk2 split, and the draft data that depends on it. It does not authorize any code or data change. The JSON files named here are draft data on the owner's working copy, not live data. Code inspected: repository `main` (fetched 2026-12-05), by reading only.

**Verified code behavior (read, not run)**
- `Manufacturing::CraftFactory.build_from_blueprint(blueprint_id:, variant_data:, ...)` looks up `blueprint_id` through `Lookup::BlueprintLookupService` and raises if it is not found. After that check the blueprint is not used. The craft's data comes from `Lookup::CraftLookupService.find_craft(craft_id)`, where `craft_id` is `variant_data['craft']['id']`, else `variant_data['id']`, else the literal `"crypto_mining_satellite"`. The craft class comes from the data's `subcategory` or `craft_type`.
- `Craft::Satellite::BaseSatellite#default_blueprint_id` returns the fixed id `'generic_satellite'`. `has_mass_calculation.rb`, `has_blueprint_ports.rb` and `has_construction_costs.rb` all use `default_blueprint_id` to find the chassis blueprint. A satellite therefore takes its mass, port counts and construction costs from `generic_satellite`, whatever chassis the manifest names. No chassis id is read from the craft's own data.
- Renaming `generic_satellite` to `generic_satellite_mk2` would make those lookups fail until `default_blueprint_id` changes. A new `generic_satellite_mk1` would still report the large chassis's mass and ports.
- `Craft::VariantManager` is a second variant mechanism: base data at `operational_data/crafts/<craft>_data.json` and variants in a `variants/` folder. Whether satellites use it was not traced.

**Draft data affected**
- Chassis: `generic_satellite_mk1` (new small), `generic_satellite_mk2` (the existing large chassis renamed), and the wormhole concept drafts renumbered `generic_satellite_mk3`, `mk4`, `mk5`.
- Variants (craft operational data, found by `id`): draft `gcc_mining_comms_satellite_mk1`; the existing `crypto_mining_satellite` and `wormhole_stabilization_satellite` renamed as drafts `gcc_mining_satellite_mk2` and `wormhole_stabilization_satellite_mk2`. Draft template `craft_operational_data_v1.9` adds `chassis_blueprint_id`, which names the chassis a variant is fitted to. The proposed naming is function plus chassis suffix; the names are the owner's to confirm.

**Deferred code adjustments (logged only)**
- Read the chassis id from the craft data (`chassis_blueprint_id`) instead of the fixed `default_blueprint_id`, and fall back to `generic_satellite` for older files.
- Use the manifest's `blueprint_id` to build the craft, not only to check it exists.
- Replace the hard-coded `"crypto_mining_satellite"` default in `CraftFactory`.
- Update everything that uses the old variant ids before the renamed files replace the originals. Known or reported references: the manifest `crypto_mining_satellite_01_manifest_v2.json` (`craft.id`, `blueprint_id`), `celestial_bodies_controller.rb` (a query on `craft_type` `crypto_mining_satellite` and the manifest path), `ai_manager_controller.rb` (`gcc_mining_satellite_01_pattern`), `satellite_mining_scheduler_job.rb` (unit types), and rake tasks under `lib/tasks`. The full list was not traced.
- Read the `version` in each JSON file so v1.7, v1.8 and v1.9 craft files load together.

**Open questions**
- Confirm the variant naming pattern (function plus chassis suffix) and the id for each variant.
- Whether `Craft::VariantManager` or the craft lookup is the intended mechanism for satellite variants.
- Whether the old `generic_satellite` id should stay as an alias for `generic_satellite_mk2` during the transition.

Do not rename live files until the code and manifests above are updated.
**Status**: OPEN — code does not read chassis_blueprint_id yet; deferred code follow-up; no live data change authorized.

**Addendum 2026-12-31 — partial code reconciliation:** The current `develop` `CraftFactory` fallback is now `gcc_mining_satellite_mk2`, so the old hard-coded `crypto_mining_satellite` fallback is resolved. The rest of the chassis contract is not: `build_from_blueprint` checks that `blueprint_id` exists but still constructs from the craft ID in `variant_data`; `Craft::Satellite::BaseSatellite#default_blueprint_id` still returns `generic_satellite`, and no read of `chassis_blueprint_id` was found. Two stale call sites remain verified on `develop`: `gcc_mining_sat.rake` still loads `crypto_mining_satellite_data.json`, and `ai_manager_sol_test.rake` still queries `craft_type = 'crypto_mining_satellite'`. The December 31 sync reports a successful data transfer, but the exact renamed satellite JSON files were not available in the Library for content verification. The review bundle records the proposed `gcc_mining_satellite_mk2` ID; it does not resolve chassis lookup or the remaining Rake references. **Status remains OPEN** for chassis/blueprint wiring and stale callers. No live JSON or code was changed in this review.

### 2026-12-12 — Claude addendum: HLT Prototype flight profile, tank sizing and launch/orbit code (open owner decision d)

**What happened**: While reviewing a Grok tank-sizing proposal for the Prototype, the review found that the Prototype's starting point (Earth orbit vs lunar orbit) is not stated in the repo and that the game has no launch, propellant or orbit-insertion simulation. This adds a fourth owner decision to the three in the 2026-12-12 entry above. No code, Rake, JSON or manifest was changed.

**Evidence labels**: VERIFIED = read in the galaxyGame clone at HEAD 00b614f (2026-12-11). REPORTED = stated by the owner or in a pasted excerpt. CALCULATED = my arithmetic, not run in the game. ASSUMPTION = recalled real-world value, needs a source before it goes into any JSON. PROPOSED = recommendation. Note: file/line references in the earlier 2026-12-12 entry were taken at commit e340824; HEAD has moved, so lines may have shifted.

**Owner intent (REPORTED, 2026-12-12)**
- The Prototype is launched from Florida (Cape Canaveral) and does not return to Earth. The owner assumes it is in lunar orbit before landing, but says sources conflict on this. Satellite deployment is the only other planned job. Details are still being worked out.
- Grok proposed keeping the standard `lox_tank` + `methane_tank` (~50/55 m3, ~80 t propellant) and writing "one-way / base-support demo, ~80 t class" into `real_basis`.

**Tank arithmetic (CALCULATED; Isp about 360 s and the delta-v values are ASSUMPTIONS, need sources)**
- Mass before fuel: 163 t empty + 50 t payload = 213 t (handoff values).
- 80 t of propellant gives about 1.1 km/s. A lunar landing from low lunar orbit alone is about 1.9 km/s, needing about 150 t.
- Starting in low Earth orbit with own engines (about 5.9 km/s) needs about 920 t, the same order as the ~1,200 t already flagged for the Prototype tanks.
- The 80 t tanks fit neither case. Not returning removes ascent and return, not the outbound or landing burns.

**Code findings (VERIFIED, read from code, not run)**
- `lib/tasks/luna_mission.rake` L146-202: creates a generic `heavy_lift_transport` HeavyLander at Cape Canaveral, loads manifest cargo, then copies the items straight into the LUNA-01 settlement inventory. The craft never moves; no fuel, orbit or trip is modeled; the Prototype is not used. Cape Canaveral exists as a seeded settlement (owner paste of the seed).
- `lib/tasks/gcc_mining_sat.rake`: the satellite is built already at a "Planetary Orbit" location (L88-96), `satellite.deploy('orbital', celestial_body: earth)` is called (L213), and the "launch" is a USD payment to AstroLift (L216-219).
- `Craft::Satellite::BaseSatellite#deploy` (base_satellite.rb L49-55) and `Craft::BaseCraft#deploy` (base_craft.rb L279) only validate a location string and set `current_location` / `deployed: true` (and `orbiting_celestial_body`). No propellant use, release from a carrier craft, or orbit insertion. `BaseCraft#fuel_capacity` (L284) reads tank capacity only.
- One other caller of `satellite.deploy('orbital', ...)` was seen in an admin controller (celestial_bodies_controller.rb L1055-1063) by search only.
- Not checked: every other Rake task and service. The search was keyword-based (orbit, launch, propellant, insertion, deploy), so "no code found" is not proof that none exists.

**Related design notes (REPORTED from the Grok excerpt; PROPOSED where marked)**
- Early Luna cannot make methane (needs polar-ice hydrogen plus Mk2/Venus CO2), so early Mk1 carries its return propellant from Earth.
- Owner idea: Prototype tanks hold early LOX/volatiles so the TEU and PVE have storage; later Mk1 docks, takes the gases and frees the Prototype tanks.
- PROPOSED: each tank holds one contents type (oxygen must not share a tank with methane or other hydrocarbons; mixed regolith volatiles need their own low-pressure tank). A fluid path through the umbilical port is an ASSUMPTION; no code for it was found.
- The TEU/PVE need real power from the craft's wings and battery; the ~100 W RTG is night keep-alive only.

**Owner decision (d) — Prototype flight profile**
1. Starts in lunar orbit; tanks sized for landing plus margin (about 150 t at current mass); Earth-to-Moon leg is documented back-story only.
2. Starts in low Earth orbit with its own engines; tanks sized for the full leg (about 920 t) and a flight/propellant model is needed.
3. Another vehicle delivers it to lunar orbit (handoff); tanks as option 1; the handoff vehicle becomes a separate design item.
Also decide how the satellite is released (state flip as in the GCC Rake, or a real release step from the craft). Recommendation (PROPOSED): record option 1 as an unconfirmed working assumption so data work can continue, and do not edit tank files or write the "~80 t class" real_basis until (d) is decided.

**Status**: OPEN — draft only; owner decision (d) pending. No code, Rake, JSON, template or manifest change is authorized.

**Addendum 2026-12-31 — owner decision recheck:** No later owner decision was found for the HLT Prototype's launch/orbit profile, transfer sequence, tank sizing, or satellite-release mode. The current mission scaffold remains a finite `BUILD` sequence covering craft creation, flight, satellite release, landing, and inventory/AI Manager handoff; the exact operational profile and release behavior remain unconfirmed. Keep this item OPEN. No implementation approval or dispatch is implied. Operational JSON remains local/gitignored and must be reviewed from the local workspace or authorized share, not searched for or committed in GitHub.

### 2026-11-27 — Structure equipment engineering and Surface drill-down draft tasks
**What happened**: Four new draft tasks were created for the GalaxyGame project: (1) installed equipment and operational data audit, (2) structure and settlement engineering aggregation, (3) power and thermal capacity research, and (4) Player Surface structure selection and equipment drill-down research. These capture the agreed distinction between equipment-level properties, an individual structure's aggregate readout, and the separate settlement-wide roll-up. A structure is a reusable equipment container whether it is an orbital station, surface building, factory, agricultural dome, or installation inside a lava tube.
**What I already checked**: The task files were created on main in projects/galaxyGame/tasks/backlog/drafts/ by commit 4154aac6377df20f26b4c32b3d54a17dc1060861 (VERIFIED in the preceding session). All are marked draft; none was dispatched or authorized for implementation. The engineering sequence is data audit first, aggregation second, then power/thermal capacity research. The Surface UI task is research-only and must remain aligned with the shared structure/equipment hierarchy.
**What needs a second opinion**: Review whether the four scopes are narrow and correctly separated; confirm the dependency order and whether any task overlaps existing work; ensure structure-level aggregation is not conflated with settlement-level aggregation; and check that the Surface task researches how the existing Player Surface experience exposes the reusable hierarchy without prematurely specifying a different data model. Coordinate the structure-level data contract with the separate galaxy-game-ui prototype task.
**Task files**:
- [Installed equipment and operational data audit](tasks/backlog/drafts/2026-11-27-MEDIUM-ARCHITECTURE-INSTALLED-EQUIPMENT-DATA-AUDIT.md)
- [Structure and settlement engineering aggregation](tasks/backlog/drafts/2026-11-27-MEDIUM-ARCHITECTURE-STRUCTURE-SETTLEMENT-AGGREGATION.md)
- [Power and thermal capacity research](tasks/backlog/drafts/2026-11-27-MEDIUM-ARCHITECTURE-POWER-THERMAL-CAPACITY-RESEARCH.md)
- [Player Surface structure selection and equipment drill-down research](tasks/backlog/drafts/2026-11-27-MEDIUM-RESEARCH-PLAYER-SURFACE-STRUCTURE-DRILLDOWN.md)
**Next action**: Review the data-audit task first. Use its verified findings to refine the aggregation and power/thermal tasks before dispatch. Review the Surface task against the current Player Surface architecture and coordinate with the prototype task; do not dispatch either UI task until their boundaries and shared hierarchy are clear.
**Status**: OPEN — draft review only; no task dispatched and no implementation authorized.

### 2026-12-04 — Unit heat, overheating feedback, overclocking, and repair — design intent and open questions

This entry records owner-confirmed direction for how a heat-producing unit should behave on a craft such as the Mk1 GCC mining satellite, and the verified code state it must be reconciled with. It extends [Settlement Thermal Management](infrastructure/settlement_thermal_management.md) to craft-level units and does not authorize any code or data change. Code inspected: repository `main` at `ffcf64c` (2026-12-04), by reading only.

**Owner-confirmed design intent**
- A unit's data describes the heat it gives off. Electrical power drawn by a unit ends up as heat, so heat generated per operating mode follows that mode's power draw.
- Overclocking increases both power usage and heat output.
- Heat that is not removed (radiator or other rejection capacity too small) feeds back into the unit. The intended behavior is a shutdown on overheating, possible damage, and a service or repair step before the unit operates again.
- Whether damage occurs, and whether service needs a visit or an onboard repair robot, is a design and configuration option per unit or craft, not one fixed rule. Some systems may carry an onboard repair bot; others are serviced by a crew or robot visit.
- Health and damage state belongs in the `operational_data` of the running unit, not in the unit-type JSON. The type JSON describes the unit; the running unit's `operational_data` holds its current state.

**Verified code behavior (read, not run)**
- `heat_generation_kw` is read by no app or lib code. The wiki's thermal-field inventory lists it as a tools-script example only.
- The only thermal effect that reaches mining output is `operational_data['thermal_effects']['heat_dissipation_kw']`, set by a module effect of type `thermal_management` (`has_modules.rb`) and applied as +2% output per 10 kW in `cryptocurrency_mining.rb`. A radiator is currently a bonus, not a requirement. The wiki inventory does not list this path.
- The satellite tick (`base_satellite.rb`, `process_tick`) balances power generation against power usage and the battery. Heat is not part of it.
- `BaseUnit#operational?` returns false when `operational_properties.status` is `offline`, `disabled`, or `destroyed`. The mining path (`mining_units`) does not check it.
- `Units::Computer#overclock` raises only the mining rate. It does not change power usage or heat. The `operational_modes` block (standby, active, overclocked) of the computer JSON was not found read by the paths traced.
- `failure_rate` and `maintenance_interval_hours` on a computer are not read by the mining or power paths. `maintenance_interval_hours` is used as a production-time proxy in `material_processing_service.rb`.
- No unit health or damage state exists. Health percentages exist for solar panels on enclosed structures, and `Item#degrade` exists for stored items.
- `MaintenanceMonitorService#start_repair_drones` and `#start_advanced_maintenance` are stubs that log and return true.
- `Units::Computer` maps `power_consumption` and `mining_power`, not the key `power_consumption_kw`, so its own `power_usage` falls back to 10.0. `power_required_for_mining` reads `power_consumption_kw` directly and adds a fixed 35 kW.

**Open questions (no numbers to be invented)**
- Field names for a unit's live state (health or condition, overheated or needs-service flag, last-service time) inside `operational_data`, and how they relate to the existing `operational_properties.status` values.
- Which consequence each unit type uses on overheating (shutdown only, shutdown plus damage, repair robot required) and where that configuration lives.
- How the radiator relationship should work: keep the current bonus, move to a required capacity, or both. The radiator value is `heat_dissipation_kw` for now; the wiki's proposed `radiator_capacity_kw` is unused and remains a placeholder.
- Per-mode heat for units with operating modes, and what overclocking gains in output (the computer JSON's overclocked `resource_consumption_multiplier` is 1.5 against a power-draw ratio of 55 / 35, about 1.57; both are existing game values with no real basis).
- Repair mechanics: which units can repair what, the roles of repair robots (for example the MRR-100 in design docs) and repair kits, and what the Mk1 satellite carries, if anything. Damage amounts, repair times, and repair costs are blank until sourced.

**Deferred code adjustments (logged only)**
- Make overclock raise power usage and heat together with the mining rate.
- Add a heat balance (heat generated against heat dissipated) to the satellite tick.
- Honor `operational?` in the mining path, and map `power_consumption_kw` in `Units::Computer`.
- Review the fixed 35 kW baseline in `power_required_for_mining`.
- Replace the repair stubs with real behavior once the design above is settled.
- Update the wiki thermal-field inventory to include `heat_dissipation_kw`.

These are review questions, not a new implementation task list. Do not invent numerical thresholds, damage values, repair times, or fleet counts.
**Status**: OPEN — design intent recorded; no code change authorized.

### 2026-12-28 — Player inventory ownership, docked craft capacity, and settlement storage intent

**What happened**: Tracy supplied working game-economy intent separating player-owned inventory from settlement storage capacity. The intended model is that docking does not alter the player's book inventory, docked craft contribute storage capacity to settlement capacity checks, players may leave goods in base storage, market buy/sell orders consume settlement storage capacity, and players generally remain at bases while craft perform mostly automated missions, logistics, and transfers.

**What I already checked**:
- The live wiki has related but narrower material: logistics/market pages describe settlement markets and storage constraints; the skimmer page distinguishes tank capacity from inventory accounting in its craft-specific context.
- No existing live wiki page states this general player-inventory / docked-craft / settlement-capacity relationship as one coherent gameplay rule.
- Added the working intent to `docs/wiki/logistics/player_inventory_and_settlement_storage.md` and linked it from the wiki navigation.
- No runtime inventory/docking code, mission JSON, manifests, or demonstrator files were inspected or changed in this documentation pass.

**What needs a second opinion / follow-up**:
1. In a later read-only implementation review, trace how player-owned amounts, craft inventory, docked-craft capacity, settlement storage, and market orders are represented and checked.
2. Compare the actual behavior with the working intent above and record any mismatches without inventing APIs or transfer semantics.
3. Keep exact attachment APIs, metering, and "arrived with" accounting open until supported by source and an owner decision.

**Boundaries**: This is forgiving capacity math, not a finished fluid simulation or forced propellant merge into a player wallet. Do not infer physical tank merging, transfer behavior, or exact order-reservation mechanics. No P1/P2 manifest or tank-role rewrites, demonstrator changes, or runtime implementation are authorized by this entry.

**Status**: OPEN — working intent is documented; implementation alignment and exact inventory/docking/market mechanics remain uninspected.

**Additional owner direction — idle fuel and pad loss (2026-12-28)**:
- Fuel in a long-docked NPC or other idle craft may be transferred by ledger move to a different craft preparing to depart. This avoids stranded propellant without silently merging it into a player's personal inventory.
- Craft sitting on the pad incur propellant loss over time (boil-off / accounting loss). This encourages moving idle fuel to departing craft or base storage instead of leaving it on the pad indefinitely.
- These are working, game-friendly ledger rules, not fluid simulation. Exact transfer UI, loss rates, timing thresholds, and APIs remain unspecified.

**Follow-up**: In a later read-only implementation review, check whether the inventory and craft-ledger model can represent transfers between craft and base storage, and pad-related propellant loss. Do not prescribe UI, rates, or APIs before evidence and owner direction support them. Keep all previously recorded player-ownership, settlement-capacity, base-storage, market-capacity, and mostly-automated-craft rules intact.

**Addendum 2026-12-29 — related orbital cargo / market-location task found; design conflict unresolved**

The existing review task [`2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md`](tasks/review/phase07-depot-building/2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md) is relevant to this follow-up and should not be duplicated. It contains an older confirmed assumption that an orbital settlement has one settlement-wide marketplace and that buying is location-independent, with physical location applying only when loading goods onto a craft.

That assumption conflicts with the current wiki's **DIRECTION** under Orbital Settlements: because orbital structures are physically disconnected, the market system may need to work per structure rather than per settlement. The wiki labels this as direction under refinement, not a final decision. Current code still has one marketplace association on the settlement; `Logistics::InventoryManager.transfer_item` transfers between inventory records without enforcing a craft-docked-at-structure location rule. The inventory and craft models do have separate inventories and docking associations, but this does not settle the intended market/location contract.

**Disposition:** Keep the July 29 research task in `tasks/review/phase07-depot-building/`. Do not move it to drafts/backlog or treat its single-marketplace assumption as approved. Reconcile the per-structure-market direction with the current code and the newer player-inventory / settlement-capacity intent first. If the owner direction cannot be established from existing material, retain the conflict here and ask for a decision before rewriting or moving the task.

**Owner clarification — orbital market alternatives (2026-12-29; still OPEN)**

The distinction is physical connectivity. A settlement on a celestial body's surface can operate as one marketplace because its facilities are treated as one connected settlement. Orbital structures are physically disconnected, so the market needs a way to account for where goods are actually available. Two alternatives remain under consideration:

1. **One settlement market with shuttle logistics:** Keep one marketplace for the orbital settlement and use shuttles to move purchased/sold goods between the market and the structure where a player or NPC craft is docked.
2. **Structure-specific sections within the settlement market:** Keep one settlement-level market presentation, but provide a section for each orbital structure. Players and NPCs dock at a structure to pick up items or sell goods through that structure's section. This implies inventory storage at each orbital structure for goods committed to or acquired through its market section.

The second option therefore raises an unresolved storage question: how much inventory is held at each orbital structure, how that inventory is represented against the settlement market, and how it is supplied. Neither option is selected. Do not treat the current code's settlement-level marketplace association as resolving the design, and do not prescribe shuttle behavior or orbital storage rules until this is decided.

**Addendum 2026-12-31 — owner-confirmed market direction and read-only code alignment check:** The active wiki now resolves the earlier orbital-market alternatives. A settlement has one shared market, including an orbital settlement with physically disconnected structures; the market is not divided into per-structure sections or item inventories. Physical movement remains separate: surface logistics robots handle local movement, LTR-100 is the candidate spacecraft-to-orbital-structure last-mile capability, and the planned Luna cargo-transport craft is the expected inter-structure orbital transport capability. This supersedes the earlier unresolved choice between a structure-specific market and a shared market with a separate shuttle proposal. It does not mean goods are physically present everywhere at once.

A read-only source check against GalaxyGame `develop` found:
- **Market ownership:** `Settlement::BaseSettlement` has one `Market::Marketplace`; `Marketplace` belongs to a settlement; `Market::Order` belongs to a market condition, an orderable entity, and a base settlement. This matches the shared settlement-market model.
- **Separate ownership and containers:** `Player` has its own inventory; `Craft::BaseCraft` has its own inventory, a polymorphic owner, and a polymorphic `docked_at` association; `Item` has a polymorphic owner. `Inventory#determine_default_owner` defaults to the inventoryable's owner or the inventoryable itself, which can preserve player ownership for items initially recorded in a player-owned craft inventory.
- **Transfer ownership risk:** `Logistics::InventoryManager.transfer_item` creates the destination item with the destination inventoryable as owner rather than preserving the source item's owner. If this method is used for a player depositing goods into base storage, that would change the recorded owner. A targeted repository search did not surface a current caller, so this is a potential behavior in the generic transfer method, not evidence of a live transfer path.
- **Capacity gap:** `HasUnitStorage#storage_capacity_by_type` and `Inventory#inventoryable_capacity` calculate from the inventoryable's attached `base_units`. The inventory capacity path does not include `docked_crafts`. `Settlement::OrbitalSettlement#total_storage_capacity` sums structure capacity, but `Inventory#inventoryable_capacity` does not call that method. The inspected capacity checks therefore do not establish the owner-intended aggregation of docked-craft and structure capacity.
- **Market capacity gap:** `BaseSettlement#npc_buy_capacity` consults the settlement inventory's available capacity for NPC buy capacity. The inspected `Market::Order` and `Marketplace#place_order` paths do not show a general capacity reservation/check for all buy and sell orders. `TradeExecutionService` removes seller inventory and records a supply-chain item as awaiting launch; it does not directly place the purchased goods into the buyer's inventory. The broader owner-intended order-capacity behavior is not established by these paths.
- **Fuel ledger and pad loss:** No current implementation of idle-craft propellant ledger transfer or time-based pad boil-off/accounting loss was found in the inspected craft, inventory, and logistics paths. `Craft::BaseCraft#process_tick` delegates ticks to installed units/modules/rigs and contains no general craft fuel-loss rule. This is a source-review finding, not proof that no specialized implementation exists elsewhere.

The older review task `tasks/review/phase07-depot-building/2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md` should be retained for provenance, but its structure-specific marketplace and shuttle-alternative framing is stale. Its remaining useful scope is a bounded audit of ownership-preserving storage, capacity aggregation, market-order capacity, and the actual LTR-100 / Luna cargo-transport data and transfer paths. Do not dispatch or duplicate it in its current form; revise its research questions against the current wiki direction first.

**Status remains OPEN:** the owner-confirmed design is documented, but source review shows gaps between that intent and the inspected implementation. No runtime behavior was changed, no tests were run, and no new task or implementation dispatch was authorized.

### 2026-07-31 — Gemini Lava Tube Outpost specs (SPEC-2026-LTH-001 + SPEC-2026-VIS-002) review gaps
**What happened**: Gemini produced two design specs for a lava tube settlement type: architecture spec (two-tier layout, ISRU pipeline, unit catalog, phased deployment, Mars vs Luna matrix) and visual assets spec (structural details + lighting/FX for surface units, power infrastructure, subterranean habitats). Solid design foundation but gaps between design intent and implementation mapping.
**What I already checked**: Reviewed both spec files and the full chat log. Confirmed ISRU chain (harvester → TEU → PVE → depleted regolith) maps to existing game systems (TEU/MPVE units exist). Confirmed Mars vs Luna distinction is sound. Confirmed unit layer task (`2026-07-13-HIGH-FEATURE-UNIT-LAYER-RENDERING`) has inconsistent status (in completed/ folder but YAML says `active`).
**What needs a second opinion**: (1) Should these specs become an implementation task, or does Claude want to refine them first? (2) What material costs and production times should each unit have in the game? (3) How do these units map to existing blueprint definitions — are new blueprints needed or do existing ones cover similar ground? (4) Should precursor deployment be a separate rake task or extend `luna_mission:execute`? (5) Mars vs Luna lava tube specs — any differences in equipment requirements between the two beyond what's already documented?
**What needs from Gemini**: (a) Material cost ranges for each unit (harvester, TEU, PVE, solar array, RTG, habitat pods, spin-gravity core, etc.); (b) Production/build times; (c) Which existing game systems these map to; (d) Any additional design questions before implementation scoping.
**Status**: OPEN

### 2026-12-20 — Atmosphere dust follow-ups (Claude review/planning)

**Status**: OPEN — items 1 to 4 each need an owner or reviewer action; none blocks other work. The Atmosphere dust task itself is closed: `tasks/completed/2026-12/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md` (closure commits agent-tasks `ec53d9ca`, `68bc5a7c`). The fix is on galaxyGame `upgrade/rails-8.2` (`69b5e086`, `a5e511e9`); focused specs 93 examples, 0 failures (REPORTED from Tracy's terminal run, not re-run by the closing session).

1. **Independent read of `a5e511e9`.** Its code was proposed by the chat reviewer, so it has no independent GO. A GitHub-capable agent other than Claude (ChatGPT or Grok) should check the reader returning the stored Hash, the nested Psych/JSON rescue, and the four new specs. Next action: Tracy assigns the reader.
2. **Raw legacy row.** Obtain one raw legacy `dust` string from a real row, or confirm none exist, then add a spec using that exact string. The tagged-YAML `permitted_classes` list (`Symbol`, `ActiveSupport::HashWithIndifferentAccess`) is currently a guess.
3. **Malformed-dust policy (owner design decision).** Malformed or non-Hash dust becomes `{}`, and `increase_dust` then starts from `0.0`. Options: keep `{}`, log a warning in `normalize_dust_value`, or raise. This is the disputed "no plausible numeric zero" criterion.
4. **Persistence assertion.** Add a spec asserting `read_attribute(:dust)` on a freshly loaded record is a Hash, not a String. The current reload specs read through the normalizing reader and would also pass for a stored string.
5. **Evidence not produced** (development-row classification and the 48/81 figure, production N/A, Psych stack trace, caller and key inventory, baseline comparison): not performed, no defect known. Do only if items 1 to 4 show a need.
6. **Separate, not dust:** GitHub reports 35 Dependabot vulnerabilities (3 critical) on the galaxyGame default branch.


---

## Migrated legacy wiki review register (2026-12-20)

The former `galaxyGame/docs/wiki/NEEDS_REVIEW.md` was consolidated here so the project has one authoritative review register. This section preserves its recorded questions and findings pending reconciliation with existing entries above. Where a topic is already covered by a current entry, the current entry remains authoritative; do not create duplicate work. Topic-page links below remain useful design context, but unresolved decisions and actionable gaps belong in this project register.

> **Wiki section:** Technical · **Status:** focused open questions, not an implementation task list  
> **Last reviewed:** 2026-12-07

This page tracks concrete unresolved questions and verified implementation gaps that affect GalaxyGame gameplay, simulation behavior, system data, APIs, and player-facing systems. It is a review register, not an implementation task list or a request to build comprehensive infrastructure without a gameplay need. Do not duplicate or redirect work already being handled separately in the external `agent-tasks` repository.

## 1. GalaxyGame API and dashboard integration

**Question:** What data does the existing Python/JavaScript dashboard need, and how should the GalaxyGame API provide it?

The dashboard is a separate application written by the owner's friend. It connects to EVE Online's API; GalaxyGame is reusing selected JavaScript and interaction patterns, not porting EVE Online or adopting its game model.

- Inventory the actual data consumed by the reusable JavaScript (map nodes, identifiers, positions, links, labels, selected-object details, and route information).
- Define GalaxyGame API responses that adapt the game's existing models and relationships to those needs.
- Change the JavaScript where its current assumptions or features do not support GalaxyGame's views and navigation.
- Keep game rules and authoritative state in GalaxyGame. The API is the translation boundary; it must not force the database or game model to imitate the source dashboard.
- Keep Galaxy View (physical neighborhood), System View (local system layout), and Wormhole Network (connectivity) distinct.

**Scope guardrail:** Reuse working JavaScript where it helps. Do not preserve EVE-specific assumptions merely for compatibility, and do not build a generalized mapping framework before a concrete view needs it.

**Addendum 2026-12-31 — independent static review by ChatGPT:** I reviewed `a5e511e9` directly; the Atmosphere model and spec files at that commit are byte-identical to current GalaxyGame `develop`. The reader returns a Hash, parses legacy strings through `Psych.safe_load` with a JSON fallback, normalizes keys, and the `before_validation` callback writes the normalized value before a save. The rescue structure is coherent for the tested malformed YAML/JSON cases. **Review disposition: PASS WITH NOTES** for the current implementation shape; this is not owner sign-off or a test rerun.

The current spec has nine dust-focused examples. It covers Hash creation/reload, nil, YAML assignment, malformed strings, arrays, `increase_dust`, a legacy string stored directly in the database, malformed flow syntax, and in-place mutation. The legacy-row example proves the raw database attribute is still a String before the reader normalizes it; the create/reload and mutation examples read through the accessor and do not prove that a normal save persists a raw Hash. A direct `read_attribute(:dust)` assertion after save/reload is still missing if the desired invariant is that the stored JSON column itself is always a Hash. No actual legacy row was available, so the permitted-class list remains unverified. Malformed values still silently become `{}`; the owner policy decision remains open. Items 2–4 therefore remain OPEN; item 1's independent code read is complete with these notes. The 93-example focused result remains reported, not independently rerun.
