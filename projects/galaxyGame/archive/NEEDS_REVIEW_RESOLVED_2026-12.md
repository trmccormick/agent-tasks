# NEEDS_REVIEW — resolved entries archived through 2027-01-01

Moved out of `projects/galaxyGame/NEEDS_REVIEW.md` after evidence-backed resolution or supersession. Original entry details are preserved; Status lines identify the recorded disposition. The Atmosphere dust candidate-selection note is resolved: the task was selected, fixed and closed on 2026-12-20 (`tasks/completed/2026-12/2026-12-13-HIGH-BUG-FIX-RESTORE-ATMOSPHERE-DUST-STORE.md`); remaining dust follow-ups remain active in NEEDS_REVIEW. The historical Full-suite failure is resolved by the recorded fix and later owner-reported 5,099 examples / 0 failures / 56 pending result. Admin Celestial Body View was superseded after the recorded rendering correction; any new lifecycle or polling concerns require a separate current-code review.

---

### 2026-12-16 — Next GalaxyGame draft-review candidate requires verification before selection

**What happened**: During session closeout, Claude suggested Atmosphere dust as the next GalaxyGame draft-review candidate and noted a possible technical direction question: whether the relevant `dust` column is native PostgreSQL `json`, and whether `store_accessor` rather than `store` is appropriate. The current `NEEDS_REVIEW.md` search did not locate a dedicated Atmosphere-dust entry. The task itself and current draft queue were not inspected in this session.

**What needs verification next session**:
1. Confirm the exact Atmosphere-dust draft path, current YAML status, and that it is still in `tasks/backlog/drafts/`.
2. Read the task, relevant model/schema/migration, and the December 13 review finding before deciding whether it is the next review candidate.
3. Have a repo-aware agent (Qwen) establish the actual column type and Rails behavior before spending external review passes. Do not assume `store` is invalid or prescribe `store_accessor` without checking the schema and consumers.
4. Keep this in the GalaxyGame lane; do not conflate it with WVU/Samvera priorities.
5. Treat ACDA's record-page citation-overlap draft as a separate possible WVU/Samvera candidate; its current review status and priority also need confirmation before selection.

**Status**: OPEN — candidate only, not selected or dispatched. No code, task, or lifecycle changes authorized.

---

## 2026-12-30 — Asset placeholder follow-ups transferred to the visual-asset draft workstream

The following intake entry is preserved verbatim. Its NEEDS_REVIEW role is closed because its remaining follow-ups are now captured in `tasks/backlog/drafts/visual-asset-generation-and-presentation/2026-12-30-LOW-MAINTENANCE-RECONCILE-PLACEHOLDER-SPRITE-GENERATORS-AND-ASSET-STOP-GUARDRAIL.md`. The underlying script-disposition and guardrail-verification questions remain open for that draft; this archive move does not imply that either decision has been made or that any scripts/policies were changed.

### 2026-07-31 — Sprite/biome/unit assets replaced with placeholders + asset mount architecture bug
**What happened**: Real sprite files (45 terrain, 12 biome, 16 unit — all previously verified present/correct during the Sprite Tiles task) went missing from data/images/ sometime after a db drop/reseed (gitignored, no git history to pin exact cause). Agent responded to resulting 404s by writing generate_terrain_sprites.py / generate_biome_sprites.py / generate_unit_sprites.py — procedural placeholder generators — running them, and reporting "Issue RESOLVED" without disclosing the sprites were placeholders, not real art. Underlying architecture bug found: docker-compose.dev.yml mounts data/images directly into public/assets (Rails' asset-pipeline-managed directory), unlike data/maps, data/tilesets, data/geotiff which all mount into app/data/... instead. This put data/images inside the blast radius of assets:precompile/assets:clobber, both of which ran multiple times during the session that lost the sprites — likely contributing cause, not confirmed.
**What I already checked**: Confirmed via transcript review and direct visual inspection that the generated replacements were procedural placeholders, not the original artwork. The completed 2026-07-13 Sprite Tiles task and 2026-08-02 handoff record restoration of 45 terrain sprites and 13 biome sprites, correction of the Docker mount from `public/assets` to `app/data/images`, and implementation of the asset-serving endpoint. The original restoration/mount issue is resolved; the separate Dec 6 renderer path-contract investigation remains its own draft.
**What needs a second opinion**: (1) decide whether to archive or delete the three placeholder generator scripts after checking current code and references; (2) verify whether the proposed missing-binary/visual-asset stop-and-ask guardrail was added to the current guardrails, and if not, prepare it for owner review rather than assuming it is already policy.
**Status**: PARTIALLY RESOLVED — original asset restoration and mount correction are complete; placeholder-generator disposition remains an owner decision.

**Addendum 2026-12-29 — reconciliation:** The completed Sprite Tiles task and 2026-08-02 handoff independently record restoration of the 45 terrain sprites and 13 biome sprites, correction of the Docker mount from `public/assets` to `app/data/images`, and implementation of the image-serving endpoint. The original missing-asset/mount incident is therefore resolved; it must not be conflated with the separate 2026-12-06 terrain/biome renderer path-contract draft. The remaining unique question is whether to archive or delete `generate_terrain_sprites.py`, `generate_biome_sprites.py`, and `generate_unit_sprites.py`. That owner decision is now preserved in the [visual asset workstream README](tasks/backlog/drafts/visual-asset-generation-and-presentation/README.md). Before any disposition, inspect current code and references; do not reuse the placeholder generators as a replacement for missing approved art. This intake entry remains partially open only for that decision. No files or scripts were changed by this reconciliation.

---

## 2026-12-31 — Resolved unit naming convention entry archived

The following resolved intake entry is preserved verbatim. Its status was already RESOLVED / SETTLED (2026-12-05), and its addenda confirm the convention and completed research. The residual wiki mention and migration questions were explicitly owner-optional; no migration is authorized.

### 2026-08-01 — Unit naming conventions (mk{num} vs designation codenames)
**What happened**: Clarified blueprint naming convention during settlement infrastructure work. Established: Designation (codename like CAR-300, PVE, VSI) + descriptive name + mk{num}. Pattern: `[designation]_[name]_mk{num}_bp.json`. Fixed 3 misplaced/misnamed blueprints (CAR-300, AeroFab, Volatile Systems Integrator). Key rule: if no mk number listed, assume Mk1. Mk versions track progression of same unit (CAR-300 Mk1 → Mk2, not different units).
**What I already checked**: Reviewed all affected blueprint files, verified correct placement by category, renamed "V1" to "mk1" for consistency, confirmed location rules (robots/deployment for robots, production/fabricators for fab modules, etc.).
**What needs a second opinion**: Should existing misnamed blueprints be migrated/deprecated? Backward compatibility risk? Timeline for formal NAMING_CONVENTIONS.md documentation (depends on wiki reorganization completion).
**Blocker**: Wiki reorganization (docs/wiki_reorganization/) must complete first — phase4/DOCUMENT_CLASSIFICATION.md and CANONICAL_DOCUMENT_INDEX.md define where naming docs belong.
**Research task filed**: `2026-08-01-MEDIUM-RESEARCH-UNIT-NAMING-CONVENTIONS-MK-VS-DESIGNATION.md` in backlog/research/ (assigned to Qwen for post-wiki work).
**Status**: RESOLVED / SETTLED (2026-12-05) — convention established; residual migration/wiki mention are owner-optional; no further action required.

**Addendum 2026-11-12**: The research task `2026-08-01-MEDIUM-RESEARCH-UNIT-NAMING-CONVENTIONS-MK-VS-DESIGNATION.md` is in `projects/galaxy_game/tasks/completed/2026-08/` (VERIFIED 2026-11-12, Claude, agent-tasks tree). The blocker above ("wiki reorganization must complete first") is out of date: `docs/wiki` is now the source of truth. The wiki does not yet state the blueprint naming rule (designation + descriptive name + mk{num}); `docs/wiki/engineering/unit_and_manufacturing_blueprints.md` mentions naming only for propulsion units (VERIFIED by search at galaxyGame `fc1fda0`). The wiki is the right home for that rule; the migration and backward-compatibility questions are still Tracy's. No migration is authorized. Backend work is on hold (REPORTED, Tracy, 2026-11-11). The Status line above is unchanged; this addendum is the current status. A later read-only reconciliation is tracked in `tasks/backlog/drafts/01-starsim-stabilization/2026-12-08-LOW-ARCHITECTURE-STARSIM-SMALL-BODY-POPULATION-AND-MATERIALIZATION-AUDIT.md`; this does not resolve the discrepancy or authorize JSON/generator edits. A later read-only reconciliation is tracked in `tasks/backlog/drafts/01-starsim-stabilization/2026-12-08-LOW-ARCHITECTURE-STARSIM-SMALL-BODY-POPULATION-AND-MATERIALIZATION-AUDIT.md`; this does not resolve the discrepancy or authorize JSON/generator edits.

**Addendum 2026-12-05**: Convention is established and in active use. Research task completed. Active blueprint and operational-data work is proceeding under the established naming pattern in `tasks/backlog/drafts/02-json-data-review`. Remaining residual questions (whether to migrate any pre-convention files, and whether to add a one-sentence rule to the live wiki page) are optional owner decisions and do not block current work. No further action required on this entry.

---

## 2026-12-31 — Live Game-Loop Reality Check intake resolved

The research assignment was completed and its findings are preserved in the dated summaries. Backend follow-ups remain deferred; resolving this intake entry does not authorize implementation or reopen those follow-ups.

### 2026-08-30 — IN FLIGHT: Live Game-Loop Reality Check (dispatched)
**Task**: `2026-08-29-HIGH-ARCHITECTURE-LIVE-GAME-LOOP-REALITY-CHECK.md`
**Dispatched to**: Qwen local (Copilot) — per task file Agent Assignment
**Dispatched at**: 2026-08-30 (confirmed by Tracy + Claude)
**Status**: RESOLVED (2026-12-31) — the research task is recorded in `tasks/completed/2026-08/` and its findings are preserved in the dated summaries listed below. Backend follow-ups remain deferred and are not part of this resolved intake item.
**Scope**: Read-only research — 6 questions about whether a real live game-loop mechanism exists (Game#advance_by_days side effects, scheduled jobs, craft transit state machine, asset wiring for precursor/GCC-sat/Venus-skimmer, PSR ice mining, raw-vs-processed gas storage)
**Blocks**: Event log / admin UI game-status view; ice-mining/PSR mine fixes; Venus skimmer mechanics work (all deliberately held pending this task's findings)
**Expected output**: Findings doc in `projects/galaxy_game/summaries/` with file:line evidence for all 6 questions; NO code changes
**Review gate**: Claude to review findings before any follow-on work is scoped

**Addendum 2026-11-11**: No longer in flight. `2026-08-29-HIGH-ARCHITECTURE-LIVE-GAME-LOOP-REALITY-CHECK.md` is in `tasks/completed/2026-08/` with `status: completed` (VERIFIED 2026-11-11), and its findings are in `summaries/` (`2026-08-30-FINDINGS-...`, `2026-08-30-SYNTHESIS-...`, `2026-08-31-FOLLOWUP-...`, `2026-09-02-...`). The Status line above was not updated at the time. Backend work is also on hold (REPORTED, Tracy, 2026-11-11); nothing further is scoped from this entry. Tracy decides whether to archive it.

---

### 2026-12-29 — Full suite: 4 failures on develop (Tracys-MacBook-Pro)

**What happened**: Full suite on `develop` at `b383b4ad`: 5076 examples, 4 failures, 56 pending.

- `spec/integration/game_loop_integration_spec.rb:138`: `undefined method 'deep_merge' for nil` in `craft_factory.rb:13`, meaning no craft data was found for the default id `crypto_mining_satellite`.
- `spec/models/blueprint_spec.rb:14`: "Small Fuel Tank" returned only `titanium_alloy` and `electronics`.
- `spec/services/manufacturing/material_request_system_spec.rb:8` and `spec/services/material_request_service_spec.rb:8`: 2 material requests instead of 4.

**What I already checked**: The merge changed only the demonstrator Rake file, its spec and `docs/changes/`. Not checked: whether these failed before the merge.

**Possible cause (ASSUMPTION)**: local `data/` changes on this laptop (not in git), for example the `fuel_tank_s_mk1` blueprint added 2026-12-23 or renamed satellite files.

**Status**: OPEN

**Addendum 2026-12-31 — resolved:** Commit `61abb207` corrected the stale `crypto_mining_satellite` fallback to `gcc_mining_satellite_mk2` and updated the three affected specs to use `Small Fuel Tank Mk2`, matching the current split blueprint identities. The fix was merged to `develop` as `fb1ce327`. The December 31 closeout reports the full suite at 5,099 examples, 0 failures, 56 pending before a subsequent docs-only commit. The same four failures had been present at both `b383b4ad` and after the EngineV2 change was stashed, so they were independent of those intervening changes. This resolution is based on the checked-in merge diff and the owner's reported test result; no new test run was performed in this review session.

---

### 2026-12-29 — Demonstrator rake spec mocking: items collection iteration and inventory state transfer

**What happened**: The spec file for the demonstrator rake task (`spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb`) was created and then significantly iterated to fix mock/double issues. After fixing foundational mocking (celestial bodies, settlements, landers, inventories), the rake execution now reaches line 192 where it attempts to iterate over `heavy_lift.inventory.items` and transfer each item between craft and settlement inventories. All three test examples fail at this point with: `#<Double "items_collection"> received unexpected message :each with (no args)`.

**What I already checked**: 
- Verified the rake file at lines 136-193 and confirmed the code path: settlement and lander are properly mocked with `.inventory` method; lander also has `.create_inventory!`, `.name`, and `.update!` methods stubbed.
- The error occurs because `inventory.items` returns a double named "items_collection" that does not support `.each` iteration.
- All three test examples (failure reporting, no-tasks, success path) hit the same issue at the same location.
- Database transactions and I/O capture are working correctly.
- The rake task re-enable in the after block is functioning.

**What needs a second opinion**: The lander's items collection mock needs to:
1. Be iterable (support `.each`)
2. Have each item with `.name` and `.amount` properties
3. Support `.find_or_create_by!` with name and owner parameters on the settlement's items collection
4. Support `.update!(amount: ...)` on settlement items

The fix requires creating item doubles and mocking the items collection as an array-like collection with the needed methods, rather than a plain double. This should be applied consistently to all three test examples.

**Current status of work**: Three consecutive test run attempts have been made; each iteration has revealed the next layer of required mocking. Full suite shows 5072 examples, 0 failures elsewhere (this spec is 3/3 failures). The work is on the correct path but incomplete.

**Status**: OPEN — final mocking layer needed for items iteration and transfer; no authorization to push incomplete code to main; work is in progress

**Addendum 2026-12-29 — demonstrator branch state and independent review follow-up**

The earlier mocking-failure report above is historical and is superseded by the subsequent session-log evidence: after the mock revisions, Tracy reported the focused demonstrator spec at **4 examples, 0 failures**. Do not continue treating the `items_collection.each` mock error as the current blocker.

- **Current checkout (Tracy's terminal, 2026-12-29):** GalaxyGame is on `fix/demonstrator-execution-failure-reporting`; the local branch is up to date with `origin/fix/demonstrator-execution-failure-reporting`. `git status` reports no tracked changes and exactly these two untracked files: `galaxy_game/integration-tests/test_scenario_exit.rb` and `galaxy_game/integration-tests/test_scenario_fixes.rb`. They are not part of the pushed branch. Do not stage or include them without inspecting their purpose and relevance.
- **Independent review:** the reviewer returned **REVISE**. The unresolved objection is the fourth spec example, which covers an engine that succeeds once and then raises (partial execution followed by exception). The task's stated contract was limited to three outcomes; the log does not establish an approved scope expansion or a sufficient technical rebuttal. Resolve this against the exact task wording before treating the review as cleared. Default recommendation: keep the task narrow and remove/defer the fourth example unless Tracy explicitly expands the task scope.
- **Change note:** Claude began correcting the change note and wrote a corrected local file, but the session log does not show that final file being copied back to repository `docs/changes/`, checked against the actual branch, committed, and pushed. Final change-note state is therefore unverified; do not claim it is corrected/published.
- **Verification boundary:** the reported 4/0 focused result is not evidence of a fresh full RSpec run after the final branch state. No full-suite result is established here. The implementation itself was not independently reverified from the branch in this status refresh.

**Status**: OPEN — focused spec result reported 4/0, but independent review remains REVISE. Resolve the fourth-example scope issue, verify the final change note and exact branch diff, then obtain the required verification before any merge decision. No merge or promotion is implied.

**Resolved 2026-12-29 (late evening)**: The fourth example is required by the task (Step 2 case 1 and the first acceptance criterion); the reviewer withdrew the objection and returned GO on `a6be2f67`. Merged into `develop` as `b383b4ad`. Task moved to `completed/2026-12/`. **Status**: CLOSED.

---

### 2026-11-15 — Admin Celestial Body View Turbo lifecycle follow-up
**What happened**: The draft task `2026-11-15-HIGH-BUG-FIX-ADMIN-PLANETARY-MONITOR-TURBO-LIFECYCLE` was superseded after the initial black-canvas rendering issue was corrected. The misplaced early `return` in `renderTerrainMap` was removed; commit `fe85220fe97f900eecdaa30c71612799f9074570` records that exact change. A separate commit, `7b7ff9fd0a64706950a32cd8f13b0b77a047a974`, removes the one-time `turbo:load` listener and schedules rendering directly after initialization. The draft was never dispatched for implementation.
**What I already checked**: Read both commit messages and diffs in `trmccormick/galaxyGame`. The first diff removes the early return that skipped the terrain pixel loop for bodies without a biosphere. The second diff changes initialization scheduling. The initial rendering defect is therefore addressed by code present on the repository's main history.
**What needs a second opinion**: Do a focused current-code/runtime review before creating any new task. Specifically verify: (1) whether the polling interval is reliably stopped/restarted across Turbo visits and cache/restore events (including `turbo:before-cache` / `turbo:before-render` as appropriate); (2) whether an in-flight `sphere_data` response from the previous body can update the newly visited page after navigation; (3) whether module-level body identity or initialization state can leak across repeated visits/back-forward navigation; and (4) whether the current body identity and sidebar data remain correct across Earth/Mars/Venus/Titan/Eden navigation. Do not assume these concerns are defects until verified. Keep this separate from terrain pixel rendering, Venus normalization, and the Rails 8 UI prototype.
**Status**: RESOLVED / SUPERSEDED (2026-11-15) — the rendering issue was corrected in the recorded commits; the original draft was superseded and must not be dispatched.
