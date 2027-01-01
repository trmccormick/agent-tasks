# Needs Review

Short-list of items flagged for Claude (planning review) or human decision.
Qwen: add an entry here instead of just noting something in status.md when
an escalation trigger below fires. Remove/archive entries once resolved —
this file should stay small. Historical detail stays in dated handoffs and the archive; status.md is a current-state snapshot.

**Editing rules (added 2026-11-11, after a heading was overwritten and two entries were merged):**
- Add a new entry at the end of "Current entries", after the last entry. Never replace, rename, reorder or merge an existing entry's `###` heading.
- To update an entry, change only its own `**Status**` line, or add an `**Addendum YYYY-MM-DD**` paragraph under it. Never paste lines from one entry under another.
- Every entry keeps its own `### DATE — title` heading and its own Status line.
- When an entry is RESOLVED, move the whole entry unchanged to `archive/NEEDS_REVIEW_RESOLVED_YYYY-MM.md` in the same commit, and remove it here. Do not delete entries.
- Before committing, run `git diff` on this file. The diff may show only: lines added at the end, an Addendum, a changed Status line, or whole entries removed because they were archived. If any other line changed, stop and report it instead of committing.
- For design review, consult active `docs/wiki` and frozen `/docs` as separate evidence: the wiki records current, evolving intent; `/docs` preserves historical documentation, rationale, and details that may not have migrated. Compare them rather than treating either as a closed specification.
- Operational JSON data is intentionally gitignored/local. Never commit it or expect it in GitHub searches; inspect it only from the user's local workspace, authorized share, or files explicitly uploaded to the Library. Absence from GitHub is expected, not evidence that the data is missing.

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

### [DATE] — [task name or file]
**What happened**: 
**What I already checked**: 
**What needs a second opinion**: 
**Status**: OPEN / RESOLVED (date + how)

---

## Current entries

### 2026-07-31 — Gemini Lava Tube Outpost specs (SPEC-2026-LTH-001 + SPEC-2026-VIS-002) review gaps
**What happened**: Gemini produced two design specs for a lava tube settlement type: architecture spec (two-tier layout, ISRU pipeline, unit catalog, phased deployment, Mars vs Luna matrix) and visual assets spec (structural details + lighting/FX for surface units, power infrastructure, subterranean habitats). Solid design foundation but gaps between design intent and implementation mapping.
**What I already checked**: Reviewed both spec files and the full chat log. Confirmed ISRU chain (harvester → TEU → PVE → depleted regolith) maps to existing game systems (TEU/MPVE units exist). Confirmed Mars vs Luna distinction is sound. Confirmed unit layer task (`2026-07-13-HIGH-FEATURE-UNIT-LAYER-RENDERING`) has inconsistent status (in completed/ folder but YAML says `active`).
**What needs a second opinion**: (1) Should these specs become an implementation task, or does Claude want to refine them first? (2) What material costs and production times should each unit have in the game? (3) How do these units map to existing blueprint definitions — are new blueprints needed or do existing ones cover similar ground? (4) Should precursor deployment be a separate rake task or extend `luna_mission:execute`? (5) Mars vs Luna lava tube specs — any differences in equipment requirements between the two beyond what's already documented?
**What needs from Gemini**: (a) Material cost ranges for each unit (harvester, TEU, PVE, solar array, RTG, habitat pods, spin-gravity core, etc.); (b) Production/build times; (c) Which existing game systems these map to; (d) Any additional design questions before implementation scoping.
**Status**: OPEN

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

### 2026-11-06 — Eden (AOL-732356) JSON: asteroid and star values internally inconsistent; may predate later generator changes
**What happened**: While verifying wiki pages against science fact, Tracy supplied a copy of `aol-732356.json` (an early generation; it is gitignored, so it is not in the repo and its generator version is unknown). Computing from the file's own fields: all 12 asteroids (XXV to XXXVI) list masses of 0.7 to 9.3 x 10^19 kg but radii of only 2.6 to 48 km, which implies densities from about 52,700 to 119,000,000 kg/m^3 (osmium is about 22,600). At 2 g/cm^3 their masses would be about 10^14 to 10^18 kg. XXXV (48 km radius, 2.44 x 10^19 kg) implies about 52.7 g/cm^3. Mass looks drawn independently of size. Other values in the same file that do not match the star: asteroid orbital periods are the 1 solar-mass Kepler values (XXXV at 3.85 AU lists 2,761 days; for 0.147 solar masses it would be about 7,200); surface temperature matches 1 solar luminosity (XXXV lists 141.6 K; with the listed 0.0012 L-sun it would be about 25 K); the star's listed radius (0.336 R-sun) and temperature (3,142 K) give about 0.0099 L-sun, not the listed 0.0012; and "M0V" does not fit 0.147 solar masses (M0V is about 0.5). XXXV's listed surface gravity (0.072 m/s^2) does not match G*M/R^2 from its own mass and radius (about 0.71).
**What I already checked** (Claude, review of an uploaded file, not of a repo commit): arithmetic on the 12 asteroid entries and the star block only. I have not read the generator code, so the cause is unconfirmed. The file may have been tweaked or regenerated since this copy was made.
**What needs a second opinion**: (1) Is the current generator (and the current Eden JSON) still producing mass and radius independently, and still using 1 solar mass and 1 solar luminosity for period and temperature? Someone with the code and the live data should confirm before anything is changed. (2) Which asteroids does the initial WS depend on, and what minimum size and mass do they need (anchor role, plus enough material for tug slag)? (3) Which anchor-mass threshold is canonical: 10^16 kg (`docs/architecture/systems/aol-732356.md`) or 10^15 / 5 x 10^16 kg (`docs/wiki/infrastructure/pre_player_era_logistics_architecture.md` 4.3), and does it apply before or after hollowing (30% hull retained)?
**Decision recorded (Tracy, 2026-11-06)**: leave this as a note; no update to the Eden JSON or the generator at this point. The wiki should describe the belt/survey model (placed anchor asteroids explicit; belt, Kuiper and Oort populations defined by parameters and spawned on survey; "unknown until surveyed" allowed) and tag unverified numbers PROPOSED / PLACEHOLDER.
**Priority**: LOW (data and generator tuning is not the current focus).
**Status**: OPEN

**Addendum 2026-11-12**: Question (3) is a wiki question, not backend work. `docs/wiki/infrastructure/pre_player_era_logistics_architecture.md` section 4.3 gives an anchor-mass condition of 1.0 x 10^15 kg for Standard Planetary Conversion and 5.0 x 10^16 kg for the Asteroid World Anchor / AWS pattern (VERIFIED at galaxyGame `fc1fda0`, Claude). This entry cites 10^16 kg from the frozen `docs/architecture/systems/aol-732356.md`. The three figures are not reconciled, and whether the threshold applies before or after hollowing is unanswered; Tracy decides. Generator and data tuning remain on hold (REPORTED, Tracy, 2026-11-11). The Status line above is unchanged; this addendum is the current status.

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

### 2026-11-15 — Admin Celestial Body View Turbo lifecycle follow-up
**What happened**: The draft task `2026-11-15-HIGH-BUG-FIX-ADMIN-PLANETARY-MONITOR-TURBO-LIFECYCLE` was superseded after the initial black-canvas rendering issue was corrected. The misplaced early `return` in `renderTerrainMap` was removed; commit `fe85220fe97f900eecdaa30c71612799f9074570` records that exact change. A separate commit, `7b7ff9fd0a64706950a32cd8f13b0b77a047a974`, removes the one-time `turbo:load` listener and schedules rendering directly after initialization. The draft was never dispatched for implementation.
**What I already checked**: Read both commit messages and diffs in `trmccormick/galaxyGame`. The first diff removes the early return that skipped the terrain pixel loop for bodies without a biosphere. The second diff changes initialization scheduling. The initial rendering defect is therefore addressed by code present on the repository's main history.
**What needs a second opinion**: Do a focused current-code/runtime review before creating any new task. Specifically verify: (1) whether the polling interval is reliably stopped/restarted across Turbo visits and cache/restore events (including `turbo:before-cache` / `turbo:before-render` as appropriate); (2) whether an in-flight `sphere_data` response from the previous body can update the newly visited page after navigation; (3) whether module-level body identity or initialization state can leak across repeated visits/back-forward navigation; and (4) whether the current body identity and sidebar data remain correct across Earth/Mars/Venus/Titan/Eden navigation. Do not assume these concerns are defects until verified. Keep this separate from terrain pixel rendering, Venus normalization, and the Rails 8 UI prototype.
**Status**: OPEN — focused review only; no implementation task authorized. The superseded draft is historical and must not be dispatched.

### 2026-11-17 — TEU / PVE blueprint, operational-data and code disagreements (found during ISRU wiki work)
**What happened**: While adding the early TEU/PVE section to `docs/wiki/technical/isru_fabrication_chain.md` (galaxyGame `021aa822`), the unit blueprints, operational data, code and wiki were compared and found to disagree about the same units. The wiki records the design intent (TEU = first-pass oven on raw regolith that produces processed regolith; PVE = cracks oxides for oxygen and leaves depleted regolith) and notes the gaps. No backend or data file was changed.
**What I already checked**: Code facts VERIFIED against galaxyGame `origin/main` (`67dfa40`); blueprint and operational JSON values REPORTED from copies Tracy pasted (gitignored data). (1) Size, mass and power differ between blueprint and operational files for both units (PVE: 14×8×6.5 m, 3,500 kg, 100 kW vs 8×5×4 m, 1,200 kg, 120 kW). (2) PVE blueprint: oxygen by high-temperature chemical reduction; PVE operational data: heating and sublimation to 600 °C with outputs `mixed_volatiles`, `H2O`, `depleted_regolith`; AI Manager `isru_optimizer.rb`: PVE separates H2O, CO2 and N2 from the TEU's mixed volatiles. (3) Order: wiki intent is TEU then PVE and the optimizer agrees; `unit_and_manufacturing_blueprints.md` §5.3 shows ProductionService as PVE then TEU. (4) `inert_regolith_waste` (an early term, per Tracy) remains in the PVE blueprint and `output_inert_waste_kg` in `production_service.rb`; `depleted_regolith` is the current term. (5) The PVE blueprint and operational data name the unit "Mk I" while the TEU uses "Mk1"; the 2026-08-01 unit-naming entry above records the `mk{num}` convention.
**What needs a second opinion**: Which description is intended where they differ: (a) the PVE process, oxide reduction for oxygen or sublimation/separation of volatiles; (b) the TEU/PVE order in ProductionService §5.3. Per wiki README rule 8, a difference that could be a design change goes to the owner, and the wiki is not changed to match code that may be wrong. Also whether the early `inert_regolith_waste` term and the "Mk I" naming should be corrected in data and code when backend work resumes. Separately, two leftovers on the ISRU wiki page predate this work: a placeholder line ("Remaining original failure-mode content continues here...") and a stray closing code fence.
**Status**: OPEN — no task authorized; backend and data work is on hold (REPORTED, Tracy, 2026-11-11). The wiki side is recorded as DIRECTION with a note.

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

### 2026-11-23 — Pre-player acquisition tree completion claims conflict with current main code
**What happened**: The 2026-09-17 pre-player acquisition wiring task is stored under `tasks/completed/2026-09/`, but its YAML still says `status: BACKLOG`. Its 2026-09-17 synthesis records an implementation plan rather than concrete completed changes/test results. The 2026-09-24 material-data-contract summary then states that the pre-player tree is already wired and reads `production.facility_type`, `production.input_materials`, and `pricing.local_production.cost_per_kg`. Current `galaxyGame/main` source inspection does not support those completion claims.
**What I already checked**: In `galaxy_game/app/services/ai_manager/escalation_service.rb`, `pre_player_acquisition_tree` exists but is not called by `handle_resource_shortage` or another code call site found in the repository. Its inventory check assumes an inventory relation with `where(material: ...)`, `status`, and `quantity`, while the actual `Inventory` model is a single settlement inventory with associated `Item` records (`name`, `amount`, `metadata`, `material_type`). The local capability helpers inspect body resource/atmosphere presence and do not validate the required deployed facility/processing capability; the existing 2026-08-23 O2 capability entry remains relevant. `ResourceAcquisitionService` uses a static local-resource list and its local branch creates a player contract; its `process_external_import_with_cost` checks affordability and creates an import order but does not debit the account. `ResourceFulfillmentService` calls `MaterialRequestService.request_materials`, which has no matching method in the current code. The 2026-09-17 task file and 2026-09-16/17/24 summaries were checked in agent-tasks.
**What needs a second opinion**: Was the 2026-09-17 implementation completed on a branch/commit that was never merged to main, or should the task be reopened and its completion status/summary corrected? Confirm whether the 2026-09-24 material-data-contract statements were intended as target design rather than current implementation. Do not silently treat the acquisition dependency as complete, and do not start network-scale coordination against this assumed interface.
**Status**: OPEN — source evidence indicates the dependency is not operationally complete; owner/reviewer confirmation and task-history reconciliation required.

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

### 2026-11-27 — Dependency vulnerabilities on main branch

**What happened**: GitHub Dependabot reported 119 vulnerabilities on the main branch after merge (4 critical, 28 high, 59 moderate, 28 low). See https://github.com/trmccormick/galaxyGame/security/dependabot for details.

**What I already checked**: Vulnerabilities were reported by GitHub's automated scanning after pushing merged astronomy service code.

**What needs a second opinion**: Project is in development; defer full remediation to a future dependency update sprint. Prioritize review of the 4 critical and 28 high severity issues when backend/dependency work resumes.

**Status**: OPEN — dependency updates deferred for development phase; needs review before moving toward production.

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

### 2026-12-08 — HLT Prototype landing-leg unit identifier should be singular

**What happened**: The HLT Prototype blueprint currently refers to the compatible unit as `retractable_landing_legs`. The intended item is one retractable landing leg; the plural identifier is therefore likely incorrect. The craft requires three units, one per landing leg.

**What I already checked**: The uploaded HLT Prototype blueprint lists `retractable_landing_legs` under `compatible_units`. The owner clarified that the item name should be singular, while the required quantity remains three. No `landing_gear_system` component is established; that identifier was introduced incorrectly during discussion.

**What needs review**: Rename the unit identifier to `retractable_landing_leg` in the appropriate blueprint/data references when the naming change is picked up, and ensure the HLT fit specifies quantity 3. Trace references before renaming so the old identifier is not left in use. This is a small deferred naming correction, not a request to change today's mission work.

**Status**: OPEN — document the intended singular item name and quantity; no blueprint or operational JSON changed.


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
### Player route finding and alternative paths

**Established intent:** The player should be able to request a route from their current/starting system to a selected destination. GalaxyGame's navigation service searches the wormhole network and can return multiple alternative paths; the player is not restricted to the single shortest path. The original BFS implementation is the foundation to tune and extend.

**Review needed:**
- Reconcile `WormholeNavigator` with the current `Wormhole` model. The inspected navigator queries `origin_system_id`, `destination_system_id`, and `status`; the model instead uses `solar_system_a_id`, `solar_system_b_id`, and the `stability` enum.
- Implement network traversal as bidirectional. The current model's `one_way` enum and traversal handling conflict with the owner's confirmed design that wormholes are not one-way; do not carry that legacy behavior into the API or player UI.
- Decide which connection states should appear on the network map and which should qualify as currently viable for a specific route. Keep network visibility distinct from traversal eligibility.
- Determine how route alternatives should be found, ranked, and presented. Shortest path is useful, but the player should be able to compare other viable paths; the number of alternatives and comparison criteria are not yet fixed.
- Inspect the actual `fleet_map.js` / `chain.js` inputs and interactions before finalizing the API contract. The API adapts GalaxyGame's authoritative data; the JavaScript may be changed as needed.

The network map is a connectivity graph, not an astronomical map. Physical distance, plotted map position, constellation, and galaxy membership do not define wormhole adjacency. Do not prescribe a more elaborate routing algorithm or fixed ranking policy before the real use cases and current code are reviewed.

**Addendum 2026-12-31 — current route implementation check:** Current `develop` still has the original BFS service, but its live query is incompatible with the current model: `WormholeNavigator#neighbors` queries `origin_system_id`, `destination_system_id`, and `status: :stable`; `Wormhole` instead exposes `solar_system_a_id`, `solar_system_b_id`, `wormhole_type`, and `stability`. The navigator returns only one shortest path. The model still defines a `one_way` type and `can_traverse?` enforces one-way/traversed behavior, contrary to the owner's direction that wormholes are bidirectional. The active `docs/wiki/ui/02_player_view_architecture.md` already records multiple route alternatives and keeps the wormhole network distinct from astronomical geography. No matching navigator spec surfaced in the targeted current-repository search. Keep the model/query mismatch, bidirectional rule, traversal eligibility, and alternative-path behavior open for a focused review; do not change schema, code, or UI in this pass.

## 2. Generated systems and real astronomical identities

**Question:** How should a generated GalaxyGame system be associated with a real astronomical system or star when a useful match exists?

The intended options remain:
- Use a real-system seed and complete it with generated content.
- Generate a system around a real star when its identity and position are known but its planetary system is not.
- Keep a fully generated system with no real-world counterpart when no defensible match is available or no match is wanted.

Preserve the distinction between a real star's identity/known data and generated planets or other generated content. A catalog no-match is not proof that no real object or planet exists. Do not force a match just to give every generated system a real identity.

**Review needed:** Check the existing identifiers, JSON seed conventions, and current SIMBAD / NASA Exoplanet Archive clients to determine the smallest reliable association and lookup behavior. Matching thresholds and richer provenance can remain simple or deferred until actual use requires more.

## 3. Minimum spatial data needed by the game and maps

**Observed code issue:** `SpatialLocation` stores X/Y/Z without storing units or a frame, and celestial-body initialization can create a zero-coordinate placeholder. Consumers therefore need a reliable way to interpret a position and avoid treating an uninitialized placeholder as a calculated location.

**Review needed:**
- Establish the minimum context needed to interpret each position (for example, local system coordinates versus a system's wider map position) and its units.
- Distinguish an unavailable/uninitialized position from a valid position at the origin.
- Confirm the intended `spatial_context` and `locationable` association semantics before changing or extending their use.
- Use the existing orbital data and calculation code where it is adequate; identify only the specific local-position behavior needed by System View and gameplay.

A complete coordinate transformation framework, detailed uncertainty model, and universal ephemeris service are not prerequisites unless a defined game mechanic needs them.

## 4. Astronomy provider validation and use

**Observed code:** `Astronomy::BaseTapClient`, `Astronomy::Result`, `Astronomy::SimbadClient`, and `Astronomy::NasaExoplanetArchiveClient` exist with isolated RSpec specifications. Those specs use fixtures and injected/doubled transport; they do not establish live provider compatibility. The inspected StarSim and lookup paths do not yet consume the clients.

**Review needed:**
- Verify the current query fields and response parsing against each provider.
- Correct the known SIMBAD query/parser identifier-field mismatch if confirmed.
- Keep provider errors, malformed responses, and successful no-match results distinct.
- Integrate targeted lookups only where they help real-system association, seed completion, or map display.

Live provider access should enrich the game, not prevent generation, loading, or play when a service is unavailable. Bulk ingestion, elaborate normalization, long-term cache policy, and detailed provenance storage are not immediate prerequisites.

## 5. Player navigation presentation and mission-planning integration

**Question:** How should the coordinated Space navigation views present the same craft and destination state at different spatial scales, and how should player selections reach the existing mission/AI Manager design?

**Established intent:** Galaxy View is physical astronomical geography; Wormhole Network is the independent inter-system connectivity graph; System View is a top-down star-system navigation map; and Planetary System View is a focused, top-down parent-centered orbital view. The same craft, reported position, destination, and itinerary should remain identifiable when the player changes scale. These are remote navigation/command views, not cockpit controls.

**Review needed:**
- Inspect the original EVE Dashboard Fleet View JavaScript against the current GalaxyGame adaptation and identify where the current implementation has drifted. Reuse useful source behavior (map scope, marker hierarchy, selective labels, pan/zoom, selection, and route presentation); add GalaxyGame-specific JavaScript where the source does not cover the required view. Do not treat EVE Dashboard as EVE Online or import its API/domain rules.
- Determine a practical visible-neighborhood/range and label-density policy for Galaxy View. The map should remain readable and focused; zoom/scope should reveal more context without displaying every label and detail at once.
- Reconcile the latest direction to visually distinguish wormhole-connected systems in Galaxy View with the existing stellar spectral-class node-fill rule. Decide whether connectivity uses a separate ring, halo, outline, marker, or another treatment; do not silently overload the same color channel.
- Define the useful top-down System View and focused Planetary System View presentation. Keep parent-centered moon orbits, permit schematic display scaling for legibility, and avoid crowding the view with every system object. Identify which orbital/craft/location data already exists and what is missing.
- Define how selected craft, current reported position, destination, active leg, and planned stops remain synchronized across Galaxy, Wormhole, System, and Planetary System views without conflating physical coordinates and network-layout coordinates.
- Define destination drill-down from system to planet/moon to a specific settlement, station, depot, or facility. A body with multiple destinations must allow the player to choose the intended one.
- Clarify how direct destination/route instructions and full mission planning relate in the UI. The intended mission foundation is `missions_v2`, but its pieces are not yet connected; inspect the current implementation before defining a UI/API contract. Do not create a parallel mission engine or assume the existing JSON/task schema is final.
- Preserve the remote-command lifecycle: player operating location, selected map location, craft location, command delivery/receipt/acceptance, execution, and acknowledgment are distinct. Existing authorized craft/AI Manager work may continue during communication gaps; new remote orders are not instantaneous.

- Decide the player-facing mission-authoring experience independently of the internal `missions_v2` representation. The JSON currently serves as an example of structure/intent; players should not be assumed to author raw JSON. Evaluate whether mission instances are persisted in database JSONB or another representation; no persistence choice is made here.
- Decide how reusable task definitions are stored and versioned. Keeping tasks as JSON remains an option, but is not yet a locked requirement. Keep player mission intent, persisted mission instance data, task definitions, and AI Manager execution responsibilities distinct.
- Define the minimum player inputs for a useful mission (asset, destination/itinerary, objectives, constraints, completion conditions) and which details the AI Manager should determine. Avoid exposing internal task composition unless a deliberate advanced workflow requires it.
These are design and integration questions, not a request to settle exact layouts, coordinate algorithms, color palette, API schemas, mission JSON fields, or route-selection rules in advance.

## 6. Autonomous NPC markets, price discovery, and dynamic transport

**Established direction:** GalaxyGame markets must function before player participation. NPC settlements and corporations create supply and demand from known inventories, consumption, construction/maintenance needs, production capability, and transport availability. Earth spot estimates, BOM/material costs, local production estimates, and current delivered transport costs provide initial pricing information. Completed NPC and player trades progressively inform local prices. The 80% NPC buy / 90% NPC surplus-sell EAP figures are candidate thin-history mechanisms, not locked policy.

**Established direction:** transport costs are not fixed. As the AI Manager builds and operates logistics infrastructure—launch staging, LEO/L1 depots, refueling, local propellant supply, orbital shipyards, transports, and cycler/freight routes—effective costs should generally decline on routes that gain usable capacity. Infrastructure must be operational, supplied, connected, and available; its capital, maintenance, fuel, and operating costs remain part of the economy. The legacy 1320 USD/kg constant is a bootstrap reference, not a universal permanent rate.

**Review needed:**
- Connect route-cost calculation to actual operational infrastructure, provider rates, route availability, and capacity. The inspected `Logistics::TransportCostService` has category rates, route modifiers, and a physics fallback, but `in_situ_refueling_available?` is a placeholder that always returns false.
- Verify that EAP and all import/landed-cost consumers use the dynamic route-cost service consistently. Identify remaining hard-coded uses of `INITIAL_TRANSPORTATION_COST_PER_KG`; decide which are intentionally legacy bootstrap references and which must be replaced.
- Define how new infrastructure changes per-unit costs: route legs, fuel availability, provider competition, throughput/utilization, recurring cargo volume, capital amortization, maintenance, and downtime. Do not invent a global percentage discount.
- Implement/verify autonomous NPC-to-NPC orders and trades so pre-player markets generate real inventories, financial transfers, and completed-trade price history.
- Complete buy-side matching and reconcile the existing player-sell-to-NPC-buy path with NPC buyers and sellers trading with one another.
- Connect AI Manager consumption, construction, production, stockpile, and import decisions to market orders and physical logistics; the market must not create goods without inventory/production/transit backing.
- Define the local price-history method and confidence rules: transaction weighting, sample/volume sufficiency, recency/staleness, market location and resource/grade identity, and handling of thin or disrupted markets.
- Decide whether local production cost remains a soft NPC ask consideration after local history becomes reliable, and how it interacts with the observed market price and current import alternative.

**Current implementation observations:** market order/trade/price-history components and NPC bid/ask calculation exist. The current code records price history on trade execution and checks a configurable history threshold, but complete NPC-only market formation and end-to-end AI Manager integration are not established. `Market::Marketplace#find_matching_orders` returns no matches for buy orders (the current matching path is sell-side only); the NPC synthetic buy offer also has a fixed 1,000-unit capacity. Treat this as a design/implementation gap, not a claim that autonomous market bootstrapping is complete.
- - **Sabatier/material pricing direction (2026-12-11 — DECIDED):** Local-production eligibility must be evaluated from the complete available supply and production chain: natural resources, existing inventories, delivered/imported feedstocks, and installed production/process capability. A finished product can be locally manufactured from imported inputs, but those inputs' purchase and landed delivery costs must be included in its local production cost. Compare that complete cost—including local extraction/processing, energy, equipment operation, maintenance/replacement, facility overhead, and applicable losses—with the landed cost of importing the finished product. Regional demand and inventory turnover also matter: Luna hydrolox can be locally produced from water-derived hydrogen and oxygen and consumed by nearby transports; faster turnover reduces cumulative boiloff exposure by reducing storage time, without changing the fuel's physical boiloff rate. Similarly, Luna methane can be manufactured through Sabatier using locally derived hydrogen and imported CO2, with the CO2 landed cost included. Material-level world-specific `pricing.lunar_production.available` and `facility_required` flags are not canonical. The existing calculator/spec reconciliation remains a scoped implementation draft; the old task is retired in favor of that draft. No code, spec, or material JSON was changed. See the market wiki's section on local production and regional supply chains.

- **Documentation/code cross-check:** `technical/system_commands.md` still describes Earth import transactions as posting at the 1320 USD/kg constant. Verify the actual command/service path and update that page to distinguish a deliberate bootstrap fallback from current dynamic route pricing. `MissionPlannerService` also uses the constant when no target location is available; verify that this is an intentional no-route fallback rather than the normal pricing path. Scenario/template pages such as `scenario_super_mars.md`, `atmospheric_harvesting.md`, and `celestial_systems.md` still use the constant as a fixed import baseline and should be reviewed for whether they are illustrative baselines or need dynamic landed-cost wording.
- **Procurement priority — candidate, not locked:** Grok proposed trying player buy-order supply first, then offering player missions, then considering local production, followed by peer/Earth imports using landed cost, availability, and delivery time. Validate this sequence against the AI Manager's survival mandate, stockpile urgency, communications delay, player availability, liquid GCC, and the real cost of local production. Do not treat the proposal as implemented or owner-locked until reviewed.

## 7. Settlement bootstrap, GCC funding, and player market opportunities

**Established direction:** The initial NPC settlement must bootstrap and operate before players can use it. It needs baseline local production and maintenance capacity; player participation is an additional economic opportunity, not a prerequisite for settlement survival. Authorized Virtual Ledger funding may support initial bootstrap imports, but that is distinct from ordinary GCC available for ongoing market purchases and player payouts.

**Established direction:** NPC buy orders and player missions/contracts must be funded. A settlement cannot post a buy order unless it can pay for the purchase, and cannot offer a mission unless it can fund the promised payout. The settlement needs ongoing GCC inflows from economic activity to support imports, operations, and player purchases. Debt and financial condition influence discretionary expansion and services, while essential survival and maintenance remain protected.

**Established direction:** Local production capability, strategic reserves, other NPC suppliers, and imports provide alternatives to unreasonable player prices. NPCs retain their baseline production capacity after player arrival and may redirect it when player supply is attractive; they can resume production or use another fallback if player supply becomes too expensive, unavailable, or unreliable. Genuine emergencies may justify higher prices when alternatives cannot meet critical needs in time.

**Review needed:**
- Define the Virtual Ledger bootstrap authority, eligible import costs, limits, accounting treatment, and transition from bootstrap funding to ordinary settlement finances.
- Establish the GCC funding and accounting model: sources of settlement income, operating expenses, import payments, reserves, player payouts, and debt/credit obligations.
- Define the affordability check and reservation of funds for buy orders, missions, contracts, and other payable commitments; ensure funds cannot be promised more than once.
- Determine how local production capacity is represented and compared with player supply, including inputs, equipment availability, maintenance, throughput, production time, and opportunity cost.
- Determine reserve targets and how consumption, resupply delay, uncertainty, and criticality affect them.
- Define when NPCs may use emergency purchasing and how emergency prices/shortages affect subsequent production, reserves, and supplier planning. Reconcile the emergency override with the AstroLift structural-enforcement assumption that buyers can wait for the next shipment; waiting may not be viable for a time-critical need.
- Determine how debt, available GCC, recurring income, repayment obligations, and operating costs influence discretionary expansion and services without compromising essential operations.
- Keep the 80/90 EAP bands, procurement ordering, reserve formulas, emergency price rules, and debt thresholds as options until separately decided. Do not convert illustrative mechanisms into fixed rules.

**Current funding/code observations:** `GuaranteedMarketSale` checks the settlement account balance for its guaranteed-purchase path, but this is not a general reservation/funding system for market commitments. The inspected NPC/colony overdraft permission has no explicit credit limit in `Financial::Account#can_overdraft?`. `MissionContractService` can create reward-bearing contracts without verifying settlement affordability, while `RewardService` currently routes payouts through a system reward account rather than a settlement-specific mission budget. `Financial::VirtualLedgerService` records ledger entries; it does not itself implement the complete payment policy or execute physical inventory transfers. These are partial foundations, not proof that the intended funding safeguards are in place.

**Scope note:** These are connected design and implementation questions for the settlement economy and AI Manager, not independent market, mission, treasury, or expansion features. No implementation sequence or exact financial formula is selected here.

## 8. AI Manager task execution and autonomous settlement operation

**Established direction:** The initial settlement must be able to operate its essential facilities, maintain assets, produce locally available goods, and establish its bootstrap economy before players arrive. AI Manager task execution therefore needs to produce real, verifiable state changes; logging that an action happened is not equivalent to executing it.

**Observed code gaps:** The inspected `AIManager::TaskExecutionEngineV2` contains placeholder handlers that log and return success without performing the represented operation:
- `construct_structure` does not construct a structure.
- `transfer_resource` does not move inventory.
- `manufacture` does not produce goods.
- `check_unit_state` does not check the unit state.
- Unknown actions may be skipped while returning success, and some handlers also return success when the settlement is missing.

**Additional source check (2026-12-24, GalaxyGame `develop`; read-only, no tests or runtime execution):**
- The checked-in V2 arrival-task examples use `add_to_inventory`, `set_status_flag`, and `gate_open`, none of which appears in the inspected `execute_effect` dispatcher. The bounded unknown-action correction should expose these as unsupported failures; it must not add those handlers or claim the task examples are executable.
- `plan_tasks` reads inline `phases` and stores phase metadata; it does not resolve a profile's `mission_plan_ref`, separate phase documents, or phase task references. The checked-in `precursor_mission_profile_v1.json` uses inline phases and places some `task_ref` values directly on profile phase entries. Separately, `luna_mission.rake` contains a V2 path for `mission_plan_ref` → plan `phase_id` / `reference_file` → phase task references, including a `tasks_v2/` prefix and `_v2.json` filename convention. These are distinct observed shapes, not proof of one settled EngineV2 input contract.
- The EngineV2 `load_phase_tasks` helper remains disconnected, uses a hardcoded Luna-specific legacy `MISSIONS_PATH` location, and silently returns an empty list when the phase file is missing. `load_task_library` reads the separate `TASKS_V2_PATH`; mission-specific definitions are located under `MISSIONS_V2_TASKS_PATH`. Keep those data roles distinct.
- `parameterize_task` currently substitutes `$target_body` only one level inside `steps`. The checked-in V2 task examples contain no such placeholder; a recursive parameterization change should be made only if the selected local mission data demonstrates an actual use.
- The focused `task_execution_engine_v2_spec.rb` currently covers resource-import and bus-registration paths, but does not directly cover unknown-action rejection, aggregate task results, nested parameter substitution, phase/task loading, or the public `settle` workflow. The separate `luna_settlement_integration_spec.rb` asserts the inline Luna profile's `plan_tasks` phase keys, but does not prove that those phase metadata records execute as task definitions or that `settle` completes a mission.

**Review needed:**
- Trace the actual task definitions and execution path used for settlement bootstrap; identify which actions are real, which are placeholders, and which are not wired to `missions_v2/tasks`.
- Ensure a task reports success only after its required state change or validation has actually occurred. Missing settlements, unsupported actions, insufficient inputs, unavailable equipment, and failed transfers must produce meaningful failure or blocked outcomes.
- Verify that construction, inventory transfer, manufacturing, maintenance, and state-check operations update the authoritative game state and preserve their resource, capacity, and funding constraints.
- Determine the smallest end-to-end bootstrap scenario that demonstrates essential facilities operating before players arrive; do not treat a logging-only task run as evidence of autonomous operation.

This is a critical implementation gap for the intended pre-player settlement, but it is not an instruction to implement or test the work tonight. Keep the broader task-execution architecture and exact action contracts open until the current task definitions and code paths are reconciled.

## 9. Luna precursor, fuel production, and cislunar logistics reconciliation

**Owner-confirmed direction (2026-12-04):** Robotic precursor missions prepare Luna for the first crew. Initial N₂ and CH₄ are imported from Earth. PSR ice mining begins with the first human mission, which initiates the water-to-H₂/O₂ production pathway. HLT Mk2 later harvests Venus CO₂ and some supplemental N₂ for lunar methane synthesis; HLT Mk3 later harvests Titan hydrocarbons and N₂. Hydrolox and mass-driver infrastructure support Luna-built material transport toward L1. The orbital milestone order is L1 Depot, an identical near-LEO Depot, then L1 shipyards. Workstreams are concurrent where dependencies permit.

**Verified documentation/data conflicts requiring reconciliation:**
- `docs/mission_profiles/LUNA_BASE_ESTABLISHMENT.md` still contains older Tier/import assumptions that put PSR mining later and Venus/Titan deliveries into early Luna supply.
- `galaxy_game/data/json-data/missions_v2/profiles/precursor_mission_profile_v1.json` still describes a concurrent Venus harvesting launch and makes the Venus arrival a habitat-pressurization gate.
- `galaxy_game/data/json-data/missions_v2/tasks/task_venus_harvest_arrival_v2.json` and `task_titan_harvest_arrival_v2.json` contain early payload assumptions that must be reassessed against Mk2/Mk3 timing and the revised supply plan.
- `galaxy_game/lib/tasks/lunar_precursor_mission_validation.rake` still groups Titan/Venus deliveries before Luna ISRU and L1/LEO supply validation. Its sequence and assumptions need review; do not treat its current order as authoritative mission design.
- The existing `luna_mission.rake` uses manifest `required_hardware` and `consumables` to seed inventory. Preserve this evidence when reviewing equipment provisioning rather than inventing a new manifest resources section.
- Older ISRU Rake files contain duplicated/stubbed production logic and hardcoded yields. Inventory and classify them before reusing them as validation evidence.
- Current code has more than the August 2026 baseline described in older summaries, but the paths are not yet one coherent production loop. LunaOperationsSimulationService#calculate_blueprint_production contains fixed TEU/PVE cycle assumptions and a hydrogen-output calculation based on H2O inventory; the inspected path does not visibly consume that H2O as a feedstock. It also models a scalar Mixed Volatiles output.
- AIManager::ISRUEvaluator reads deployed processing units, operational JSON, geosphere stored_volatiles, atmosphere gases, and power availability to estimate production rates. Its methane_capable? check looks for an atmospheric-processing unit with CH4 in output_resources; it does not itself verify the intended Sabatier reaction using Venus-delivered CO2 plus PSR-derived H2.
- The older asset audit identifies TEU Mk1 and PVE Mk1 as regolith/volatile-processing assets, not proof of a dedicated PSR ice-mining system. The PSR miner, extraction-to-water handling, site-to-base transfer, purification, and first-crew operating setup must be identified separately.
- ISRUEvaluator's class comments describe PVE as operating standalone on raw_regolith, while its pve_capable? helper checks whether the first operational-data input is processed_regolith. Reconcile the actual blueprint, operational-data input, service assumptions, and production behavior before mapping PVE into a mission manifest.
- Manufacturing::MaterialProcessingService#complete_job can resolve zero-amount outputs from stored_volatiles and add H2O or individual non-water volatile items. The inspected method does not decrement the underlying Geosphere stored_volatiles reservoir, so resource conservation and double-extraction behavior need verification.
- No end-to-end path has yet been verified from PSR ice mining through water extraction/processing, electrolysis, cryogenic H2/O2 storage, hydrolox production, and lunar transport refueling. Do not equate a capability estimate or a Rake success message with an operational production loop.
- The existing Rake entry points have different scopes and should not be treated as interchangeable: luna_mission:execute runs the V2 task engine; luna:simulate_operations advances the separate daily operations service; lunar_base:pipeline reads an older manifest/profile path; infrastructure:cislunar_setup provisions organizations/accounts and records a contract but does not construct depots; structures:validate_assembly uses mocked lookup data and does not prove real depot assembly.
- Source check (2026-12-11, commit `59f2aeac7d4431576ede43044fea31dc72c5260c`): `luna_mission.rake` builds a phase index from the selected profile/mission plan, but then iterates a hardcoded legacy `execution_order` (`power_comms`, `isru_deployment`, `gas_processing`, `robot_logistics`). The current combined precursor plan's newer phase IDs therefore are not selected by that loop. Treat this as a defect in the legacy harness, not a reason to restore the old combined plan or add a Rake-owned topological scheduler. The active mission direction requires the Rake to exercise EngineV2's public mission-execution interface; loader and current mission-data reconciliation come first.
- The old lunar_base:pipeline and newer luna_mission:execute use different mission-data locations and execution engines. Confirm the intended active path before extending either one.
- The Rake inventory should also include lunar_base:pipeline, luna:simulate_operations, infrastructure:cislunar_setup, and structures:validate_assembly alongside the existing precursor/ISRU scripts. Their outputs and stubbing boundaries must be classified before they are selected for integrated mission validation.

**Review questions (no quantities or vehicle specifications are selected here):**
1. Which precursor deliveries prepare power, storage, landing access, comms, construction, and the first crew's PSR mining operation?
2. Which mining, water-processing, electrolysis, gas-conditioning, liquefaction, cryogenic storage, and transfer components must arrive from Earth, and which structures/components can be manufactured from lunar materials?
3. What production and reserve capacities are required for crew support, hydrolox transport, and later methane synthesis?
4. How do mass drivers and hydrolox-powered lunar transports divide the surface-to-L1 logistics work, and what receiving/handling capability is required at L1?
5. Which existing Rake tasks are reliable integrated tests, which are component-level checks, and which contain stubs or stale hardcoded mission order?
6. How should the second depot reproduce the L1 Depot design near LEO, and what additional capabilities gate L1 shipyard construction?

Do not edit application JSON, blueprints, operational data, or Rake implementation as part of this documentation reconciliation. Record verified code behavior separately from intended design, and keep unresolved quantities, yields, and engineering choices open until supported by the relevant data and code.

## Related canonical pages

- [StarSim architecture](design/starsim_and_protection_classes.md)
- [System Blueprints & Procedural Generation](astronomy/system_blueprints.md)
- [Astronomy Shared Services](astronomy/shared_services_integration_boundaries.md)
- [Player View Architecture](ui/02_player_view_architecture.md)
- [Game Time and Simulation Loop](engineering/game_time_and_simulation_loop.md)
- [Portals & AWS](technical/portals_and_aws.md)
- [Status and Gaps](status_and_gaps.md)


## Sol buildout and large-craft planning — remaining engineering questions (2026-12-04)

The owner-confirmed strategic direction is documented in the AI Manager, pre-player logistics, propulsion, Mars, and Venus pages. The following details remain open and should be resolved through capability-definition and engineering review rather than assumed in roadmap drafts:

- **HLT Mk2 / Venus:** Exact deployment date after Luna habitation and the start of PSR mining remains OPEN. The intended capability target is for Venus CO₂ supply and Sabatier production to become available before or during the L1 Depot construction period, supporting HLT refuelling as local methane becomes available; this is not a prerequisite for starting the L1 Depot or the later identical near-LEO Depot. Hydrolox transports and mass drivers support lunar material exports while imported methane bridges HLT refuelling. Full-scale lunar methane production requires both Mk2 (Venus atmospheric mixture including CO₂) and PSR-derived H₂ for the Sabatier reaction. HLT Mk2 is not an early precursor or Mk1 role.
- **Lunar methane and depot economics:** Required production ramp, HLT refuelling demand, storage/transfer losses, depot inventory, and the cost reduction versus Earth-exported methane and other imports.
- **HLT Mk3 / Titan:** Deployment window, remote-harvester architecture, number of harvesters, throughput, N₂/hydrocarbon composition and processing, delivery routes, and demand model for Luna, L1 shipyards, and new ships.
- **Earth-export fallback:** How procurement and landed transport costs are represented when local/remote supply leaves a deficit; imports remain available rather than automatically blocking development.
- **Cyclers:** Route/trajectory, duration, docking and temporary staging requirements for early footholds (including Phobos/Deimos mining setup). Cyclers are reusable transport and are not permanent stations.
- **Tugs:** Maximum asteroid size/mass and relocation envelope; which smaller belt bodies are practical; distinguish tug asteroid relocation from Phobos/Deimos movement.
- **Atlas:** Vehicle architecture, propulsion, target interface, achievable body-mass range, power/reaction-mass/thermal requirements, construction and operating costs, and feasibility/timing for Phobos and Deimos. Atlas remains under design; prior target-installed propulsion is an exploratory concept, not a finalized specification.
- **Mars options:** Feasibility and relative costs of in-place moon development, tug-delivered asteroid conversion, imported facilities, and eventual Atlas-scale work.
- **Venus options:** Compare imported stations, tug-delivered asteroid conversion, and a cycler as a temporary foothold for CNT production and station construction. Validate extractable feedstocks, CNT yields, complete station BOM coverage, and the limits of local manufacture.
- **AI Manager option scoring:** Define reusable capability/strategy interfaces and evaluation inputs (resources, environment, infrastructure, logistics, economics, risks, and goals). Sol should supply test cases, not a bespoke script for every procedural or hybrid system. No complete scoring framework is claimed implemented by this documentation.

These are review questions, not a new implementation task list. Do not invent numerical thresholds, fleet counts, deployment dates, or guaranteed economics.

## Engineering data review — computer, radiator, and material references (2026-12-05)

The recent Claude session produced proposed advanced-computer operational-data corrections and preliminary radiator sizing. These are **draft findings**, not approved data or specifications. The working JSON files have not yet been reconciled against the current local source files and adopted templates.

- The proposed advanced-computer correction treats electrical power draw as heat generation (35 kW active), and proposes revised mass, volume, and hash-rate values based on a terrestrial mining-hardware reference. Validate the source inputs, calculations, field names, and current template before accepting any values.
- The earlier source data reportedly listed 35 kW electrical draw but only 12 kW heat generation. This discrepancy needs correction or explanation; do not treat either value as approved solely from the transcript.
- The Mk1 fit excludes the optional EVE-inspired coprocessor modification. Do not include its proposed power/heat values in the Mk1 radiator load. The broader terminology and role of rigs versus mounting frames is covered by the engineering data review and related task drafts; the wormhole-anchor item remains unreviewed.
- Radiator sizing estimates are preliminary calculations from reported thermal assumptions and a cited surface-performance estimate. They are not a selected radiator specification. Confirm the actual heat load, radiator operating temperature, emissivity/area assumptions, mass basis, and operational-data conventions before adopting a design.
- The advanced-computer blueprint may reference `gold_wire`, `circuit_boards`, and `assembly_hardware`. Their existence and definitions have not yet been verified. This is a follow-up check for the later blueprint/material review, **not a blocker for the current draft planning work**. Do not create substitute materials or change IDs merely to satisfy the proposed draft.
- Keep the distinction between reported source-file contents, Claude's proposed corrections, owner-approved design intent, and values verified against the current code/data. No implementation or JSON update is authorized by this review entry.

The detailed inspection and approval steps belong in the corresponding draft tasks in `agent-tasks`; this entry records only the cross-cutting open questions and prevents preliminary values from being mistaken for approved specifications.



## 10. Survey discovery and legacy resource-deposit spawning

**Owner-confirmed intent (2026-12-07):** Survey operations reveal or refine knowledge about resources that already exist in the modeled physical world. A survey does not create physical resources. Lazy creation of a ResourceDeposit/discovery record is acceptable only when it deterministically materializes a portion of an already-defined hidden geological inventory; it must not randomly mint deposits or alter the physical resource total.

**Observed prior work and source:**
- GalaxyGame source contains the ResourceDeposit model, migration, factory, and model spec. The model spec constructs an unsaved instance and tests validations only; the factory's persistence hook deliberately raises unless a DepositSpawner creates the record.
- The migration enforces location-column exclusivity but does not provide a unique body/site/material key. The model has no idempotent materialization behavior.
- Repository source search at main snapshot `2d057a6c8d31c6f340d3a56730b78991aa708a8e` found no DepositSpawner, DepositSpawnerService, PlausibilityEngine, or production ResourceDeposit creation/caller path. The older architecture plan lists these as NEW/TODO.
- Geosphere stored_volatiles already represents compound/location reservoirs, but no connection from those reservoirs to spatial ResourceDeposit records was found. The existing Geosphere audit flags processing paths that read reservoir values without decrementing them.
- The May 2026 review-folder design records survey as the canonical MVP trigger and proposes lazy deposit-record creation. Other legacy examples use random cluster counts/amounts and describe survey as creating deposits; preserve useful geology/equipment constraints but do not adopt random physical resource creation.
- The 2026-08-02 data-driven celestial-body-generation task is marked completed but explicitly says its completion claims were false and it was reopened; see the existing body-generation review record (#7).

**Review needed:**
- Trace the current ResourceDeposit model and its consumers, plus any generated or stored geological inventory representation.
- Determine whether the hidden physical distribution is generated/persisted up front or deterministically materialized when a location is first characterized. In either case, repeated surveys must resolve to the same underlying physical inventory and must not duplicate or mint resources.
- Reconcile the old plausibility, equipment-gating, DepositSpawner, and trigger-integration tasks with the current survey wiki and active StarSim implementation.
- Keep observations, accepted discoveries, and physical inventory separate. Extraction alone changes the authoritative remaining inventory.

The durable design intent is settled; the exact implementation ownership and persistence/materialization boundary remain open. The related audit is grouped under the Astronomy and Survey Foundation drafts in the external agent-tasks repository. Do not duplicate that task list here.


## 11. TransitEngine spec failures — Dec 6 evidence reviewed (2026-12-11)

The September 29 TransitEngine refactor task has been retired and replaced by a focused draft in the external `agent-tasks` repository. The December 6 full-suite log is the latest full-suite baseline; no new full-suite run is requested.

The run completed **4,963 examples, 146 failures, and 53 pending** in 21 minutes 27 seconds. The six TransitEngine failures are:
- `spec/services/mission/transit_engine_spec.rb:66` — Earth→Venus transfer window: expected arrival 10 Jun 2030, got 15 Jan 2030.
- `spec/services/mission/transit_engine_spec.rb:84` — Earth→Mars transfer window: expected 259 transit days, got 0.
- `spec/services/mission/transit_engine_spec.rb:124` — scheduled departure: expected arrival 10 Jun 2030, got 15 Jan 2030.
- `spec/services/mission/transit_engine_spec.rb:148` — `has_arrived?` before arrival: expected false, got true.
- `spec/services/mission/transit_engine_spec.rb:164` — `days_remaining` before arrival: expected positive, got -100.
- `spec/services/mission/transit_engine_spec.rb:169` — `days_remaining` on arrival day: expected 0, got -146.

**Root cause identified in the current GitHub source snapshot:** `orbital_data` reads JSONB `orbital_elements` and normalizes key spelling with `transform_keys`, but the block returns downcased strings and never symbolizes them. The December 6 log shows populated string-keyed JSONB orbital data for Earth, Venus, and Mars, including numeric `semi_major_axis` values. Downstream helpers such as `orbit_radius_km` read symbol keys (for example `:semi_major_axis`), so those lookups resolve as nil/zero. When both orbital radii resolve to zero, `compute_transit_days_dynamic` delegates to `fallback_transit_days`, which returns zero for two present orbital hashes with zero radii. The zero-day result then propagates into arrival dates, `has_arrived?`, and `days_remaining`.

The fallback warnings printed later in the spec run belong to explicit fallback-characterization examples; they do not explain these six failures. The old September task's broad hardcoded-vs-dynamic diagnosis was incomplete.

**Adjacent contract checks in the focused draft:**
- The logged `orbital_elements` hashes include `semi_major_axis`, `eccentricity`, `inclination`, and `mean_anomaly`, but not `orbital_period_days`. The CelestialBody records do have a model-level `orbital_period` value, while the phase/synodic helpers expect `orbital_period_days` inside the orbital hash. Reconcile these through the existing canonical data source; do not add duplicate or invented orbital values.
- Verify the Hohmann transfer-time expression and units. The current method halves `r1 + r2` into `semi_major_sum` and then divides by `8μ`; compare that implementation carefully with its documented expression based on `(r1 + r2)^3 / (8μ)`. Do not accept or change transit durations until the derivation is verified.

**Version caveat:** the supplied log does not establish its Git commit/branch or Docker image identity. The key-type defect is directly visible in the current GitHub source snapshot and is consistent with the logged JSONB values and observed results, but the December 6 local source version must be correlated before implementation.

The focused draft `tasks/drafts/transit-engine-orbital-data/2026-12-11-MEDIUM-BUGFIX-TRANSIT-ENGINE-ORBITAL-DATA-CONTRACT.md` covers key normalization, orbital-period mapping, formula validation, and targeted regression tests. Preserve the topology guard and existing missing-data fallback. Do not alter expected durations by guesswork, edit star-system JSON, weaken topology checks, or rerun the full suite. No application code or specs were changed.

## 12. Asset Registry development-time boundary discrepancy — 2026-12-11

The completed B1/C1 Asset Registry work has a remaining source-level contract question. B1's architecture says Asset Registry/orchestration is development-time only, does not search the repository by asset_id, and must not introduce a Rails runtime dependency on docs/. Current source review found `galaxy_game/app/services/asset_registry.rb` under the Rails services tree; its default Visual Definition/Render Template paths use `Rails.root.join('docs', ...)`, and `resolve` calls `discover_from_filesystem`. `galaxy_game/app/services/catalog_service.rb#catalog_data` constructs an AssetRegistry and calls `resolve(asset_id)`. The AssetRegistry spec exists, but no tests or runtime route were executed in this review. This is a static contract discrepancy, not yet proof of a production failure. The D1 verification task is consolidated with the catalog identity and presentation prerequisites in `tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md`. Do not dispatch or independently re-review the old D1 file; it is retained under `tasks/review/superseded/` as historical evidence.

**Addendum 2026-12-30:** D1's static boundary discrepancy and required re-verification are included in the consolidated research plan. This does not establish a production failure or authorize a code correction.

## 13. Catalog I-beam detail-view integration gap — 2026-12-11

The old D2 task is not complete merely because B2/C2/C3 and a task labelled C4 are marked complete. Static inspection found `CatalogController#resolve_asset_id_for_blueprint` calls `AssetRegistry#find_asset_by_blueprint_id` only if that method exists; otherwise it falls back only for RH-400. The current `AssetRegistry` source does not define `find_asset_by_blueprint_id`. `CatalogController#show` sets `@catalog_contract` through this helper, and the view displays the B2 section only when that contract exists. Therefore the I-beam Component case appears not to reach the detail view through the generic path. The controller spec inspected contains RH-400 contract tests but no I-beam controller/view test.

C2's service-level work does record the Component rule (Blueprint + Visual only, no Operational Data), so this is specifically a controller/view integration gap, not proof that the data contract itself is absent. The C4 identifier is also ambiguous: a completed task named C4 is the I-beam component case, while the C4 synthesis report documents Visual Profile resolution; the component task's completion report remains a placeholder. No browser or spec execution occurred in this review. D2 is consolidated into `tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md`; its old task is archived under `tasks/review/superseded/`. Do not dispatch or independently re-review D2. The successor preserves the I-beam/C4 history and generic detail-view gap without claiming that implementation exists. No code, JSON, or blueprint changes were made.

## 14. Surface asset integration remains unimplemented — 2026-12-11

The B3 contract expects the surface renderer to consume pre-computed manifest entries keyed by unit identity, with transparent sprite paths and optional animation/damage metadata. Current `galaxy_game/app/assets/javascripts/surface_view.js` instead loads a fixed 16-image legacy `/assets/unit_sprites/sprite_NN.png` set, keeps `KNOWN_ASSETS` empty, reads `sprite_index` from the unit grid, and defaults `showUnits` to false. Its comments explicitly gate the legacy sprites as malformed/placeholder quality. This is not C5's B3 manifest integration. C5 remains deferred under `tasks/review/deferred-cleanup/`; D3 is also deferred because it depends on C5. Do not enable, re-crop, or treat the legacy sprites as production assets. No generated assets were changed.

**Addendum 2026-12-30:** The C5 implementation and dependent D3 verification work have now been consolidated into the deferred draft `tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-MEDIUM-FEATURE-SURFACE-MANIFEST-ASSET-INTEGRATION-AND-VERIFICATION.md`, preserving their two-phase order and acceptance criteria. The original C5/D3 files remain under `tasks/review/deferred-cleanup/` as historical evidence. This is a tracking reconciliation only; no renderer, manifest, sprite, or other application/asset file was changed, and the draft is not authorized for dispatch.

**Addendum 2026-12-30:** The original C5 and D3 task records have now been moved from `tasks/review/deferred-cleanup/` to `tasks/review/superseded/` because the consolidated Surface manifest task preserves their ordered implementation and verification work. Do not re-review or dispatch the old records. This is archival housekeeping only; C5 remains unimplemented and the successor draft remains deferred.

## 15. Catalog image path containment — security follow-up remains open (2026-12-11)

The current detail-image path is `admin_catalog_image_path` → `GET /admin/catalog/image/*path` → `Admin::CatalogController#catalog_image`, not the old C3b task's assumed `/api/assets/*path`. The controller still builds `JSON_DATA.join(params[:path])` and uses `file_path.to_s.start_with?(catalog_dir.to_s)` before `File.exist?`/`send_file`; this is a lexical prefix check, not canonical real-path containment. The retained security drafts identify traversal and sibling-prefix bypasses, with separate core realpath, symlink, and HTTP-verification work: `review/old-drafts/2026-10-17-HIGH-BUG-FIX-CATALOG-IMAGE-CONTAINMENT-A-CORE-REALPATH.md`, `...-B-SYMLINK-CASES.md`, and `...-C-HTTP-VERIFICATION.md`. The old C3b task's combined image-URL scope is stale and is archived under `tasks/review/superseded/`; do not dispatch it. The three containment items still require individual review before any promotion or dispatch. `ApplicationController` currently contains no authentication callback, but actual `/admin` HTTP authentication must be verified in a controlled environment before making an exposure claim or probing bypasses. No code was changed.

**Addendum 2026-12-30:** The October A/B/C task files have since been superseded by the current-path drafts under `tasks/backlog/drafts/visual-asset-generation-and-presentation/catalog-image-containment/`: A `2026-12-11-HIGH-SECURITY-CATALOG-IMAGE-REALPATH-CONTAINMENT.md`, B `2026-12-11-HIGH-TEST-CATALOG-IMAGE-SYMLINK-CONTAINMENT.md`, and C `2026-12-11-HIGH-VERIFY-CATALOG-IMAGE-HTTP-BOUNDARY.md`. Their sequence and boundaries are documented in that folder's README. All three remain draft-only and deferred behind current Rake execution and JSON/data-contract priorities; A must precede B/C, and C retains its authentication-first stop condition. The October files remain in `tasks/review/superseded/` as historical evidence. This addendum corrects the stale paths and disposition only; it does not authorize dispatch or HTTP probing.

## 16. Catalog index image resolution remains blocked — 2026-12-11

Current `admin/catalog/index.html.erb` renders `/images/#{entry[:thumbnail_path]}` only when `entry[:has_image]` is true. `CatalogService#build_entry` derives that thumbnail by replacing `.json` with `.png` in the blueprint-relative path, and `image_exists?` checks the corresponding path under `JSON_DATA/images`. This is not B2 catalog_render resolution; absent derived files produce placeholders, and present files are not proven to be canonical catalog renders.

The 2026-10-15 Phase 1 synthesis for the index-image task stopped correctly. Its blockers remain: (1) deterministic blueprint-to-asset identity mapping is missing (`find_asset_by_blueprint_id` is referenced but absent), (2) no approved runtime metadata source/bridge is established, (3) no deterministic primary catalog-render selection rule exists for multiple candidates, and (4) catalog-image serving containment remains unresolved. Do not proceed to Phase 2, use `files.first`, infer IDs from filenames, or hardcode RH-400. The prior index-image task is consolidated into `tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md` as a prerequisite/action-plan record; its old file is archived under `tasks/review/superseded/`. The separate catalog image-serving A/B/C security sequence remains separate. No code or asset files were changed.

## 17. Blueprint-to-AssetRegistry identity contract remains unresolved — 2026-12-11

B2 distinguishes blueprint_id (canonical game-data identity) from AssetRegistry asset_id (canonical visual identity). Current Admin::CatalogController reads blueprint_data['id'] or ['blueprint_id'] and calls AssetRegistry#find_asset_by_blueprint_id only if it exists; the current AssetRegistry source does not define that method. AssetRegistry#resolve accepts asset_id, and the controller's only fallback is an RH-400-specific constant. No general deterministic mapping contract is implemented or approved.

The 2026-10-16 architecture research task is consolidated into `tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-HIGH-RESEARCH-CATALOG-IDENTITY-AND-REPRESENTATION-CONTRACTS.md` and archived under `tasks/review/superseded/`. Do not independently re-review or dispatch the old file. The successor preserves the requirements for authoritative identity source, mapping ownership/storage, uniqueness/cardinality, and missing/ambiguous behavior. Do not infer IDs from filenames, normalize strings, fuzzy-match, select the first registry entry, or hardcode RH-400 as the general rule. This is an owner-approved architecture decision, not implementation authorization.

## 18. Legacy terrain-quality investigation — deferred for Map Studio capability definition (2026-12-11)

The 2026-04-17 task in review/design spans Earth GeoTIFF source/render quality and exoplanet terrain-generation/learned-pattern quality. Current wiki intent separates Map Studio (initial terrain/geographic preparation and generation), TerraSim (environmental simulation/projection), and Celestial Body View (inspection/presentation). The current UI-state page already records a coarse/blurry Earth map and says to inspect source data, generated derivatives, processing, and map delivery separately. The task's proposed docs/testing/terrain_quality_audit.md is absent. Move the old task to review/deferred-cleanup; do not treat it as a UI implementation task or create a duplicate visual-asset draft. Revisit after Map Studio/terrain-generation capability definition, with separate evidence for input quality, generator/provenance, processing/resolution, and display delivery. No code or data changed.

## 19. Emergency player mission design — valid future feature, deferred (2026-12-11)

The July 5 research task concerns the player-facing mission offer in Step 2 of the existing AI Manager escalation ladder. The current wiki already places the offer after a destination buy order expires and before direct market scanning. Current EmergencyMissionService call sites exist in OperationalManager and EscalationService, but source remains placeholder-level: procurement failure always returns true, Earth Anchor prices and quantities are hardcoded, reward uses both a 1.5 factor and a 2.0 multiplier, mission creation returns an in-memory hash, and broadcast is log-only. No player acceptance/rejection or GCC payout path is present in this service. The old task is a post-entry gameplay design candidate, not an MVP blocker; preserve it under tasks/review/deferred-cleanup/ until player mission/economy work is prioritized. Do not treat code constants as approved reward rules or create a new player mission type by assumption. No code changed.

## 20. Spin-Gravity Core detailed design — defer old August proposal (2026-12-11)

The current wiki retains the planned underground two-pod Spin-Gravity Core Mk I concept (0.38 g to 1.0 g, crew conditioning/sleep-cycle support), but the August 1 task's exact RPM/ramp rates, weekly exposure/health effects, mandatory settlement/specialist gates, excavation/anchor/bearing specs, emergency braking, power allocation, cost/build time, and Mk II/Mk III scaling are not established current decisions. It contains an internal power mismatch (250 kW blueprint figure versus 180–220 kW sustained allocation), and its Phase 3 label is not a current task sequence. The detailed design task is preserved under tasks/review/deferred-cleanup/ pending reconciliation with current blueprint/operational-data and the active power-budget work. No local JSON or blueprints were changed.

## 21. Low-gravity slag storage — open future small-body design question (2026-12-11)

The current orbital-body conversion wiki records two exploratory reaction-mass preparation paths (tug-only processing or cycler-first staged equipment/stockpile) but no storage mechanism for slag inside a hollowed low-gravity cavity. Containment, retrieval/loading, and temporary staging versus permanent depot storage remain undecided. The August 16 task's wall-bundle and loose-floating options were brainstorms, not decisions. Narrow the scope to suitable small asteroids within the Tug's actual capability; do not imply Tug Mk1 can move Phobos/Deimos (Atlas is the large-body option). This design question is deferred and does not block unrelated buildouts; any placeholder in a future small-body task must be labelled unresolved. No implementation or data change is authorized.

## 22. Mars MOXIE-analog atmospheric processing — design intent migrated (2026-12-11)

The August 21 user design note is now represented in docs/wiki/engineering/mars_settlement_development_path.md. Mars is planned to use standard on-site atmospheric processing: compress Mars air, separate multiple outputs, produce O2 from CO2 via a MOXIE component, and capture N2/trace gases from the same intake for buffer gas. Normal production is continuous/on-site, not a Luna-style harvester-and-transport loop. Shortfalls from leaks, damage, or population growth should trigger local repair/capacity expansion or a temporary top-off; the AI Manager's escalation remains body-aware. Exact unit name, throughput, power, storage arrangement, and expansion mechanism remain OPEN. The existing Argon-as-human-buffer substitute rule is complementary; Argon does not replace agricultural N2. No blueprint, operational data, or code was changed.


## 23. Game-time progression and 24-hour operational accounting — future design review (2026-12-11)

**Owner clarification:** Use one 24-hour *game-time day* as the intended accounting window for reconciling long-running operations such as GCC mining output, battery charge/discharge, and robot activity. This means 24 hours of simulated game time, not one real-world hour and not a wall-clock operating cycle. Operational results should reconcile across the same game-day window even if the simulation advances through many smaller ticks.

**Still unresolved:** The game tick duration and game-time-to-real-time/processing relationship are not decided. A tick might represent a minute, an hour, or another interval; do not infer or hard-code one from the 24-hour accounting convention. Real-world elapsed time should not become the basis for mining output, battery behavior, robot usage, or other simulation outcomes unless the owner explicitly chooses a real-time mechanic.

**Review timing and scope:** Revisit this cross-cutting design question with Claude as the project approaches integrated Rake and game-loop testing, when the actual advancement/caller path can be evaluated. This is future simulation-time design work, **not a numbered phase task and not an HLT Prototype phase deliverable**. Do not create a duplicate implementation task or block current backend-readiness planning on choosing the tick now. The HLT backend-readiness notes may use the 24-hour game-day accounting target while keeping tick duration and real-time conversion open.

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
### 2026-12-24 — Demonstrator Rake mission-plan task: Perplexity first review

**Source**: Perplexity first independent draft-task review of `tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md` (2026-12-24). Disposition: **REVISE**. This is a task-specification review only; Perplexity did not inspect application code, the local gitignored mission JSON, or the current `SESSION_GUIDANCE.md`. The creator-reported code claims remain unverified by this review.

**Required before the draft is sent for another review**:
1. Make preflight atomic: list every detected gap and exit non-zero without running any task if any gap exists. Run tasks only for a gap-free plan, then stop at the first runtime failure.
2. Define a non-brittle way to determine engine-supported effect actions, the exact input expected by `execute_task`, and whether the Rake can pass a loaded task without changing the engine. If the engine exposes no supported-action contract or cannot accept the Rake-loaded task, stop and escalate; do not hard-code an action list or expand scope into engine changes.
3. Resolve the one-file scope conflict with the required `docs/changes/` summary and index update: either explicitly permit and stage the documentation files, or mark documentation N/A with a reason.
4. Define the Luna record identifier field, the exact seed command from `SESSION_GUIDANCE.md`, and safe re-run/reset behavior to prevent duplicate records.
5. Name the evidence artifact under `projects/galaxyGame/summaries/` and require it to contain the complete command output, captured exit code, Step 0 Git evidence, branch, and base commit. Clarify which acceptance criteria a preflight-failure run can demonstrate and whether a no-effects task is a gap or warning.
6. Restore the current template's full Step 0, pre-commit checks, dispatch preamble, and confirm the Completion Report section against the complete current template. Run the placeholder grep mechanically. Give `git push` an explicit branch.
7. Replace the non-existent “Blocks: engine gap fixes” dependency with `none` or an informational follow-up statement. Add a stop condition for missing or mismatched local mission JSON.

**Human decisions / inputs still needed**:
- Perplexity recommends that any preflight gap prevents all task execution; no partial run.
- Decide whether the dated `docs/changes/` summary is in scope or explicitly N/A.
- Supply the current `SESSION_GUIDANCE.md` and package commit/hash for the next independent review, so the seed and Docker instructions and review-package version can be checked.

**Boundary**: Keep the task in `tasks/backlog/drafts/03-hlt-prototype-launch/` with `status: draft`. Do not promote, dispatch, or treat reviewer GO as overriding template conformance. A Git-aware final check must separately verify the creator-reported code claims in the task. No application code, mission data, wiki, or task-file edits are authorized by this review record.

**Status**: OPEN — draft requires revision and another review; no implementation dispatch.

**Addendum 2026-12-24 — Draft revised by ChatGPT for Gemini re-check**

The exact draft remains in `tasks/backlog/drafts/03-hlt-prototype-launch/` with `status: draft`. Revised in place; no promotion, dispatch, application-code, mission-data, or wiki changes were made.

- Preflight is now atomic: report the complete gap list and execute zero mission tasks if any gap exists; runtime execution stops at the first failure.
- Supported actions must come from an engine-exposed programmatic contract. No hard-coded duplicate list or source parsing; absent contract is a stop condition.
- The draft requires inspection of the engine constructor, public settlement reader, `execute_task` signature/input/return contract; it stops if the loaded task cannot be executed without engine changes.
- The target-body value is specified as the persisted Luna primary key (`luna.id`), subject to confirmation against the engine contract.
- Luna/settlement setup must be idempotent. The current `SESSION_GUIDANCE.md` (GitHub file SHA `f996c192018ba77b37767cdf8b9e64f46df15ff9`) specifies direct `docker exec`, not `docker compose exec`, and does not document a seed/reset command. The draft therefore prohibits guessing or running seed/reset commands and requires escalation if baseline records are missing.
- The evidence artifact is named `projects/galaxyGame/summaries/2026-12-24-EVIDENCE-DEMONSTRATOR-RAKE-MISSION-PLAN.md`; it must include full output, exit code, Step 0 evidence, branch/base SHA, and verification limits.
- A no-effects task is a warning/no-op, not automatically a preflight gap. Runtime failure and preflight-gap acceptance evidence are distinguished.
- The existing HLT Prototype phase README was checked. The task now requires the mission plan to respect the finite bootstrap / AI Manager takeover boundary; if its tasks cross that boundary, execution stops for an owner decision.
- The current template's dispatch preamble and canonical dispatch block, pre-commit check, explicit push branch, and Completion Report are present. The dispatch block was mechanically compared with the current root template and matched after the documented project substitutions.
- Documentation scope now explicitly permits the dated `docs/changes/` summary and its index. A separate conflict remains: the root task template asks for a link from `docs/wiki/README.md`, while the GalaxyGame wiki standard says there must be no links out of `docs/wiki/`. The revised task leaves that file read-only and requests an owner decision rather than violating either instruction.
- Dependencies now say `Blocks: none`; missing/mismatched local JSON is an explicit stop condition.

**Still open for Gemini / owner**: assess the remaining wiki-index policy conflict and any other issues in the revised task. The task's creator-reported code findings have not been Git-aware verified. Perplexity's original REVISE remains the recorded independent disposition until Gemini completes its own review.

**Revision commit**: agent-tasks `969a8558e43b7f783bda8c25ed117669b118afd8` (latest task revision at time of this addendum).


### 2026-12-24 — Demonstrator Rake mission-plan task: Gemini second review and integrity repair

**Source**: Gemini independent task-specification review of `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md` after the Perplexity REVISE round. Gemini disposition: **REVISE**. Gemini found the substantive technical/procedural corrections satisfactory on paper, but identified two mandatory document-integrity defects: duplicated task content and a truncated Step 3 bullet. Gemini did not perform Git, codebase, or runtime verification.

**Independent Git-aware inspection and repair**:
- Inspected the current tracked draft in `agent-tasks`. The file contained a malformed 289-line leading fragment ending mid-bullet, immediately followed by the full task body; the second body's opening YAML delimiter had been absorbed into that truncated bullet. This was not a clean pair of two complete copies.
- Retained the complete task body, restored the opening YAML frontmatter delimiter, removed the malformed leading fragment, and restored the Step 3 bullet as: `- Unresolved or malformed placeholders in fields used by the task execution path`.
- Mechanical integrity checks after repair: exactly one YAML frontmatter/status marker, exactly one Agent Dispatch Interface heading, and the restored Step 3 bullet present. The file remains in `tasks/backlog/drafts/03-hlt-prototype-launch/` with `status: draft`.
- No application code, mission data, wiki content, task promotion, or implementation dispatch was changed.

**Repair commit**: `4027868c9ce687c98c2df0f1298d1a4122805982`.

**Remaining review path**: Human review of the repaired draft, then the normal Git-aware final verification of the reported engine/API and repository claims. The wiki-index policy conflict remains isolated as an owner decision; the HLT bootstrap-to-AI-Manager boundary remains an explicit stop/escalation check. Gemini's informational note about later engine verification is not a new scope request.

**Status**: OPEN — integrity repair complete; do not promote or dispatch until the human review and required Git-aware verification gates are satisfied.

### 2026-12-24 — Demonstrator Rake mission-plan task: Perplexity Round 2 REVISE and document repair

**Review disposition:** Perplexity returned **REVISE** on the updated draft `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md`. This is the second Perplexity review in the continuing alternating Perplexity/Gemini draft-review cycle. The task remains in `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/` with YAML `status: draft`; no promotion or implementation dispatch is authorized.

**Perplexity's findings:** the dispatch preamble's literal template placeholders had been replaced by filled project values, Step 3's preflight list was truncated/misnumbered, and Implementation Step 0 was absent. It also identified unclear setup/engine/preflight ordering, a Docker `-it` TTY hazard and missing output capture, inconsistent GalaxyGame documentation commit paths, ambiguous phase-boundary ownership/reporting, and a rerun-safety criterion that could not be demonstrated under the original one-run restriction. Perplexity could not inspect repository content or `SESSION_GUIDANCE.md`/`DOCKER_COMMAND_GUIDE.md`; its source/runtime claims remain unverified until a later Git-aware stage.

**ChatGPT's in-place corrections:**
- Restored the dispatch preamble verbatim from the current root `TASK_TEMPLATE.md`, retaining literal `[project_name]`, `[project]`, `[BACKLOG_FOLDER]`, and `[FILENAME]` tokens. Filled values remain only in the dispatch code block.
- Rebuilt Step 3 with a complete consolidated gap list, ordered inventory requirement, and explicit zero-mission-task-effects/non-zero-exit behavior.
- Restored an Implementation Step 0 lifecycle checkpoint without authorizing a move during draft review; the task stays in drafts until final-checker promotion and human dispatch.
- Reordered execution prerequisites: establish/reuse Luna and settlement, construct the engine, then complete mission-data, boundary, settlement, supported-action, and `execute_task` preflight before any task effects.
- Made the bootstrap/AI Manager boundary an agent-level review performed before execution. A crossing is recorded as a preflight gap with the complete inventory, non-zero exit, zero mission-task effects, and an owner-decision request. No test-harness interpretation is chosen on the owner's behalf.
- Replaced the interactive Docker invocation with a non-TTY output-capture pattern using `docker exec`, `tee`, and Bash `PIPESTATUS`; the exact invocation remains subject to verification against the project guidance at dispatch.
- Corrected Git add paths to `galaxy_game/docs/changes/`, clarified the evidence summary/task move belong to the separate `agent-tasks` repository, and clarified when a zero-task second run may demonstrate setup rerun safety.
- Added a synthesis-template N/A note because the task-specific evidence summary is already required.

**Integrity checks performed on the edited GitHub content:** YAML remains `status: draft`; the dispatch preamble contains the exact template instruction paragraph; Implementation Step 0 is present; Step 3 contains the required consolidated gap categories; the Docker command no longer requests a TTY; and the commit paths include the `galaxy_game/docs/changes/` prefix.

**Not changed:** GalaxyGame application code, mission JSON, wiki pages, branch state, task location/status, and phase/workstream files. No promotion, implementation dispatch, or owner architectural decision was made. The wiki index-policy conflict remains open.

**Next review:** Continue the agreed alternating cycle by sending this complete repaired draft to Gemini for its next independent task-specification review. Do not advance to Git-aware final verification until both Perplexity and Gemini have independently reached GO.

### 2026-12-24 — Demonstrator Rake mission-plan task: Gemini Round 3 GO

**Source**: Gemini independent task-specification re-review of the updated demonstrator task. Gemini returned **GO** for the supplied attachment `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN_2.md`, identifying the canonical target as `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md`. The attachment's suffixed filename is an upload/duplicate name, not the tracked task path. The canonical GitHub draft was separately fetched and checked before this update; it remains the sole tracked draft target.

**Gemini's assessment**:
- Template conformance and content assessment: PASS. Gemini found the earlier duplication/truncation defects resolved and judged the 13 acceptance criteria, atomic preflight, failure reporting, rerun restrictions, evidence requirements, scope boundaries, and review gates sound as a task specification.
- No mandatory corrections were identified.
- Minor note: the Markdown header said `Status: BACKLOG` while YAML remained `status: draft`. This was corrected to `Status: DRAFT` in the canonical GitHub draft for consistency. The dispatch preamble's literal template tokens remain intentionally present; filled project values belong in the dispatch code block.
- Gemini did not inspect Git, application code, mission JSON, runtime behavior, or the cited project guidance. All repository/API/runtime assertions remain subject to the later Git-aware final checker. The wiki-index policy conflict and conditional HLT bootstrap/AI Manager boundary decision remain isolated as previously recorded.

**Canonical draft verification before this addendum**: fetched from `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md`; blob SHA `0a3e30824a0f4058a0d68bdd17a344eb6522e300`; 502 lines; YAML `status: draft`; one canonical task file remains in the draft location. Implementation Step 0, complete Step 3, non-TTY Docker command, and `PIPESTATUS` capture were present. No task move, promotion, dispatch, application-code, mission-data, or wiki change was made.

**Task header alignment commit**: `bfdecc8b4c6556740f27e662bdb8e9681ac8b3cc`.

**Review-cycle state / next step**: Per the agreed alternating Perplexity/Gemini cycle, the next reviewer is **Perplexity**. Send the current canonical draft under its exact tracked filename for the next independent review. Gemini's GO does not end the cycle: both reviewers must independently return GO before human final review and the designated Git-aware final readiness check. Do not promote or dispatch on the strength of this GO alone.

**Addendum 2026-12-24 — Review gate clarification**

The current canonical policy in `rules/TASK_REVIEW.md`, `REVIEW_AGENT_GUIDE.md`, and `docs/reviews/REVIEWER_ACCESS_GUIDE.md` requires only **one independent draft-review GO** before proceeding to the distinct Git-aware project-validation stage; unanimous GO is not required. Gemini's Round 3 GO therefore satisfies the draft-review gate. The next reviewer for this task is the Git-aware reviewer, with **Grok (web)** preferred for this public application repository, subject to confirming that the active session can access the repository and relevant project wiki/guidance. The earlier statement above requiring both Perplexity and Gemini GO is superseded and should not be followed. The task remains `status: draft`; Git-aware review is read-only and does not itself authorize promotion or implementation dispatch.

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
### 2026-12-29 — Proposed LTR-100 lunar surface logistics robot: JSON design review

Tracy has a Qwen-generated **proposed** LTR-100 Lunar Logistics Robot Mk1 design. Tracy will place the two proposed JSON files in the appropriate GalaxyGame data folders. Claude: once they are present, review them against the current robot operational-data v1.2 and unit-blueprint v1.5 templates, the LTR-200 orbital robot, and the existing surface robot assets (especially HRV-400, CAR-300, MRR-100 and SMR-500).

Review the actual JSON, not just the design summary. Check blueprint/data identity and cross-file consistency; template compliance; real_basis evidence and traceability; units and dimensional consistency; battery-pack count/capacity/mass/volume; payload and cargo-platform assumptions; active power and heat; charging interface; mobility and loaded/unloaded gradeability; dust/thermal/environmental provisions; and production, maintenance and cost assumptions. Verify cited robot comparisons and external reference values against their source files/references.

Treat all new LTR-100 values as **provisional agent proposals**, not owner-approved design intent. In particular, flag the proposed 450 kg mass, 200 kg payload, 150 kWh battery (stated as 3 × battery_pack_m_mk1), 15 kW active power/heat, 20 kW charging, 2.0/1.0 m/s speeds and 15° gradeability for evidence and consistency review. Do not silently tune values or modify existing robot assets, manifests, wiki pages, or code. Report recommended corrections and unresolved owner decisions first; preserve the proposed files until Tracy approves changes.

The design goal is a dedicated lunar settlement cargo hauler: moving goods between landed craft, staging, facilities, storage and work areas, without duplicating HRV-400 harvesting or the manipulator/maintenance roles of other robots. The existing orbital LTR design has been renamed LTR-200; do not conflate its orbital identity with the new surface LTR-100.

**Status**: OPEN — proposed JSON files are being placed by Tracy; engineering and template review is pending.

**Addendum 2026-12-31 — orbital LTR-200 file cross-check:** The Library now contains `ltr_200_logistics_transfer_mk1_bp_v1.5.json` and `ltr_200_logistics_transfer_mk1_data_v1.2.json`. These are the renamed **orbital** transfer/docking robot, not the proposed lunar-surface cargo hauler. The blueprint explicitly treats the old orbital LTR-100 as renamed to LTR-200; the P2 precursor manifest still references `ltr_100_logistics_transfer_mk1`, so that manifest reference is stale if the rename is confirmed. Do not edit it before owner review.

The LTR-200 data itself is still incomplete: payload capacity is null, stowed mass/volume are zero placeholders, the charging interface is empty, and the 100-unit storage capacity has no stated unit. The blueprint has no mounting slots and no real-basis references. These are LTR-200 review findings, not values to transfer to the surface LTR-100. The 12/31 sync handoff says older orbital LTR-100 files remain share-only; the actual proposed **surface** LTR-100 blueprint/data pair with the provisional 450 kg / 200 kg / 150 kWh proposal did not surface in the Library search. The surface LTR-100 review therefore remains blocked on the exact two proposed files. Keep the orbital rename and surface-robot design separate; no manifest, blueprint, or operational-data edits were made.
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