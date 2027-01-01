# Needs Review

**Purpose:** A short active queue of owner decisions and specific reviews that are waiting now. This is not a project diary, issue history, or a list of every known future improvement. **Active items at this checkpoint: 22.**

## What belongs here

- A decision the owner must make before a specific design or task can proceed.
- A concrete independent review or evidence check that is actually waiting.
- A newly discovered, source-backed discrepancy that has no canonical task/draft yet and needs a disposition.

## What does not belong here

- Completed work, closed review findings, or superseded tasks — move those intact to `archive/NEEDS_REVIEW_RESOLVED_YYYY-MM.md`.
- Work explicitly paused, deferred, or not awaiting review — move it intact to `archive/NEEDS_REVIEW_DEFERRED_YYYY-MM.md`.
- Implementation/research work already covered by a canonical task draft — update the draft and workstream README; do not duplicate its full scope here.
- Session logs, full code walkthroughs, test output, long historical context, or speculative fixes — keep those in dated summaries/handoffs or the task itself.
- A general backlog of possible improvements.

## Entry format

Each active item should be short:
- **Question / blocker:** the exact decision or review still needed.
- **Canonical context:** links to the wiki, existing draft/task, or source-backed report.
- **Next disposition:** the smallest next review or owner decision.

Do not append dated narrative addenda to an existing entry. Update the concise question when its state changes. When the item is resolved, deferred, or fully represented by a canonical draft, remove it from the active queue. Use a dated archive when the resolution/deferment history or unique context is worth preserving; do not archive stale wording solely for traceability.

## Maintenance

- Review existing drafts, completed/deprecated tasks, canonical wiki pages, and current source before retaining or adding an item.
- Reuse an existing draft when it already covers the work. Create a new draft only when a distinct bounded assignment is justified.
- Preserve historical evidence when moving entries to the dated archives.
- Before committing, inspect the diff and verify that every removed item has a canonical destination and every retained question remains actionable.
- Draft creation and review preparation do not authorize promotion, dispatch, or implementation.

## Editing rules

- Keep active entries concise and actionable. Use the structured fields above; include exact source branch/commit when reporting implementation evidence.
- Do not append dated narrative addenda to active entries. Update the concise question, evidence, owner-intent, draft-link, or next-disposition field only when its state changes.
- Preserve each source entry's complete text when moving it to an archive. Do not silently delete details or move fragments under another heading.
- When a legacy entry with a Status line is resolved, update only that Status line with the evidence-backed disposition, then move the complete entry unchanged to the resolved archive. For structured entries, update the next disposition before archiving.
- Deferred items are not resolved. Preserve their full text and reason in the deferred archive.
- Context entries may be removed from the active queue when their current actionable question is represented by a separate consolidated active item or canonical draft. Carry forward useful findings, decisions, links, and necessary provenance into the current record; preserve a verbatim copy only when it contains unique evidence or historical context worth retaining.
- A refreshed active item is a new current summary, not an in-place edit of stale wording. Remove the old active entry and append the refreshed item at the very end of the active queue. Link canonical drafts and carry forward useful information; do not create a verbatim archive copy solely to retain the old wording.
- Before committing, inspect the diff and verify every removed item has exactly one appropriate disposition: a refreshed active entry, a canonical task/wiki/workstream destination, or a dated archive when the item is resolved or deferred.
- When investigation produces a refreshed item that still needs later review, remove the stale original from the active queue and append the concise refreshed entry at the very end of the active entries in this file. Never leave the old and new versions active together or place the replacement beside the original. Carry forward useful findings, decisions, links, evidence, and necessary provenance into the refreshed entry or its canonical task/wiki/workstream destination. Do not make a separate archive copy solely to preserve the old wording.

---

## Escalation triggers — add an entry here when:

- Any file operation touches data/json-data/ or another gitignored path
  (wrong location, git add -f, revert of a move+tracking commit — this
  class of bug has hit 3 times, always needs a second check)
- A task is marked "complete" but the completion claim was not independently
  re-verified in the SAME session (e.g. you fixed something and inferred it
  works, but didn't re-run the actual test/rake/grep after the fix)
- A task's fix touches a system another already-completed task built
  assumptions on top of (cross-task dependency risk)
- Two research/design documents disagree about the same system
- You catch yourself repeating an identical action/output 3+ times without
  progress — stop, write an entry here, don't keep retrying

---

## Entry template

### [DATE] — [short question or blocker]

- **Question / blocker:** the exact decision or review still needed.
- **Current source evidence:** repository, branch/commit, and verified behavior; state access limits.
- **Canonical owner intent:** active wiki link or the precise owner decision still open.
- **Canonical draft:** one canonical task/workstream link, or `none` with a reason.
- **Next disposition:** the smallest next independent review, evidence check, or owner decision.

---

## Current entries

### 2026-12-31 — EngineV2 bus registration and runtime routing review

- **Question / blocker:** Does the current EngineV2 bus-registration path still satisfy the completed July 2 hub-bus contract, and is the persisted routing table actually consumed to move resources?
- **Current source evidence:** GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306`: `register_to_bus_from_effect` returns success when no settlement exists, hardcodes registered port direction to `in`, skips a port with no available capacity and continues to return success, and does not call the existing `register_bus_routing_rules` method. The routing-rule helper also returns success if the hub is missing. This is source evidence only; resource-flow consumption has not been traced or runtime-tested.
- **Canonical draft:** [`2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md`](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md) — read-only historical/current contract reconciliation; remains draft.
- **Next disposition:** Independently review the existing research draft and verify its historical task/commit/spec references. Do not create a duplicate task or implement a bus redesign.

### 2026-12-31 — Factory-before-build follow-ups: three research drafts

- **Question / blocker:** What is the smallest evidence-backed follow-up for the accepted F-01 volatile accounting concern, F-02 Sabatier landed-input-cost coverage, and seeded Earth/Venus transit fallback coverage?
- **Canonical plan:** [factory-before-build follow-ups README](tasks/backlog/drafts/factory-before-build-followups/README.md).
- **Drafts:** [F-01 volatile-release mass/accounting](tasks/backlog/drafts/factory-before-build-followups/2026-12-31-HIGH-RESEARCH-VOLATILE-RELEASE-MASS-ACCOUNTING.md); [F-02 Sabatier landed-input-cost coverage](tasks/backlog/drafts/factory-before-build-followups/2026-12-31-MEDIUM-RESEARCH-SABATIER-LANDED-INPUT-COST-COVERAGE.md); [Transit seeded-body fallback coverage](tasks/backlog/drafts/factory-before-build-followups/2026-12-31-MEDIUM-RESEARCH-TRANSIT-SEEDED-BODY-FALLBACK-COVERAGE.md). All are read-only research drafts, not implementation or test tasks.
- **Current code evidence:** F-01 service updates gas percentages but does not visibly reconcile gas mass, total atmospheric mass, or pressure; current spec checks percentages only. F-02 current NPC pricing tests already cover some local-vs-import behavior, but the pricing method does not visibly roll up imported feedstock landed costs; historical removed assertions need recovery. TransitEngine uses fallback when orbital data is absent; synthetic fallback is tested, but the seeded Earth/Venus example does not assert which path is used.
- **Next disposition:** Independent review of the three drafts; research only after normal approval. Preserve the accepted GO for the original merge and do not reopen F-03 dynamic-path coverage.

### 2026-12-31 — Dependabot alert state and security triage

- **Question / blocker:** Tracy reported five Dependabot alerts on the GalaxyGame default branch (three high, two low) in the December 28 review. What is their current state, affected dependency/path, fix availability, and production exposure?
- **Evidence status:** The count is owner-reported historical information; current live alert state was not available through the repository inspection in this pass. Do not present five as a verified current count.
- **Next disposition:** Recheck the repository's current Dependabot alerts in an authorized GitHub security view, then triage each alert separately. This is independent of the accepted `fix/factory-before-build` GO and its code follow-ups.

### HLT Prototype bootstrap → AI Manager handoff — independent architecture review pending

- **Question / blocker:** Does the focused review package establish the smallest truthful path from HLT landing and named-settlement initialization to AI Manager-owned equipment deployment, robot operation, persisted outcomes, and finite Rake exit?
- **Canonical package:** [bootstrap and Manager handoff README](tasks/backlog/drafts/03-hlt-prototype-launch/bootstrap-and-manager-handoff/README.md) and [architecture review draft](tasks/backlog/drafts/03-hlt-prototype-launch/bootstrap-and-manager-handoff/2026-12-13-HIGH-ARCHITECTURE-HLT-PROTOTYPE-BOOTSTRAP-MANAGER-HANDOFF-REVIEW.md). Both remain drafts.
- **Current evidence:** The prior Claude inventory-to-active-unit review and response are preserved in [context history](archive/NEEDS_REVIEW_CONTEXT_2026-12.md). The completed Manager runtime-entrypoint review found no production Manager constructor/tick caller; the current source has a Manager class but does not establish the recurring runtime handoff. The owner sequence requires Manager ownership after landing/settlement initialization; the exact bridge to TaskExecutionEngineV2 remains unresolved.
- **Next disposition:** Independent review of the focused package against current source, current HLT/AI Manager wiki, and exact task/data dependencies. Keep the broader AI Manager strategy work parked. No implementation, promotion, or dispatch is authorized.

### 2026-12-31 — Missions V2 tracked-data, parameter, and port-contract review

- **Question / blocker:** Do the current tracked and owner-local Missions V2 files, task references, parameter bindings, port schemas, and validation tools agree with the owner-approved authoring contract?
- **Current source evidence:** GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` has one tracked V2 profile and two tracked task files; no mission-plan/phase JSON or `check_json.py` / `check_mission_v2.py` validator script appears in the tracked tree. `TaskExecutionEngineV2#parameterize_task` still substitutes only `$target_body` inside `steps`. `connect_units` treats port labels as descriptive and defaults most units to `internal_unit_ports`; the v1.9 adapter projects schema to legacy counts. `luna_mission.rake` appends `_v2.json` to task refs under `tasks_v2/`, so already-suffixed refs need exact verification.
- **Canonical workstream:** [Missions V2 profile loading and authoring cleanup](tasks/backlog/drafts/missions-v2-profile-loading/README.md) and [EngineV2 work plan](tasks/backlog/drafts/missions-v2-profile-loading/ENGINEV2-WORK-PLAN.md).
- **Existing drafts to reconcile:** [profile-data inventory](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-MISSIONS-V2-PROFILE-DATA-INVENTORY.md), [profile/plan loader](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md), [bus routing](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md), [connect-unit port compatibility](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-31-HIGH-RESEARCH-ENGINE-V2-CONNECT-UNIT-PORT-COMPATIBILITY.md), and the focused phase/task/parameter drafts indexed by the workstream README.
- **Next disposition:** Confirm whether the missing plans/phases and validator are local ignored/untracked files, approve the schema/reference decisions, then review the existing research drafts. The profile-data inventory draft now includes validator discovery. The December 23 long-form list is preserved in [context history](archive/NEEDS_REVIEW_CONTEXT_2026-12.md); its future design/numeric questions are deferred. No implementation is authorized.

### HLT craft/mission data, hardware fit, and battery compatibility — review against current local files

- **Question / blocker:** Do the current HLT Prototype hull, manifest, unit operational data, robot records, charging modules, and battery records satisfy the owner-confirmed HLT class/fit and power intent?
- **Canonical intent:** [HLT Prototype wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md) and [HLT workstream README](tasks/backlog/drafts/03-hlt-prototype-launch/README.md).
- **Existing drafts:** [HLT Prototype data review](tasks/backlog/drafts/02-json-data-review/2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md) and [robot/craft battery unit support](tasks/backlog/drafts/02-json-data-review/2026-12-11-MEDIUM-ROBOT-AND-CRAFT-BATTERY-UNIT-SUPPORT.md). Keep manifest mass/dimension fit, operational-data/template compatibility, and later runtime/battery code work as separate scopes.
- **Evidence boundary:** The detailed 2026-11-28 through 2026-12-11 notes are preserved in [context history](archive/NEEDS_REVIEW_CONTEXT_2026-12.md). The actual local HLT blueprint/manifest/operational-data files were not present in the tracked GalaxyGame `develop` tree inspected here; do not treat old Claude handoff statements or Library copies as proof of current local state.
- **Next disposition:** Reconcile the two existing drafts against the current HLT wiki and actual local files when available. Update the canonical wiki only for owner-approved decisions. Do not modify JSON, code, Rake, or templates in this planning pass.

### AccessPoint legacy enum investigation — owner authorization pending

- **Canonical task:** [2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md](tasks/backlog/current/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md) remains in current backlog.
- **Review state:** Grok returned PASS WITH NOTES against `upgrade/rails-8.2` at `87dcff80a915c639de8f11a9a5f56988ba840bfd`. The review found no mandatory task-content revisions; it did not run the code or authorize implementation.
- **Owner decision:** Is the legacy `Structures::AccessPoint` enum non-persisted with an explicit type, schema-backed, or deferred/otherwise handled? The investigation must also finish static consumer/load-path analysis.
- **Next disposition:** Tracy explicitly authorizes the read-only investigation before dispatch. No dispatch, code change, or schema change is authorized by this planning session. Full review history is in [context archive](archive/NEEDS_REVIEW_CONTEXT_2026-12.md).

### 2026-12-31 — Local subagents may silently run on another model

**What happened**: A Haiku-run edit trial reported success via `OllamaExecutor`, but neither Ollama server logged a chat request from that laptop.

**Why it matters**: `rules/AGENT_ROUTING.md` says these agents run locally at zero cloud cost. That is not shown, so usage and test results may be wrong.

**What I already checked**: The 2018 agent file names `qwen3.5:27b`, which is retired. `Ollama.agent.md` names no model. Fallback to the chat model is the likely cause, not confirmed.

**Needed**: Fix the `model:` lines and paths on each laptop, then repeat a small edit test and confirm it in the server log.

**Status**: OPEN

**Addendum 2026-12-31 — routing policy reconciliation:** A read-only check of the current canonical `rules/ORCHESTRATION.md` shows that current delegation is selected by actual task fit, tools, repository access, reliability, evidence needs, and availability; it explicitly permits same-model or heterogeneous subagents and requires the actual runtime/capability to be confirmed rather than assumed. The separate `rules/AGENT_ROUTING.md` is explicitly marked **HISTORICAL / NON-AUTHORITATIVE** and says not to use its June 2026 routing tables or local/cloud cost claims as current policy. Therefore, the unresolved issue is narrower than the original wording: verify whether the reported edit trial actually invoked the intended local Ollama model/runtime, not whether all subagents are required to be local or Qwen-based. The 2026-12-31 handoff reports that the 2018 `OllamaExecutor.agent.md` names retired `qwen3.5:27b`, `Ollama.agent.md` has no `model:` line, and both contain laptop-specific paths; it also reports that the M4 lacks the executor file. Those local-file observations and the suspected fallback remain **REPORTED**, not independently verified from the current GitHub repository. The exact local configs and server logs are not available in this repo review. Keep this entry OPEN until the relevant laptop configs and request logs are inspected together; do not create a generic model-routing task or change routing policy from this evidence alone.

### 2026-12-31 — Sol JSON source selection differs by entry path

**What was checked (source-verified, read-only):**
- The owner clarified that `sol.json` is the intentionally slim testing subset and `sol-complete.json` is the fuller current dataset. Both may change; neither is a final/frozen contract.
- Main-app `Lookup::StarSystemLookupService#fetch('Sol')` and `#fetch('SOL-01')` explicitly prefer `sol.json`, with `sol-complete.json` as fallback.
- `galaxy_game/db/seeds.rb` invokes `SystemBuilderService.new(name: 'sol-complete')`, which resolves the fuller file by filename.
- `SystemGeneratorService#generate_from_predefined_data` passes the system identifier to `SystemBuilderService`; for `SOL-01`, the lookup special case selects the slim `sol.json`.
- `SystemBuilderService#normalize_celestial_bodies_structure` supports both the grouped-hash and flat-array formats. The existing lookup spec tests Sol name/identifier resolution but does not assert which source file is selected or the body inventory.
- The current UI prototype mirrors the same lookup preference. Its read-only development JSON mount is not a production source-selection policy.

**Why this matters:** the direct seed path and identifier-based predefined-system path can build different Sol body inventories from the same data directory. This is a source-level difference; runtime consequences or gameplay impact have not been established. The earlier Earth field comparison only established equality for the Planetary fields reviewed, not equivalence of the full Sol datasets.

**Needed owner decision:** confirm whether the different entry-path behavior is intentional, or establish one explicit source-selection rule. If `sol.json` is only a test subset, determine how that test role is selected without silently making it the default for identifier-based system construction. Preserve the owner's expectation that Sol JSON and its schema will continue to evolve.

**Boundaries:** planning/reconciliation only. Do not change lookup code, seed behavior, JSON data, fixtures, tests, or production/API behavior before the source-selection policy is confirmed. No new task was created because StarSim work selection remains owner-directed; this finding is recorded in the active StarSim wiki at `docs/wiki/astronomy/starsim_world_generation_and_population.md`.


### 2027-01-01 — Geosphere terrain-map contract and source provenance (refreshed)

- **Verified current source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. `SystemBuilderService` invokes automatic terrain generation for qualifying new bodies without existing terrain.
- **Verified field-shape discrepancy:** the generic generator path stores `raw_terrain[:biome_counts]` (a Hash summary) under `terrain_map['biomes']`; the NASA path stores a two-dimensional grid when a Biosphere exists. The population check accepts either shape. `TerrainDataBuilder` exposes only Array-valued biomes, while the Admin biome-validation path passes the field to a row-iterating validator. The builder spec covers the grid case but not the Hash case.
- **Other verified path boundaries:** Map Studio writes `grid`/dimensions/`biome_counts`, not a per-cell `biomes` grid. `TerrainSeeder` currently logs its decomposed output rather than persisting it to Geosphere; `MapLayerService` builds separate layer payloads, with no persistence link established in this review.
- **Canonical design context:** [Geosphere Terrain Data & Initial Surface State](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/geosphere_terrain_and_initial_surface_data.md) now records the focused source finding. Also consult [Hydrosphere Water Inventories & Cross-Sphere Cycling](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/hydrosphere_water_inventories_and_cycle.md) and [Player View Architecture](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/02_player_view_architecture.md). Frozen `/docs` terrain documents contain historical source rules that conflict with current fallback behavior; treat them as historical evidence, not current authority.
- **UI evidence boundary:** `galaxy-game-ui` `main` at `38418376ce2085c7c1855a0e18baabf4d80854ad` has Player Planetary and Space routes but no Player Surface route/controller/view/renderer. The separate [Player Surface port draft](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxy-game-ui/tasks/drafts/2026-12-31-MEDIUM-FEATURE-PORT-PLAYER-SURFACE-VIEW.md) remains a proposal, not implementation evidence. Do not assume Settlement consumes `terrain_map`; verify actual consumers.
- **Canonical workstream:** [Geosphere terrain layer contract README](tasks/backlog/drafts/terrain-data-contract/README.md) and [read-only research draft](tasks/backlog/drafts/terrain-data-contract/2026-12-31-MEDIUM-RESEARCH-GEOSPHERE-TERRAIN-LAYER-CONTRACT.md). The draft's source snapshot and references were refreshed on 2027-01-01.
- **Still unresolved:** exact local GeoTIFF/ASC and Civ4/FreeCiv dataset availability/provenance; complete current reader/writer and import/generation call graph; actual Planetary/Surface/Settlement consumer matrix across both repositories; and the precise test coverage/gaps at each producer/consumer boundary. No local datasets, runtime, database, or tests were accessed or executed in this review.
- **Next disposition:** complete the bounded read-only research using the available local data and current source/UI checkouts; update the report and canonical references with evidence, or explicitly record inaccessible data as unverified. Keep count summaries distinct from per-cell biome grids. Do not select a normalization/migration policy or make implementation changes without a separate owner-reviewed task.



### 2027-01-01 — Game-time advancement, clock ownership, and worker wiring (refreshed)

- **Verified current source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. The live [Game Time and Simulation Loop wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/game_time_and_simulation_loop.md) now records the focused source recheck.
- **Clock/job behavior:** `GameSimulationJob` is initially enqueued after application initialization outside test/console, but returns without rescheduling when paused or when less than one whole game day has accumulated. It declares `:simulation`; checked-in Sidekiq config subscribes to `critical`, `default`, and `low`. Development/production Compose worker commands use that config without an explicit `:simulation` override. Actual deployed process arguments remain unverified.
- **Clock ownership discrepancy:** `GameState#update_time!` retains fractional elapsed days, but `GameController#index`, `#get_time`, and `#state` call it on request/read paths without running corresponding subsystem processing. `set_speed` does not settle elapsed time at the old rate; pausing does not reset the baseline; `jump_time` directly changes stored calendar state without coordinated subsystem advancement.
- **Class/orchestration ambiguity:** `app/models/game.rb` and `app/services/game_service.rb` both define top-level `Game`; the services path is explicitly eager-loaded while its filename convention implies `GameService`. `GameSimulationJob` calls `Game.new`, so the active class is not established by static source. A separate `GameSimulation` class calls `TerraSim::Simulator#calc_current(days_elapsed)`, while the current method accepts no argument; the optional idle-body path in `GameSimulationJob` also passes an argument. These caller and class-resolution details belong to the [TerraSim runtime draft](tasks/backlog/drafts/terrasim/01-runtime-entrypoints-and-time-contract.md).
- **Other runtime paths:** `config/schedule.rb` contains daily housekeeping and commented wormhole entries; `sidekiq_scheduler.yml` contains only `MineGccJob`. `MaintenanceMonitorService` methods inspected are log-only stubs. Existing GameState/Game/GameSimulation/controller specs do not establish worker startup, queue consumption, or recurring job behavior; the current `spec/jobs` inventory has no `GameSimulationJob` spec. No tests or runtime processes were run.
- **Canonical workstreams:** [Simulation runtime README](tasks/backlog/drafts/simulation-runtime/README.md), [game-time simulation-loop research draft](tasks/backlog/drafts/simulation-runtime/2026-12-31-MEDIUM-RESEARCH-GAME-TIME-SIMULATION-LOOP-AND-SUBSYSTEM-WIRING.md), and the separate [TerraSim runtime entrypoint draft](tasks/backlog/drafts/terrasim/01-runtime-entrypoints-and-time-contract.md). The two drafts now have explicit ownership boundaries to avoid duplicating the Game/TerraSim call-path investigation.
- **Still unresolved:** actual Rails boot/eager-load resolution of the duplicate `Game` constant; deployed Sidekiq queue arguments and whether the job is consumed; production caller paths for TerraSim/StarSim and maintenance; the exact authoritative clock advancement and concurrency behavior. Owner decisions on numeric rate, processing cadence, offline progression, and concurrency remain open.
- **Next disposition:** complete the read-only class-resolution/caller trace in TerraSim/01, then use that result in the broader clock/scheduler/subsystem report. Verify only from available runtime/deployment evidence; if unavailable, label it unverified. Do not choose a new clock, rate, queue, scheduler, or concurrency architecture and do not make implementation or spec changes.


### 2027-01-01 — Initial celestial positions, validity, and provenance (refreshed)

- **Verified current source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. The live [StarSim Architecture and Protection Classes wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/design/starsim_and_protection_classes.md) now records the focused implementation findings and owner-confirmed initial-position policy.
- **Verified initialization boundary:** `CelestialBody` creates a `(0,0,0)` SpatialLocation placeholder after creation; `Star` is a separate model/table with no spatial-location association or Cartesian columns. In the inspected `SystemBuilderService` path, star records are created without positions and body records receive parent associations but no Cartesian assignment or OrbitalRelationship. The builder drops the `orbits` key and stores separate StarDistance values.
- **Verified schema boundary:** `spatial_locations` stores name, X/Y/Z, polymorphic context/object links, and timestamps only—no validity, units, frame, epoch, source, or precision. `orbital_relationships` has `mean_anomaly_at_epoch` and `epoch_time` fields, but the inspected builder path does not populate it. Two distinct semi-major-axis representations exist: the legacy column is used as AU for StarDistance conversion, while the UI's JSONB `orbital_elements` adapter treats its value as meters; actual seed data is needed to settle field meaning.
- **UI evidence:** `galaxy-game-ui` Player Space loads fixture/system data and uses valid backend coordinates when explicitly marked. Without positions it can draw stable pseudo-random display-only orbital phases and labels them schematic. The controller maps source mean anomaly into a normalized field, but the renderer's display-only phase helper uses a system/body hash instead. Player Planetary still supplies mock Earth data. None of this is authoritative backend position initialization.
- **Local data boundary:** `GalaxyGame::Paths::JSON_DATA` defaults to `Rails.root/app/data`; the checked-in development Compose file maps repository-root `./data/json-data` there, and production mounts it read-only. The root `.gitignore` excludes `/data/` and the star-system JSON files. The tracked `galaxy_game/app/data` directory contains only `operational`; actual local curated/generated system seeds were not available in this remote review. The environment override and local file contents/provenance remain to be checked.
- **Historical context:** frozen `docs/architecture/simulation/location_system.md` describes coordinate-unit interpretation by spatial context, but the current schema does not store/enforce those units or a validity/frame contract. Treat that frozen page as historical design evidence, not current implementation proof.
- **Canonical workstream:** [StarSim initial position README](tasks/backlog/drafts/starsim-positioning/README.md) and [read-only initial position research draft](tasks/backlog/drafts/starsim-positioning/2026-12-31-MEDIUM-RESEARCH-INITIAL-CELESTIAL-POSITION-SNAPSHOT.md). The source snapshot and local-data instructions were refreshed on 2027-01-01.
- **Still unresolved:** actual local seed JSON and environment path; every writer/reader across all system creation/import routes; exact field units and epoch/phase provenance; whether any path creates valid star/body positions; and current API/consumer behavior beyond the inspected UI prototype. Existing specs cover model associations and coordinates but not the full initialization contract; no tests or runtime generation were run.
- **Next disposition:** complete the bounded read-only review against the actual local data and all creation/import paths. If local data is unavailable, record it as unverified and do not infer seed content. Preserve the known → derived → generated → unavailable policy, keep seed history separate from active SpatialLocation, and do not invent positions or change schema/runtime behavior.


### 2027-01-01 — Unit heat, overclocking, and settlement thermal contract (refreshed)

- **Verified current source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. The live [Settlement Thermal Management wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/infrastructure/settlement_thermal_management.md) now records a limited 2027-01-01 source recheck; it explicitly does not claim the full audit is complete.
- **Overclock path:** `Units::Computer#overclock` changes mining-rate values in memory/operational data and uses a Ruby `Thread` with wall-clock `sleep(duration)` to revert them. The inspected method does not adjust power usage or any heat field. Its transient reversion is not restart-safe; the spec stubs the thread rather than exercising timed recovery.
- **Satellite/power path:** `BaseSatellite#process_tick` calculates power balance, charges/discharges a battery, mines, and deposits GCC; no heat balance, radiator, temperature, or thermal-protection step appears in that method. `EnergyManagement` aggregates electrical power only; `BaseUnit` has no thermal concern in the inspected class; `BatteryManagement` tracks battery charge/capacity/rates only.
- **Data boundary:** `GalaxyGame::Paths::JSON_DATA` defaults to `Rails.root/app/data`; checked-in Compose files mount repository-root `./data/json-data` there. That host data directory is Git-ignored and its owner-local unit/blueprint contents were not available in this remote review. Do not treat the tracked `app/data` contents as proof of the active local dataset.
- **Canonical owner intent:** units report heat generated/required and relevant operating effects; structures and settlements aggregate useful heat, storage, transfer, and rejection. The owner-confirmed design explicitly avoids a bespoke per-machine thermal network. Exact values, thresholds, radiator behavior, and repair decisions remain open.
- **Canonical workstream:** [Unit heat and overclocking README](tasks/backlog/drafts/thermal-unit-contract/README.md) and [read-only unit heat/overclocking research draft](tasks/backlog/drafts/thermal-unit-contract/2026-12-31-MEDIUM-RESEARCH-UNIT-HEAT-AND-OVERCLOCKING-CONTRACT.md), both refreshed against the current source snapshot.
- **Still unresolved:** complete thermal field/alias occurrence and reader/writer inventory; local Mk1 computer/radiator/mining-unit/satellite/battery data; any other thermal services or serializer/settlement consumers; overclock behavior across all callers; radiator aggregation; and exact unit → structure → settlement reporting. No tests or runtime methods were executed.
- **Next disposition:** finish the read-only field and consumer audit against the actual local data path, then identify the smallest justified data/runtime contract. Keep electrical power distinct from useful/waste heat, preserve owner decisions, and do not select numerical values, radiator capacity policy, repair behavior, or implementation changes.


### 2027-01-01 — HLT satellite payload, chassis, and variant lookup (refreshed)

- **Verified current source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. The current [Unit and Manufacturing Blueprints wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) now records the focused chassis/variant lookup recheck.
- **Owner-intent boundary:** the experimental HLT Prototype vehicle and the reusable small GCC-mining/communications Mk1 satellite are distinct design subjects. The HLT mission may deploy a satellite payload, but its actual platform/variant must come from the current manifest; do not infer that it is the reusable Mk1 solely from the mission name. The oversized generic satellite remains the Mk2 direction.
- **Factory behavior:** `CraftFactory` validates the supplied `blueprint_id` but does not use the returned blueprint afterward or persist the argument as a chassis identifier. It chooses craft data from variant craft ID, then variant ID, then the current fallback `gcc_mining_satellite_mk2`, and deep-merges the supplied variant data.
- **Consumer differences:** `BaseSatellite#default_blueprint_id` remains `generic_satellite`. Mass first reads operational-data physical properties and then falls back to the default blueprint; ports first read operational-data `ports` and then fall back to the default; base construction cost looks up the default directly. `BaseCraft#blueprint_ports` is a separate path that reads `operational_data.blueprint_ports` or assumes `default_port`. `Craft::VariantManager` is used by BaseCraft variant methods but not by the inspected factory path.
- **HLT path boundary:** current `hlt_prototype_bootstrap.rake` is a scaffold with `gcc_comms_satellite` as a placeholder ID; it prints BUILD messages/comments and does not create the HLT or satellite or call `CraftFactory`. The legacy `gcc_mining_sat.rake` uses an older manifest and then overwrites operational data with `crypto_mining_satellite_data.json`; it is not the current HLT build path.
- **Local-data boundary:** `GalaxyGame::Paths::JSON_DATA` defaults to `Rails.root/app/data`; checked-in Compose files mount repository-root `./data/json-data` there. The host directory is Git-ignored and the current HLT manifest, chassis blueprints, and variant files were not available in this remote review.
- **Canonical workstream:** [HLT Prototype Backend Readiness](tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/README.md) and its [satellite chassis/variant research draft](tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/2026-12-31-MEDIUM-RESEARCH-SATELLITE-CHASSIS-VARIANT-LOOKUP-CONTRACT.md), refreshed on 2027-01-01.
- **Still unresolved:** which satellite payload/variant the actual HLT manifest selects; current local Mk1/Mk2 blueprint and operational-data contents; complete factory/variant/launch-cost/port/mass caller paths; and legacy compatibility. No Rake task, test, or satellite simulation was run.
- **Next disposition:** inspect the actual local manifest, blueprints, and variant files; reconcile every current consumer and the HLT bootstrap path; explicitly separate implemented behavior from scaffold and legacy paths. Do not rename IDs, add aliases, or change chassis selection before the owner/data/code contract is reconciled.


### 2027-01-01 — HLT Prototype flight profile and satellite release (owner decision pending; refreshed)

- **Owner decision still required:** Which scenario establishes the experimental HLT at Luna before landing: (1) begin in lunar orbit and treat Earth-to-Moon transport as back-story; (2) begin in low Earth orbit and use the HLT's own propulsion for the transfer; or (3) have a separate vehicle deliver the HLT to lunar orbit? No option is selected by this review.
- **Dependent decisions:** the chosen profile determines whether the satellite is initialized in orbit or must be released from the HLT through a real operation. Tank/propellant sizing, flight stages, and any launch/transfer vehicle design depend on this choice. Historical 80 t, 150 t, and 920 t estimates remain unapproved.
- **Owner-confirmed design boundary:** the [HLT Prototype Demonstration wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/hlt_prototype_demonstration.md) describes an experimental demonstration vehicle, distinct from the reusable operational HLT Mk1, and says the satellite is deployed before the lunar landing portion. That sequencing does not select the HLT's starting orbit or prove a physical release/transfer implementation.
- **Current implementation evidence:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b` still has `hlt_prototype_bootstrap.rake` as a scaffold: phases print BUILD messages/comments and do not construct, transfer, insert, release, or land the craft. No integrated flight model or physical flight path has been verified.
- **Canonical planning:** [HLT Prototype Backend Readiness](tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/README.md). The historical [pre-Rake deployment readiness draft](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-12-HIGH-HLT-PROTOTYPE-PRE-RAKE-DEPLOYMENT-READINESS.md) says its broad audit is consolidated and is not dispatchable as written; do not revive it as a new implementation task.
- **Next disposition:** this is an owner decision, not a research gap to resolve by inference. Keep the three scenarios explicit until the owner selects one; only then refine the dependent mission/vehicle/release work. Do not change tank files, manifests, Rake behavior, or start implementation before that decision.


### 2027-01-01 — Atmosphere dust JSON compatibility and legacy-row policy (refreshed)

- **Correction to prior status:** the dust compatibility fix is present in current GalaxyGame `develop`; the earlier cross-check looked only at `AtmosphereConcern` and missed the model-level accessor in `CelestialBodies::Spheres::Atmosphere`. Commit `a5e511e900c39f03af2c8c4c3e7ca3c9b444097d` is an ancestor of current `develop`, and the current `Atmosphere` model file contains the getter/setter and normalization callback. `upgrade/rails-8.2` is 135 commits behind current `develop` with no unique commits relative to it; the fix is no longer an unmerged branch-only change.
- **Verified current behavior:** `Atmosphere#dust` normalizes non-Hash stored values in memory and returns a Hash; `dust=` and `before_validation` normalize into a Hash with string keys. String parsing tries `Psych.safe_load` with permitted classes and aliases disabled, then JSON on Psych exceptions. Blank, malformed, scalar, and non-Hash values become `{}`.
- **Caller behavior:** `AtmosphereConcern#increase_dust` and `#decrease_dust` still use Hash operations; the concrete Atmosphere model now provides the compatibility boundary. The concern itself has no normalizer.
- **Independent spec review:** current specs cover Hash create/reload, synthetic YAML strings, malformed strings, arrays, a simulated stored legacy YAML row, in-place changes, and the Geosphere service caller. The legacy-row spec explicitly proves `read_attribute(:dust)` is a String before the public getter normalizes it in memory. The current tests do not assert that a normalized/saved record has a raw `read_attribute(:dust)` Hash after a fresh reload. No tests were executed in this review.
- **Remaining raw-data gap:** no actual legacy production row was available to validate the permitted-class list or confirm the real stored serialization shape. The YAML strings in specs are synthetic.
- **Owner policy still open:** current code silently maps malformed/non-Hash values to `{}`. That behavior is implemented but is not yet a separately confirmed owner decision. Confirm whether to keep silent `{}`, log a warning, or raise; do not silently elevate the current code choice into design policy.
- **Canonical evidence:** [Celestial Body and Sphere Data Model](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/celestial_body_and_sphere_data_model.md) now records the source recheck. Historical completion record: [Restore Atmosphere dust store](tasks/completed/2026-12/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md).
- **Next disposition:** keep the completed code fix closed and integrated; obtain one raw legacy row or confirm none exist; add a raw persistence assertion if required to prove the stored value after normalization/save; and obtain the owner's malformed-dust policy decision. The older 48/81 report and other broad evidence remain deferred unless these checks show they are necessary. Keep the newer December 28 Dependabot report separate.


### 2027-01-01 — Player inter-system route finding and alternative paths (refreshed)

- **Verified current source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. The current [Player View Architecture](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/02_player_view_architecture.md) now records the implementation mismatch while preserving owner-confirmed intent.
- **Navigator gap:** `WormholeNavigator` queries `origin_system_id`, `destination_system_id`, and `status`, but current Wormhole schema/model use `solar_system_a_id`, `solar_system_b_id`, `stability`, and `wormhole_type`. It returns one shortest path only; no direct production caller or dedicated spec was found in the inspected tracked tree. It does not apply current traversal eligibility, stabilizer, mass-limit, or one-way rules.
- **Model/design discrepancy:** `Wormhole` has a `one_way` enum and global `traversed` flag; the owner-confirmed Player View contract says wormholes are bidirectional and players should compare alternative routes. Treat one-way handling as an unresolved code/design discrepancy, not approved player-routing behavior.
- **Separate AI Manager prototype:** `AIManager::WormholeCoordinator` builds A/B endpoint graphs and returns route options, but always adds both directions, uses a global visited set that can suppress alternatives, retains non-traversable edges with a score penalty, and emits mock wormhole IDs for route usage. Cost/time/scheduling are prototype estimates. It is called inside AI Manager ExpansionService methods; the full production invocation chain remains unverified. It is not the player navigator or a persistent transit executor.
- **Historical boundary:** frozen `docs/architecture/logistics/navigation/WORMHOLE_NETWORK.md` claims live pathfinding across status and mass constraints, but current `WormholeNavigator` does not implement that claim. `Mission::TransitEngine` remains a separate intra-system transit component. The broader [Travel and Movement Capability Review](tasks/backlog/drafts/travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md) owns the end-to-end movement reconciliation; this narrower draft remains a focused graph-pathfinding input, not a duplicate transit review.
- **Canonical workstream:** [Travel and Transit README](tasks/backlog/drafts/travel-and-transit/README.md) and [Wormhole route-finding research draft](tasks/backlog/drafts/travel-and-transit/2026-12-31-MEDIUM-RESEARCH-WORMHOLE-ROUTE-FINDING-AND-ALTERNATIVES.md), refreshed on 2027-01-01.
- **Next disposition:** complete the remaining read-only caller/consumer trace and specify the smallest graph contract needed to support bidirectional network display and alternative route choices. Keep route planning separate from physical craft transit and surface movement. No code, schema, spec, API, or UI changes are authorized.


### 2027-01-01 — Manufacturing component quantity/unit contract and liner data (refreshed)

- **Verified current source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. The live [Unit and Manufacturing Blueprints wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) now records the focused cross-service source/schema/spec findings.
- **Verified code contract gap:** `Manufacturing::CostCalculator` reads BOM amount and labels all quantities kg, ignoring per-entry unit; its components fallback accepts `quantity_kg` or generic quantity but still treats both as kg. `AssemblyService` compares raw BOM amount with `Item.amount` and multiplies missing amounts by a price documented as GCC/kg; it does not filter material type or use the components fallback. `Blueprint#materials` drops unit.
- **Inventory boundary:** `Item.amount` is a decimal with no dedicated unit field; metadata is arbitrary JSON, not an enforced unit contract. `Inventory` sums amounts by item name, and `Item#total_weight` multiplies item-property weight by amount without reconciling the amount unit. Current specs include a kilogram CostCalculator fixture but do not test unit conversion or discrete components.
- **Data boundary:** `GalaxyGame::Paths::JSON_DATA` defaults to `Rails.root/app/data`; checked-in Compose files mount repository-root `./data/json-data` there. The host data directory is Git-ignored, so the actual RS-100/liner blueprint, material records, and template provenance were not available in this remote review.
- **Owner decisions still open:** retain or remove the Surface Harvesting Technology gate; reconcile the 5% waste claim with 30 kg input / 28 kg output and 0.93 efficiency; verify 12-hour production time and 60:40 alumina:silica ratio; establish whether a defensible real-world liner basis exists. Do not change values by assumption.
- **Scope boundary:** this is a shared BOM quantity/unit contract review using the liner as a trace case, not an RS-100 chassis implementation or optional microwave-sintering attachment task. Keep the separate EAP Earth-price/BOM/transport draft as pricing authority; do not duplicate its broader policy.
- **Canonical workstream:** [Manufacturing Component Unit Contract README](tasks/backlog/drafts/component-unit-contract/README.md) and [read-only research draft](tasks/backlog/drafts/component-unit-contract/2026-12-31-MEDIUM-RESEARCH-MANUFACTURING-COMPONENT-UNIT-CONTRACT.md), refreshed on 2027-01-01.
- **Next disposition:** inspect the actual local liner/component records if available, trace the same quantity through pricing, inventory, assembly, and item mass, then recommend only the smallest justified contract follow-up. If local data is unavailable, keep all liner-specific conclusions withheld. No code, spec, schema, template, wiki, or JSON changes are authorized.


### 2027-01-01 — Luna P1/P2 equipment, printer roles, and power allocation (refreshed)

- **Owner-confirmed baseline:** P1 includes PVE + TEU (gas conversion as needed), the surface tank farm, partially filled/inflated tanks, protective shells printed around tanks, enough power for that chain, and the second fission unit. P2 includes lava-tube settlement setup and the third fission unit. P2 tank-farm mounts are printed on P2; Mk1 multi-purpose cryogenic tanks, including N₂ tanks, travel as cargo and move into the farm after mounts are printed. Full tube sealing is later work, not a P2 success criterion.
- **Printer roles:** early general printer = `3d_printed_fabricator_mk1` for I-beams, panels, and mixed structural pieces; separate early boom-mounted large-format printer = `regolith_shell_printer_mk*` for protective tank-farm shells (name/ID pending); later `planetary_i_beam_printing_unit` is continuous industrial I-beam mass production and not part of Demo/P1/P2.
- **Power distinction:** RTG is craft backup, not the settlement grid. Hull solar is for craft that do not enter an atmosphere; use a deployable wing where hull solar is unsuitable. HLT hop/return uses battery power. The initial landed-craft bridge is fitted hull solar where applicable plus four compact solar panels on the craft frame.
- **Still-open owner decisions:** final working name/ID for the large-format boom printer; whether the settlement solar farm and early general fabricator remain on P1 or move together to P2; and final P1/P2 manifest/profile reconciliation after the existing power audit. The main general printer and additional solar farm are not P1 minimum requirements; their joint placement depends on whether P1 can complete its work and P2 can operate the printer before the additional farm is commissioned.
- **Existing power-audit work:** [Luna Mission and Capability Map README](tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/mission-capability-map/README.md) already contains a mounted-data reconciliation record and required follow-up. It reports a missing P1 manifest reference, no located active P2 manifest, conflicting power-data fields, and unverified load totals. These are reported findings, not validated current power balances. Do not create a duplicate audit or treat its reported 210 kW subtotal as verified.
- **Local-data boundary:** the actual mission/profile/manifest and equipment operational data are supplied through the ignored host `./data/json-data` mounted at `app/data`; this remote review did not inspect those local files or establish their exact branch/commit and tracked/untracked state. `solar_primary` does not negate the owner-confirmed P1 fission unit, and an archived P2 manifest is not proof of the active payload.
- **Canonical intent:** [Lunar ISRU and Remote Gas Operations](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/lunar_isru_and_remote_gas_operations.md) plus the current mission-capability-map README. Frozen `docs/gameplay/sol_core_buildup.md` is historical reference, not a replacement for current active wiki intent.
- **Next disposition:** finish the existing power audit against the actual mounted files, trace every load/source to the exact current operational-data or blueprint record, separate kW operating draw from kWh/cycle and deployment draw, and build time-aligned P1/P2 balances. Then present only the remaining owner choices. Do not invent printer IDs, alter mission profiles/manifests, infer solar output, or change fission allocation by assumption.


### 2027-01-01 — Player inventory ownership, docked-craft capacity, and settlement-wide market logistics (refreshed)

- **Owner-confirmed intent:** player-owned inventory remains distinct from settlement storage; docking does not merge ownership. Docked craft capacity should contribute to settlement capacity checks. Market orders consume settlement storage capacity. One settlement-wide market/accounting model remains shared across orbital structures, while physical last-mile logistics remain necessary. LTR-100 is the candidate transfer capability; idle craft fuel may be ledger-moved to departing craft and pad-stored fuel incurs eventual boil-off/accounting loss.
- **Verified current source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. `BaseSettlement` has one marketplace and a `docked_crafts` association, but its storage helpers sum attached units rather than docked craft. `OrbitalSettlement#total_storage_capacity` sums structures, while `Inventory#inventoryable_capacity` uses a direct `capacity` method or attached `base_units`; it does not call `total_storage_capacity`.
- **Capacity/transfer gaps:** `BaseSettlement#surface_storage?` returns true and its surface capacity is infinite; Inventory bypasses normal capacity checks for surface-storage inventory. `InventoryManager.transfer_item` directly mutates source/destination Items without using `Inventory#add_item` or checking destination capacity; it finds the source by name without owner filtering. `Inventory#current_storage_of` and `total_stored` sum amounts without owner/location filtering.
- **Market gap:** one settlement-level `Marketplace` and `Market::Order.base_settlement` exist, but `Marketplace#find_matching_orders` only matches sell orders to a synthetic NPC buy order with fixed capacity 1000. `Market::Order` has no storage-reservation field; the inspected path does not reserve settlement capacity or implement settlement-to-settlement matching.
- **Canonical owner intent:** [Player Inventory and Settlement Storage](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/logistics/player_inventory_and_settlement_storage.md). The old two-alternative orbital market topology question is resolved: keep one settlement-wide market/accounting model, with physical logistics and optional item-location metadata handled separately.
- **Existing Review task:** [Orbital Cargo Logistics and Market Location](tasks/review/phase07-depot-building/2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md) remains in its existing Review folder. An independent current-source cross-check was appended there on 2027-01-01; do not move it or treat its old location-independent buying assumption as the complete current contract.
- **Remaining open questions:** exact orbital inventory capacity path; owner/location-safe inventory aggregation and transfers; market-order capacity reservation; LTR-100 or other last-mile transfer execution; location metadata key and semantics; and game-time treatment of pad boil-off and ledger fuel moves.
- **Next disposition:** continue refining the existing Review task against the owner-intent wiki and current source, then split only if the review establishes independently bounded follow-ups. Do not create a duplicate broad task, new API, UI, transfer behavior, or implementation change from this review.

### 2027-01-01 — Optional game-data generation: independent audit review and owner disposition (refreshed)

- **Current source evidence:** GalaxyGame `develop` at `84fe0c82628d963430d810aa1b077e792cdc25dd`. `Generators::GameDataGenerator` constructs an Ollama client during initialization. `extract_json` can return a parsed Ruby object, while `save_content` and `generate_item` treat the value as JSON text; this remains a source-level contract inconsistency, not a runtime-reproduced failure. The existing spec stubs `generate_content` with JSON text and does not exercise the real extraction-to-persistence path.
- **Manager boundary:** `AIManager::Manager` constructs the generator and passes it to `LlmPlannerService` for its initial-construction path. Current tracked-source search found no production `AIManager::Manager.new` caller or verified production tick caller, so do not claim ordinary game startup requires Ollama. Runtime reachability remains unverified.
- **Distinct material services:** top-level `MaterialGeneratorService` loads/merges existing material data; `Generators::MaterialGeneratorService` contains separate generation/migration behavior. Do not conflate them.
- **Canonical workstream:** [Optional Game-Data Generation README](tasks/backlog/drafts/optional-game-data-generation/README.md). Completed reports: [GameDataGenerator current-state audit](summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md) and [potential generation domains](summaries/2026-12-31-POTENTIAL-GAME-DATA-GENERATION-DOMAINS.md). [Draft 01](tasks/backlog/drafts/optional-game-data-generation/01-generator-history-and-current-state-audit.md) now packages the completed audit for independent review.
- **Remaining review:** independent reviewer to assess the completed audit and Draft 01, identify only material evidence gaps, and recommend whether Drafts 02–04 should proceed, change scope, consolidate, or wait for owner direction. Draft 02 also has a completed research report; Drafts 03–04 remain future proposals, not automatic next steps.
- **Next disposition:** independent review and owner direction. Do not repeat the full audit, touch the protected/flaky generator spec, run a provider or tests, create a speculative bug-fix task, or start further generation work without selection. No implementation, promotion, or dispatch is authorized.

### 2027-01-01 — Demonstrator Rake result-status correction: exact-run provenance and Rake-role decision (refreshed)

- **Current candidate source, not original-run proof:** GalaxyGame `develop` at `84fe0c82628d963430d810aa1b077e792cdc25dd` contains `galaxy_game/lib/tasks/luna_mission.rake`, defining `luna_mission:execute`. It records phase/task outcomes and prints aggregate counts, but the final aggregate result does not set a non-zero process status when tasks or phases are not passed. Early precondition failures do exit non-zero. This source observation fits the reported status problem but does not establish that this exact revision produced the historical run.
- **Do not conflate three Rakes:** `luna_mission:execute` is the mission-specific runner candidate; `missions_v2:demonstrator` is a separate harness whose exception/zero-task honest-exit correction is already present on `develop`; `hlt_prototype_bootstrap.rake` is a separate finite HLT bootstrap scaffold with explicit build gaps. Neither other Rake substitutes for original-run provenance.
- **Provenance gate remains unmet:** the reported 11-passed / 9-failed / exit-code-0 run is not independently verified. The producing checkout, branch, HEAD, working-tree changes, retained output, and exact source revision remain unknown. The seven prerequisite evidence tasks and baseline-synthesis task remain `draft`; their expected reports are not present in tracked `summaries/`.
- **Owner boundary:** current HLT owner direction says the bootstrap is finite and exits at landing/settlement handoff; the AI Manager owns post-landing equipment deployment and robot operations. The remaining question is how the historical `luna_mission:execute` runner is intended to relate to that boundary: a separate test harness, the finite bootstrap, or an integrated mission-plan runner. Do not choose on the owner's behalf.
- **Canonical context:** [HLT Prototype Launch README](tasks/backlog/drafts/03-hlt-prototype-launch/README.md), [Rake result-status correction draft](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md), [AI Manager wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md), and [HLT Prototype demonstration wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md). Gemini Round 3 was a task-specification GO only; Git-aware validation and human final review remain outstanding. The draft still needs a current review after its scope/dependency clarification.
- **Next disposition:** complete and review the provenance/mission-sequence/failure evidence package and baseline synthesis, then resolve the specific Rake-role question and perform Git-aware final validation. These research tasks remain drafts; no dispatch is authorized. No Rake, test, database, provider, source, or mission-data operation was run.
