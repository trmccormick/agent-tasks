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

### 2027-01-01 — Sol JSON source selection differs by entry path

- **Question / blocker:** Is it intentional that the direct seed path builds from `sol-complete`, while identifier-based system generation for `SOL-01` prefers `sol.json`? If so, how is the slim testing subset selected without becoming the implicit default for general system construction?
- **Current source evidence:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`. `db/seeds.rb` explicitly calls `StarSim::SystemBuilderService.new(name: 'sol-complete')`. `SystemGeneratorService#generate_from_predefined_data` passes the existing system identifier to the builder. `StarSystemLookupService#fetch` special-cases `Sol` and `SOL-01` to prefer `sol.json`, falling back to `sol-complete.json`; a direct `sol-complete` name uses normal filename matching. The lookup spec checks name/identifier resolution but does not assert selected source file or body inventory.
- **Data boundary:** Neither `sol.json` nor `sol-complete.json` is present in the tracked `develop` tree inspected here. Owner-confirmed intent remains that `sol.json` is a slim testing subset and `sol-complete.json` is fuller data; actual local file contents and their evolving schemas were not inspected in this audit.
- **Canonical context:** [StarSim world generation and population](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/astronomy/starsim_world_generation_and_population.md) documents JSON as the world-data handoff and the separate predefined/procedural paths, but does not settle this source-selection policy.
- **Next disposition:** Retain as a narrow owner decision. Do not change lookup, seed behavior, JSON, fixtures, or tests until the source-selection rule is explicit. No implementation task is justified yet.

### 2027-01-01 — HLT Prototype flight profile and satellite release (owner decision pending)

- **Owner decision still required:** Which scenario establishes the experimental HLT at Luna before landing: (1) begin in lunar orbit and treat Earth-to-Moon transport as back-story; (2) begin in low Earth orbit and use the HLT's own propulsion for transfer; or (3) use a separate vehicle to deliver the HLT to lunar orbit? No option is selected by the current wiki.
- **Dependent decisions:** The selected scenario determines the craft's starting state, transfer stages, satellite initial/release state, and which physical vehicle/propulsion data are needed. Tank/propellant sizing and historical 80 t, 150 t, and 920 t estimates remain unapproved.
- **Canonical intent:** The [HLT Prototype Demonstration wiki](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/hlt_prototype_demonstration.md) confirms an experimental vehicle distinct from the operational HLT Mk1 and requires the satellite to be deployed before lunar landing. It does not select the HLT starting orbit or define the physical release/transfer contract.
- **Current implementation evidence:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` still has `missions_v2:hlt_prototype_bootstrap` as an explicit scaffold. Its Phase 2 contains BUILD markers for `in_transit`, `lunar_orbit`, satellite release, and landing; it does not construct, transfer, insert, release, or land the craft. Those comments are not an approved flight architecture.
- **Canonical planning:** [HLT Prototype Backend Readiness](tasks/backlog/drafts/03-hlt-prototype-launch/backend-readiness/README.md). The historical [pre-Rake deployment readiness draft](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-12-HIGH-HLT-PROTOTYPE-PRE-RAKE-DEPLOYMENT-READINESS.md) says its broad audit is consolidated and is not dispatchable as written.
- **Next disposition:** Retain as an owner decision. Keep the three scenarios explicit until the owner selects one; only then refine dependent mission, vehicle, and satellite-release work. Do not change tank files, manifests, Rake behavior, or start implementation before that decision.

### 2027-01-01 — Player inventory ownership, docked-craft capacity, and settlement-wide market logistics (refreshed)

- **Owner-confirmed intent:** player-owned inventory remains distinct from settlement storage; docking does not merge ownership. Docked craft capacity should contribute to settlement capacity checks. Market orders consume settlement storage capacity. One settlement-wide market/accounting model remains shared across orbital structures, while physical last-mile logistics remain necessary. LTR-100 is the candidate transfer capability; idle craft fuel may be ledger-moved to departing craft and pad-stored fuel incurs eventual boil-off/accounting loss.
- **Verified current source:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` (targeted recheck on 2027-01-01; the listed capacity, transfer, and market findings remain present). `BaseSettlement` has one marketplace and a `docked_crafts` association, but its storage helpers sum attached units rather than docked craft. `OrbitalSettlement#total_storage_capacity` sums structures, while `Inventory#inventoryable_capacity` uses a direct `capacity` method or attached `base_units`; it does not call `total_storage_capacity`.
- **Capacity/transfer gaps:** `BaseSettlement#surface_storage?` returns true and its surface capacity is infinite; Inventory bypasses normal capacity checks for surface-storage inventory. `InventoryManager.transfer_item` directly mutates source/destination Items without using `Inventory#add_item` or checking destination capacity; it finds the source by name without owner filtering. `Inventory#current_storage_of` and `total_stored` sum amounts without owner/location filtering.
- **Market gap:** one settlement-level `Marketplace` and `Market::Order.base_settlement` exist, but `Marketplace#find_matching_orders` only matches sell orders to a synthetic NPC buy order with fixed capacity 1000. `Market::Order` has no storage-reservation field; the inspected path does not reserve settlement capacity or implement settlement-to-settlement matching.
- **Canonical owner intent:** [Player Inventory and Settlement Storage](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/logistics/player_inventory_and_settlement_storage.md). The old two-alternative orbital market topology question is resolved: keep one settlement-wide market/accounting model, with physical logistics and optional item-location metadata handled separately.
- **Existing Review task:** [Orbital Cargo Logistics and Market Location](tasks/review/phase07-depot-building/2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md) remains in its existing Review folder. An independent current-source cross-check was appended there on 2027-01-01; do not move it or treat its old location-independent buying assumption as the complete current contract.
- **Remaining open questions:** exact orbital inventory capacity path; owner/location-safe inventory aggregation and transfers; market-order capacity reservation; LTR-100 or other last-mile transfer execution; location metadata key and semantics; and game-time treatment of pad boil-off and ledger fuel moves.
- **Next disposition:** continue refining the existing Review task against the owner-intent wiki and current source, then split only if the review establishes independently bounded follow-ups. Do not create a duplicate broad task, new API, UI, transfer behavior, or implementation change from this review.

### 2027-01-01 — Optional game-data generation: independent audit review and owner disposition (refreshed)

- **Current source evidence:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` (targeted recheck of generator, Manager, planner, and spec; the response/persistence mismatch and constructor dependency remain). `Generators::GameDataGenerator` constructs an Ollama client during initialization. `extract_json` can return a parsed Ruby object, while `save_content` and `generate_item` treat the value as JSON text; this remains a source-level contract inconsistency, not a runtime-reproduced failure. The existing spec stubs `generate_content` with JSON text and does not exercise the real extraction-to-persistence path.
- **Manager boundary:** `AIManager::Manager` constructs the generator and passes it to `LlmPlannerService` for its initial-construction path. Current tracked-source search found no production `AIManager::Manager.new` caller or verified production tick caller, so do not claim ordinary game startup requires Ollama. Runtime reachability remains unverified.
- **Distinct material services:** top-level `MaterialGeneratorService` loads/merges existing material data; `Generators::MaterialGeneratorService` contains separate generation/migration behavior. Do not conflate them.
- **Canonical workstream:** [Optional Game-Data Generation README](tasks/backlog/drafts/optional-game-data-generation/README.md). Completed reports: [GameDataGenerator current-state audit](summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md) and [potential generation domains](summaries/2026-12-31-POTENTIAL-GAME-DATA-GENERATION-DOMAINS.md). [Draft 01](tasks/backlog/drafts/optional-game-data-generation/01-generator-history-and-current-state-audit.md) now packages the completed audit for independent review.
- **Remaining review:** independent reviewer to assess the completed audit and Draft 01, identify only material evidence gaps, and recommend whether Drafts 02–04 should proceed, change scope, consolidate, or wait for owner direction. Draft 02 also has a completed research report; Drafts 03–04 remain future proposals, not automatic next steps.
- **Next disposition:** independent review and owner direction. Do not repeat the full audit, touch the protected/flaky generator spec, run a provider or tests, create a speculative bug-fix task, or start further generation work without selection. No implementation, promotion, or dispatch is authorized.

### 2027-01-01 — Demonstrator Rake result-status correction: exact-run provenance and Rake-role decision (refreshed)

- **Current candidate source, not original-run proof:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` (current source recheck; `luna_mission:execute` still records per-task failures and prints counts without setting a non-zero final process status) contains `galaxy_game/lib/tasks/luna_mission.rake`, defining `luna_mission:execute`. It records phase/task outcomes and prints aggregate counts, but the final aggregate result does not set a non-zero process status when tasks or phases are not passed. Early precondition failures do exit non-zero. This source observation fits the reported status problem but does not establish that this exact revision produced the historical run.
- **Do not conflate three Rakes:** `luna_mission:execute` is the mission-specific runner candidate; `missions_v2:demonstrator` is a separate harness whose exception/zero-task honest-exit correction is already present on `develop`; `hlt_prototype_bootstrap.rake` is a separate finite HLT bootstrap scaffold with explicit build gaps. Neither other Rake substitutes for original-run provenance.
- **Provenance gate remains unmet:** the reported 11-passed / 9-failed / exit-code-0 run is not independently verified. The producing checkout, branch, HEAD, working-tree changes, retained output, and exact source revision remain unknown. The seven prerequisite evidence tasks and baseline-synthesis task remain `draft`; their expected reports are not present in tracked `summaries/`.
- **Owner boundary:** current HLT owner direction says the bootstrap is finite and exits at landing/settlement handoff; the AI Manager owns post-landing equipment deployment and robot operations. The remaining question is how the historical `luna_mission:execute` runner is intended to relate to that boundary: a separate test harness, the finite bootstrap, or an integrated mission-plan runner. Do not choose on the owner's behalf.
- **Canonical context:** [HLT Prototype Launch README](tasks/backlog/drafts/03-hlt-prototype-launch/README.md), [Rake result-status correction draft](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md), [AI Manager wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md), and [HLT Prototype demonstration wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md). Gemini Round 3 was a task-specification GO only; Git-aware validation and human final review remain outstanding. The draft still needs a current review after its scope/dependency clarification.
- **Next disposition:** complete and review the provenance/mission-sequence/failure evidence package and baseline synthesis, then resolve the specific Rake-role question and perform Git-aware final validation. These research tasks remain drafts; no dispatch is authorized. No Rake, test, database, provider, source, or mission-data operation was run.

### 2027-01-01 — Planner-managed cross-host subagent orchestration and timeout reliability

- **Question / blocker:** Can the planner reliably spawn, monitor, and collect bounded work from an agent using an Ollama host on another machine, without startup or execution timeouts? This remains an experimentation/testing item; it is not a blanket Ollama or subagent-routing failure.
- **Current owner observations:** Same-hardware delegation using another agent instance with the same already-loaded model has worked and provides context isolation, reducing context accumulation in the parent session. It does not provide the intended cross-host parallel compute. Cross-host work can still be started manually, but planner-managed spawning and timeout handling have been unreliable in testing.
- **Hardware context:** The 2018 MacBook (64 GB) and 2014 MacBook (16 GB) are development/Docker-capable clients; both point to Ollama hosts on the Ryzen and M4. The M4 is itself a 48 GB unified-memory MacBook, used for development in the office as well as Ollama. Machine roles are flexible: use available resources rather than assume fixed or dedicated roles, while preferring to offload Docker/development to the other MacBooks when practical to preserve M4 memory for inference.
- **Historical evidence:** [Agent Model Routing — Status and Configuration](summaries/2026-12-31-AGENT-MODEL-ROUTING-GAP.md) records a successful Planning-to-Research delegation to Ryzen, including a user-observed model launch with `ollama ps`. That proves one successful cross-host invocation, not reliable repeated planner-managed spawning or timeout behavior. Earlier fallback observations are historical and do not establish the current failure mode.
- **Canonical draft:** `none` — this is a bounded ongoing orchestration experiment, not yet a sufficiently specified implementation task. Keep experimental results in the dated agent-routing summary or handoff.
- **Next disposition:** Continue controlled tests comparing same-host/same-loaded-model delegation, planner-managed cross-host delegation to Ryzen/M4, and manual cross-host sessions. Record parent/child agent, client machine, target Ollama host/model, whether the model was already loaded, spawn/startup/completion times, timeout settings, actual runtime evidence, and returned result. Do not impose fixed machine roles or a Qwen-only model rule; do not declare cross-host orchestration reliable from a single successful invocation.

### 2027-01-01 — EngineV2 bus-routing research authorization (refreshed)

- **Question / blocker:** Should the owner authorize the already-reviewed, read-only bus-routing reconciliation brief to be dispatched as a direct research prompt? The draft is appropriately bounded; this is not an implementation approval.
- **Current source evidence:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`. The refreshed draft records that `register_to_bus_from_effect` writes inbound-only metadata, checks unit-side capacity, can skip unavailable ports while returning success, and does not call `register_bus_routing_rules`. No production caller of that helper or tracked production consumer of `bus_routing_table` was found. Existing specs primarily assert return values rather than persisted routing or resource flow.
- **Historical disposition:** The missing integration was already present in the July implementation commit; the completed task's downstream-routing claim was over-claimed, not evidence of a later regression. `LegacyPortAdapter` remains a compatibility projection, not a routing engine.
- **Canonical draft:** [EngineV2 Bus Routing Reconciliation](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md). Its independent scope review is complete; no duplicate task or redesign is warranted.
- **Next disposition:** Owner authorization is the only remaining dispatch gate. If selected, send the existing bounded read-only prompt and produce its specified evidence report. Until then, do not dispatch, promote, implement, run tests, or infer live resource flow.
