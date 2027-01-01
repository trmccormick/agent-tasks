# Galaxy Game UI — NEEDS_REVIEW

Short, active list of items that need a second opinion or a human decision. Primary interface for review and planning agents: read this first, then `status.md`.

**Last updated:** 2026-12-31 (entry 22 addendum added) (entry 16 added; editing rules added. Earlier: entries 1, 2, 5, 8 closed; entries 11-13 added; entry 6 and 7 refreshed. Drafted by a Claude web session as text, saved by Tracy)
**Evidence labels:** VERIFIED = a command or a read of GitHub `main` shows it. REPORTED = stated by a person or agent, not re-checked.

## How this file works
- One entry per item. State: OPEN (with a specific next action and owner) or RESOLVED (with reasoning). Nothing is silently dropped.
- Move RESOLVED entries to the bottom section; prune them once they are in `status.md`.
- Implementation agents add an entry instead of resolving alone when they:
  - touch gitignored or data paths,
  - mark something complete without same-session re-verification,
  - depend on or conflict with a completed task's architecture,
  - find two docs that disagree about the same system, or
  - catch themselves repeating an identical action three or more times.
- Agents paste raw command output in entries, not summaries of it.
- **Editing rules (added 2026-11-11, after a heading was overwritten and two entries were merged in another project's file):**
  - Add a new entry at the end of the OPEN section, with the next number in sequence. Never replace, rename, renumber, reorder or merge an existing entry's `###` heading.
  - To update an entry, change only its own State line, or add an `**Addendum YYYY-MM-DD**` bullet under it. Never paste lines from one entry under another.
  - Each entry keeps its own heading and its own State line.
  - Before committing, run `git diff` on this file. The diff may show only: lines added at the end of OPEN, an Addendum, a changed State line, or an entry moved to RESOLVED. If any other line changed, stop and report it instead of committing.

---

## OPEN

### 3. Seeds draft contradicts a decision
- **State:** OPEN — owner: Tracy
- **Detail:** the seeds draft's criterion 2 deletes `UserCsvLoader`. Tracy decided to keep it. Login works: the 2026-11-03 screenshots show a signed-in session as `admin@galaxygame.local` (VERIFIED from the images).
- **Next action:** retire the seeds task, or reduce it to "run `db:seed`, confirm login" with the `UserCsvLoader` deletion removed.

### 4. Task lifecycle docs disagree
- **State:** OPEN — owner: planning agent, human decides
- **Detail:** the dispatch block's Step 0 moves `drafts → active`; Rule 12 as summarized in a Haiku log (REPORTED) says `drafts → backlog (human) → active`. The sign-in task went `drafts → backlog` by Tracy's approval (VERIFIED, `f7ea1b5`), the T3a-2 task went `drafts → completed`.
- **Next action:** reconcile in the agent-tasks workflow project (see its `NEEDS_REVIEW.md` entries on the prompt-construction incident, including the 2026-10-30 evaluation); confirm against the actual GUARDRAILS text first.

### 6. Decisions waiting on Tracy
- **State:** OPEN — owner: Tracy
- **Accent color:** the running prototype now uses a bright cyan on headings, borders and buttons (2026-11-03 screenshots, VERIFIED from the images); the actual token value was not checked (`--accent` was `#4aa8ff`, a placeholder). The cyan look comes from the first attempt's direction. It is not yet recorded as a decision. If Tracy confirms it, it goes into the UI design references page of the wiki (per the wiki-intent rule in `SESSION_GUIDANCE.md` section 3) and `--accent` is set to match.
- **Eden identifier** `AOL-732356` and wormhole link types: fixtures use `unknown` until confirmed.
- (T3c routing was a question here; see entry 12.)

### 7. Later tasks (status refreshed 2026-11-03)
- **State:** OPEN — owner: Tracy; Claude web drafts when asked; do not dispatch
- Landing page: shipped without a task (`f07953b` "Port Galaxy Game public landing page", VERIFIED title). Remaining issues are in entry 13.
- Sign-in page: shipped (`2e10b1d`); record not closed, see entry 11.
- Base components port (first-attempt `8ce1250`): not confirmed done; the dashboard has panels, cards and a sidebar, but which pieces were harvested is not recorded.
- Not started or unverified: the passwords pages (still WVU-styled before the sign-in work; current state not checked) and the WVU favicon (seen in the 2026-10-29 tabs; current state not checked).

### 9. Backend work paused; wiki intent that screens may depend on
- **State:** OPEN — owner: Tracy and ChatGPT (UI and gameplay intent); Claude web keeps the wiki wording
- **Decision (REPORTED, Tracy, 2026-11-03):** no new backend code until the screen structure and gameplay intent settle. UI and wiki come first. The stale task files for the main game (`galaxy_game`: 189 in `tasks/backlog`, 328 in `tasks/review`, 224 in `tasks/completed`, counted 2026-11-03) are reconciled with the wiki before any new backend task is created. The wiki holds the design intent; tasks stay thin and link to it.
- **Wiki intent that screens may depend on** (galaxyGame `main`, commit `09bf11f`; the settlement page notes below are in an updated copy awaiting commit as of this entry):
  - `engineering/interstellar_communications.md` — ESTABLISHED INTENT: no FTL. Inside a system, communication is light-speed and delayed by distance. Between systems it is store-and-forward through craft and WS/AWS stations. Urgent messages go by a craft through the wormhole, or by a courier shuttle if no craft is due soon. DIRECTION: reach depends on power. Screens should not assume instant messages.
  - `infrastructure/settlement_infrastructure.md` — the base / outpost / settlement / city tiers are DIRECTION and not implemented, so screens should not hard-code names or population thresholds. ESTABLISHED INTENT: a space station and an orbital depot are structures, not settlement types, and an orbital structure can exist without a settlement (the Earth LEO depot is the example). DIRECTION: the market may need to work per structure for structures that are not physically connected.
  - Cycler (REPORTED, Tracy, 2026-11-03; not yet in the wiki): a cycler is a craft type, not a settlement type. It flies a long route that other craft dock with, and can serve as a temporary station during builds.
- **Code facts that affect screens** (VERIFIED, read of `main` at `09bf11f`): a market (`Market::Marketplace`) belongs to a `Settlement::BaseSettlement`; I found no market association for orbital settlements or orbital structures. `Settlement::LifeSupport#life_support_status` always returns `'operational'` (a stub). The population rule that sets a settlement's type never assigns `station`.
- **Next action:** ChatGPT: when you document a screen, note which of the items above it depends on. Anything that depends on a DIRECTION or OPEN item is marked as such in the screen notes and is not built as settled fact. Tracy decides.

### 10. Wiki spot-check feedback: unsourced numbers, authority wording, status labels
- **State:** OPEN — owner: Tracy decides; the wiki session (Qwen/Gemini) applies
- **Evidence:** web-agent spot check of galaxyGame `main` on 2026-11-03: `docs/wiki/technical/isru_fabrication_chain.md` read in full (`26a4c88`), plus status headers of four other pages (VERIFIED). Small sample: patterns to check, not a verdict on the wiki.
- **Finding 1 (sources):** the per-tier kW and thermal tables in the ISRU page are arithmetically consistent, but the three docs it cites as authority (`docs/architecture/isru/README.md`, `cnt_production.md`, `logistics/SYSTEM_INDUSTRIAL_CHAINS.md`) contain no matching figures, and the banner says the profiles were added in this expansion. Not proven invented (blueprint data was not searched properly). Label them PROPOSED/placeholder or cite a source; UI fixtures and power panels may borrow them.
- **Finding 2 (authority wording):** "If code contradicts these specs, the code is wrong" is on the ISRU page (VERIFIED today) and, per an earlier snapshot to re-check, on `eap_and_ai_manager_escalation.md` and `precursor_mission_deployment.md`. It conflicts with the wiki's own "verify against code" stance and with Tracy's rule that doc/code conflicts are discussed and he decides. Suggested wording: "a mismatch is logged as a gap for the owner to decide".
- **Finding 3 (status labels):** four status formats seen on four pages (frontmatter `status: DESIGN INTENT — owner-confirmed`, `LIVE (design intent + code-verified note…)`, a "short intent page" line, a "Code Alignment Status" banner). UI work needs one vocabulary; entry 9 already uses ESTABLISHED INTENT / DIRECTION.
- **Next action:** Tracy decides whether to pass this to the wiki session; if yes, apply findings 1-3 as small edits, one page at a time.

### 11. Sign-in task: implemented, record not closed, not verified by the web agent
- **State:** OPEN — owner: Tracy confirms; planning agent does the bookkeeping
- **Evidence:** app repo `review/qwen-ui-prototype` has "Update sign-in page for Galaxy Game" (`2e10b1d`) and "updated tailwind.css" (`209d37a`) (VERIFIED titles). The task file is still `tasks/backlog/2026-10-30-MEDIUM-REFACTOR-SIGNIN-VIEW-GALAXY-GAME-STYLE.md` with `status: backlog` (VERIFIED 2026-11-03). No screenshot of `/session/new` (signed out) or of a failed sign-in has been reviewed by the web agent; the task's acceptance criteria ask for both.
- **Next action:** Tracy looks at both pages. If fine, the planning agent `git mv`s the task to `tasks/completed/` with a one-line completion note citing `2e10b1d`; if not, list the fixes first.
- **Addendum 2026-11-11:** the `review/qwen-ui-prototype` branch no longer exists on the app repo remote. `2e10b1d` and `209d37a` are ancestors of `origin/main` (`229b97e`), so they are on `main` (VERIFIED). The task file's status and the signed-out and failed sign-in screenshots were not re-checked.

### 12. T3b and T3c drafts are stale; where did the dashboard data come from?
- **State:** OPEN — owner: Tracy decides
- **Evidence:** T3b (`2026-10-23-HIGH-JSON-FIXTURE-LOADER-SYSTEMS`) and T3c (`...DASHBOARD-OVERVIEW-FROM-FIXTURES`) are still `status: drafts`, and `status.md` still lists T3b as the next task. The "Command Center" dashboard exists with mock data and a "mock data for demonstration purposes only" footer (2026-11-03 screenshots), so it was built without them. Whether its data comes from a JSON fixture loader or from hard-coded or helper data is not recorded.
- **Next action:** ask the implementing agent how the dashboard gets its data. Then Tracy decides: retire both drafts, or rewrite them against the wiki-recovery task and entry 9. The fixture rule in `docs/gameplay/sol_core_buildup.md` (label the mock state; do not present post-Snap wormhole/admin screens as the default first login) applies either way. Update `status.md` "Next task" to match.

### 13. Prototype screen findings (2026-11-03 screenshots; each is a small separate change)
- **State:** OPEN — owner: Tracy decides which to fix
- **Currency name (VERIFIED):** the dashboard says "GCC (Galactic Credits)"; `docs/architecture/intent/PLAYER_UI_VISION.md` line 5 says "Galactic Crypto Currency".
- **Landing page (VERIFIED from the images):** while signed in as admin it still shows "Sign In" and "Create Account" in the hero, plus a "Create Account / Watch Demo" call to action at the bottom. Its footer says "Galaxy Game UI prototype" without the "mock data" wording the dashboard footer has, and it shows invented figures ("147 decisions today", "12%") and wormhole hubs.
- **Two header styles:** the landing page uses the T3a-2 header (gold brand, no logo); the dashboard uses a logo, a cyan brand and a sidebar.
- **Dashboard details:** the stat card says 8 settlements but the table lists 3; the bottom Navigation card repeats the sidebar; the "Sign out" button looks clipped at the right edge (may be the screenshot crop).


### 15. Player entry state, wiki data rule, and parallel wiki/UI work
- **State:** OPEN — owner: Tracy and ChatGPT (UI and gameplay intent); Claude web keeps the wiki wording
- **Working arrangement (REPORTED, Tracy, 2026-11-05):** the wiki and the UI are being worked on at the same time, and the admin UI dashboard starts today. UI notes land in this file. Working boundaries: wiki design intent lives in `galaxyGame/docs/wiki/ui/`; prototype implementation lives in `galaxy-game-ui/`; project review notes live in `agent-tasks/projects/galaxy-game-ui/NEEDS_REVIEW.md`. UI sessions do not edit other wiki pages; wiki problems found while building go here for the wiki sessions to fix.
- **Two separate interfaces:** the prototype's **Admin console** and the in-game **Player dashboard** described in `player/first_hour_and_entry_state.md` are different interfaces with different purposes. The Admin console does not inherit gameplay assumptions (starts, first-hour flow, entry state) from the player experience.
- **Wiki rule that applies to every screen** (VERIFIED, read of galaxyGame `main` at `3cafb88`, `docs/wiki/ui/README.md`, "UI Data Sourcing Rule"): numbers shown in the runtime UI come from live code (`app/` models and services) or the `operational_data` JSON. Wiki placeholder tables and anything tagged `[PROPOSED / PLACEHOLDER]` are not data sources. For prototypes, clearly labelled mock or placeholder data is acceptable to demonstrate a layout, but it must not be presented as actual operational game data. Runtime numeric values come from live code or `operational_data`; where no source exists, show an appropriate empty state and log the gap here. Do not copy the wiki number.
- **What players meet at entry (player dashboard only, not the Admin console)** (REPORTED, Tracy, 2026-11-04; now in the wiki as `player/first_hour_and_entry_state.md`, commit `262cc9bb`):
  - Players arrive once AWS technology is online. The first players pick an active location, not the unknown old Eden stations.
  - A player starts at a foothold or station run by the AI Manager through NPC corporations, with basic equipment that depends on landing on Luna, Mars or a station. The starts are not exclusive; a station player can portal to a surface settlement.
  - A player on a base has a dashboard to manage assets (robotic harvesters, deployed ships), track things, and manage market listings.
  - Data lag applies between systems, so screens that show remote data should show its age.
  - Still OPEN in the wiki: what equipment each start gives, which locations count as active, how a player chooses a start, and what the first-hour dashboard shows.
- **Not a screen to design:** `infrastructure/surface_habitat_options.md` records a thought exercise (a house in a pressurized dome). Tracy said it is not a planned structure or a player option.
- **Draft status:** the pages added on 2026-11-04 (`logistics/ai_manager_economic_loops.md`, `infrastructure/power_options.md`, `technical/portals_and_aws.md`, `infrastructure/terraforming_options.md`, `player/settlement_progression_and_footholds.md`, `player/eden_disconnect_and_emergent_history.md`) are unverified drafts from a brainstorm. Only points marked ESTABLISHED INTENT were stated by Tracy. Do not build a screen on a DIRECTION or OPEN item without marking it as such.
- **Next action:** ChatGPT: when you document a screen (Admin console or player dashboard), list which of the items above it depends on and mark any that rest on DIRECTION or OPEN.
- **Addendum 2026-11-11**: Request for ChatGPT (REPORTED, Tracy, 2026-11-11: the UI work is to determine what the main app needs to expose). When you document a screen, add three lines to its notes: (1) **Data needed** — the items shown, named by the wiki or code concept they come from, not by fixture field; (2) **Freshness** — live, delayed (by distance or lag) or static; (3) **Reads or changes state** — read-only, or which action it triggers. Mark any item with no known source as OPEN. These notes are the working inventory for a possible main-app API (entry 16). Mock fixture shapes are not approved contracts.

### 16. Proposed Rails 8 main-app upgrade, separate UI client, and staged integration (2026-11-11)
- **State:** OPEN — proposal for Tracy's review; no implementation authorized by this entry.
- **Context:** The proposal is to upgrade the existing main `galaxyGame` application from Rails 7.x to Rails 8, while keeping it separate from this Rails 8.x UI prototype. Initially, both remain independent applications in separate repositories, with separate databases. The main app is the proposed authoritative game backend/API provider; this repository is the proposed new UI client. This is a proposal, not an adopted architecture or a claim that the upgrade/API exists.
- **Proposed work / questions to resolve:**
  1. **Continue building the UI independently.** Preserve and improve useful prototype components and screens. Bring forward useful workflows from the main app (Planetary/Orbital, Surface, Map Studio, Monitor, resources, infrastructure, and other specialized views) as appropriate, but design each workspace for its purpose rather than forcing one dashboard layout.
  2. **Keep the applications separate initially.** Do not merge repositories or make the prototype an in-place rewrite. Both Rails applications should be independently runnable and maintainable while their responsibilities and integration are developed.
  3. **Use a separate database initially.** The main app keeps its existing game database. This UI app should use its own database only if it needs UI-owned persistence; it may not need one if it only renders API data and transient state. They may eventually share a PostgreSQL server/container, but must use separate logical databases and credentials. Never connect this app directly to main-game tables.
  4. **Keep mock and live data paths distinct.** Continue using clearly labeled mock fixtures where the API is not ready. Establish a client/service adapter boundary so screens can switch to live API responses without embedding fetch logic or game rules throughout the views. Mock fixture shapes are not approved API contracts.
  5. **Prepare to consume the main app API after its Rails 8 upgrade and API work are reviewed.** Configure the API base URL and credentials through environment variables. Define request/error/loading/empty-state handling and identify data age or stale-cache state where relevant. Do not assume endpoints or contracts exist yet.
  6. **Choose the browser-to-API request path at integration time.** Decide whether browser JavaScript calls the API directly or whether this Rails 8 app proxies requests. Then specify CORS, session/token handling, CSRF implications, and local credentials to match that choice; do not configure these speculatively.
  7. **Coordinate local startup after independent setups are understood.** Once both apps run independently, evaluate one developer command (possibly Docker Compose) to start both Rails processes and required services. Confirm actual repository/container names, ports, health checks, startup ordering, environment variables, and separate database configuration before editing either setup.
  8. **Review UI-repository cleanup separately.** Identify obsolete prototype experiments, duplicated components, abandoned mock paths, and inconsistent layout conventions only after checking whether current screens still depend on them. Preserve useful work; cleanup should not become a rewrite.
  9. **Validate one complete live workflow.** When the main app API is available, verify a full UI workflow against it, including loading, empty/error states, authorization behavior, and a testable contract. Keep this Rails 8 app independently runnable with mock data during UI development.
- **Dependency / coordination:** The corresponding main-app review entry is in `projects/galaxy_game/NEEDS_REVIEW.md`. The main-app Rails 8 upgrade, API contracts, and eventual local orchestration require review across both repositories before implementation.
- **Next action:** Continue UI work using mock data where necessary; independently inspect the prototype's database/startup needs and the main app's Rails 8 upgrade proposal before recommending an integrated local setup.
- **Status:** OPEN — proposal only; no Rails, API client, database, or orchestration changes made.
- **Addendum 2026-11-11 (web review of the proposal)**: Checked against galaxyGame `5c22617`, static read only (VERIFIED unless marked). (1) The main app has no game API: the only `/api` route is one asset file server (`api/assets#get_asset`), and 16 of 28 controller files use `render json`, `format.json` or `respond_to` for the existing views. The API is new work, so the capability inventory comes first. (2) There is no authentication or authorization: `ApplicationController` is empty, there is no Devise (the sign-in routes are placeholders) and no CORS gem. (3) State-changing time routes (`game/jump_time`, `set_speed`, `fast_forward`, `toggle_running`) and the simulation-run routes are open, so the wiki rule that players cannot pause, speed up or jump the shared universe is not enforced anywhere. An API must not expose them to players. (4) REPORTED in the galaxy_game 2026-11-09 entry, not re-read by me: `game#index`, `get_time` and `state` call `update_time!`, so API reads must be pure reads. (5) Upgrade baseline: Rails 7.0.8.7; the Gemfile and Dockerfile say Ruby 3.4.3 but `.ruby-version` says 3.2.5; the Gemfile carries `bigdecimal`, `mutex_m`, `drb` and `csv` shims; the last recorded full-suite run (2026-09-30, 4,764 examples, 143 failures) is marked stale in `status.md`. (6) The 14 Admin controllers are the operator tools for the pre-player buildout; retire main-app views only after the new Admin console has equivalents. **Decision (REPORTED, Tracy, 2026-11-11):** no identity authority exists yet because the game is in development. If this direction goes ahead, identity comes from the main application, at least for now. The UI's own sign-in (`UserCsvLoader`, seeded admin) is prototype scaffolding. This is still a proposal, and backend work is on hold.


### 17. Main-app JSON path consistency and lookup-service reuse
- **State:** OPEN — owner: Tracy; ChatGPT to investigate and recommend; no broad refactor authorized.
- **Evidence (VERIFIED, static read of galaxyGame `main`, commit `08f10fae801582f14e6de5c5345414e481fea8ca`):**
  - `GalaxyGame::Paths::JSON_DATA` uses `GALAXY_JSON_DATA_PATH` when configured and otherwise defaults to `Rails.root/app/data`. It derives `STAR_SYSTEMS_PATH` and `GENERATED_STAR_SYSTEMS_PATH` from that root.
  - `Lookup::StarSystemLookupService` already uses those two path constants, lazily loads curated and generated JSON separately, adds source metadata, and supports lookup by name/identifier/filename. Its specs cover Sol and generated Eden (`AOL-732356`). This is the preferred starting point for the prototype's first system-data service; adapt it narrowly rather than inventing a separate JSON reader.
  - `Lookup::BaseLookupService#initialize` independently sets `@data_path = Rails.root.join('app', 'data')`, bypassing `GALAXY_JSON_DATA_PATH`. The current StarSystemLookupService loading path uses the explicit `GalaxyGame::Paths` constants, but other subclasses may rely on the base instance path.
  - `Lookup::EarthReferenceService#load_earth_data` checks the configured `GalaxyGame::Paths::JSON_DATA` path and then two additional hard-coded Rails-root locations. This creates a separate fallback policy that may select data outside the configured root.
  - Blueprint and unit lookup services implement their own class-level caches and JSON loading routines; StarSystemLookupService has a separate instance-level lazy-load/reload pattern. Their cache lifecycle and error-handling behavior have not been reconciled.
  - StarSystemLookupService also retains a Ruby seed-file fallback under `Rails.root/db/seeds`; whether that legacy behavior is needed in the UI prototype is unresolved.
- **Next action:** keep the initial prototype work focused on adapting StarSystemLookupService and the established `GalaxyGame::Paths` pattern. Separately review the BaseLookupService root-path bypass, EarthReferenceService fallback paths, lookup cache/error-handling differences, and seed-file fallback. Decide which are actual defects and whether any main-app fixes are warranted; do not broaden the first prototype slice or silently change the main app.


---

### 18. Generator option to complete a partially generated star system
- **State:** OPEN — owner: Tracy; evaluate during the Alpha Centauri fixture test; no generator implementation authorized by this entry.
- **Context (REPORTED, Tracy, 2026-11-21):** the landing-page source review found two test-generated Alpha Centauri versions. The existing data has duplicate `AC-01-b` identifiers and missing identifiers for Proxima b and Proxima c. Alpha Centauri should be corrected or regenerated if needed; both direct repair and regeneration through the updated generator should be considered.
- **Candidate capability:** investigate an explicit generator option to complete a partially generated system rather than requiring a full regeneration or leaving an incomplete result. Define what “complete” means from generator invariants and required fields; do not invent identifiers or astrophysical content merely to make validation pass. Determine whether the operation can safely preserve valid existing generated content while filling only genuinely missing/incomplete parts, and how it reports unresolved ambiguity or collisions.
- **Test approach:** compare the two existing Alpha Centauri test-generated versions, record their provenance and differences, then evaluate direct repair versus running the updated generator (including a completion mode if one exists or is prototyped). Capture before/after validation, identifier uniqueness, required-field completeness, and whether unrelated generated content changes.
- **Boundary:** this is a review/test candidate arising from the landing-page fixture work, not approval for a broad generator rewrite or production data mutation. Coordinate with the ongoing generator-fix work and keep any experiment confined to test copies.
- **Next action:** after the updated generator is available, run the Alpha Centauri comparison/test and recommend whether a “complete existing system” option is useful, what its contract should be, and whether a separate implementation task is warranted.


### 19. Git-ignored local JSON copies may duplicate main-game data
- **State:** OPEN — owner: Tracy; ChatGPT to inspect and recommend; do not delete files until their role is verified.
- **Detail (REPORTED, Tracy, 2026-11-23):** the UI prototype may still contain locally copied system JSON data even though the relevant paths are now Git-ignored. The remote GitHub tree for `trmccormick/galaxy-game-ui` main was inspected: no tracked top-level `json-data/` tree was found. This remote check cannot reveal ignored or untracked files in Tracy's local checkout.
- **Architecture decision:** `trmccormick/galaxyGame` remains the authoritative owner of system, celestial-body, generated-system, and mission JSON. The UI prototype uses the main game's API for application integration. Its Docker development mount of the main game's `data/json-data` is read-only and is for local testing/source inspection only; do not copy or maintain a second system-data catalog in the UI repository.
- **Evidence (VERIFIED, UI prototype main, commit `2270cf0a8595e9e84800f62948cbb58e2cdbfd2e`):** `docs/wiki/interface-and-workflows.md` now states that system views consume data through the main-game API and that local testing may use the main game's `sol-complete.json` and `sol.json` via the read-only mount. `docker-compose.dev.yml` contains a configurable `GALAXY_GAME_REPO_PATH` mount pattern. The complete Compose YAML structure and local path resolution have not yet been verified in Tracy's environment.
- **Next action:** inspect the local UI checkout with `git status --short --ignored` and list any ignored JSON/data directories. Compare each candidate with `${GALAXY_GAME_REPO_PATH}/data/json-data` (default sibling `../galaxyGame/data/json-data`); classify true duplicates versus legitimate UI-only fixtures. Verify the Compose mount resolves to the authoritative main-game directory and remains read-only. Remove only confirmed duplicate copies after the comparison.


### 20. Real orbital geometry for Sol and generated systems
- **State:** OPEN — owner: Tracy; ChatGPT to carry the intent into the application wikis and future implementation review.
- **Intent confirmed in discussion (REPORTED, Tracy, 2026-11-24):** the System View must ultimately show real orbital geometry for Sol, not merely decorative or schematic orbit rings. Sol's orbital data must be sourced and tied to a stated epoch/reference frame. Generated systems must receive coherent orbital architectures and orbital data generated using scientifically informed real-world examples and observed system characteristics.
- **Shared model and renderer:** real and generated systems must use the same orbital-data schema and rendering/calculation path. Record central body, orbital elements or equivalent state/ephemeris data, epoch, reference frame, units, and data provenance. Distinguish observed/sourced, derived, and procedurally generated values. Preserve uncertainty and incomplete data; do not manufacture precision.
- **Scope to investigate:** major planets and relevant moons, including parent-centered satellite orbits; how orbital phase/position is evaluated over game time; suitable approximations and their limits; perturbations and long-term validity; and how the authoritative game simulation exposes orbital state to the UI. UI rendering must consume authoritative orbital data rather than create a competing orbital model.
- **Current prototype caveat:** the recently added fallback rings are schematic references derived from illustrative fixture positions, not real orbital paths. They must not be mistaken for the target model or treated as validated Sol geometry. Replace/remove that fallback when the real orbital-data path is implemented; actual orbital-element rendering may remain as the shared presentation path.
- **Next action:** document the domain intent in the main game's astronomy wiki and the prototype-specific rendering/integration intent in the UI wiki; then research authoritative Sol orbital data sources and propose the schema, epoch/frame conventions, generation approach, and validation strategy before implementation tasks are drafted. Keep the main app unchanged until separately authorized.


### 21. Craft focus must synchronize the entire Space workspace
- **State:** OPEN — owner: Tracy; ChatGPT implemented the first UI slice and follow-up map corrections; awaiting Tracy's interaction and visual testing.
- **Intent confirmed (REPORTED, Tracy, 2026-11-24):** selecting a craft must change the context of the entire Space Operations workspace, not only the selected list row or inspector. The System View and Galaxy View follow the craft's reported current system; a system dropdown must not remain a competing context selector.
- **Prototype implementation (SOURCE-VERIFIED, 2026-11-24):**
  - Selecting a craft in another system navigates with that craft ID; the controller gives the craft's reported `location_system_id` precedence over a stale system parameter.
  - The toolbar identifies the active craft and system. Same-system selection refreshes the inspector, network route emphasis, and System View craft marker.
  - Galaxy View loads neighborhood data for the focused system. Sol uses its sourced nearby-star catalog. When a selected real system has a position in that shared Cartesian frame, the controller derives its local neighborhood by subtracting the selected system's vector from the other systems' vectors; the selected system is the map's visual origin and remains at the center of the canvas; it no longer displays Sol's map as though it were centered on the selected system.
  - A generated system without a supported position in that shared frame can load its own dedicated neighborhood catalog when one is supplied. Otherwise it displays `Neighborhood data unavailable`; it is not assigned invented galactic coordinates. Aki Gaia currently has no local neighborhood catalog and correctly remains unavailable.
  - The Sol-observer IAU chart remains unavailable for non-Sol focus until observer-specific sky data exists.
  - System View centers display-layout coordinates on the primary star. When orbital elements are absent, it draws explicitly schematic rings from display positions; moons use their declared parent body as the ring center. When source orbital elements exist, the renderer supports parent-centered paths, including moon-parent relationships. Craft markers are omitted unless a system-local SpatialLocation or explicit system display position is supplied; a generic craft map position is not treated as an in-system location.
- **Important Aki Gaia fixture case:** the star now has an explicit display position at the map center. Planet positions and the moon's parent relationship remain illustrative. The dotted rings are display guides, not sourced semi-major axes, periods, or physical ephemerides. No canonical Aki Gaia orbital elements have been supplied in this prototype fixture.
- **Validation status:** JavaScript syntax and source checks pass. No browser/runtime rendering or Rails controller tests have been performed. Confirm selection from Space Operations and Fleet Manager; verify Sol and Aki Gaia neighborhood states, star-centered Aki map, planet rings, moon-parent ring, and return to Sol.
- **Next action:** Tracy to test the current UI and report visual mismatches. Before presenting Aki Gaia's rings as physical orbital paths, load verified generated-system orbital elements with provenance; do not promote schematic fixture positions into physical data.


### 2026-11-27 — Reusable structure detail and equipment drill-down draft task
- **State:** OPEN — draft review only; not approved for dispatch or implementation.
- **What happened:** A separate prototype task was created to research a reusable Structure Detail workspace for the galaxy-game-ui application. It covers selecting a structure and drilling down through its installed units, modules, rigs, and equipment, with structure-level engineering summaries and navigation back to its containing installation/settlement. The same experience should apply to orbital stations, surface buildings, factories, agricultural domes, and lava-tube installations; location changes the environmental context, not the fundamental equipment hierarchy.
- **What I already checked:** The task file was created on main in projects/galaxy-game-ui/tasks/drafts/ by commit 4154aac6377df20f26b4c32b3d54a17dc1060861 (VERIFIED in the preceding session). It is marked draft and has not been dispatched. The main GalaxyGame project has a corresponding Surface structure drill-down research task, while three other GalaxyGame drafts establish the underlying equipment data, aggregation, and power/thermal requirements.
- **What needs a second opinion:** Confirm that this prototype task stays focused on UI research and screen/workspace behavior; it must consume the shared engineering hierarchy and distinguish an individual structure's readout from settlement-wide totals. Check that it does not duplicate the existing Space workspace task or the main-app Surface research task, and that mock data is not presented as an approved backend/API contract. Coordinate its information hierarchy with the GalaxyGame engineering tasks without blocking independent prototype research.
- **Task file:** [Reusable structure detail and equipment drill-down workspace](tasks/drafts/2026-11-27-MEDIUM-RESEARCH-REUSABLE-STRUCTURE-DETAIL-WORKSPACE.md)
- **Next action:** Review the task boundary against existing prototype workspaces and the GalaxyGame Surface research task. Keep it in draft until reviewed; no implementation or API contract is authorized.
- **Status:** OPEN — draft only.


### 22. Cross-repository UI ownership and November 13 port-task reconciliation
**Addendum 2026-12-31 — Planetary data integration source reconciliation:**
- The existing UI `Lookup::StarSystemLookupService` is an appropriate candidate boundary for fetching the selected Sol system record; it is not a terrain service or production API. Its Sol preference is `sol.json` before `sol-complete.json`, matching the main-app lookup service.
- The Planetary controller still supplies hardcoded body-panel values and terrain grids. The view separately hardcodes surface temperature in the header and serialized `monitor-data`, so both controller and view must be reconciled if static body data is later integrated.
- Main-app schema documentation specifies radius in meters, surface temperature in Kelvin, and gravity in m/s²; the current UI displays gravity in Earth-`g` units and requires explicit conversion.
- Exact fields in the currently mounted Earth JSON record and an authoritative terrain source were not verified. The Planetary data integration draft now includes a field-by-field candidate/source disposition and a stop gate. Do not implement by assuming candidate keys or substituting the system JSON for terrain.
- No code, data, API, fixtures, assets, or tests were changed.
- **State:** OPEN — owner: Tracy; planning/reconciliation only; no implementation or dispatch.
- **Verified UI source snapshot (2026-12-30):** `galaxy-game-ui` uses Rails 8.1. Player Planetary route/controller/view/renderer exist, but `PlayerController#planetary` still constructs hardcoded mock Earth and terrain data. Player Space route/controller/view/renderer exist; its controller reads system JSON through `Lookup::StarSystemLookupService`, while universe/catalog/craft/operation portions still include fixtures. No Player Surface route/controller/view/renderer was found in the inspected source tree.
- **Ownership boundary:** main GalaxyGame owns authoritative domain/data/simulation, backend/API services, asset identity and asset generation. `galaxy-game-ui` owns frontend views, renderers, presentation, navigation, interactions, and adapters. This is a progressive port, not a completed API split. Current lookup services and read-only development JSON mounts are not a production API.
- **Task reconciliation:** Planetary data integration draft revised to remove its obsolete standalone JSON lookup blocker and map actual source fields. A new UI-owned Surface manifest renderer-consumption draft was created, dependent on the initial Surface port and the main-app source-side manifest/asset contract. The main-app Surface task now owns source identity, manifest/data contract, asset availability and path/serving readiness only. The two workstreams must coordinate; neither may invent the other's contract.
- **Existing port records:** November 13 Planetary, Surface, and Space records remain in `tasks/review/`; Planetary and Surface also had byte-identical copies in `tasks/hold_for_review/`. Those duplicate copies are housekeeping duplicates, not separate tasks. Space's `hold_for_review/` copy is a later revised individual-craft workspace task and is not identical to the older first-slice review record.
- **Next action:** Reconcile each November 13 port record against its synthesis/implementation evidence and current code. Keep Planetary follow-up focused on replacing mock data where authoritative fields exist; keep Surface initial port separate from manifest consumption; reconcile Space first-slice completion against the revised individual-craft workspace and the December 12 live-data readiness review. Do not dispatch any record from its historical GO or folder placement.
- **No implementation:** no UI application code, API, JSON, fixtures, assets, or tests were changed in this review.
- **Addendum 2026-12-30:** the byte-identical Planetary and Surface copies under `tasks/hold_for_review/` were removed after confirming their blob SHAs exactly matched the respective `tasks/review/` copies. The review copies remain canonical. The older November 13 Space first-slice record was moved to `tasks/archive/superseded/` because the later November 21 individual-craft workspace task and current wiki/source supersede its narrower Sol-only scope. The later revised Space task remains in `hold_for_review/` for review; it is not approved for dispatch.


**Addendum 2026-12-31 — November 13 Planetary and Surface disposition:**
- Planetary's original port task was archived under `tasks/archive/superseded/`, not marked completed. The existing route/controller/view/renderer and the completed November 16 layout refactor supersede repeating the initial port; the remaining mock-data mapping stays in the existing Planetary data-integration draft. Historical synthesis remains available, but current browser/runtime acceptance was not re-verified.
- Surface's original review record was replaced by the scoped draft `tasks/drafts/2026-12-31-MEDIUM-FEATURE-PORT-PLAYER-SURFACE-VIEW.md`. It remains necessary because the inspected UI source has no Player Surface route/controller/view/renderer. Its frontend scope is separate from the main-app source-side manifest/asset contract and the UI manifest-consumer draft.
- Both are planning dispositions only. Neither task was promoted, dispatched, implemented, or runtime-tested.

### 23. AI Manager status/feed UI drafts and main-app producer dependency
- **State:** OPEN — planning coordination only; both producer and consumer tasks remain draft-only.
- **UI consolidation:** the two overlapping December 10 UI feed drafts have been consolidated into `tasks/drafts/2026-12-10-HIGH-INTEGRATION-AI-MANAGER-LIVE-STATUS-AND-OPERATIONS-FEED.md`. It preserves the companion draft's unique public/universe/NPC/player data-scope boundaries, existing `MockAiManagerApi` provider requirements, explicit fixture/live distinction, and provider boundary. The companion feature draft is archived under `tasks/archive/superseded/`; do not re-review it independently.
- **Main-app dependency:** `projects/galaxyGame/tasks/backlog/drafts/ai-manager/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md` is the paired producer/API task. Its AI Manager workstream README states that it is secondary until real domain outcomes and authoritative event producers exist. It remains draft-only and is not a prerequisite to advance the current Luna/Rake work.
- **Ownership:** main GalaxyGame owns operational event production, persisted outcomes/history where appropriate, and API exposure. UI owns only API consumption and presentation. The UI must not create an event system, infer decisions, or silently replace unavailable live data with fixtures.
- **Next action:** after main-app domain outcomes and producer/API contract are verified, reconcile the UI consumer against the actual endpoints, authorization, source fields, and current view implementations. Until then, keep the UI task blocked for live integration and do not dispatch it.

## RESOLVED

- **1. T3a bookkeeping** — closed by agent-tasks `ccd9ca7` (VERIFIED): T3a moved to `tasks/completed/2026-10/`, T3c `status: drafts`, `status.md` refreshed. T3a code is `b1eb0d3`.
- **2. Two lessons for T3a-2** — closed: T3a-2 was implemented as `c01b23d` (one file changed, VERIFIED) and approved by Tracy 2026-10-30; both lessons are in its task file.
- **5. Possible uncommitted `status.md` edits** — closed: Tracy's `git status --short` on 2026-11-03 showed no such edits. Housekeeping left: delete the scratch folder with `rm -r ~/scratch/qwen-reports`.
- **8. Commit authorship** — closed: commits now carry an `Agent: <name>` line (`c01b23d`, `ccd9ca7`, `e223b62`, `5cdc4ea`, `48a7e0b`, VERIFIED).
- **14. Misplaced historical review file in drafts/** — closed: it was a distinct 151-line first-attempt reuse analysis, not a duplicate of the archived `NEEDS_REVIEW.md`. Moved by agent-tasks `f92aa87` (VERIFIED, read back from origin) to `projects/galaxy-game-ui-first-attempt/summaries/2026-10-23-FIRST-ATTEMPT-REVIEW-AND-REUSE-ANALYSIS.md` as a 100% rename. `tasks/drafts/` now holds only draft tasks and its README.


**Addendum 2026-12-31 — comparison of supplied `sol.json` and `sol-complete.json`:**
- `sol.json` is intentionally the smaller testing fixture: 16 celestial bodies grouped under four category arrays. `sol-complete.json` contains 49 bodies in a flat array.
- Both fixtures contain one Earth record (`EARTH-01`). A direct comparison found the Earth records identical for the reviewed Planetary fields. The only extra Earth keys in `sol-complete.json` are `magnetosphere_radius_km` and `magnetosphere_strength`.
- Both the UI and main-app lookup implementations currently prefer `sol.json` for Sol and fall back to `sol-complete.json`; the main-app source explicitly calls the smaller file the scaled-down testing version. This records current code behavior only. Because the fuller file is the current more-complete reference and the owner expects both data and schema to evolve, the preference is a source-selection policy discrepancy to reconcile in the appropriate main-app/data-integration context, not an approved production rule. Do not change lookup behavior as part of this UI task.
- The fixture-level static Earth field inspection is therefore clear against the preferred test fixture. Actual runtime JSON root/mount and selected bytes remain unverified. Terrain/elevation/biome/resource grids remain absent from the Earth body record and require a separate source.
- **Next action:** verify the UI runtime path and selected fixture, then continue the static Planetary payload field mapping. Keep terrain source discovery separate. No application implementation or dispatch authorized.


**Addendum 2026-12-31 — Sol fixture role and lookup-selection discrepancy:**
- Main-app `docs/reference/ARCHITECTURE_ANSWERS_FOR_GROK.md` labels `sol-complete.json` as the complete/canonical Sol file and `sol.json` as partial/test ("DO NOT USE"). Here, complete/canonical means the fuller current dataset relative to the test subset; it does **not** mean final, frozen, or immutable. The owner expects future JSON data/schema changes. The current main-app and UI `StarSystemLookupService` implementations nevertheless prefer `sol.json` unconditionally for Sol and describe it as the scaled-down testing version.
- The UI development Compose mount is read-only and described in the UI wiki as a fixture/testing bridge. The slim file is appropriate as a test fixture there; `sol-complete.json` is the fuller current reference, but it too may evolve and is not a finalized schema or production contract.
- Both files' Earth records match for the Planetary fields reviewed, so this discrepancy does not block the current Earth field mapping. It should be reconciled before changing lookup behavior or treating the current preference as a production API contract.
- No source data, lookup code, UI code, API, fixtures, or tests were changed.

- Owner clarification: future GalaxyGame work is expected to adjust and extend Sol JSON. Keep the distinction between the intentionally slim test subset and the fuller current dataset, but never describe either file or its schema as final/frozen.
