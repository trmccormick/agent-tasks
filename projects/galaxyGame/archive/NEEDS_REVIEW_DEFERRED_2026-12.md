# Deferred — not awaiting current review

The following entries are preserved in full from current main as of 2027-01-01. Deferred means not awaiting review now; it does not mean resolved. Revisit only when the stated dependency, priority, or owner direction changes.

### 2026-08-23 — can_harvest_locally? grants O2 credit without ISRU capability check
**What happened**: `can_harvest_locally?` (app/services/ai_manager/escalation_service.rb:457-460) grants direct O2 credit purely from atmosphere-gas-presence, with zero check for whether a settlement has any ISRU/processing capability deployed. Confirmed via two independent diagnostics today (chain-trace + fixture-realism check).
**What I already checked**: 
- Source code: escalation_service.rb lines 457-460 show direct O2 credit from atmosphere gas presence
- Chain-trace diagnostic confirmed no ISRU capability gate in the path
- Fixture-realism check on escalation_integration_spec showed same issue with oxygen fixture
**What needs a second opinion**: This needs a properly scoped task before anyone can pick it up — not yet filed. Flag it as needing Tracy's design input before task creation (touches unit-model and acquisition-routing architecture, not just a local fix).
**Status**: OPEN — needs Tracy's design input before task creation

**Addendum 2026-11-11**: ON HOLD — galaxy_game backend work is paused while the project works on galaxy-game-ui and the main and UI wikis (REPORTED, Tracy, 2026-11-11). This entry is not awaiting review, and no task should be created from it until backend work resumes. The Status line above is unchanged; this addendum is the current status.

### 2026-09-06 — Potential regex mismatch in mission_profile_analyzer.rb
**What happened**: During the CNT fabricator naming collision investigation, it was noted that `mission_profile_analyzer.rb` uses a regex `/cnt_fabricator/i` against the `name` field of blueprints. However, no existing blueprint's `name` field contains this substring (they use more descriptive names like "Carbon Nanotube Fabricator Mk1"). This means `has_cnt_fabricator` may always evaluate to `false`.
**What I already checked**: Verified blueprint `name` fields via `grep` and confirmed the regex in `mission_profile_analyzer.rb`.
**What needs a second opinion**: Should the regex be updated to match the new naming convention, or should the blueprints be updated to include the technical identifier in their names?
**Status**: OPEN

**Addendum 2026-11-11**: ON HOLD — galaxy_game backend work is paused while the project works on galaxy-game-ui and the main and UI wikis (REPORTED, Tracy, 2026-11-11). This entry is not awaiting review, and no task should be created from it until backend work resumes. The Status line above is unchanged; this addendum is the current status.

### 2026-08-05 — Magnetosphere: 41 bodies defaulting to 0.5 strength (known gap)
**What happened**: After the baseline+modifiers magnetosphere fix, 41 celestial bodies in sol-complete.json still have no explicit `magnetosphere_strength` value and default to 0.5. This is not urgent but will affect atmospheric loss calculations downstream once Task 2 runs. Bodies that need explicit values include moons without intrinsic fields (should be 0.0), gas/ice giants' moons orbiting protected parents, and dwarf planets/protoplanets.
**What I already checked**: Verified against sol-complete.json — bodies with explicit magnetosphere_strength: Mercury (0.0001), Venus (0.3), Earth (1.0), Mars (0.0), Jupiter (1.0), Saturn (0.9), Ganymede (0.15), Titan (0.0). All other 41 bodies lack this field entirely.
**What needs a second opinion**: Should these defaults be set explicitly in JSON, or is the default of 0.5 acceptable for now? If explicit values are needed, which bodies get which values based on their type/parent relationship?
**Status**: OPEN — known gap, low urgency, will surface when Task 2 runs

**Addendum 2026-11-11**: ON HOLD — galaxy_game backend work is paused while the project works on galaxy-game-ui and the main and UI wikis (REPORTED, Tracy, 2026-11-11). This entry is not awaiting review, and no task should be created from it until backend work resumes. The Status line above is unchanged; this addendum is the current status.

### 2026-10-26 — PAUSED, low priority: portal wiki draft needs small fixes; stray files in the same commit
**What happened**: Tracy committed the portal design draft and related research to `trmccormick/galaxygame` as `65b0fc6` ("commit current portal draft work."): `docs/wiki_reorganization/transportation/portals/portal-technology-wiki-draft.md` (273 lines), `gemini-research-portals.md`, `grok-chatgpt-review-request.md`, `prompt-chatgtp-review.md`, `prompt-grok-review.md` (all at the repo root) and `galaxy_game/app/data/operational/natural_wormhole_anchor_mk1h_data.json`. Claude (web review agent) reviewed the draft on 2026-10-26 and gave REVISE, small. Tracy (2026-10-26, REPORTED): not the current focus; paused and recorded here as low priority. The draft stays as a design note; the wiki reorganization is being consolidated by a separate ChatGPT plan, so this work must not overlap it.
**What I already checked** (VERIFIED, fresh read-only clone at `65b0fc6`, Claude): (1) `docs/architecture/logistics/navigation/INTRA_SYSTEM_PORTALS.md` (19 lines) states that the EM cost to operate a portal pair "must always exceed" the cost of running a Cycler, and that a single unpaired portal is non-functional; the draft has neither as a rule. (2) The draft's EM-rate conflict: 0.0125 kg/hr is 12,500 mg/hr, so a 12.5 mg/hr figure would differ by a factor of 1,000, as the draft says. `gemini-research-portals.md` has 0.0125 kg/hr at L147 and L249. I found no "12.5 mg/hr" in that file or in the JSON, so the draft's "reportedly" claim has no file and line yet. (3) Several bullet lists collapsed into paragraphs (draft L74-79, 108-110, 175-177, 184-190, 244-254). (4) The JSON is new in this commit, alone in a new `galaxy_game/app/data/operational/` folder; the game's data lives under `data/json-data/operational_data/`, and no `.rb` file I searched loads `data/operational`. I did not search other loaders. Not checked: the handoff and primary source the draft is based on; whether `INTRA_SYSTEM_PORTALS.md` is classified outdated in `docs/wiki_reorganization/` (the draft says so).
**What needs a second opinion**: (1) Add the two `INTRA_SYSTEM_PORTALS.md` rules to the draft as established, or record them as a conflict if the new design differs? (2) Cite file and line for both EM rates, or say where "12.5 mg/hr" came from. (3) Restore the bullet lists, one item per line. (4) Tracy: where should the root research and prompt files live, and what should happen to the new JSON (move, keep as a research sample, or remove)? Those are your calls. When the ChatGPT consolidation plan lands, check these against it first.
**Proposed fix when picked up**: one Qwen task, galaxygame repo, one file, items (1) to (3) only, with exact old and new text drawn from the findings above; items in (4) are not Qwen's to decide.
**Priority**: LOW. Paused by Tracy; not the current focus.
**Status**: OPEN, PAUSED. Review disposition REVISE (small) recorded 2026-10-26; no edits made to the draft.

**Addendum 2026-11-07 (web review session)**: PARTLY ADDRESSED; still OPEN for item (4) only. Claude read `gemini-research-portals.md` in full (276 lines, VERIFIED at galaxyGame `04c867b3`). (a) Correction to "What I already checked" item (2): the blueprint sample in that file does carry the figure, as `"em_consumption_rate_mg_hr": 12.5` at L80; the earlier search was for the string "12.5 mg/hr", which does not match that key form. The 0.0125 kg/hr figure is in the opening prose and at L147 and L249, so the factor-of-1,000 discrepancy the draft describes now has file and line. (b) Items (1) to (3) are no longer needed as fixes to the draft. The wiki now holds the portal design (`docs/wiki/technical/portals_and_aws.md`, `natural_wormholes_and_em.md`); the frozen portal pages are recorded as harvested in the galaxyGame migration log (`858eb18a`, `04c867b3`); and the rule that portal EM cost must exceed Cycler cost was superseded by Tracy's ignition model, in which EM is spent mainly at the opening and fusion or electrical power and containment hold the aperture open (REPORTED, Tracy, 2026-11-07). The draft stays frozen. (c) Item (4): Tracy decided on 2026-11-07 to hold this file and not leave it at the repo root. There may be a Gemini chat-log folder under `docs/`; the candidates found by tree listing at `04c867b3` are `docs/agent/archive/gemni-chats` (spelled that way), `docs/agent/chat-logs` and `docs/archive/chats`. The destination is not chosen, and no file has been moved. The same question applies to the other three root files and the JSON from `65b0fc6` (not re-checked today). (d) Treat the file as reference only. Its figures (EM rates, 1,200 kW, 5,000 kg/hr, dimensions, costs) were generated by an agent and are not design data (REPORTED, Tracy, 2026-11-07). The file is not named in the wiki migration log. The Status line above is left as written; this addendum is the current status.

**Addendum 2026-11-12**: Tracy stated the portal energy model on 2026-11-11 (REPORTED): a portal uses some EM to open the rift; fusion power and magnetic containment keep it open; a portal is low-mass, cannot transfer ships or large materials, and cannot replace cyclers or mass drivers for most bulk delivery. It is recorded as ESTABLISHED INTENT in `docs/wiki/technical/portals_and_aws.md` (galaxyGame `5c226178`). This replaces the frozen "EM cost must exceed Cycler cost" rule noted in the entry above. Item (4) of the entry (where the root research files and the JSON from `65b0fc6` should live) is still Tracy's call and is unchanged. The Status line above is unchanged; this addendum is the current status.

### 2026-11-09 — Game clock and simulation advancement: consistency and scheduling review
**What happened**: During the game-time/communications design discussion, a focused static review of the current `galaxyGame` clock and loop found that clock advancement and subsystem processing are not consistently coordinated. A new wiki page, `docs/wiki/engineering/game_time_and_simulation_loop.md`, records the proposed intended flow as DIRECTION (not yet owner-confirmed implementation detail).

**What I already checked** (static source inspection only; no runtime tests executed in this documentation pass; code snapshot `fbf7b72`):
- `galaxy_game/app/models/game_state.rb`: `update_time!` accumulates fractional days and resets `last_updated_at`; speed values 1–5 currently map to 300/120/60/30/10 real seconds per game day. `toggle_running!` resets the timestamp only when starting; `set_speed` in the controller does not checkpoint at the old speed.
- `galaxy_game/app/jobs/game_simulation_job.rb`: elapsed time is truncated to whole days with `.to_i`; the job returns before scheduling its next run when less than one full day has accumulated, and also returns while paused. The startup initializer schedules one initial run after 10 seconds; subsequent scheduling depends on the job reaching its final scheduling statement.
- `galaxy_game/app/services/game_service.rb`: `Game#advance_by_days` processes settlements, manufacturing jobs, and free deployed craft, then persists time. The current job passes it whole-day intervals.
- `galaxy_game/app/controllers/game_controller.rb`: `index`, `get_time`, and `state` call `update_time!` while running. Those read/request paths can advance the clock and reset the timestamp without running the corresponding subsystem processing.
- `galaxy_game/app/views/game/index.html.erb` currently renders a simulation start/pause control and time-jump action; `game_interface.js` binds run/pause, speed, and +1/+7/+30/+90/+365-day jumps. The screen's intended lifecycle/role is not established by static inspection. Compare it with the owner-confirmed rule that pause and manual jumps are pre-player buildout tools, not normal player controls.
- `galaxy_game/app/services/game_simulation.rb`: a separate `GameSimulation` pathway exists and processes celestial bodies, while the current background job calls `Game`. Its callers and intended status have not been fully traced.

**What needs a second opinion** (Claude):
1. Confirm the actual runtime scheduling behavior and whether another scheduler/worker mechanism exists beyond the initializer and self-scheduling job. In particular, determine whether the current job can become permanently unscheduled after a sub-day return or pause, and how it is restarted after resume.
2. Trace every caller of `GameState#update_time!`, `Game#advance_by_days`, and `GameSimulation#advance_by_days`; identify which pathway is authoritative and whether any other services/jobs advance or persist the same clock.
3. Assess clock/processing race conditions and lost/duplicated elapsed intervals, including controller polling, changes to the universe-wide rate, pre-player buildout pause/resume and manual time jumps, worker overlap, and job failure/restart. Keep the two lifecycle phases distinct. Specifically determine whether the current game index/time-control UI is a buildout/admin surface or player-facing, and whether phase gating is missing or implemented elsewhere. Verify that no player-facing route/API allows an individual player to change the shared universe rate, pause it, or jump the calendar.
4. Review the proposed intended flow in the wiki: one authoritative game-time source and advancement path; fractional elapsed time retained; request/UI reads are read-only; pre-player pause/resume and manual jumps are handled safely; player gameplay uses one shared universe-wide simulation rate with no player speed/pause/jump controls; background advancement continues while active; simulation subsystems process consistent intervals; all ETAs (including communications) use game time.
5. Recommend the smallest safe correction sequence and targeted tests. Do not implement or prescribe a broad refactor in this review. Do not choose final speed multipliers or player-facing timing balance; those require gameplay tuning and Tracy's decision.

**Relationship to existing review**: The older 2026-08-30 `Live Game-Loop Reality Check` entry/task covers broader questions about craft transit, assets, PSR mining, and gas storage. This entry is deliberately narrower and focuses on clock correctness and advancement scheduling. Claude should determine whether the older task is still active and how to avoid duplicating its scope; do not silently close or replace it.

**Addendum — historical documentation and intent extraction (2026-11-09)**:
- Read `docs/agent/tasks/TASK_OVERVIEW.md`, `docs/developer/ui_enhancements.md`, `docs/developer/UI_IMPLEMENTATION.md`, and `docs/developer/TERRAFORMING_SIMULATION.md` in addition to the current wiki and code.
- Durable historical direction: continuous, speed-controlled simulation while running (not turn-based), player run/pause controls, five speed levels in the later UI enhancement notes, explicit time jumps, and long-horizon gradual terraforming. The old docs also identify player agency, attention/notifications, and concurrent AI activity as real-time design considerations.
- Historical UI docs contain earlier client-side animation-frame timing and 1x/10x/100x/1000x examples. Treat these as obsolete prototype examples, not current balance or architecture requirements. Separate rendering/polling cadence from authoritative game-time advancement.
- `TASK_OVERVIEW.md` marks the time-speed discussion PLANNING COMPLETE but references `time_speed_mechanics_discussion.md` and `realtime_vs_turnbased_differences.md`; those source files were not present at the paths checked in the current tree. The contents/conclusions therefore remain unverified.
- Owner clarification (2026-11-09): pause and manual time jumps are for the **pre-player buildout phase**—operators pause, inspect/correct the AI-managed world, and deliberately advance it before player entry. They are **not player controls**. Once players enter, this is a **shared universe**: all players experience the same universe-wide simulation rate, and no individual player can change speed, pause the universe, or jump the calendar.
- Both phases still use one authoritative game-time basis and coordinated simulation processing. A pre-player manual jump must process the simulation consistently, not merely move the displayed/stored date. Communications and other ETAs remain in game time; during player gameplay, the shared universe-wide rate controls how quickly they elapse in real time. The exact rate and authority/policy for changing it remain open for tuning.
- Wiki page updated to record this owner-confirmed distinction. Offline progression remains OPEN; do not assume either behavior. The page remains DIRECTION for the broader loop pending Claude review.

**Status**: OPEN — awaiting Claude review.

**Addendum 2026-11-11**: ON HOLD — galaxy_game backend work is paused while the project works on galaxy-game-ui and the main and UI wikis (REPORTED, Tracy, 2026-11-11). This entry is not awaiting review, and no task should be created from it until backend work resumes. The older Live Game-Loop Reality Check task is completed (see the 2026-08-30 entry's addendum). The Status line above is unchanged; this addendum is the current status.

### 2026-11-10 — Venus HLT atmospheric intake, onboard CO₂ processing, exhaust, and Luna return mass balance
**What needs review**: The Venus HLT loop should use the current planet atmosphere composition for bulk intake, process captured CO₂ onboard, vent the resulting CO, account for craft exhaust returned to the source atmosphere, and calculate the actual constituent mass that survives storage/transit boiloff and can be delivered to Luna. Most of the building blocks appear to exist; inspect and consolidate before adding new services or duplicating behavior.

**What I already checked** (static GitHub source inspection only; no runtime tests executed):
- `TerraSim::AtmosphericTransferService#perform_raw_transfer` extracts all source atmosphere gases proportionally using each gas record's `percentage`, applies a default 98% transport efficiency, removes gas from the source atmosphere, and adds delivered gas to the target body's atmosphere. Venus currently has no extraction percentage cap in this path.
- `TerraSim::AtmosphericTransferService#perform_processed_transfer` already processes CO₂ into CO + O₂ using the 16/44 and 28/44 mass ratios and a configurable processing efficiency. It currently also extracts N₂ under a hard-coded CO₂/N₂ ratio and 0.5% per-gas cap, sends O₂/N₂ to the target body's atmosphere, and adds CO back to the source atmosphere. This is a planetary transfer mode, not yet shown to be the HLT's onboard cargo-processing path.
- `AIManager::AtmosphericExtractionService#execute_extraction` hardcodes `:raw` mode and defaults its target to Luna. As currently wired, raw transfer writes to Luna's planetary atmosphere; it does not clearly create craft-owned cargo.
- `Resource::AtmosphericHarvester#harvest_gases` and `Craft::Harvester#harvest_atmosphere` already support gas-specific extraction from a planetary atmosphere and call the harvester's `store_material`. This may be reusable for a proportional bulk-intake operation; verify the actual inventory/storage implementation before extending it.
- `Craft::Harvester#apply_exhaust_to_atmosphere!` already adds propellant-specific combustion products to the source body's atmosphere (e.g. CH₄/O₂ produces CO₂ and H₂O). Its current propellant consumption is estimated as 10% of `extraction_rate`, not clearly derived from actual fuel use.
- `AIManager::SkimmerCyclerHandshakeService#process_cargo_harvester` expects a `raw_cargo` hash and uses a proportional deduction as a proxy for fuel refill. Meanwhile, `AtmosphericExtractionService#dock_and_transfer_to_cycler` reads gases from `skimmer.atmosphere`. Determine which representation is authoritative and eliminate duplicate/incompatible cargo paths.
- `Crafts::HasProcessing#process_resources` is generic raw-material/regolith processing; it does not implement HLT CO₂ splitting.
- Initial code search for boiloff/boil-off found design references and proposed rates, but no clear runtime cargo-loss implementation. Trace cryogenic tank units, craft `process_tick`, transit advancement, and any existing loss services before declaring the model absent.

**What needs a second opinion** (Claude):
1. Trace the complete live call chain from Venus atmosphere intake through craft storage, CO₂ processing/CO venting, propellant exhaust emissions, cycler handoff/transit, boiloff, and Luna inventory delivery. Identify dead, duplicated, mock, or disconnected paths.
2. Confirm that raw bulk intake uses the source body's current actual gas composition (all represented constituents, proportionally by current mass) and records extracted constituent masses as craft cargo. Do not add a fixed Venus mixture, target-gas-only intake, or speculative altitude/composition model unless supported by existing world state and owner direction.
3. Reconcile the existing raw and processed modes. HLT onboard CO₂ processing should consume captured CO₂, retain the resulting O₂ as LOX for mission use, and vent CO as a processing emission. Do not route useful returned products into Luna's planetary atmosphere as a substitute for craft cargo or base inventory. Existing services that add transferred gases to a target body's atmosphere may be early test/prototype behavior; trace their provenance and callers, and do not assume they define the intended HLT cargo-delivery model. Keep this distinct from Luna's Sabatier methane-production pathway.
4. Reconcile craft exhaust with actual propellant consumption and add its products back to the Venus/source atmosphere. Reuse the existing exhaust composition method rather than implementing a second exhaust model.
5. Determine whether boiloff already runs through cryogenic storage units, craft ticks, or transit processing. If it does, reuse it; if it does not, identify the smallest missing calculation using the applicable tank configuration and elapsed transit time. Do not invent a universal boiloff percentage.
6. Produce a constituent-by-constituent mass balance for a representative mission: captured mixture, CO₂ consumed, CO vented, LOX retained, other cargo retained, propellant consumed, seal/connection leaks, cryogenic boiloff, launch/landing/docking/pressure-management venting and other applicable operational losses, transfer losses, and mass actually delivered to Luna. Apply each loss to the correct inventory/tank and at the correct point in the mission; identify where emitted gases go. Do not assume zero loss, but do not treat ordinary losses as deliberate unloading of useful cargo into Luna's planetary atmosphere. Check for double counting and ensure tank capacity constraints are applied.
7. Recommend the smallest safe consolidation/fix and targeted tests. Do not implement in this review. Distinguish existing and working behavior from code that merely exists, is disconnected, or is unvalidated.
8. Inspect the atmosphere model's spatial and temporal resolution and trace where operational emissions are applied. Confirm that leaks, boiloff, processing vents, propellant exhaust, and launch/landing/docking/pressure-management releases add gas mass to the local atmospheric environment where they occur and can cumulatively alter its composition over time. Check how (or whether) local emissions mix or disperse into a wider planetary atmosphere, and whether replenishment and natural atmospheric escape are represented. Do not assume instantaneous planet-wide mixing, add a separate pollution subsystem, or invent detailed atmospheric physics beyond what the current simulation can reasonably support. Assess the current code and smallest reasonable species-dependent escape abstraction for Earth, Venus, and Mars, including solar-wind interaction, photochemical escape, and magnetic/induced-magnetosphere effects where relevant. Distinguish gross outflow from net atmospheric loss and avoid treating historical geological loss as a present-day rate. Also assess whether any existing harvesting, storage, or transfer paths could support optional upper-atmosphere/exosphere capture or orbital recovery without a parallel inventory system. Review the new wiki page `docs/wiki/infrastructure/atmospheric_escape_and_recovery.md`; identify what is already represented, what is disconnected or missing, and targeted tests. Do not implement or invent fixed rates or technology effectiveness values.

**Owner direction**: Keep the behavior straightforward. The craft captures the planet's current atmospheric mixture, processes CO₂ and normally vents the resulting CO, and its propellant exhaust adds gases back to the atmosphere of the body where it is operating. The practical calculation is how much of the captured mixture and retained products can actually return to Luna after processing, fuel use, boiloff, leaks, and other applicable operational losses. Useful cargo delivered at Luna goes into base inventory/storage, not directly into Luna's planetary atmosphere. This is not a zero-venting assumption: seals and connections can leak, cryogenic tanks boil off, and launch, landing, docking, pressure management, or other normal operations may require venting. Account for those emissions/losses in the mass balance and place them in the environment where they occur; distinguish them from deliberately dumping returned cargo. These are genuine atmospheric additions at the local operating environment, and repeated emissions can cumulatively change local gas masses and composition over time. The atmosphere model should naturally account for additions and losses rather than adding an artificial pollution mechanic; do not assume instantaneous uniform mixing across an entire body unless that matches the current model. Consider mixing/dispersion, replenishment, and escape where the simulation supports them. Natural atmospheric escape is another resource-loss process, while atmospheric retention and upper-atmosphere/exosphere or orbital recovery are optional resource-harvesting/retention paths. Earth, Venus, and Mars all experience escape, with different species and mechanisms; a magnetic field does not make a planet perfectly closed, and an artificial shield is not assumed to stop every loss mechanism. The established gameplay intent and scientific context are recorded in `docs/wiki/infrastructure/atmospheric_escape_and_recovery.md`. This is not a mandatory progression or separate pollution subsystem. Reuse the existing gas inventory and transfer paths; first establish what already works before proposing additions. A raw bulk-extraction helper may still be needed, but first determine whether the existing gas-specific extraction and proportional raw-transfer paths can be reused or consolidated.

**Priority**: HIGH — affects the Venus-to-Luna gas supply and Luna habitation/industrial planning.  
**Status**: OPEN — awaiting Claude review. No code changes or tests performed in this documentation pass.
**Addendum 2026-12-07**: Related. The current Venus harvester operational data (read 2026-12-07) outputs O2 132.4, CO 231.6, N2 22.6 and 613.4 kg/hr exhaust (61 percent of the 1000 kg/hr intake) and lists CO2 only under `gas_handling_policy.process`. The planning drafts intend CO2 to be delivered to Luna and useful volatiles retained as cargo. Not yet reconciled with this entry. See the 2026-12-07 HLT hulls entry at the end of this file.

**Addendum 2026-11-11**: ON HOLD — galaxy_game backend work is paused while the project works on galaxy-game-ui and the main and UI wikis (REPORTED, Tracy, 2026-11-11). This entry is not awaiting review, and no task should be created from it until backend work resumes. The Status line above is unchanged; this addendum is the current status.

### 2026-11-17 — TEU / PVE blueprint, operational-data and code disagreements (found during ISRU wiki work)
**What happened**: While adding the early TEU/PVE section to `docs/wiki/technical/isru_fabrication_chain.md` (galaxyGame `021aa822`), the unit blueprints, operational data, code and wiki were compared and found to disagree about the same units. The wiki records the design intent (TEU = first-pass oven on raw regolith that produces processed regolith; PVE = cracks oxides for oxygen and leaves depleted regolith) and notes the gaps. No backend or data file was changed.
**What I already checked**: Code facts VERIFIED against galaxyGame `origin/main` (`67dfa40`); blueprint and operational JSON values REPORTED from copies Tracy pasted (gitignored data). (1) Size, mass and power differ between blueprint and operational files for both units (PVE: 14×8×6.5 m, 3,500 kg, 100 kW vs 8×5×4 m, 1,200 kg, 120 kW). (2) PVE blueprint: oxygen by high-temperature chemical reduction; PVE operational data: heating and sublimation to 600 °C with outputs `mixed_volatiles`, `H2O`, `depleted_regolith`; AI Manager `isru_optimizer.rb`: PVE separates H2O, CO2 and N2 from the TEU's mixed volatiles. (3) Order: wiki intent is TEU then PVE and the optimizer agrees; `unit_and_manufacturing_blueprints.md` §5.3 shows ProductionService as PVE then TEU. (4) `inert_regolith_waste` (an early term, per Tracy) remains in the PVE blueprint and `output_inert_waste_kg` in `production_service.rb`; `depleted_regolith` is the current term. (5) The PVE blueprint and operational data name the unit "Mk I" while the TEU uses "Mk1"; the 2026-08-01 unit-naming entry above records the `mk{num}` convention.
**What needs a second opinion**: Which description is intended where they differ: (a) the PVE process, oxide reduction for oxygen or sublimation/separation of volatiles; (b) the TEU/PVE order in ProductionService §5.3. Per wiki README rule 8, a difference that could be a design change goes to the owner, and the wiki is not changed to match code that may be wrong. Also whether the early `inert_regolith_waste` term and the "Mk I" naming should be corrected in data and code when backend work resumes. Separately, two leftovers on the ISRU wiki page predate this work: a placeholder line ("Remaining original failure-mode content continues here...") and a stray closing code fence.
**Status**: OPEN — no task authorized; backend and data work is on hold (REPORTED, Tracy, 2026-11-11). The wiki side is recorded as DIRECTION with a note.

### 2026-12-21 — Database-backed astronomical reference data — architectural intent for review

**What happened**: Tracy proposed that GalaxyGame investigate retrieving astronomical reference information from suitable external APIs and importing it into GalaxyGame's own database, rather than depending on external services whenever map or spatial views are requested. The local database would hold a validated, normalized reference dataset, and GalaxyGame would expose it through its own read APIs.

**What I already checked**: This is a design direction from discussion only. The existing draft `2026-12-21-HIGH-FEATURE-GALAXY-REFERENCE-DATA-API.md` in the Travel and Transit workstream already investigates external sources and a GalaxyGame read API, but the database-import and synchronization approach should be considered explicitly. No provider, schema, import mechanism, or implementation has been selected.

**What needs a second opinion / owner review**:
1. Determine whether authoritative external APIs can supply the needed astronomical objects, classifications, constellation membership, coordinates, and related reference information.
2. Assess whether one provider is sufficient or multiple sources are needed, including coverage, stable identifiers, licensing, attribution, and provider limits.
3. Consider a repeatable import/synchronization process that validates, normalizes, deduplicates, and records provenance and source-update information in GalaxyGame database tables.
4. Keep relatively stable astronomical reference data separate from dynamic simulation state (craft positions, missions, assets, and simulated movement) and from any external live data.
5. Confirm coordinate systems, units, reference frames, and how astronomical constellations differ from GalaxyGame-defined map groupings.
6. Decide whether the database should be the locally authoritative copy for map/UI reads, with external providers serving as data sources rather than runtime dependencies.

**Desired direction**: GalaxyGame should own and maintain a locally queryable astronomical reference dataset, associate simulation entities with real astronomical entities where appropriate, and serve reference information through its own APIs. This is an architectural intent to investigate, not approval of a particular provider, schema, or implementation.

**Status**: OPEN — retain for later project/architecture review. No implementation or task dispatch is authorized by this entry.

**Addendum 2026-12-31 — workstream gate recheck:** The existing `travel-and-transit/README.md` confirms that the capability-reconciliation task (`2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md`) remains `status: draft`, and this spatial-reference API task also remains `status: draft`. The latter is explicitly blocked by completion and owner review of the capability review and current Rails 8 branch readiness. No task promotion, implementation, schema/API change, or UI work is authorized by this entry. Keep the source/grouping decision open until the prerequisite review is complete and owner-reviewed.

### 2026-12-24 — Hangar enclosure and pressure-boundary architecture (deferred until lava-tube work)

**What happened**: Reviewing the remaining `Manufacturing::Construction::HangarService` RSpec failures exposed a larger design question. The current legacy implementation couples hangars to `Structures::AccessPoint` and a lava-tube association, but the intended hangar concept is not inherently lava-tube-specific. A hangar may be built within a lava tube, a Worldhouse, a station, or a sufficiently large craft/structure. The host supplies location, structural context, and interfaces; the hangar owns its own operational lifecycle and independently controlled enclosure/pressure boundary.

**What I already checked**:
- The existing AccessPoint/lava-tube architecture task is `tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/access-and-lava-tube-construction/2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md`. It establishes the intended distinction between natural geological openings (`CelestialBodies::Features::AccessPoint`) and engineered structures, and explicitly rejects preserving the legacy `conversion_status` enum as the new domain lifecycle.
- Existing Worldhouse design material describes nested environmental volumes: exterior planetary environment, a larger enclosed Worldhouse volume, and individual pressurized facilities within it. Gas escaping an inner facility may enter the surrounding Worldhouse volume.
- Existing code contains potentially reusable enclosure/construction concepts (`Structures::Enclosable`, `Coverable`, `Shell`, covering/segment-covering services, and pressurization services), but their suitability for a hangar has not been established. Existing pressurization behavior has known assumptions and gaps and must not be treated as production-ready merely because it exists.
- The current `HangarService` also has legacy integration inconsistencies (including its AccessPoint coupling and incomplete connection/status handling). These are not authorization to redesign it during the current RSpec cleanup.

**What needs review / design work later**:
1. Define a hangar as an independently enclosed, pressurizable facility for craft storage, maintenance, human access, and controlled craft departures/arrivals, regardless of whether its host is a lava tube, Worldhouse, station, or large craft.
2. Define how the host structure provides placement, support, access interfaces, and surrounding environmental context without owning the hangar's operational lifecycle or pressure boundary.
3. Clarify the relationship between hangars and airlocks. An airlock is an engineered unit installed into an appropriate boundary/interface (geological feature, ship, station, or Worldhouse structure); it is not itself the host geological feature or the whole hangar.
4. Identify which enclosure, shell, sealing, construction, and environmental-management mechanisms can genuinely be shared with Worldhouse facilities, and which hangar operations require specialized behavior. Avoid creating a universal abstraction that tries to own every structure type and operational responsibility.
5. Review nested pressure volumes and leakage/transfer behavior: exterior environment, host enclosure (where present), hangar volume, and airlock/intermediate volumes. Determine which levels are modeled explicitly for gameplay and which can be simplified.
6. Reassess existing Hangar, HangarService, AccessPoint, and pressurization code against this boundary; distinguish reusable code from legacy coupling, incomplete integration, and test-only assumptions.
7. Preserve the distinction between natural access openings and engineered assets. Do not reintroduce `Structures::AccessPoint` as the authoritative geological opening model or carry its `conversion_status` enum into the new lifecycle.
8. Do not update the wiki or implement this architecture as part of the current RSpec failure-reduction work. Revisit when lava-tube construction is actively scheduled and the relevant code/design can be reviewed together.

**Current test-cleanup boundary**: The current branch is `fix/factory-before-build`; its immediate objective is to make the minimum safe changes needed to get the existing RSpec suite passing. Do not expand the current work into hangar redesign, Worldhouse redesign, new host adapters, or generalized pressure-volume architecture. In particular, the missing `access_points.conversion_status` database column must be evaluated against the already-approved AccessPoint migration direction before any persistence migration is added; do not silently contradict the draft's explicit instruction not to restore that legacy enum.

**Claude review 2026-12-24** (branch `fix/factory-before-build` at `459d88b2`, read only):
- VERIFIED: `schema.rb` has no `access_points.conversion_status`, and the model enum is removed.
- VERIFIED code finding: `ai_manager/production_manager.rb` line 309 still queries `conversion_status`, and `access_point_installation_service.rb` line 39 still updates it (and `notes`, also not a column). Both would fail if run. Code owner to fix or add to the AccessPoint draft task.

**Status**: OPEN — deferred architecture review; no wiki, application architecture, or schema changes authorized by this entry.

**Addendum 2026-12-31 — current AccessPoint reference recheck:** Current GalaxyGame `develop` still has `conversion_status` references in `AIManager::ProductionManager#create_access_point_construction_requests` and `Manufacturing::Construction::AccessPointInstallationService`; the latter also writes `notes`. The current `access_points` schema has neither column. These remain invalid legacy code paths, while the active Worldhouse wiki still says not to extend the legacy AccessPoint or restore its `conversion_status` lifecycle. Keep the architecture deferred and route the stale references through the existing AccessPoint lifecycle/migration review; do not add columns or redesign hangars as part of this review.

**Addendum 2027-01-01 — frozen construction reference and task-boundary cross-check:** The frozen `docs/architecture/simulation/construction_system.md` still describes the legacy `HangarService` as converting a large AccessPoint into a hangar and updating `conversion_status`; it also describes the generic PressurizationService as applicable to any enclosed environment. Treat these as historical architecture claims, not current contracts. The active `docs/wiki/infrastructure/worldhouse_engineering.md` now explicitly separates (1) natural geological AccessPoint features, (2) installed airlock/hatch/seal hardware as units, and (3) hangars/connector tunnels as associated structures. It also keeps feature status independent from hardware and structure state.

The existing `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md` remains a **draft awaiting owner dispatch**. Its inventory explicitly includes the stale `AIManager::ProductionManager` and `AccessPointInstallationService` consumers, and its migration scope prohibits restoring the legacy enum. Those stale references belong to that AccessPoint migration, not a new HangarService task. Keep the broader hangar pressure-boundary architecture deferred until lava-tube/Worldhouse construction is actively scheduled; do not use the frozen universal-pressurization claim as proof that the current services are suitable. No code, schema, wiki, or task lifecycle change was made.

### 2026-12-26 — Data file errors seen during RSpec fixes (follow-up on the separate data branch)

**Status**: OPEN, paused. Follow up on the data branch on the 2014 laptop. data/ is not in git, so check that machine's copy.

Reported by Qwen from the work machine's data/; not independently verified:
- Duplicate "interfaces" key: car_300_deployment_robot_mk1, acr_100_space_constructor_mk1, ecr_300_lava_tube_constructor_mk1. car_300 was edited on the work machine only (empty "interfaces": [] removed, populated list kept).
- Duplicate "id" key: ship_habitat_data.json
- Truncated or malformed: regolith_shell_printer mk1, mk2, mk3

On fix/factory-before-build, RSpec fixes stay in specs and code; no further data edits. unit_lookup_service_spec.rb:80 currently passes on the work machine only because of the car_300 edit.

**Addendum 2026-12-31 — JSON sync cross-check:** The later web-session handoff reports that the 2014 laptop's JSON sync to the Pi share completed (21 new files, 5 replaced, 3 share-only; backup under `galaxy_game_sync/_backups/20261231-223321-Tracys-MacBook-Pro`). That establishes a sync event, not that the specific duplicate-key/truncated files listed above were corrected. The actual affected file contents and a file-by-file sync manifest were not available in the Library or tracked repository during this review. The `car_300` local edit may have been included, but that is not verified. Keep this entry OPEN until those exact files are retrieved and parsed; do not infer success from the aggregate sync counts. The demonstrator Rake honest-exit task is a separate completed code change and does not resolve these data-file findings.

**Addendum 2027-01-01 — newly available MK1 file check:** The Library now contains `regolith_shell_printer_mk1_data.json` and `regolith_shell_printer_mk1_bp.json`. I materialized those exact Library copies and parsed them programmatically with duplicate-key detection. Both parse successfully and neither contains duplicate JSON keys; the operational-data copy has one populated `interfaces` array. This establishes that the **current Library copies** of the Mk1 pair are not truncated/malformed. It does not establish that these are byte-identical to the 2014 laptop files mentioned in the original report or that the 2026-12-31 sync delivered them.

No Mk2/Mk3 shell-printer files or the reported CAR-300, ACR-100, ECR-300, or ship-habitat files surfaced in the targeted Library search. The file-by-file sync manifest is still unavailable. Keep the original report's duplicate-key findings and the Mk2/Mk3 findings OPEN until those exact source files and sync provenance are inspected; do not infer they were corrected from the valid Mk1 copy. No JSON was edited or uploaded.

### 2026-12-29 — Fusion reactor family, application sizing, and fuel-cycle research

**What happened**: The active fusion strategy now records that fusion is a planned technology across multiple proposed applications, but the current draft data does not establish one validated reactor design. The draft `nuclear_reactor_fusion` blueprint proposes D-T; Natural and Artificial Wormhole Station profiles include proposed fusion fits; and the EM Detection Probe profile proposes a `fusion_power_unit`. The owner wants later work to compare different reactor sizes/classes for settlements, spacecraft, stations, and probes, grounded in real fusion science and the lunar He-3 strategy.

**What I already checked**:
- The active wiki already distinguishes fusion power generation from direct-fusion propulsion and records lunar He-3's early Earth-export role and longer-term strategic fuel role.
- The draft reactor blueprint specifies D-T, but that fuel choice and all other blueprint values remain provisional.
- The station and probe operational profiles are proposals, not proof of implemented or validated equipment.
- The active wiki now records application-specific reactor-family questions and a future comparison of D-T, D-He3, and other relevant fuel-cycle options. It keeps Exotic Matter distinct from fusion fuel and electrical power.

**What needs a second opinion / later research**:
1. Compare real fusion fuel cycles, including D-T and D-He3, with accurate treatment of plasma conditions, reaction products, neutron output, tritium breeding/supply, materials damage, shielding, energy conversion, and thermal rejection.
2. Evaluate whether settlement plants, spacecraft reactors, wormhole/orbital station reactors, and probe power units should be distinct designs, size classes, or related variants in a common technology family.
3. For each application, identify the relevant power demand, mass/volume envelope, thermal management, shielding, fuel storage/replenishment, reliability, maintenance, service life, and manufacturing constraints before proposing numerical specifications.
4. Reconcile the D-T reactor blueprint and proposed station/probe fits against the scientific comparison. Do not silently change their fuel cycle or infer He-3 compatibility.
5. Keep reactor power generation, direct-fusion propulsion, reactor-powered electric propulsion, and Exotic Matter use for wormhole/portal technology as separate systems and resource flows.

**Boundaries**: This is future research/design work, not authorization to implement units, edit operational JSON or blueprints, set reactor sizes or output values, or select a final fuel cycle. All current reactor identifiers, fuel choices, counts, dimensions, materials, costs, and performance assumptions remain draft until reviewed and approved.

**Status**: OPEN — application-specific fusion architecture and fuel-cycle options need a later science-backed comparison. **Deferred from current Luna planning**; incomplete placeholder tasks have been added under `tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/lunar-industrialization/future-he3-and-fusion/` to reserve likely later work on He-3 recovery/export/allocation, reactor families/fuel cycles, and Luna fusion manufacturing/support. These placeholders are not ready for dispatch and do not alter the current Luna mission sequence.



**Addendum 2026-12-29 — He-3 exports and fusion technology unlock progression**

Owner clarification: Early Luna He-3 exports to Earth are expected to support Earth-based fusion research, and that research should contribute to unlocking fusion technology through the game's research/technology progression. This is a progression purpose in addition to export revenue and the longer-term strategic fuel-supply role.

The active fusion strategy and Lunar ISRU wiki pages now record this relationship. A fourth deferred placeholder has been added under `tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/lunar-industrialization/future-he3-and-fusion/` to reserve later work on research inputs, milestones, unlock stages, and the boundary between research unlock, blueprint availability, manufacturing capability, and operational readiness.

Exact quantities, quality requirements, research mechanics, technology levels, and unlock sequence remain OPEN. This is not current Luna mission planning and does not make fusion a prerequisite for early settlement construction. Do not treat He-3 export as an instant unlock or finalize the draft D-T reactor fuel cycle.

### 2026-11-11 — Proposed Rails 8 main-app upgrade, API boundary, and staged UI replacement
**State:** OPEN — proposal for Tracy's review; no implementation authorized by this entry.
**Context:** The proposal is to upgrade the existing main `galaxyGame` application from Rails 7.x to Rails 8, while keeping it a separate application/repository from the Rails 8 `galaxy-game-ui` prototype. Initially, the two applications should remain independently developed and independently runnable, with separate databases. The main application remains authoritative for game state and domain behavior and is the proposed API provider; the prototype is the proposed new UI client. This is a proposal, not an adopted architecture or a claim that the upgrade/API exists.
**What needs review / proposed work:**
1. **Assess and plan the main-app Rails 8 upgrade.** Verify the actual Rails/Ruby versions, Gemfile and lockfile, dependencies, asset/build setup, database adapter, background jobs, and test baseline. Identify breaking changes and upgrade blockers; define a staged upgrade and verification plan before changing the framework. Preserve existing game behavior and data.
2. **Keep the applications separate initially.** Continue the main game and UI prototype as two Rails applications in their own repositories, with independent processes, configuration, and release/development workflows. Do not merge the repositories or turn the prototype into an in-place rewrite of the main app.3. **Use separate databases initially.** The main app retains its existing game database. The UI prototype should use its own database only if it needs persistence; otherwise it can continue without one. They may eventually run on one PostgreSQL server/container, but must use distinct logical databases and credentials. The UI must not read or write main-game tables directly.
4. **Inventory backend capabilities before defining the API.** Map useful existing Planetary/Orbital, Surface, Map Studio, Monitor, resource, infrastructure, and operational workflows to their current controllers, models, services, lookup code, data sources, and tests. Record what is functional, partial, stubbed, or unverified. Do not infer capability from a view name alone.
5. **Define a small game-oriented API incrementally.** For each selected UI workflow, identify the authoritative service/data source, request and response shape, error/empty behavior, authentication/authorization requirements, and whether it is read-only or state-changing. Reuse existing services; do not expose Active Record internals or arbitrary private JSON paths. Start with a narrow vertical slice when both sides are ready.
6. **Keep game authority in the main app.** Simulation state, game rules, calculations, validation, persistence, permissions, and execution of operations remain in the main application. The UI client must not duplicate domain logic.
7. **Coordinate local development when useful, without coupling the projects prematurely.** Once each app runs independently, evaluate a convenient one-command local startup (for example, Docker Compose) that starts both Rails processes and their required services. Confirm actual ports, health checks, environment variables, credentials, and service dependencies from both repositories before changing setup.
8. **Plan main-app UI cleanup after API/workflow coverage.** Once a replacement UI workflow is demonstrably served by the API and tested, audit old main-app views/controllers/routes and related presentation code for safe retirement. Remove only confirmed obsolete UI code; retain backend services and operational interfaces needed by simulation, Admin operations, tests, or other clients. Cleanup should be incremental, tested, and separately reviewable—not a prerequisite for the Rails upgrade or continued UI work.
9. **Verify the integration.** Cover API service behavior, endpoint contracts, authorization, invalid input, missing/empty data, and failure responses. Verify a complete workflow across the two independently running Rails 8 applications without shared process memory or direct database access.
**Next action:** Review the main app's current Rails 7 baseline and upgrade path, then inventory its backend capabilities and inspect the prototype's Rails 8/database setup. Recommend a staged upgrade and independent local-development arrangement before creating implementation tasks.
**Status:** OPEN — proposal only; no Rails upgrade, API, database, or orchestration changes made.

**Addendum 2026-11-11**: Direction note (REPORTED, Tracy, 2026-11-11, "most likely"): the UI work is moving to the separate `galaxy-game-ui` repository, and this main app would then run as an API feeding that separate application. This is still a proposal, not a decision. The Rails 8 upgrade, the API and any main-app view cleanup are not authorized or started, and galaxy_game backend work is otherwise on hold. No task should be created from this entry until Tracy approves it. The Status line above is unchanged; this addendum is the current status. The matching UI entry is entry 16 in `projects/galaxy-game-ui/NEEDS_REVIEW.md`.

**Addendum 2026-12-14**: The proposal above is historical context, not the current execution plan for the Rails upgrade. GalaxyGame Rails 8.1 compatibility work is now active on the existing `upgrade/rails-8.2` branch (branch tip `0f779b372dfa20432cdb0c0f87aefa13e66fbf8d`, verified 2026-12-14; Gemfile specifies Rails `~> 8.1.4` and Ruby `3.4.13`). The branch name does not mean Rails 8.2 work is claimed. The focused task sequence and current evidence live in `projects/galaxyGame/tasks/backlog/drafts/rails-8.1-compatibility/README.md`; the claims syntax task is completed, and native JSON column serialization is the next review candidate. This addendum does not authorize API implementation, UI replacement, repository merging, or main-app view cleanup. Those remain separate architectural decisions and workstreams. Do not use the original proposal's "not started" wording as the status of the current Rails 8.1 compatibility work. The original entry and its Status line are retained unchanged.

### 2026-12-13 — Agent orchestration, subagent capability, and session closeout

**What happened**: Closing the AI Manager runtime entrypoint investigation exposed a stale lifecycle state: the investigation had been completed and committed, but its task remained under `tasks/active/` with `status: active` despite having no running agent session. The task was corrected and pushed in agent-tasks commit `8cf27300`, moving it to `tasks/completed/2026-12/` and setting `status: completed`. This reinforces that `active` should represent work currently owned by an identifiable agent with an ongoing session, not simply work that has not yet been filed away. It also raises an open question about whether Qwen can act as a local planning/orchestration agent by dispatching and supervising Ollama subagents rather than doing all work itself.

**What I already checked**: The lifecycle correction was verified against the task's completion report, evidence report, existing `NEEDS_REVIEW.md` findings, and Git state before it was committed and pushed. The correction changed only the task file's location and YAML status. No investigation has yet established whether the current local Ollama runner exposes reliable subagent discovery, dispatch, parallel execution, result collection, failure recovery, or session monitoring to Qwen.

**What needs a second opinion**:
1. **Session closeout** — Should `SESSION_CLOSEOUT.md` require the planning agent to verify that every task left in `active/` has an identifiable owner and an ongoing session, and to reconcile completed investigations into the correct waiting or completed state before declaring the session closed?
2. **Qwen orchestration capability** — Can the current local Ollama/agent-runner setup let Qwen discover and dispatch subagents, run independent bounded assignments concurrently, collect evidence-backed reports, monitor progress, detect weak or incomplete results, and recover from stalled or failed assignments?
3. **Role boundaries** — If Qwen can orchestrate, which planning, synthesis, and verification responsibilities can it reliably own; which bounded tasks are suitable for local subagents; and when should premium agents such as Haiku or Claude be used for complex planning or independent review?
4. **Operational proof** — What is the actual dispatch mechanism and what evidence demonstrates that subagents were used, rather than Qwen performing the work sequentially and presenting it as delegation?

**Proposed experiment**: Before changing permanent workflow documentation or agent architecture, run a bounded, read-only test. Give Qwen one planning assignment containing two independent investigations. Require Qwen to delegate each to a local subagent, collect both reports with evidence and limitations, assess their quality, and produce one synthesized handoff that identifies completed work, unresolved questions, failures, and actual agents used. Record whether execution was genuinely parallel or delegated, sequential, or unavailable. Do not claim delegation unless the runner/session evidence supports it.

**Scope and constraints**: This is a review and capability-validation item only. It does not authorize application changes, agent-runner changes, task lifecycle changes, or edits to `SESSION_CLOSEOUT.md`. Haiku remains a premium planning/orchestration option; Claude and ChatGPT can review and help define durable workflow documentation. Qwen's suitability as a local planner remains unproven until the experiment is run.

**Status**: OPEN — schedule for review on 2026-12-14. No permanent workflow changes authorized.

## Addendum 2026-12-14 (Claude review): EAP code does not yet match the wiki

Status: FINDING, read-only; extends the 2026-12-05 entry "Market bootstrap / EAP pricing notes" (parked, LOW). Code read at `galaxygame` main `24bc606` (may be stale on the Rails 8 branch), not run. Nothing was changed.

**Already settled (no new decision):** `docs/wiki/markets/markets_eap_and_peg.md` (last changed 2026-12-11) states the plan: Earth-side value from blueprint or catalog price, then BOM rollup, then mass-based last resort; EAP = that value + route transport; the refining factor must be removed from EAP. The 12-05 entry records the same order.

**Not yet in code (VERIFIED by reading):** `Tier1PriceModeler#calculate_eap` still applies a refining factor and has no BOM or mass path; `MissionPlannerService` (about L717) applies one too; three launch costs disagree (1,320 USD/kg, 544.22 USD/kg, config about 100 GCC/kg to Luna, and only the config feeds EAP); `determine_category` never returns `specialized`; `in_situ_refueling_available?` is always false.

**Task:** none found in `tasks/review` or `tasks/backlog/drafts` implements this (searched for Tier1PriceModeler, calculate_eap, refining factor, BOM rollup). Draft written: `2026-12-14-MEDIUM-REFACTOR-EAP-EARTH-PRICE-BOM-AND-TRANSPORT-ALIGNMENT.md`.

**Why it matters now:** methane and N2 delivered from the Venus and Titan harvesters are valued at EAP. With current config, methane EAP at Luna is about 101.5 GCC/kg (CALCULATED: 1.5 spot + 100 transport). The Mk2 and Mk3 tank boil-off targets hold under any of the three launch costs.

### 2026-11-06 — Eden (AOL-732356) JSON: asteroid and star values internally inconsistent; may predate later generator changes
**What happened**: While verifying wiki pages against science fact, Tracy supplied a copy of `aol-732356.json` (an early generation; it is gitignored, so it is not in the repo and its generator version is unknown). Computing from the file's own fields: all 12 asteroids (XXV to XXXVI) list masses of 0.7 to 9.3 x 10^19 kg but radii of only 2.6 to 48 km, which implies densities from about 52,700 to 119,000,000 kg/m^3 (osmium is about 22,600). At 2 g/cm^3 their masses would be about 10^14 to 10^18 kg. XXXV (48 km radius, 2.44 x 10^19 kg) implies about 52.7 g/cm^3. Mass looks drawn independently of size. Other values in the same file that do not match the star: asteroid orbital periods are the 1 solar-mass Kepler values (XXXV at 3.85 AU lists 2,761 days; for 0.147 solar masses it would be about 7,200); surface temperature matches 1 solar luminosity (XXXV lists 141.6 K; with the listed 0.0012 L-sun it would be about 25 K); the star's listed radius (0.336 R-sun) and temperature (3,142 K) give about 0.0099 L-sun, not the listed 0.0012; and "M0V" does not fit 0.147 solar masses (M0V is about 0.5). XXXV's listed surface gravity (0.072 m/s^2) does not match G*M/R^2 from its own mass and radius (about 0.71).
**What I already checked** (Claude, review of an uploaded file, not of a repo commit): arithmetic on the 12 asteroid entries and the star block only. I have not read the generator code, so the cause is unconfirmed. The file may have been tweaked or regenerated since this copy was made.
**What needs a second opinion**: (1) Is the current generator (and the current Eden JSON) still producing mass and radius independently, and still using 1 solar mass and 1 solar luminosity for period and temperature? Someone with the code and the live data should confirm before anything is changed. (2) Which asteroids does the initial WS depend on, and what minimum size and mass do they need (anchor role, plus enough material for tug slag)? (3) Which anchor-mass threshold is canonical: 10^16 kg (`docs/architecture/systems/aol-732356.md`) or 10^15 / 5 x 10^16 kg (`docs/wiki/infrastructure/pre_player_era_logistics_architecture.md` 4.3), and does it apply before or after hollowing (30% hull retained)?
**Decision recorded (Tracy, 2026-11-06)**: leave this as a note; no update to the Eden JSON or the generator at this point. The wiki should describe the belt/survey model (placed anchor asteroids explicit; belt, Kuiper and Oort populations defined by parameters and spawned on survey; "unknown until surveyed" allowed) and tag unverified numbers PROPOSED / PLACEHOLDER.
**Priority**: LOW (data and generator tuning is not the current focus).
**Status**: OPEN

**Addendum 2026-11-12**: Question (3) is a wiki question, not backend work. `docs/wiki/infrastructure/pre_player_era_logistics_architecture.md` section 4.3 gives an anchor-mass condition of 1.0 x 10^15 kg for Standard Planetary Conversion and 5.0 x 10^16 kg for the Asteroid World Anchor / AWS pattern (VERIFIED at galaxyGame `fc1fda0`, Claude). This entry cites 10^16 kg from the frozen `docs/architecture/systems/aol-732356.md`. The three figures are not reconciled, and whether the threshold applies before or after hollowing is unanswered; Tracy decides. Generator and data tuning remain on hold (REPORTED, Tracy, 2026-11-11). The Status line above is unchanged; this addendum is the current status.

### 2026-11-28 — Atlas Prototype blueprint reconstruction (missing source blueprint)
**What happened**: The surviving Atlas operational-data file is dated 2026-04-09. The user checked older Time Machine backups and found no earlier Atlas operational-data revision, no Atlas blueprint, and no other Atlas-specific design files. The older Asteroid Relocation Tug files do survive, but the original tug mission intent already included moving Phobos/Deimos-scale moons; the current tug blueprint/data appear not to substantiate that capability. The Atlas operational data therefore remains the only located Atlas design source.

**What is proposed**: Reconstruct a provisional Atlas Prototype craft blueprint from the surviving operational data, using the current `craft_blueprint_v1.7.json` template and existing craft blueprints as structural references. Keep this as an optional larger moon-relocation craft concept; it does not change the current logistics plan or commit the project to building/deploying Atlas. The generated blueprint is a local review artifact for the user to download and retain, not a file to add to the GalaxyGame repository at this stage.

**What needs a second opinion (Claude)**:
1. Check that the proposed blueprint structure follows the current craft blueprint template and existing craft conventions.
2. Review whether the 8 slag propulsion engines, 12 POC-Micro units, 4 attachment clamps, 2 hollowing lasers, reactor/power fit, cryogenic slag storage, and other listed equipment can be accommodated by a credible Atlas Prototype chassis.
3. Identify the physical design information absent from the operational data (dimensions, dry mass, structural layout, mounting points, port allocation, crew capacity, material requirements, cost, and assembly time). Do not treat placeholder values as validated specifications.
4. Assess whether the surviving fit and its 750,000 kg chassis bus capacity, 500 m³ cargo capacity, 4,500 m/s maximum delta-v, and 25,000 kW thermal headroom are internally consistent for the intended Phobos/Deimos relocation mission. Clarify the meaning and units of thermal headroom.
5. Preserve the distinction between the Asteroid Relocation Tug and Atlas if the engineering evidence supports separate platforms; reuse compatible catalogue hardware rather than duplicating components unnecessarily.

**Scope / guardrails**: Reconstruction and planning only. Do not modify the existing Asteroid Relocation Tug files, alter the Atlas operational data, commit the generated blueprint to the game repository, or change mission/logistics plans. Distinguish values copied from operational data from inferred or unresolved chassis specifications. This note does not assert that the current operational fit is physically validated.

**Status**: OPEN — provisional local blueprint prepared for review; no GalaxyGame repository blueprint or runtime changes authorized.

**Addendum 2026-11-28 (Claude review — mission architecture corrected)**: Further review establishes that Atlas should be treated as the **seed/construction platform** for whole-moon relocation, not as a craft that carries the complete moon-moving engine. The working direction is for Atlas to arrive at Phobos or Deimos, prepare and process the target, and build propulsion engines and supporting infrastructure directly into / integrated with the moon. The moon itself then performs the long-duration relocation burn. This unifies the earlier options for building engines directly into the moon with the Atlas seed concept. The prior provisional local blueprint is only a reconstruction artifact from the operational data; it is not a validated Atlas fit or a finished moon-moving craft design and will need substantial rework against this seed-platform role.

**Corrected reference values**: Phobos = 1.0659 × 10¹⁶ kg; Deimos = 1.4762 × 10¹⁵ kg. Objects around 10¹⁰ kg are small asteroids (roughly 200 m across), not Phobos-sized. Legacy Tug documentation's 10.6B kg / 1.48B kg examples and 12.2B kg Mars Moons mission row are invalid as whole-moon specifications. The surviving Asteroid Relocation Tug design does not substantiate whole-moon relocation, even though moving Phobos and Deimos was part of its original mission intent. Keep the Tug for its supported smaller-object role; Atlas owns the whole-moon seed mission.

**Review focus revised**: Determine how the Atlas chassis should deliver anchoring, excavation, local manufacturing, engine installation, power, reaction-mass processing, thermal management, and commissioning capability. Then design the moon-integrated propulsion system and calculate its engine count, thrust, power, propellant/reaction-mass throughput, burn duration, and orbital objective. Claude's rough scale estimate is a warning about magnitude, not an accepted specification. No craft blueprint, operational JSON, mission JSON, application code, or runtime behavior is authorized to change in this review step.

### 2026-12-05 — Market bootstrap / EAP pricing notes (parked; not pressing vs draft reorganization)
**What happened**: Owner + Grok reviewed unit operational-data template issues and market pricing intent. Confirmed direction is largely aligned with existing `markets_eap_and_peg` / `NpcPriceCalculator` design. Work is parked; not pressing relative to the current draft/doc reorganization with ChatGPT. A parked note was incorrectly committed to galaxyGame wiki `docs/wiki/NEEDS_REVIEW.md` (commit `447adfc2c1d0374de911d8ad2990cb1182c8cd53`); agent-tasks is the authoritative NEEDS_REVIEW for this project — wiki note should be reverted later so the two do not diverge.

**What I already checked**:
- EAP is an Earth-path import reference, not permanent local fair value.
- Earth-goods EAP fallback order: blueprint finished Earth price → material BOM rollup → mass + transport only.
- `usd_import_fee` / static unit op-data prices do not belong on unit operational data; settlement policy and calculated references own fees/costs.
- `Market::NpcPriceCalculator` already has market-based mode (`get_market_average` / price history) outside pure EAP; cost-based bootstrap when history is thin.
- Local surplus (e.g. Luna LOX) and player undercuts should move local averages via completed trades; EAP remains backstop/import context.
- Thin-history 80/90 bands remain candidate, not locked policy.

**What needs a second opinion**:
- Whether any “later work” items below should become formal tasks after the draft reorganization, or stay parked until markets are actively scheduled.
- Confirm revert of the mistaken galaxyGame wiki parked subsection (recommend yes; not done here).

**Later work only (when markets are in focus again)**:
- Align cost-based bootstrap with blueprint → BOM → mass+transport.
- History thresholds / estimator details still OPEN.
- Buy-side matching, NPC↔NPC formation, dynamic transport wiring remain known gaps.
- Unit template cleanup (`usd_import_fee`, stored EAP on op data) when templates are next touched.

**Status**: OPEN (Priority: LOW / Deferred — prefer ongoing draft reorganization)

### 2026-12-05 — Satellite blueprint family and operational data (deferred until current tuning is complete)

**What happened**: The satellite blueprint family (Mk1–Mk5) is still being revised. Claude is actively working on the satellite designs and related updates on another workstation. The corresponding operational data has not yet been completed or generated. The current drafts are therefore not finalized integration assets.

**What I already checked**: Reviewed the current Mk1–Mk5 draft files supplied in this conversation. They represent a mix of baseline and future concepts, with unresolved design details. The original generic satellite must remain intact while its references and the revised family are reconciled. The operational JSON is outside Git, so repository search cannot establish its current local state or path.

**What needs a second opinion**: After Claude completes the blueprint and operational-data work, review the resulting assets against the actual code and runtime:
1. Confirm the final blueprint definitions, identifiers, and intended roles.
2. Locate and review the generated operational data in its actual data location.
3. Verify that the application loads the assets and supports their intended configurations.
4. Check the GCC-mining/communications demonstrator configuration and whether deployed units actually operate and produce inventory outputs.
5. Identify any concrete code-side gaps that need a separate, narrowly scoped investigation.

**Coordination**: Do not dispatch Qwen to repeat or overlap Claude's current blueprint or operational-data work. A read-only code-side audit may be useful later, once Claude confirms the final data paths and the assets are ready to check. Do not assume the Mk1–Mk5 drafts are all finalized or ready for operational use.

**Review trigger**: Claude confirms that the current satellite blueprint revisions are stable and the corresponding operational data has been generated. Until then, leave this item deferred; no new task or implementation is authorized.

**Status**: OPEN — DEFERRED pending completion of current satellite updates.
**Addendum 2026-12-07**: Partly superseded. The Mk1 satellite drafts were completed 2026-12-05 to 2026-12-06: chassis `generic_satellite_mk1`; variants `gcc_mining_comms_satellite_mk1`, `gcc_mining_satellite_mk2` and `wormhole_stabilization_satellite_mk2`; and the Mk1 computer, radiator, solar array, battery, radio, thruster and tank units. Review notes are in `projects/galaxyGame/summaries/`: `2026-12-06-REVIEW-MK1-COMMS-THRUSTER-TANK-AND-MK2-RENAMES.md`, `2026-12-06-REVIEW-MK1-SATELLITE-CHASSIS-AND-VARIANTS.md` and `2026-12-06-REVIEW-MK1-SOLAR-ARRAY-AND-BATTERY.md`. Owner decides whether this entry is resolved.

### 2026-12-05 — Mk1 satellite equipment drafts — housekeeping, id and folder findings, deferred code follow-ups

This entry records findings from drafting the small Mk1 GCC-mining/communications satellite equipment, and deferred adjustments. It does not authorize any code or data change. The JSON files named here are draft data, not live data. Labels: VERIFIED (read in code or files this session), REPORTED (from the owner's pasted file listing or earlier notes, not re-run), CALCULATED, ASSUMPTION.

**Draft files produced (not live)**
- Units: `basic_computer_mk1`, `radiator_panel_mk1` (and the larger `radiator_panel` sized for `advanced_computer`), `solar_panel_mk1`, `satellite_battery_mk1`. Each has a blueprint and operational data draft. The older `basic_computer`, `solar_panel`, `compact_solar_panel` and `satellite_battery` are left unchanged until nothing references them.
- Satellites: the renamed large chassis `generic_satellite_mk2`; the wormhole concept drafts renumbered `generic_satellite_mk3`, `mk4`, `mk5`. The old `generic_satellite` file must stay until the code and manifests stop using that id.
- Draft template `unit_operational_data_v1.5` (v1.4 files remain valid): adds `heat_dissipation_kw`, `efficiency`, per-mode `heat_generation_kw`, `power_generation_kw`, `variable_output`, `environmental_dependency`, `environmental_factors`, and optional `battery`, `physical_properties`, `performance`, `resource_management` (legacy), `operational_flags`, `real_basis` and `aliases` blocks.

**Folder and id housekeeping (REPORTED, from the owner's listing of live `data/json-data`)**
- Energy-related files are split across `energy`, `power` and `power_generation` folders. Two `solar_panel_bp.json` exist (under `blueprints/units/power` and `blueprints/units/energy`). Solar operational data and the solar blueprint's reference path use `energy`, and the old satellite fit tags solar, battery and power controller as `energy`. Proposed canonical folder: `energy`; merging is deferred. Categories are also split (solar `power`, battery `energy`, solar `unit_type` `power_generation`).
- `electronics` has two definition files (`resources/materials/processed/components/electronics.json` and `items/components/electronics/electronics.json`).
- No live material definition was found for `processing_chips`, `computer_frame` or `gold_wire`; they appear only as references (or only in old folders). `assembly_hardware` was not determined. The basic computers cannot be built from materials until these exist or the blueprints change. Ids `lithium_cells`, `conductive_wiring`, `thermal_management_system`, `aluminum_alloy` and `battery_cells` are unchecked.
- Older operational data (`satellite_battery`, `solar_panel`, `compact_solar_panel`) is still version 1.2 and carries `base_cost_eap` and `usd_import_fee`, which the v1.4 template removed.

**Existing values that disagree with their own files or with real hardware (CALCULATED from the owner's files)**
- `solar_panel`: 500 kW from 35 m2 (about 14.3 kW/m2) against about 1.36 kW/m2 of sunlight; 1,000 W/kg; build list 100 kg against 500 kg mass; stated volume 1.5 m3 against 3.5 m3 from dimensions. `compact_solar_panel`: 150 kW from 10 m2; 1,000 W/kg; build list 33 kg against 150 kg; volume 0.4 m3 against 0.8 m3 from dimensions. Real arrays are reported at about 30 W/kg (NASA Small Spacecraft State-of-the-Art, power chapter).
- `satellite_battery`: capacity 500 in 80 kg; if the unit is kWh this is 6,250 Wh/kg against a reported 150-270 Wh/kg. Build list 90 kg plus two units against 80 kg mass.
- These are settlement-scale game values; no change is made here.

**Verified code behavior (read, not run)**
- `SatelliteMiningSchedulerJob` selects satellites by `base_units.unit_type` in `advanced_computer` or `basic_computer`. The new `basic_computer_mk1` uses `unit_type: computer`, so it may not be found. How a unit's `unit_type` is set from blueprint or operational data was not traced.
- The satellite power tick (`base_satellite.rb`) finds the battery by `unit_type == 'satellite_battery'`. The existing battery data file says `battery`, so the tick may not find it. The new `satellite_battery_mk1` uses `satellite_battery`.
- Units are expected to mirror `blueprints/` and `operational_data/` folders; the loader needs adjusting to read the new `thermal` folder and any folder merge.

**Deferred code adjustments (logged only)**
- Make unit-type matching in the scheduler and power tick agree with the data (by id, by `unit_type`, or by a family field), and decide which field is authoritative.
- Read the `version` in each JSON file and accept v1.4 and v1.5 files together.
- Add `thermal` and any merged `energy` folder to the loader paths; keep the `generic_satellite` id working until the Mk2 rename lands in `base_satellite.rb` and the manifests.
- Honor `power_generation_kw`, per-mode `heat_generation_kw` and `heat_dissipation_kw` once the thermal behavior in the earlier heat entry is settled.

**Open questions**
- Replace or define the missing materials (`processing_chips`, `computer_frame`) or change the basic computer blueprints.
- Confirm the unit of battery capacity (kWh assumed).
- Choose the single folder and category for energy equipment.- Whether to retire the older solar, battery and basic computer files after the fits and manifests that use them are updated.

Do not invent numerical thresholds, fleet counts or prices. Draft values above are labelled as assumptions where they have no real basis.
**Status**: OPEN — draft JSON only; code follow-ups deferred; no live data change authorized.
**Addendum 2026-12-07**: The Mk1 communications, thruster and tank units were drafted 2026-12-06 as `communication_module_mk1`, `basic_ion_thruster_mk1` and `fuel_tank_s_mk1`; the existing three were renamed in draft to `communication_module_mk2`, `basic_ion_thruster_mk2` and `fuel_tank_s_mk2`. The unit_type values `thruster` and `communication` are assumptions; how the code finds those units was not traced. Material ids `titanium`, `aluminum_alloy`, `pressure_valves`, `titanium_alloy` and `electronics` are not verified against live data.

### 2026-12-21 — Lunar construction equipment families and role boundaries

**What happened**: Owner clarified the intended equipment-family model for lunar construction. The RH series is modeled on bulldozers and earthmoving machinery; RH-100 moves regolith and levels areas. RS-100 is a separate sintering craft based on microwave-regolith-sintering prototype research, with the microwave sintering unit as an attachment mounted on the craft. Earth construction-site equipment provides analogies for additional capabilities that may require distinct craft or equipment families.

**What I already checked**: The live GalaxyGame wiki has a canonical HLT Prototype page and a robots page, but the equipment-family intent and broader construction fleet role map were not captured in a dedicated live-wiki topic. Existing planning material includes lava-tube construction and regolith handling, but does not by itself settle the machine roles. A new topic page, `docs/wiki/engineering/lunar_construction_equipment.md`, records the owner's design intent and keeps individual designs open.

**What needs review / design work**:
1. Establish the required lunar construction fleet capability map, keeping bulldozer/earthmoving (RH), sintering (RS plus attached microwave unit), hauling, excavation, loading, fine grading, compaction, lifting/material handling, screening, and survey/inspection roles distinct.
2. Evaluate a dedicated dump-truck/articulated-hauler craft. It should transport suitable depleted regolith from PVE/TEU processing or stockpiles into the lava tube and unload it at selected floor locations. RH-100 is not the bulk-hauling truck.
3. Assess whether excavation and loading require separate vehicles (excavator, wheel loader, or combined machine/attachments), and whether fine grading and compaction need dedicated equipment or can be handled by attachments or existing craft.
4. Verify the composition, physical properties, availability, and construction-fill suitability of the depleted-regolith stream before treating it as interchangeable with raw or otherwise processed regolith.
5. Map the lava-tube floor workflow and interfaces: haul, unload, spread/rough-level with RH-series earthmoving equipment, fine-grade if needed, selectively sinter with RS-100's microwave attachment, then survey and verify.
6. Determine which capabilities should be dedicated craft, interchangeable attachments, or shared infrastructure. Use Earth equipment as functional analogies only; do not copy terrestrial specifications or invent lunar masses, payloads, power, throughput, dimensions, speeds, or performance targets.

**Guardrails**: Do not rename or repurpose RH-100 as a dump truck. Do not conflate RS-100 with its microwave attachment. Do not revive the older standalone LSPU architecture as a substitute for RS-100 plus attachment. Do not create blueprints, operational data, or implementation from this review entry alone.

**Status**: OPEN — design intent recorded in the live wiki; equipment-family capability assessment and individual machine requirements remain for review. No craft designs or implementation are authorized by this entry.

**Addendum 2026-12-21**: Owner further clarified the family boundaries. RH-100 through RH-400 are all bulldozer craft; the foundational RH requirement is moving and positioning regolith around the worksite, including delivering material to TEU/PVE feedstock stockpiles. Pushing, spreading, redistributing, rough-grading, and leveling are natural bulldozer functions. The RS series is smaller than the RH series and is a modular craft chassis/platform for optional equipment attachments. The microwave sintering unit is one optional RS attachment, not the craft's identity or a required RS configuration; other RS uses remain open for future gameplay-driven discovery. This clarification supersedes any wording above that describes the RS series as a sintering craft. Individual RH variant specifications remain unestablished; bulk long-distance hauling remains a separate capability to evaluate.

### 2026-12-21 — Lunar depleted-regolith haul vehicle requirement

**What happened**: The lava-tube floor-preparation concept requires bulk movement of suitable depleted regolith from PVE/TEU processing or stockpiles into the tube. RH-series equipment is bulldozer-like and intended for pushing, spreading, grading, and leveling; it should not be assumed to provide truck-style bulk transport.

**What I already checked**: The owner explicitly identified the need for a dump-truck-like craft. The live wiki now records this as a distinct candidate construction-equipment role. No approved vehicle designation, blueprint, operational data, payload, dimensions, unloading mechanism, or performance specification has been established here.

**What needs review**:
1. Define the transport duty cycle and routes from PVE/TEU processing/stockpiles to the lava-tube work face.
2. Compare dump-truck and articulated-hauler analogues, including payload container, unloading method, traction, turning envelope, slope capability, dust control, autonomy, and maintenance access.
3. Establish how the hauler interfaces with loaders/excavators at the source and RH-series earthmoving equipment at the receiving area.
4. Verify whether depleted regolith is suitable fill and whether it needs screening, conditioning, or blending before transport/use.
5. Decide whether this is a dedicated craft family or a vehicle configuration within an existing family only after capability requirements are understood.

**Status**: OPEN — new haul-vehicle capability required for evaluation; no designation or specification selected and no design/implementation authorized.

### 2026-12-21 — Additional lunar excavation, loading, grading, and compaction capabilities

**What happened**: Comparing the lunar construction workflow with Earth civil-engineering and mining sites identified several functions not covered merely by a bulldozer-like RH craft, a sintering-focused RS craft, and a future dump truck.

**What I already checked**: Candidate analogues include excavators, wheel loaders, motor graders, compactors/rollers, cranes/material handlers, screening plants, and survey/inspection vehicles. These are functional categories for assessment, not approved lunar vehicle designs. Existing ECR-300 lava-tube construction robot capabilities must be considered before proposing duplicate equipment.

**What needs review**:
1. Identify actual excavation, trenching, slope-cutting, and loading requirements for landing sites and lava-tube construction.
2. Determine whether a loader is needed independently of an excavator or whether loading can be handled through interchangeable tools.
3. Determine whether RH-series grading is sufficient for final floor tolerances or whether a dedicated fine grader/attachment is justified.
4. Establish whether placed regolith requires mechanical compaction, sintering, both in selected applications, or neither; do not assume these processes are interchangeable.
5. Review lifting/material-handling, screening/sizing, and survey/inspection requirements against existing robots, craft, and infrastructure.
6. Recommend which functions should be dedicated vehicles, attachments, or facility equipment, and rank them by demonstrated construction demand.

**Status**: OPEN — capability assessment needed before adding further craft families or detailed specifications. No designs or implementation are authorized by this entry.

**Addendum 2027-01-01 — current equipment-role cross-check:** The active `docs/wiki/engineering/lunar_construction_equipment.md` now has the candidate role matrix for dump/articulated hauler, excavator, wheel loader, fine grader, compactor/roller, crane/material handler, screening/sizing, and survey/inspection. It explicitly treats these as functions to evaluate, not one-vehicle-per-role commitments. The active `docs/wiki/engineering/robots.md` separately identifies ECR-300 as a specialized lava-tube interior construction robot for floor leveling, support construction, and utility installation. That is an important existing capability to inspect before proposing duplicate excavation, grading, or compaction assets; however, no ECR-300 blueprint/operational-data pair surfaced in the current Library search, so its actual capability details remain unverified here.

The mission-capability-map README preserves the fixed initial floor dependency (depleted-regolith supply → RH-100 spreading/leveling → RS-100 sintering → completed floor → inflatable habitat setup). It does not establish the remaining vehicle designs, attachment catalog, or exact ECR-300 contribution. No dedicated task for the additional machine-role assessment surfaced in the inspected workstream folders. Keep the capability assessment open and evidence-led; do not create blueprints or duplicate the ECR-300 from catalogue descriptions alone.

### 2026-12-21 — Real-world construction analogies versus practical gameplay scope

**What happened**: Tracy clarified that Earth construction-site equipment and real-world lunar engineering should inform GalaxyGame's equipment design, but the game does not need to reproduce every real-world machine or model every construction operation in detail. The purpose is to identify credible capabilities and useful equipment-role distinctions, then simplify them to suit practical gameplay.

**What I already checked**: The live wiki now distinguishes the established RH bulldozer/earthmoving role, the RS-100 sintering craft and its attached microwave unit, and candidate additional construction capabilities such as hauling, excavation, loading, fine grading, compaction, material handling, screening, and survey/inspection. Existing entries separately flag the haul-vehicle gap and the broader capability assessment. The wiki's equipment-role list is a real-world-informed reference, not an implementation checklist.

**What needs review / owner decision**:
1. Identify which construction and material-handling functions create meaningful gameplay decisions or support important simulation loops (for example, logistics, site preparation, construction, and infrastructure readiness).
2. Decide which functions warrant distinct craft, which can be combined into a multi-role vehicle or attachment, which belong in fixed facilities, and which should be abstracted as a game operation.
3. Keep the RH series bulldozer-inspired and focused on earthmoving; do not turn RH-100 into the bulk-hauling truck.
4. Keep RS-100 as the sintering craft with its microwave unit as an attachment; do not require sintering across every prepared surface.
5. Prioritize a small, coherent set of equipment capabilities that supports the intended gameplay over exhaustive terrestrial equipment coverage. Record any deliberately abstracted or omitted functions so later design work does not mistake them for accidental gaps.

**Guardrails**: These are design-review questions, not approval to create every candidate vehicle. Do not create blueprints, operational data, craft specifications, or implementation solely because an Earth analogue exists. Any selected capability still needs an explicit gameplay rationale and owner review.

**Status**: OPEN — practical gameplay abstraction and fleet scope require review before additional equipment families are designed or implemented.

**Addendum 2026-12-21**: Equipment-family clarification: RH-100 through RH-400 are bulldozers; RS is a smaller modular craft chassis that may carry optional attachments. The microwave sintering unit is one possible RS attachment, not a defining sintering-craft role. Keep future RS uses open and select them only when justified by gameplay and operational needs.

### 2026-12-27 — Human-rated mission: first-generation PSR ice-mining equipment intent

**What happened**: Planning discussion established a deliberately narrow initial PSR ice-mining capability for the human-rated mission. Existing prototype survey robots already provide survey/prospecting capability, so the initial mining package should not duplicate that work or attempt to establish a mature lunar mining industry.

**What I already checked**: This entry records the owner's stated design intent and existing equipment roles from the planning discussion; no GalaxyGame blueprint or mission data was inspected in this discussion. The existing TEU is understood to heat feedstock and capture/release volatiles to the tank farm for later processing. The PVE is a separate regolith-oxide processing system, not the downstream water-vapor recovery stage.

**What needs a second opinion**:
- Inspect the existing TEU blueprint to determine whether its hopper/feed dimensions and material handling can accept the expected PSR ice-bearing feedstock.
- Assess whether its heating profile, volatile capture, thermal design, and tank-farm interfaces are suitable for this use.
- Prefer reusing the existing TEU if compatible. Consider a TEU Mk2 derived from the existing unit only if the blueprint review identifies concrete limitations.
- Keep the initial mining package narrow: a modest excavator plus the material collection/handling/transport needed to feed the TEU. Reuse the existing tank farm and downstream volatile-processing chain where compatible.
- Do not assume a separate water-extraction plant, duplicate survey rover, industrial-scale mining fleet, or additional precursor mission at this stage.

**Mission boundary**: PSR mining equipment is intended for the human-rated mission, not Precursor 1 or Precursor 2. Precursor 1 remains the planned industrial infrastructure buildout; Precursor 2 remains lava-tube settlement setup with inflatables and the third fission unit.

**Status**: OPEN — design intent recorded; blueprint compatibility review and equipment definition remain outstanding. This is not authorization to modify mission JSON/data or application code.

**Addendum 2026-12-31 — TEU/PVE data review:**
- The Library contains the TEU Mk1 blueprint and operational data. It describes a 12 × 6 × 5 m, 2,800 kg unit with no internal storage; the operating record takes raw regolith, returns processed regolith plus world-driven mixed volatiles, and specifies 300–800°C heating. It does not define hopper/feed dimensions, a PSR-ice input contract, or a tank-farm capture connection. PSR compatibility is therefore unproven.
- The PVE Mk1 blueprint/data instead describe volatile extraction/sublimation, H2O output, and 185 units of gas-mixture storage. That conflicts with owner intent: PVE is the separate regolith-oxide processing system, not downstream PSR water-vapor recovery.
- Current `Manufacturing::ProductionService` still uses hard-coded `PVE_DATA`, applies the same PVE cycle for `:pve` and `:teu`, and outputs water/gas/inert waste. This is an implementation/data mismatch, not design authority. The frozen `/docs` references preserve the distinct TEU-bakeout then PVE-oxide-processing roles; the old Luna profile warns that its sequence is superseded by the current wiki.
- The Library P1 manifest is not the First Human Mission package; it has stale PVE/TEU role labels and includes the solar panels whose P1 placement remains open. The Prototype manifest carries the RH-100 regolith-handling rover, not PSR mining equipment. The active wiki says a First Human Mission manifest exists, but no specific PSR-mining manifest/equipment file surfaced in the targeted Library or tracked-repository searches.
- I added a concise owner-intent correction to `docs/wiki/engineering/unit_and_manufacturing_blueprints.md` on GalaxyGame `main` and `develop` (commits `d677a183` and `aa8ae697`). No code or JSON was changed.

**Status remains OPEN:** reuse the TEU Mk1 only if feed handling, thermal conditions, volatile capture, and tank-farm interfaces can be verified. Do not decide on a Mk2, invent a new recovery plant, or infer the First Human payload from P1/Prototype manifests. Locate the actual First Human Mission data before final equipment definition. No task was created or dispatched.


**Addendum 2027-01-01 — exact unit-data and parallel-service recheck:** The Library copies of the TEU Mk1 and PVE Mk1 blueprint/operational-data pairs were read directly. The TEU blueprint identifies a 12 × 6 × 5 m, 2,800 kg unit, but defines no hopper or feed-opening dimensions. Its operational data accepts 10 kg of `raw_regolith`, returns 9.95 kg of `processed_regolith` and world-driven `mixed_volatiles`, and records 300–800°C thermal processing. It has no PSR ice-bearing feedstock input contract. The file also separates 50 kWh in `consumables.energy` from 50 kW in `operational_properties.power_consumption_kw`; neither gives a cycle duration or proves that PSR material can be fed safely.

The PVE Mk1 blueprint/data pair is materially different from the owner-intended oxide-processing role: the operational data describes heating/sublimation up to 600°C, accepts 5 kg of processed regolith, and declares mixed volatiles, H2O, and depleted regolith outputs. It records 120 kW operating power and 40 kW deployment power. The blueprint describes volatile extraction and 185 units of gas storage. These are the current data declarations, not proof that the unit is correctly designed or implemented for the owner-intended oxygen-from-oxides role.

A separate current-code path was also checked. `LunaOperationsSimulationService` has its own TEU path (raw regolith → processed regolith + mixed volatiles) and PVE path (processed regolith → oxygen, trace He-3, and conditional hydrogen). Its PVE comments/constants describe oxide reduction, but its inspected H₂ section reads available H₂O and calculates H₂ without an evident H₂O decrement in that section. Separately, `Manufacturing::ProductionService` still uses hard-coded `PVE_DATA` and runs the same simplified cycle for both `:pve` and `:teu`. `GameConstants` also names power constants in kW while comments describe kWh per cycle. These are separate, unreconciled implementation paths; do not combine their outputs into one validated process or infer a correct mass/energy balance from them.

The frozen `docs/architecture/patterns/planetary_patterns/lunar_isru_flow.md` and `docs/architecture/ai_manager/RESUPPLY_AND_ESCALATION_ARCHITECTURE.md` preserve older TEU/PVE thermal-cascade descriptions and assumptions. They are useful provenance, but the active wiki's later owner-intent correction governs: TEU regolith volatile pre-treatment, PVE regolith-oxide processing, and PSR ice mining/water processing are distinct responsibilities.

A fresh Library search did not surface a dedicated PSR ice-mining unit/vehicle definition or a First Human Mission manifest containing its equipment. The existing `Luna Fuel Production and Equipment Delivery` draft already owns the broader mission-by-mission equipment/support planning, so do not create a duplicate PSR task. Keep the first-generation equipment package narrow and unresolved until the exact equipment/data and mission package are available. No JSON, code, manifest, or wiki file was changed.

### 2026-12-29 — Proposed LTR-100 lunar surface logistics robot: JSON design review

Tracy has a Qwen-generated **proposed** LTR-100 Lunar Logistics Robot Mk1 design. Tracy will place the two proposed JSON files in the appropriate GalaxyGame data folders. Claude: once they are present, review them against the current robot operational-data v1.2 and unit-blueprint v1.5 templates, the LTR-200 orbital robot, and the existing surface robot assets (especially HRV-400, CAR-300, MRR-100 and SMR-500).

Review the actual JSON, not just the design summary. Check blueprint/data identity and cross-file consistency; template compliance; real_basis evidence and traceability; units and dimensional consistency; battery-pack count/capacity/mass/volume; payload and cargo-platform assumptions; active power and heat; charging interface; mobility and loaded/unloaded gradeability; dust/thermal/environmental provisions; and production, maintenance and cost assumptions. Verify cited robot comparisons and external reference values against their source files/references.

Treat all new LTR-100 values as **provisional agent proposals**, not owner-approved design intent. In particular, flag the proposed 450 kg mass, 200 kg payload, 150 kWh battery (stated as 3 × battery_pack_m_mk1), 15 kW active power/heat, 20 kW charging, 2.0/1.0 m/s speeds and 15° gradeability for evidence and consistency review. Do not silently tune values or modify existing robot assets, manifests, wiki pages, or code. Report recommended corrections and unresolved owner decisions first; preserve the proposed files until Tracy approves changes.

The design goal is a dedicated lunar settlement cargo hauler: moving goods between landed craft, staging, facilities, storage and work areas, without duplicating HRV-400 harvesting or the manipulator/maintenance roles of other robots. The existing orbital LTR design has been renamed LTR-200; do not conflate its orbital identity with the new surface LTR-100.

**Status**: OPEN — proposed JSON files are being placed by Tracy; engineering and template review is pending.

**Addendum 2026-12-31 — orbital LTR-200 file cross-check:** The Library now contains `ltr_200_logistics_transfer_mk1_bp_v1.5.json` and `ltr_200_logistics_transfer_mk1_data_v1.2.json`. These are the renamed **orbital** transfer/docking robot, not the proposed lunar-surface cargo hauler. The blueprint explicitly treats the old orbital LTR-100 as renamed to LTR-200; the P2 precursor manifest still references `ltr_100_logistics_transfer_mk1`, so that manifest reference is stale if the rename is confirmed. Do not edit it before owner review.

The LTR-200 data itself is still incomplete: payload capacity is null, stowed mass/volume are zero placeholders, the charging interface is empty, and the 100-unit storage capacity has no stated unit. The blueprint has no mounting slots and no real-basis references. These are LTR-200 review findings, not values to transfer to the surface LTR-100. The 12/31 sync handoff says older orbital LTR-100 files remain share-only; the actual proposed **surface** LTR-100 blueprint/data pair with the provisional 450 kg / 200 kg / 150 kWh proposal did not surface in the Library search. The surface LTR-100 review therefore remains blocked on the exact two proposed files. Keep the orbital rename and surface-robot design separate; no manifest, blueprint, or operational-data edits were made.

### 2026-12-06 — Blueprint catalog, variant and fit viewing, and player fitting — owner intent and data implications

This entry records owner-confirmed intent for how blueprint, variant and fit data will eventually be presented and used by players, and what the current JSON drafts should keep in mind. It does not authorize any UI, API, code or data change. The current work is pre-player: JSON data, wiki planning and Rake-task mission profiles. No UI is needed yet. The UI repository's wiki (`galaxy-game-ui`) does not yet describe a blueprint, fit or operational-data viewer; read on 2026-12-06, not changed.

**Owner-confirmed intent**
- A **catalog view** lets players browse blueprints. From a blueprint they can link to its **variant view** and to the variant's **recommended fit**.
- Players can **fit their own craft** as they wish. More options will be provided over time. They must balance **ports and power** in their configuration. The game may warn when a configuration looks wrong; this is a later feature.
- `recommended_fit` is the NPC/test default and stays adjustable. Players are not limited to it.
- Eventually players will build their own custom mission profiles. Today, mission profiles are developed as Rake tasks for pre-player missions.

**What the data needs to support this (not yet true everywhere)**
- Stable ids and a single place for each file type. Folders for related equipment are currently split (`energy`, `power`, `power_generation`), and some unit types do not match how the code finds units. See the Mk1 housekeeping entry.
- A way to tell which chassis a variant is fitted to. Draft craft template v1.9 adds `chassis_blueprint_id`; the code does not read it yet. See the chassis identification entry.
- Correct `compatible_units`, `compatible_modules` and port counts on each chassis, so a fitting check has something to compare against. The old `generic_satellite` list does not match its own fit (it lists `solar_panels` and no `satellite_battery`).
- Fields a balance check would read: per unit `power_consumption_kw`, `power_generation_kw`, `heat_generation_kw` and `heat_dissipation_kw` (draft unit template v1.5), mass, and port type. Whether to check heat in the same warning as power was not decided.
- Readable names, descriptions and `real_basis` notes so a viewer can show where a value came from without code.
- Version labels and changelogs on every file, so the loader and a viewer know which template a file was written for.

**Open questions (not decided)**
- Which checks a fitting warning should include (ports, power balance, heat balance, mass or others), and whether they warn or block.
- Whether player-built fits are stored as new variant files, as saved fits on a craft, or both.
- Where a custom mission profile is stored, and how it relates to the Rake-task profiles and the task library.
- Whether the viewer reads from the main application's API only, per the proposed design in the UI wiki.

These are planning notes, not a task list. Do not invent thresholds, warning rules or UI behavior here.
**Status**: OPEN — planning note only; no UI, API, code or data change authorized.

### 2026-11-27 — Dependency vulnerabilities on main branch

**What happened**: GitHub Dependabot reported 119 vulnerabilities on the main branch after merge (4 critical, 28 high, 59 moderate, 28 low). See https://github.com/trmccormick/galaxyGame/security/dependabot for details.

**What I already checked**: Vulnerabilities were reported by GitHub's automated scanning after pushing merged astronomy service code.

**What needs a second opinion**: Project is in development; defer full remediation to a future dependency update sprint. Prioritize review of the 4 critical and 28 high severity issues when backend/dependency work resumes.

**Status**: OPEN — dependency updates deferred for development phase; needs review before moving toward production.

### 2026-12-04 — Manufacturing factory / Liquid Rocket Engine session (Gemini log)

**What happened**: Implementation-focused session on Manufacturing::Service specs and factory “fit” for liquid rocket / methane engine production. Blueprint + operational-data schema rules were clarified; remaining items are service/code design, not wiki.

**What I already checked**:
- Manufacturing output is materials + time → inventory item (install later).
- Rigs are salvaged/basic; precision comes from fitted units in facility slots.
- recommended_fit belongs in operational data, not blueprint.
- Existing robot library (MRR, LTR, ACR/ECR) covers logistics/maintenance/construction support only.
- No existing units carry precision_machining / hazardous_handling / aerospace_assembly traits for advanced propulsion assembly.

**What needs a second opinion**:
1. Material resolver / ISRU “any regolith” substitution path in Manufacturing::Service (Day-1 fabricators vs strict alloy blueprints).
2. Job model `material_requests` association (spec Failure #6).
3. Facility capacity model: limited slots + first-come-first-serve queue — confirm intended and whether code exists.
4. Settlement power-overhead check before starting a UnitAssemblyJob.
5. Whether missing high-end imported units (CNC / volatile systems / avionics bench) should be added as real blueprints or remain OPEN placeholders.

**Status**: OPEN

### 2026-12-05 — Mirrored `thermal` data folders and the loader path adjustment

This entry records a deferred code adjustment. It does not authorize any code or data change. The JSON files involved are draft data, not live data.

**Owner-confirmed direction**
- Paths under `blueprints/` and `operational_data/` mirror each other. The draft radiator unit therefore uses a `thermal` folder in both trees rather than placing its operational data under `energy/thermal`.
- Adjusting how the code resolves paths is the accepted way to support this, and it is done later, not now.

**Affected draft files** (delivered to Tracy as downloadable chat files; not written to any repo)
- `radiator_panel_bp.json`: blueprint, category `thermal`, subcategory `radiators`.
- `radiator_panel_data.json`: operational data, category `thermal`.
- `radiator_panel_data.json` is referenced from the blueprint through `operational_data_reference.file`.

**What to check when the adjustment is made** (reading only so far; the exact change is not scoped)
- How `config/initializers/game_data_paths.rb` and the blueprint and unit lookup services (`blueprint_lookup_service.rb`, `unit_lookup_service.rb`) discover category folders, and whether a new `thermal` folder is picked up in both trees.
- Whether `operational_data_reference.file` is resolved relative to the mirrored folder.
- Any other tool or rake task that lists folders by name.

**Open questions**
- Whether `thermal` should be the folder name for every radiator-like unit, or whether other thermal units need their own subfolders.
- Whether the wiki should record the mirrored-folder rule, since it currently has no folder convention.

Do not move or rename live data files until this adjustment is made.
**Status**: OPEN — deferred loader adjustment; no code or live data change authorized.

### 2026-12-09 — StarSim legacy generation and world-design review

**What was reviewed**: Historical geosphere initializer architecture, procedural/protoplanet/small-body terrain proposals, data-driven celestial-body generation, magnetosphere implementation history, biosphere seeding/development proposals, and planetary naming architecture. Compared those plans with the current StarSim wiki, system-blueprint specification, and selected current generator/builder services. This was a read-only source review; no application code or tests changed or ran.

**Source-backed findings**
- `TerraSim::GeosphereInitializer` and `StarSim::PlanetarySeedGenerator` still exist. The old architecture note's claim that both are dead files is stale as a file-status statement; neither was found on the current production system-generation call path in this bounded review.
- The existing GeosphereInitializer still uses body-class switches and random values. The current ProceduralGenerator also randomizes geological activity, tectonic activity, and layer mass fractions. PlanetBuilder contains a separate lightweight placeholder generation path. Seeded JSON geosphere loading remains a separate SystemBuilderService path.
- The old precedence rule—explicit seed data, then derived values, then unknown—is worth preserving. A single geosphere-level confidence enum may be too coarse if different properties have different origins.
- The magnetosphere calculation is present in ProceduralGenerator following the focused implementation task. It is a simplified gameplay heuristic with thresholds, not a validated complete planetary dynamo model.
- Current biosphere generation has a terrestrial/atmosphere/liquid-water gate. Older tasks proposed a strict current-surface-liquid-water gate and Earth-only biosphere creation; these are not suitable as universal rules for past life, subsurface environments, alien life, or player-built worldhouse ecosystems.
- The old naming task's stable identity versus mutable names/aliases idea remains useful. Its rigid tiers, single primary world, and mandatory settlement rename trigger do not match current wiki intent.
- Old small-body terrain proposals contain useful surface-profile and mission-data ideas, but their AI pattern-learning pipeline and full terrain generation for all small bodies are not established requirements. Terrain ownership remains separate from StarSim.

**Wiki and task-index updates**
- Expanded `docs/wiki/astronomy/starsim_world_generation_and_population.md` with source findings, design options, recommendations, and unresolved questions for geosphere provenance, magnetosphere modeling, biosphere/habitability, naming, and small-body terrain.
- Updated `tasks/backlog/drafts/01-starsim-stabilization/README.md` with the dispositions of the old tasks and links to the active wiki.
- No old tasks were deleted, promoted, or dispatched.

**Owner review / design decisions still open**
1. Which geosphere properties materially affect gameplay and should receive physically informed derivation first? Recommendation: begin with a small set that supports settlement, resource evaluation, and TerraSim rather than a detailed geology model.
2. Should provenance be property-level from the start, or should an initial simpler origin field be used with a clear upgrade path? Recommendation: property-level origin/context where feasible; a body-level summary can supplement it.
3. How should the game distinguish habitability potential, current life, extinct/past life, and player knowledge? Recommendation: separate these concepts; liquid water alone should not establish life.
4. What should trigger detailed small-body materialization and terrain generation? Recommendation: broad population/profile data first, with detailed maps generated for survey, landing, mining, or settlement targets.
5. How should player/settlement naming coexist with catalog, scientific, cultural, and historical names? Recommendation: stable identifiers and additive/contextual names; never replace the underlying identity.

**Status**: OPEN — design options documented for owner consideration; no implementation or task dispatch authorized.

### 2026-12-21 — RH family operational data consistency (OPEN)

**Scope**: `rh100` … `rh400` craft operational data files

**Findings**
- Only **RH-100** is fourth-pass and source-documented:
  - Cat D1 power anchor (~60 kW)
  - heat = electrical power rule applied
  - average_power_kw and mobility_type present
  - battery as separate generic unit (`battery_pack_l_mk1`)
  - undefined `regolith_bucket_loader` removed
  - spurious `rare_minerals` output removed
- **RH-200 / RH-300 / RH-400** still carry earlier draft state:
  - Peak power (16 / 21 / 25 kW) is **lower** than RH-100 (60 kW) — inverted family scaling
  - Still list the undefined `regolith_bucket_loader` in recommended_fit
  - Still emit `rare_minerals` output
  - Missing average_power_kw and mobility_type
  - Almost no design_notes / real-basis labeling

**Impact**
- Power progression across the family is currently broken.
- recommended_fit on the three larger variants points at a unit that has no definition.
- Only RH-100 is safe to treat as a quality reference for new craft (e.g. RS-100).

**Recommendation**
- Leave RH-200/300/400 as-is for now (they are not on the critical demonstrator path).
- When next touched, bring them to the RH-100 standard:
  1. Remove `regolith_bucket_loader`
  2. Remove `rare_minerals` output
  3. Re-scale power / heat with real-basis or explicit game-scale notes
  4. Add average_power_kw + mobility_type
  5. Add source-labeled design_notes

**Status**: OPEN  
**Does not block**: RS-100 first-draft work or HLT Prototype demonstrator (which uses RH-100 only)

**Addendum 2026-12-31 — Library cross-check:** The Library search surfaced the HLT Prototype manifest, which still uses RH-100 only (9,000 kg, 60 kW peak, 30 kW average, 150 kWh battery; the 12 kW charging figure remains an assumption). No RH-200/RH-300/RH-400 operational-data files surfaced. The aggregate 2014 JSON sync report does not identify these files or prove their corrections. This remains a deferred family-consistency cleanup and does not block the current Prototype manifest, which uses RH-100 only. No RH JSON or task was changed.

### 2026-12-09 — RH rover family runtime and equipment integration trace

**What was reviewed**: The attached `RH_Rover_Family_Focused_Runtime_Equipment_Trace.md` records a read-only trace of craft creation, unit installation/deployment, resource-output readers, equipment references, and the HLT Prototype guide. No code, mission data, blueprints, operational data, or tests were changed as part of the trace.

**Verified current behavior**
- `Manufacturing::CraftFactory#determine_craft_class` special-cases satellites and Starship/heavy-lander craft types. Other craft, including records with `subcategory: "harvester"`, become `Craft::BaseCraft`.
- No inspected production path creates `Craft::Rover`. `Craft::Harvester` is used in tests and looked up by a job, but is not selected by the manufacturing factory.
- `HasUnits#add_unit` creates `Units::BaseUnit` directly. The inspected satellite and unit-deployment paths do not instantiate `Units::Extractor`.
- `apply_unit_effects` / `BaseCraft#recalculate_stats` does not activate extraction or surface-construction rates from installed units; the reviewed recalculation only aggregates mining GCC/hour from computer units and GPU rigs.
- `BaseCraft#output_resources` expects `operational_data.resources.output_resources`. RH third-pass data places `output_resources` at the top level, so the accessor returns an empty list for those records.
- No EngineV2 task or continuous simulation consumer of craft-level `BaseCraft#output_resources` was found in the inspected paths. The existing `Craft::Harvester#extract_resources` path updates inventory directly, but the factory does not create that class for RH.
- `regolith_bucket_loader` has no definition in the inspected repository/workspace paths. No grading/dozer blade unit definition was found.
- CAR-300, SMR-500, and HRV-400 are documented robot designs. The Surface Preparation Unit is named in settlement/Prototype intent, but its unit blueprint/operational-data asset was not found in the inspected clone; its task filename is reported as unreferenced from phase files.
- The focused inspection ran against a shallow clone where the bulk JSON catalogs were absent under the default data paths. Therefore, absence of a JSON asset in that clone is not proof that no external or uncommitted data workspace contains it.

**HLT Prototype boundary**
- The Prototype robot core is CAR-300 ×2 and SMR-500 ×1.
- HRV-400 is not required for the Prototype demonstration. No RH-family rover is part of the Prototype robot core or a Prototype requirement.
- Keep the RH family integration work separate from the Phase 03 HLT Prototype payload and validation.

**Open decisions and next steps**
1. Decide the intended RH runtime policy only after choosing the first concrete RH operation. Current factory behavior is BaseCraft; neither the empty `Craft::Rover` subclass nor the test-oriented `Craft::Harvester` is automatically an appropriate general RH class.
2. Identify the actual equipment definition intended for each RH capability/fit. Do not retain `regolith_bucket_loader` in any `recommended_fit` as if it were a valid catalog item. Do not substitute HRV-400 or the Surface Preparation Unit without confirming that its design and interfaces match the operation.
3. Determine whether existing generic unit/job/inventory mechanisms can express the selected surface operation before proposing a new class, service, or runtime abstraction.
4. Review the RH third-pass operational-data shape and rate placement only after identifying a real runtime consumer. Do not make another RH blueprint/data pass merely to relocate fields that no verified production path currently consumes.
5. After the runtime/equipment path is selected, define one bounded EngineV2 integration test/task for a concrete operation (for example, site preparation or regolith collection) and verify actual site-state/inventory changes. Do not create a mission task before its equipment and execution path are understood.

**Scope boundary**: This is a planning/review record. No code changes, RH blueprint regeneration, RH operational-data edits, equipment invention, or HLT Prototype manifest expansion are authorized by this entry.

**Status**: OPEN — runtime policy, valid equipment identity, and first EngineV2 surface-operation integration target remain undecided.

### 2026-11-24 — Mk1 skimmer / mixed volatiles: open design items and Item/Inventory code findings (from wiki work)
**What needs review**: Items left open after the 2026-11-18 and 2026-11-23 wiki sessions on `docs/wiki/logistics/skimmer_and_mixed_volatiles.md`. Related to, but not part of, the 2026-11-10 Venus HLT entry above.

**Owner decisions now in the wiki** (REPORTED, Tracy, 2026-11-23; commit `7f9d392`): the Venus Mk1 fits CO₂ processing and no gas separation (not enough ports for both); a gas separator fit exists only in the draft Titan harvesting configuration, in place of the CO₂ unit; all other captured gases stay in the mixed cargo; the CO from the CO₂ split can be vented, stored in a dedicated tank (reserve one of the four tanks, or add one), or left in the mix; further separation is done at settlements and depots; `gas_handling_policy` applies only to advanced craft, not the Mk1; the Mk2 is expected to process better but is at draft stage.

**Still OPEN (owner/wiki, not code)**:
1. Dedicated CO tank: add a tank versus reassign one of the four existing tanks (wiki bullet "Optional CO storage configuration").
2. Mk2 processing design (draft only); the amount of "some variation" in batch composition; `molar_mass` on the Mixed Volatiles item; the home for the generic transfer service (REPORTED in the 2026-11-18 handoff, not rechecked).
3. Source reconciliation, nothing changed: the Venus mission phase file calls for three gas separators plus two CO₂ splitters, while the recommended fit lists only the splitters; the port limit above supports the recommended fit. The Venus harvester data copy seen in the 2026-11-18 session (REPORTED; source path not confirmed) has `gas_handling_policy` storing O₂/N₂/CO with an empty `vent` list, which the owner says does not apply to the Mk1.
4. The "Goal arrival state at Luna ... valid commercial loop" paragraph on the skimmer page (from `9b2e870`) still has no DIRECTION/ESTABLISHED INTENT label or date (VERIFIED at galaxyGame `bae387e`, line 58).

**Code findings** (for when backend work resumes; no code changed):
- VERIFIED at `bae387e`: `Inventory#remove_item` builds `metadata ->> 'key' = 'value'` by string interpolation, so it cannot match a nested `composition` hash and is injectable SQL. `Item#stackable_with?` compares composition only for names starting "Processed". `items.amount` is decimal(10,2) while atmosphere gas masses are floats. `perform_raw_transfer` delivers 98% and treats the rest as "lost in transit".
- REPORTED (handoff, verified at `8fd62da`, not rechecked): `Inventory#store_in_inventory` matches on exact name, owner and metadata, so two batches with different compositions become two items; `Item#add_quantity` changes only `amount`. Neither merges gas masses per constituent.
- Decide when backend resumes: merge semantics for the single Mixed Volatiles item (add each gas's mass), parameterized `remove_item` lookup, and rounding.

**Priority**: MEDIUM — wiki items are small; code items matter once the Venus loop work resumes.
**Status**: OPEN — items 1–4 await owner decisions; code findings ON HOLD while galaxy_game backend work is paused (REPORTED, Tracy, 2026-11-11). Not awaiting Claude review.

### 2026-11-23 — Pre-player acquisition tree completion claims conflict with current main code
**What happened**: The 2026-09-17 pre-player acquisition wiring task is stored under `tasks/completed/2026-09/`, but its YAML still says `status: BACKLOG`. Its 2026-09-17 synthesis records an implementation plan rather than concrete completed changes/test results. The 2026-09-24 material-data-contract summary then states that the pre-player tree is already wired and reads `production.facility_type`, `production.input_materials`, and `pricing.local_production.cost_per_kg`. Current `galaxyGame/main` source inspection does not support those completion claims.
**What I already checked**: In `galaxy_game/app/services/ai_manager/escalation_service.rb`, `pre_player_acquisition_tree` exists but is not called by `handle_resource_shortage` or another code call site found in the repository. Its inventory check assumes an inventory relation with `where(material: ...)`, `status`, and `quantity`, while the actual `Inventory` model is a single settlement inventory with associated `Item` records (`name`, `amount`, `metadata`, `material_type`). The local capability helpers inspect body resource/atmosphere presence and do not validate the required deployed facility/processing capability; the existing 2026-08-23 O2 capability entry remains relevant. `ResourceAcquisitionService` uses a static local-resource list and its local branch creates a player contract; its `process_external_import_with_cost` checks affordability and creates an import order but does not debit the account. `ResourceFulfillmentService` calls `MaterialRequestService.request_materials`, which has no matching method in the current code. The 2026-09-17 task file and 2026-09-16/17/24 summaries were checked in agent-tasks.
**What needs a second opinion**: Was the 2026-09-17 implementation completed on a branch/commit that was never merged to main, or should the task be reopened and its completion status/summary corrected? Confirm whether the 2026-09-24 material-data-contract statements were intended as target design rather than current implementation. Do not silently treat the acquisition dependency as complete, and do not start network-scale coordination against this assumed interface.
**Status**: OPEN — source evidence indicates the dependency is not operationally complete; owner/reviewer confirmation and task-history reconciliation required.

### 2026-12-12 — Claude addendum: multi-purpose cryogenic storage tank Mk1 review and draft fixes (replaces the earlier version of this entry)

**What happened**: The owner attached `multi_purpose_cryogenic_storage_bp.json` (blueprint v1.3) and `multi_purpose_cryogenic_storage_data.json` (operational data v1.2), then the `unit_blueprint` v1.5 and `unit_operational_data` v1.6 templates. Owner intent (REPORTED): an early design; a gas shipping and storage unit; N2 shipped from Earth in these tanks, reused as the lava-tube tank farm, with one tank near the landing pads and a connection that eventually moves gas from the pad to processing in the tube. Two draft JSON files accompany this entry. Nothing was written to a repo.

**Labels**: VERIFIED = read in files or the galaxyGame clone (HEAD 24bc606), not run. CALCULATED = my arithmetic, checked in Python. REPORTED = owner statement. PROPOSED = recommendation. ASSUMPTION = value from memory or carried over, no source.

**Sources**: Engineering ToolBox, Cryogenic Fluids and Liquefied Gas Properties (engineeringtoolbox.com/cryogenic-fluids-d_492.html): boiling points and liquid densities for N2, O2, H2, He, CH4 (converted from F and lb/ft3). CERN PDG, liquid argon (pdg.web.cern.ch/2020/AtomicNuclearProperties/HTML/liquid_argon.html): 87.30 K at 1 atm. Project rules: handoff 2026-12-12 ("All electrical power becomes heat"); NEEDS_REVIEW lines 526, 539, 577, 1004; template `real_basis` requirement.

## Operational data draft (v1.6 layout)
| Change | Why | Label |
|---|---|---|
| `storage` moved to top level; `capacity_kg` -> `capacity`; `current_level: 0` added | v1.6 template has top-level `storage {capacity, current_level}`; code reads `operational_data['storage']['capacity']` (`base_unit.rb` L234, `base_craft.rb` L286, `orbital_depot.rb` L127) and nothing reads `capacity_kg` | VERIFIED |
| `storage.type`: `multi` -> `gas` | `compatible_storage?` (`base_unit.rb` L292-318) only accepts `liquid`, `gas`, `general`; `multi` makes `store_resource` reject everything. Specs use `storage.type` with `general`. Matches the stated gas-storage intent. Data workaround, not a design decision | VERIFIED / PROPOSED |
| `waste_heat_kw` 25 -> `heat_generation_kw` 30 | v1.6 key name; all electrical power becomes heat (power is 30 kW) | VERIFIED |
| Removed `base_cost_eap`, `usd_import_fee` | Removed from the template in v1.4 | VERIFIED |
| Added `CH4` to gas list and liquid temperatures (-161 C) | Description and generic NPC manifests use these tanks for CH4; -161.2 C per source | VERIFIED |
| Removed liquid `He` (-269 C) | Boils at 4.2 K; file minimum is 20 K. Alternative: lower minimum to about 4 K | CALCULATED |
| Added `real_basis` | Required for Mk1 by v1.6; sourced references, assumptions and open items listed | VERIFIED |
| Metadata set to version 1.6, `unit_operational_data_v1.6` | File now follows the v1.6 layout; please confirm that omitting the facility-only blocks is acceptable | ASSUMPTION |
| Kept N2 -196, O2 -183, H2 -253, Ar -186 | Match sources within rounding (Ar 87.30 K = -185.85 C) | VERIFIED |

Kept but not in the template: `storage.modes`, `storage.temperature_range_k`, `storage.operational_modes` (gas pressure 1-300 bar, compatible materials, liquid temperatures), `maintenance_materials`. No code reads the first three (grep). They carry design content with no template home.

## Blueprint draft (still v1.3 label)
Removed three `//` comments (they made the file invalid JSON); moved `capacity.storage_kg` to `storage_properties.capacity` (v1.5 layout; nothing in `app` or `lib` reads `storage_kg`); `requires_cooling: true`; `stored_material` and `phase` empty; added `real_basis`. All other values identical to the original (checked by parsing). It is not labeled v1.5 because required v1.5 content is missing.

## Not changed (needs a design value or owner decision)
1. **Mixed volatiles (owner decision).** The v1.5 blueprint template has one `stored_material` per tank, which points to one gas per tank. The unimplemented `Units::Storage` stubs mention an `allow_mixed_gases` flag. Today a `gas` tank accepts any gas-state material into one aggregate `current_level`, with no separation or incompatibility check (O2 and CH4 could share a tank).
2. **Physical properties** (dimensions, empty mass, volume), **ports**, `item_produced`, `hazard_level`: no sourced values. Not invented.
3. **Tank rating.** 50,000 kg is about 61.9 m3 of liquid N2 (CALCULATED, 807.5 kg/m3). The same mass of H2 needs 714.3 m3 (11.5x), O2 43.8 m3, CH4 118.0 m3.
4. **Pressure versus steel (CALCULATED, rough).** A thin-wall sphere holding 61.9 m3 at 300 bar needs about 88 t of steel (ASSUMPTION: 250 MPa allowable stress, 7,900 kg/m3), about 59 times the 1,500 kg in the blueprint. Either the 300 bar maximum or the steel amount is off, or the tank is not meant to hold gas at that pressure.
5. **Currency.** Blueprint uses USD and `repair_cost`; the v1.5 template uses GCC and `repair_cost_gcc`. Intended currency is an owner decision.
6. **IDs.** Blueprint `multi_purpose_cryogenic_storage_tank_mk1` vs operational `multi_purpose_cryogenic_storage_mk1` (5 repo references plus `_mk1_data`); Mk2/Mk3 use `..._tank_mk2_bp`; some use `cryo`. For the ID-renames task; no winner chosen.
7. **`unit_type`.** File says `storage`; `UnitDeployment` runs cryo init only for `cryogenic_storage` and reads `storage.temperature_k`, which does not exist here; `BaseCraft#fuel_capacity` looks for `<fuel>_tank`.

## Code and template findings (for a code task; not data)
- `Units::Storage` is all `NotImplementedError` stubs (`can_accept_gas?`, `add_gas`, `stored_gases`, `empty?`, `current_level`, `capacity`). Whether `unit_type: storage` instantiates it was not checked.
- No cryogenic liquid storage for gases except a special case for `lox_tank` and oxygen; `liquid` requires a liquid at room temperature.
- `storage.type` is required by code and used in specs but missing from the v1.6 template.
- `UnitDeployment` (L56-64) iterates `operational_data['ports']` as an array of `{name, type}`; the v1.6 template defines `ports` as `{internal, external}` counts. Iterating a hash yields key/value pairs, so `port_config['name']` would raise (CALCULATED from reading, not run).
- No code found that moves gas between tanks (pad to tube). Keyword search only.

## Owner decisions
1. One gas per tank, or a mixed fill (`allow_mixed_gases`)? Currently unanswered.
2. Liquid He: drop it (draft) or lower the minimum to about 4 K?
3. Tank rating: keep one mass figure for N2, or a volume or per-gas rating?
4. Which tank holds early mixed regolith volatiles on the Prototype and in the tube farm: this tank, a lox tank, or a new type?
5. Intended currency for blueprint costs (USD or GCC).

**Status**: OPEN. Draft files only; commit and push are Tracy's. Next data step once the decisions above are made: physical properties, ports and the remaining v1.5 fields.

**Addendum 2026-12-31 — P2 tank-farm role clarification:** The owner direction recorded on 2026-12-27 now establishes that P2 carries Mk1 multi-purpose cryogenic tanks (including N₂) as cargo and transfers them into the tube tank farm after P2 prints the tank-farm mounts. This resolves the earlier open question about whether this tank family belongs in the P2 tube farm. It does **not** resolve the tank's engineering values or internal storage policy.

The Library's current P2 precursor manifest still lists `inflatable_pressure_tank` and `inflatable_cryogenic_tank`, not the intended multi-purpose cryogenic storage tank identity; the P1 manifest also uses separate `inflatable_gas_storage` and `inflatable_cryogenic_tank` entries. Both manifests are drafts and have not been changed. The actual multi-purpose cryogenic tank blueprint/operational-data pair did not surface in the Library during this review, so the v1.6 schema layout, storage type, mixed-gas policy, pressure rating, physical properties, ports, currency, and `unit_type` questions remain unverified/open. Reconcile the manifest IDs and tank records only after the actual current files are available; no mission JSON, blueprint, or operational data was edited.

### 2026-11-29 — NPC economy funding limits, Virtual Ledger gaps, and GCC/USD transition

**What happened**: The current NPC economy design has several connected open questions that should remain visible without generating a separate task file for each one. The owner clarified that DCs can be supported by Earth-facing customers and commercial activity as well as GCC trade, but Earth funding is finite and the space economy may eventually grow beyond the Earth-side channel. LDC is the founding DC and GCC central bank/Virtual Ledger overseer, while also conducting Earth-facing business in USD. The initial 1:1 peg is a bootstrap arrangement; any eventual removal is future research, not current implementation work.

**What I already checked**: The active GalaxyGame wiki now records the current design and the known gaps in:
- [AI Manager Economic Loops — Virtual Ledger, LDC role, funding limits, and current setup review](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/logistics/ai_manager_economic_loops.md)
- [Markets, EAP, and GCC/USD Peg — initial peg and deferred GCC decoupling research](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/markets/markets_eap_and_peg.md)

The wiki distinguishes owner-confirmed direction from open implementation details. The current documented code gaps include the absence of an explicit NPC overdraft/credit limit in the inspected path, VirtualLedgerService audit recording without a complete payment policy, skeletal NPC debt reconciliation, and an empty USD settlement stub. It also records unresolved USD transaction routing, GCC reserve/credit policy, cross-currency settlement after any future unpeg, and how the AI Manager accounts for LDC's committed development support. The older LDC mint/sponsor summary was reconciled with the newer central-bank and development-network role. These are wiki-recorded findings; this entry does not claim a fresh source-code audit in this session.

**What needs a second opinion**:
1. Review the current financial code against the wiki's documented gaps and confirm which remain current: NPC overdraft/credit limits, VirtualLedgerService responsibilities, debt reconciliation, and USD settlement.2. Decide the minimum reserve and credit rules needed for the NPC running-account model without building a detailed bilateral banking system.
3. Define the accounting boundary for USD-denominated NPC transactions while keeping LDC's Earth-facing USD business distinct from its GCC central-bank mandate.
4. Determine how LDC's available funding, operating reserves, and committed support to other DCs should be represented to the AI Manager so Earth-side revenue is not treated as an unlimited subsidy.
5. Defer research into GCC independence and peg removal until the space economy's productive capacity, trade composition, liquidity, reserves, and economic scale can be assessed. Do not create an unpeg implementation task or invent a volume threshold now.

**Status**: OPEN. The active wiki pages above are the canonical working record for the issue and its evolving analysis. Update those pages as findings and decisions develop, then keep this entry as the concise review index. Do not create a separate task file unless a specific implementation or bounded research assignment is later approved.
