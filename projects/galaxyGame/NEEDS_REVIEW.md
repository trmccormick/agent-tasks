# Needs Review

**Purpose:** A short active queue of owner decisions and specific reviews that are waiting now. This is not a project diary, issue history, or a list of every known future improvement. **Active items at this checkpoint: 13.**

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


### 2027-01-01 — EngineV2 hub-bus registration and runtime routing reconciliation (refreshed)

- **Current source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`; `TaskExecutionEngineV2` blob `c16697370b10e3be62dfc061d0424e1673ce7bb4`. `register_to_bus_from_effect` writes a routing-table entry with direction hard-coded to `in`, checks unit-side capacity only, skips an unavailable port and still returns success, and returns success when no settlement is present. It does not call `register_bus_routing_rules`.
- **Runtime-routing gap:** `register_bus_routing_rules` has no production caller; tracked-code search found no production reader of `bus_routing_table`. No live power/gas/data consumer was found. The current spec's `returns false when no settlement is set` example expects `true`; registration tests assert booleans rather than persisted table contents or actual flow.
- **Historical correction:** July 2 implementation commit `bd549c1511819211490ed623895c79d7498f205d` already contained the missing routing-rule call, inbound-only direction, and success-on-skip behavior. The completed task's claim that downstream routing was wired is over-claimed in the original implementation record, not evidence of a later regression. Its claimed gas-separator JSON migration is not present in the commit's changed-file list; local mission data remains unverified.
- **Legacy adapter boundary:** `LegacyPortAdapter` is a compatibility projection for legacy port schemas, not a bus-routing engine or routing-table consumer.
- **Canonical draft:** [EngineV2 Bus Routing Reconciliation](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md), updated with the 2027-01-01 source/history recheck. The [AI Manager wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/services/ai_manager.md) now records the same correction.
- **Next disposition:** independently review the updated draft and identify the smallest evidence-backed follow-up split. Do not create a duplicate task, change the adapter, redesign the bus, or infer resource flow from registration metadata. No tests, Rake tasks, database operations, or source changes were run.

### 2027-01-01 — Dependabot alert state and security triage (refreshed)

- **Verified repository context:** GitHub repository metadata confirms that GalaxyGame's default branch is `main`.
- **Historical report only:** the December 28 owner report was five Dependabot alerts (three high, two low). This is not a verified current count.
- **Current access gap:** available repository inspection does not expose the live Dependabot alert records. No current alert list, affected package/path, advisory, installed version, patched version, or production exposure has been verified. Do not infer that the alerts remain open or that they have been fixed.
- **Next action:** a repository maintainer with GitHub Security access must check **Security → Dependabot alerts** on the default branch and provide the current alert details. Then triage each alert separately, recording severity, dependency and affected path, vulnerable and patched versions, dependency reachability/runtime exposure, and whether an update is safe. Do not update dependencies, branches, or security settings as part of this review.
- This remains independent of the accepted `fix/factory-before-build` GO and its code follow-ups. No security change or remediation was performed.

### 2027-01-01 — HLT Prototype bootstrap → AI Manager handoff (execution gaps clarified)

- **Owner-required sequence:** finite bootstrap establishes the Cape-origin craft, satellite release, Luna landing, named settlement, and cargo handoff, then exits. AI Manager owns post-landing equipment deployment, robot assignment/operation, reports, decisions, and persisted outcomes.
- **Verified backend baseline:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`. The bootstrap is still a scaffold. Its Phase 4 proposes EngineV2 surface deployment before Phase 5 Manager handoff, conflicting with the owner-required responsibility boundary if implemented as written.
- **Concrete execution gaps:** EngineV2 resolves its own settlement (and can create a generic temporary one), has no public named-settlement binding contract found, and `deploy_unit_from_effect` returns success when settlement is absent. It looks up cargo metadata `unit_type`, while the separate demonstrator seed writes `hardware_type`; it creates generic `Units::BaseUnit` records and permits a minimal fallback when blueprint lookup fails. EngineV2 has no robot-execution effect; `Robot#execute_current_task` has no production caller found.
- **Runtime gap:** no production Manager constructor/tick caller found. Manager's `SharedContext` is in-memory in the inspected path; Sidekiq location-operation jobs are separate and do not tick Manager. No initial coordinator-job scheduling call was found.
- **UI/API boundary:** a substantial portion of the UI currently in main `galaxyGame` is transitional and is expected to move out; do not assume current main-app screens, navigation, templates, or presentation glue belong in the future main app. `galaxy-game-ui` owns the user-facing views/renderers/presentation/navigation/interactions being ported and their adapters; main `galaxyGame` owns authoritative domain/simulation/backend/API and asset generation/delivery. Do not assume every admin/developer/operator interface disappears either; retained UI scope needs an explicit decision. Main routes currently expose `/api/assets/*path` but no HLT operational-state, communications, report, robot, or Manager-decision resources. The separate [Space Operations live API and spatial-data readiness review](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxy-game-ui/tasks/hold_for_review/2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md) owns field mapping and endpoint proposal.
- **Canonical package:** [Bootstrap and Manager Handoff README](tasks/backlog/drafts/03-hlt-prototype-launch/bootstrap-and-manager-handoff/README.md) and [architecture review draft](tasks/backlog/drafts/03-hlt-prototype-launch/bootstrap-and-manager-handoff/2026-12-13-HIGH-ARCHITECTURE-HLT-PROTOTYPE-BOOTSTRAP-MANAGER-HANDOFF-REVIEW.md). Reuse the [inventory and active-unit lifecycle wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md); do not duplicate its broad findings.
- **Next disposition:** complete the focused static call-path reconciliation and resolve the Phase 4/5 ownership conflict; identify the smallest real Manager-owned deployment and robot operation, persisted outcomes, and runtime lifecycle. Keep API endpoint design separate. No Rake, tests, database, UI/API implementation, deployment, or source changes are authorized.

### 2027-01-01 — Missions V2 authoring contract and selected-data reconciliation

- **Question / blocker:** Which profile/plan/phase/task reference and parameter-binding form is owner-approved for the current mission set, and do the actual selected local files conform? The completed schema research was closed for report quality only; its findings were not an approved authoring contract.
- **Current source evidence:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` tracks one profile (`precursor_mission_profile_v1.json`) and two mission-facing task files under `missions_v2/`; it tracks no mission plans, phase documents, manifests, reusable `missions/tasks_v2` library, or validator scripts. The tracked profile uses inline phases, has no `mission_plan_ref`, and includes a direct `task_ref`. The Venus task references prerequisite tasks not present in the tracked mission-facing task directory. This is a tracked-tree snapshot only; it does not establish the contents of owner-local ignored data.
- **Current runtime evidence:** EngineV2 `plan_tasks` turns profile inline phases into phase-metadata entries; `settle` still calls `execute_tasks`, while `run_next_task` is a separate one-task API. The generic task-library loader reads legacy `MISSIONS_PATH/tasks_v2`, not `MISSIONS_V2_TASKS_PATH`; phase loading uses a hard-coded legacy path. `parameterize_task` still substitutes only `$target_body` inside `steps`. Current unsupported effect actions return `false` (the older schema report's silent-success finding is superseded by the completed unknown-effect correction); the two tracked task examples contain unsupported actions including `add_to_inventory`, `set_status_flag`, and `gate_open`.
- **Canonical workstream:** [Missions V2 profile loading and authoring cleanup](tasks/backlog/drafts/missions-v2-profile-loading/README.md), [EngineV2 work plan](tasks/backlog/drafts/missions-v2-profile-loading/ENGINEV2-WORK-PLAN.md), and the owner-intent wiki pages linked there.
- **Existing evidence/drafts:** The completed authoring-schema report; local profile-data inventory; profile-to-plan loader; ordered-phase loader; phase-task-reference loader; generic parameter draft; aggregate-results task (promoted but held); plan-executability checker; public-settle integration; separate bus-routing and connect-unit port-compatibility research briefs.
- **Next disposition:** Reconcile the workstream README's sequence against the aggregate-versus-`run_next_task` owner decision. Do not dispatch the local inventory or data-dependent loaders until the owner-approved schema and selected local data are available. Keep bus-routing and port compatibility as separate read-only evidence gates; do not infer a port contract or add effect handlers. No implementation is authorized.

### 2027-01-01 — HLT Prototype manifest/fit and installed-battery evidence

- **Question / blocker:** What is the current owner-selected HLT Prototype manifest and craft/asset data, and do its physical fit and installed-battery assumptions match the owner-confirmed design?
- **Canonical intent:** [HLT Prototype Demonstration](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/hlt_prototype_demonstration.md) defines the experimental demonstrator, its data-first deployment gate, and the separation between payload fit and later operating-system work. [Inventory Items and Active-Unit Lifecycle](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/inventory_items_and_active_unit_lifecycle.md) records the separate installable battery-unit lifecycle.
- **Current evidence boundary:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` tracks the HLT design wiki and bootstrap Rake scaffold, but no HLT Prototype manifest, craft blueprint, matching operational-data/variant files, or named battery-pack/robot data files were found in the tracked tree. The 2026-12-04 fit draft's manifest v2.3 and the 2026-12-13 battery-file listing are historical reports, not proof of the current owner-local files. Those local files have not been inspected in this audit.
- **Existing drafts — keep scopes separate:** [HLT manifest and physical-fit review](tasks/backlog/drafts/02-json-data-review/2026-12-04-MEDIUM-ARCHITECTURE-HLT-PROTOTYPE-DATA-REVIEW.md) owns manifest identity/quantity, mass, packed dimensions, payload envelope, and mounts. [Installed battery-unit support](tasks/backlog/drafts/02-json-data-review/2026-12-11-MEDIUM-ROBOT-AND-CRAFT-BATTERY-UNIT-SUPPORT.md) owns inventory-to-active-battery lifecycle, robot/craft host behavior, charge/discharge, and charging evidence. The HLT workstream README assigns these concerns to distinct phases and explicitly defers battery/runtime redesign from the manifest fit pass.
- **Next disposition:** Retain both drafts. Before either is dispatched, confirm the current local manifest and the exact owner-local blueprint/operational-data files and update the stale historical status notes. Preserve the owner-approved separate installable battery-unit design; do not reopen it. Do not infer fit from an old Library artifact or battery support from blueprint presence alone. No JSON, code, Rake, or wiki changes are authorized.
