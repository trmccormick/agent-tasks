# Needs Review — Deferred Archive — 2027-01

Paused or deferred items. Deferral is not resolution. Full original queue entries are preserved below.

---

### 2027-01-01 — Dependabot alert state and security triage (refreshed)

- **Verified repository context:** GitHub repository metadata confirms that GalaxyGame's default branch is `main`.
- **Historical report only:** the December 28 owner report was five Dependabot alerts (three high, two low). This is not a verified current count.
- **Current access gap:** available repository inspection does not expose the live Dependabot alert records. No current alert list, affected package/path, advisory, installed version, patched version, or production exposure has been verified. Do not infer that the alerts remain open or that they have been fixed.
- **Next action:** a repository maintainer with GitHub Security access must check **Security → Dependabot alerts** on the default branch and provide the current alert details. Then triage each alert separately, recording severity, dependency and affected path, vulnerable and patched versions, dependency reachability/runtime exposure, and whether an update is safe. Do not update dependencies, branches, or security settings as part of this review.
- This remains independent of the accepted `fix/factory-before-build` GO and its code follow-ups. No security change or remediation was performed.

- **Archive disposition (2027-01-01):** Defer to repository security operations; live alert state requires maintainer access. No remediation was performed.

---

### 2027-01-01 — Player inventory ownership, docked-craft capacity, and settlement-wide market logistics (refreshed)

- **Owner-confirmed intent:** player-owned inventory remains distinct from settlement storage; docking does not merge ownership. Docked craft capacity should contribute to settlement capacity checks. Market orders consume settlement storage capacity. One settlement-wide market/accounting model remains shared across orbital structures, while physical last-mile logistics remain necessary. LTR-100 is the candidate transfer capability; idle craft fuel may be ledger-moved to departing craft and pad-stored fuel incurs eventual boil-off/accounting loss.
- **Verified current source:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` (targeted recheck on 2027-01-01; the listed capacity, transfer, and market findings remain present). `BaseSettlement` has one marketplace and a `docked_crafts` association, but its storage helpers sum attached units rather than docked craft. `OrbitalSettlement#total_storage_capacity` sums structures, while `Inventory#inventoryable_capacity` uses a direct `capacity` method or attached `base_units`; it does not call `total_storage_capacity`.
- **Capacity/transfer gaps:** `BaseSettlement#surface_storage?` returns true and its surface capacity is infinite; Inventory bypasses normal capacity checks for surface-storage inventory. `InventoryManager.transfer_item` directly mutates source/destination Items without using `Inventory#add_item` or checking destination capacity; it finds the source by name without owner filtering. `Inventory#current_storage_of` and `total_stored` sum amounts without owner/location filtering.
- **Market gap:** one settlement-level `Marketplace` and `Market::Order.base_settlement` exist, but `Marketplace#find_matching_orders` only matches sell orders to a synthetic NPC buy order with fixed capacity 1000. `Market::Order` has no storage-reservation field; the inspected path does not reserve settlement capacity or implement settlement-to-settlement matching.
- **Canonical owner intent:** [Player Inventory and Settlement Storage](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/logistics/player_inventory_and_settlement_storage.md). The old two-alternative orbital market topology question is resolved: keep one settlement-wide market/accounting model, with physical logistics and optional item-location metadata handled separately.
- **Existing Review task:** [Orbital Cargo Logistics and Market Location](tasks/review/phase07-depot-building/2026-07-29-HIGH-RESEARCH-ORBITAL-CARGO-LOGISTICS-AND-MARKET-LOCATION.md) remains in its existing Review folder. An independent current-source cross-check was appended there on 2027-01-01; do not move it or treat its old location-independent buying assumption as the complete current contract.
- **Remaining open questions:** exact orbital inventory capacity path; owner/location-safe inventory aggregation and transfers; market-order capacity reservation; LTR-100 or other last-mile transfer execution; location metadata key and semantics; and game-time treatment of pad boil-off and ledger fuel moves.
- **Next disposition:** continue refining the existing Review task against the owner-intent wiki and current source, then split only if the review establishes independently bounded follow-ups. Do not create a duplicate broad task, new API, UI, transfer behavior, or implementation change from this review.

- **Archive disposition (2027-01-01):** Legitimate later work, outside the HLT critical path. Existing Review task and owner-intent wiki remain canonical; do not duplicate or dispatch tonight.

---

### 2027-01-01 — Optional game-data generation: independent audit review and owner disposition (refreshed)

- **Current source evidence:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` (targeted recheck of generator, Manager, planner, and spec; the response/persistence mismatch and constructor dependency remain). `Generators::GameDataGenerator` constructs an Ollama client during initialization. `extract_json` can return a parsed Ruby object, while `save_content` and `generate_item` treat the value as JSON text; this remains a source-level contract inconsistency, not a runtime-reproduced failure. The existing spec stubs `generate_content` with JSON text and does not exercise the real extraction-to-persistence path.
- **Manager boundary:** `AIManager::Manager` constructs the generator and passes it to `LlmPlannerService` for its initial-construction path. Current tracked-source search found no production `AIManager::Manager.new` caller or verified production tick caller, so do not claim ordinary game startup requires Ollama. Runtime reachability remains unverified.
- **Distinct material services:** top-level `MaterialGeneratorService` loads/merges existing material data; `Generators::MaterialGeneratorService` contains separate generation/migration behavior. Do not conflate them.
- **Canonical workstream:** [Optional Game-Data Generation README](tasks/backlog/drafts/optional-game-data-generation/README.md). Completed reports: [GameDataGenerator current-state audit](summaries/2026-12-31-GAMEDATA-GENERATOR-CURRENT-STATE-AUDIT.md) and [potential generation domains](summaries/2026-12-31-POTENTIAL-GAME-DATA-GENERATION-DOMAINS.md). [Draft 01](tasks/backlog/drafts/optional-game-data-generation/01-generator-history-and-current-state-audit.md) now packages the completed audit for independent review.
- **Remaining review:** independent reviewer to assess the completed audit and Draft 01, identify only material evidence gaps, and recommend whether Drafts 02–04 should proceed, change scope, consolidate, or wait for owner direction. Draft 02 also has a completed research report; Drafts 03–04 remain future proposals, not automatic next steps.
- **Next disposition:** independent review and owner direction. Do not repeat the full audit, touch the protected/flaky generator spec, run a provider or tests, create a speculative bug-fix task, or start further generation work without selection. No implementation, promotion, or dispatch is authorized.

- **Archive disposition (2027-01-01):** Defer to the existing workstream README and completed audit summaries. Do not repeat the audit or promote future proposals.

---

### 2027-01-01 — Demonstrator Rake result-status correction: exact-run provenance and Rake-role decision (refreshed)

- **Current candidate source, not original-run proof:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb` (current source recheck; `luna_mission:execute` still records per-task failures and prints counts without setting a non-zero final process status) contains `galaxy_game/lib/tasks/luna_mission.rake`, defining `luna_mission:execute`. It records phase/task outcomes and prints aggregate counts, but the final aggregate result does not set a non-zero process status when tasks or phases are not passed. Early precondition failures do exit non-zero. This source observation fits the reported status problem but does not establish that this exact revision produced the historical run.
- **Do not conflate three Rakes:** `luna_mission:execute` is the mission-specific runner candidate; `missions_v2:demonstrator` is a separate harness whose exception/zero-task honest-exit correction is already present on `develop`; `hlt_prototype_bootstrap.rake` is a separate finite HLT bootstrap scaffold with explicit build gaps. Neither other Rake substitutes for original-run provenance.
- **Provenance gate remains unmet:** the reported 11-passed / 9-failed / exit-code-0 run is not independently verified. The producing checkout, branch, HEAD, working-tree changes, retained output, and exact source revision remain unknown. The seven prerequisite evidence tasks and baseline-synthesis task remain `draft`; their expected reports are not present in tracked `summaries/`.
- **Owner boundary:** current HLT owner direction says the bootstrap is finite and exits at landing/settlement handoff; the AI Manager owns post-landing equipment deployment and robot operations. The remaining question is how the historical `luna_mission:execute` runner is intended to relate to that boundary: a separate test harness, the finite bootstrap, or an integrated mission-plan runner. Do not choose on the owner's behalf.
- **Canonical context:** [HLT Prototype Launch README](tasks/backlog/drafts/03-hlt-prototype-launch/README.md), [Rake result-status correction draft](tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md), [AI Manager wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md), and [HLT Prototype demonstration wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md). Gemini Round 3 was a task-specification GO only; Git-aware validation and human final review remain outstanding. The draft still needs a current review after its scope/dependency clarification.
- **Next disposition:** complete and review the provenance/mission-sequence/failure evidence package and baseline synthesis, then resolve the specific Rake-role question and perform Git-aware final validation. These research tasks remain drafts; no dispatch is authorized. No Rake, test, database, provider, source, or mission-data operation was run.

- **Archive disposition (2027-01-01):** Defer until the provenance package and baseline synthesis exist. No Rake or research dispatch is authorized.

---

### 2027-01-01 — Planner-managed cross-host subagent orchestration and timeout reliability

- **Question / blocker:** Can the planner reliably spawn, monitor, and collect bounded work from an agent using an Ollama host on another machine, without startup or execution timeouts? This remains an experimentation/testing item; it is not a blanket Ollama or subagent-routing failure.
- **Current owner observations:** Same-hardware delegation using another agent instance with the same already-loaded model has worked and provides context isolation, reducing context accumulation in the parent session. It does not provide the intended cross-host parallel compute. Cross-host work can still be started manually, but planner-managed spawning and timeout handling have been unreliable in testing.
- **Hardware context:** The 2018 MacBook (64 GB) and 2014 MacBook (16 GB) are development/Docker-capable clients; both point to Ollama hosts on the Ryzen and M4. The M4 is itself a 48 GB unified-memory MacBook, used for development in the office as well as Ollama. Machine roles are flexible: use available resources rather than assume fixed or dedicated roles, while preferring to offload Docker/development to the other MacBooks when practical to preserve M4 memory for inference.
- **Historical evidence:** [Agent Model Routing — Status and Configuration](summaries/2026-12-31-AGENT-MODEL-ROUTING-GAP.md) records a successful Planning-to-Research delegation to Ryzen, including a user-observed model launch with `ollama ps`. That proves one successful cross-host invocation, not reliable repeated planner-managed spawning or timeout behavior. Earlier fallback observations are historical and do not establish the current failure mode.
- **Canonical draft:** `none` — this is a bounded ongoing orchestration experiment, not yet a sufficiently specified implementation task. Keep experimental results in the dated agent-routing summary or handoff.
- **Next disposition:** Continue controlled tests comparing same-host/same-loaded-model delegation, planner-managed cross-host delegation to Ryzen/M4, and manual cross-host sessions. Record parent/child agent, client machine, target Ollama host/model, whether the model was already loaded, spawn/startup/completion times, timeout settings, actual runtime evidence, and returned result. Do not impose fixed machine roles or a Qwen-only model rule; do not declare cross-host orchestration reliable from a single successful invocation.

- **Archive disposition (2027-01-01):** Agent-operations experimentation, not GalaxyGame product design. Keep observations in the agent-routing summary; no further work tonight.

---

### 2027-01-01 — EngineV2 bus-routing research authorization (refreshed)

- **Question / blocker:** Should the owner authorize the already-reviewed, read-only bus-routing reconciliation brief to be dispatched as a direct research prompt? The draft is appropriately bounded; this is not an implementation approval.
- **Current source evidence:** GalaxyGame `develop` at `0f6a08522bc7c14525a9e5c4a3a72a50fc1de8bb`. The refreshed draft records that `register_to_bus_from_effect` writes inbound-only metadata, checks unit-side capacity, can skip unavailable ports while returning success, and does not call `register_bus_routing_rules`. No production caller of that helper or tracked production consumer of `bus_routing_table` was found. Existing specs primarily assert return values rather than persisted routing or resource flow.
- **Historical disposition:** The missing integration was already present in the July implementation commit; the completed task's downstream-routing claim was over-claimed, not evidence of a later regression. `LegacyPortAdapter` remains a compatibility projection, not a routing engine.
- **Canonical draft:** [EngineV2 Bus Routing Reconciliation](tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md). Its independent scope review is complete; no duplicate task or redesign is warranted.
- **Next disposition:** Owner authorization is the only remaining dispatch gate. If selected, send the existing bounded read-only prompt and produce its specified evidence report. Until then, do not dispatch, promote, implement, run tests, or infer live resource flow.

- **Archive disposition (2027-01-01):** Explicitly parked by owner; the bounded read-only brief remains available but is not authorized for dispatch.
