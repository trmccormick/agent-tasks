# GalaxyGame branch consolidation review log

**Started:** 2026-12-22  
**Application repository:** `trmccormick/galaxyGame`  
**Coordination repository:** `trmccormick/agent-tasks`  
**Tracking branch:** `main`  
**Purpose:** Preserve a durable, branch-by-branch record of content review before any branch retirement.

## Governing rules

- Review every branch for unique code, documentation, data, tests, configuration, and useful history before deciding its disposition.
- A commit being absent from another branch's ancestry does **not** prove its content is absent. Squash merges, cherry-picks, and equivalent edits can make content present under different commit IDs.
- Compare actual file contents and relevant diffs against current `main` and `develop`; inspect related pull requests and historical context.
- If useful content is missing, identify exactly what should be moved and where. Do not move it until the appropriate destination and method are clear.
- Do not delete, rename, merge, or otherwise retire any application-repository branch during this review without Tracy's explicit approval.
- Do not infer local clone, worktree, uncommitted, or unpublished state from GitHub. Local safety checks remain necessary before any eventual deletion.
- Keep `main` as the active supported Rails 8 branch, `rails7-deprecated` as the preserved Rails 7 baseline, and `develop` as the integration branch. New task branches should be based on `develop`; promotion to `main` remains a separate approval.
- Keep the open Marketplace regression-test PR separate from general branch cleanup until its focused validation and review are complete.

## Baseline observed on GitHub

Latest refs from the remote audit:

- `main`: `137b17a6ab45ee8dbc18d24f81248082d5d64655` (refreshed 2026-12-22)
- `develop`: `23c25464508df8f3ece4ff75ad5f37b628483acc` (unchanged at refresh)
- `fix/factory-before-build`: `f71ba79563f070bd8c23cc4ec1fc2174f1674d16` (known, authorized, active RSpec-fix branch; created by Claude under the agreed workflow; preserve pending completion and independent review)
- `rails7-deprecated`: exists; preserve.
- `test/recover-marketplace-npc-matching-coverage`: open PR #6; preserve pending validation/review.

At the initial audit, `develop` was two commits behind `main`. A later remote refresh shows it is now **four commits behind `main`**, with zero commits ahead. Important correction: the earlier statement that the compare showed “no changed-file divergence” was too broad. A comparison with `develop` as base and `main` as head identifies four main-only commits touching seven documentation paths. This is consistent with `develop` being an ancestor of `main`; it means there are no develop-only commits to preserve, not that main has no intervening file changes. A fast-forward is a possible later alignment action, but it has **not** been performed. The new `fix/factory-before-build` branch is based on `develop`, six commits ahead of it, and four commits behind current `main`; it has not yet received the same full content-reconciliation review as the older branches.

Remote GitHub state is not a substitute for checking local clones, worktrees, and uncommitted changes.

## Branch inventory and review status

The original remote inventory contained 17 branches; the refreshed inventory contains 18:

| Branch | Current review status | Content / disposition notes |
|---|---|---|
| `main` | Canonical | Active Rails 8 branch; preserve. |
| `develop` | **Ancestor of main — alignment pending** | Fresh `develop...main` comparison confirms `develop` is zero commits ahead and four behind `main`; all four commits are main-only, so there are no develop-only commits to preserve. Those four commits touch seven documentation paths: `docs/wiki/infrastructure/README.md`, `docs/wiki/infrastructure/worldhouse_engineering.md`, `docs/wiki/infrastructure/worldhouse_settlement_gameplay_intent.md`, `docs/wiki/logistics/financial_engine.md`, `docs/wiki/services/ai_manager.md`, `docs/wiki/services/multi_settlement_resource_coordination.md`, and `docs/wiki_reorganization/economy/05-launch-and-operational-fees.md`. The commits record the multi-settlement resource-coordination harvest, Worldhouse gameplay-intent harvest, provisional economic-charge design intent, and marking legacy fee rates as unadopted pending review. A fast-forward is possible because `develop` is an ancestor of `main`; it has not been performed and remains a separate user-approved operation. |
| `fix/factory-before-build` | **Known / authorized / active — preserve; independent review after RSpec work completes** | Remote comparison against `develop` shows six commits ahead and zero behind, with ten changed paths (five application files and five spec/factory files). The six-commit sequence begins with `Fix nil errors from before(:build) in planet factories` and includes targeted fixes to Map Studio size averaging, Brown Dwarf properties, terrestrial-planet name validation, mission-planner parameters, an Item spec fixture, `ResourcePlanner#prioritize_oxygen_refill` visibility, a NetworkOptimizer fixture, and a final extra-line adjustment. This is known, authorized active RSpec-fix work created by Claude in accordance with the agreed workflow; it is not unexpected, orphaned, or a cleanup candidate. The user confirms Claude followed the workflow rules. The six commits and ten changed paths are inventoried, but their eventual content disposition remains to be assessed. Once the RSpec-fix work is complete, conduct a separate independent review against the project review guidelines (with this assistant as the likely reviewer, since Grok and Claude participated in the work directly with the user or through Qwen). That review should assess correctness, regressions, test coverage, and whether application-code changes should remain with the test fixes or be separated. Runtime validation and review completion are future gates, not claims about the current state. It is four commits behind current `main`, because `main` has advanced independently. Preserve; do not merge or delete. |
| `rails7-deprecated` | **Preserve — intentional historical baseline** | Fresh comparison confirms a separate, diverged history (247 commits ahead and 42 behind `main`), with the expected older Rails 7-era source/docs. It is not a cleanup/deletion candidate; do not merge its application code into Rails 8 `main`. |
| `test/recover-marketplace-npc-matching-coverage` | **Source review complete — tests-only; focused Docker RSpec pending** | Current compare against `main` reports one commit ahead, two behind, and one changed file: `galaxy_game/spec/models/market/marketplace_spec.rb` (+58/-13). Re-read the branch spec against current `Market::Marketplace`, `Market::NpcPriceCalculator`, and `Market::Order`: the added examples align with the implementation's synthetic NPC order fields, 1,000-unit cap, zero/nil bid rejection, and enum-backed `sell?` path; the existing buy-side no-match expectation also matches the documented implementation boundary. No source-level mismatch was identified in this pass. PR #6 remains open. This is not runtime validation: the focused spec still must run through the repository's Docker Compose workflow before any merge decision. Preserve; do not merge or delete. |
| `chore/remove-application-needs-review-register` | **Reviewed — content reconciled** | Its sole change deleted `docs/wiki/NEEDS_REVIEW.md`. PR #3 is merged; deletion is reflected in current history. No code or documentation needs moving. Do not delete branch yet. |
| `docs/harvest-multi-settlement-resource-coordination` | **Reviewed — all net content reconciled** | Branch-vs-`main` comparison shows exactly two branch-side file changes: the 205-line `docs/wiki/services/multi_settlement_resource_coordination.md` page and its 2-line cross-link in `docs/wiki/services/ai_manager.md`. Both files have identical blob SHAs on the branch and `main` (`3cc529e…` and `6397c6b…`, respectively). The coordination page explicitly records that its design was harvested from `docs/multi-system-resource-coordination` on 2026-12-22. No remaining net branch content needs transplanting. This completes content review only; branch remains untouched and is not approved for deletion. |
| `docs/harvest-worldhouse-gameplay-intent` | **Reviewed — all net content reconciled** | Branch-vs-`main` comparison reports three branch-side paths: `docs/wiki/infrastructure/README.md`, `docs/wiki/infrastructure/worldhouse_engineering.md`, and `docs/wiki/infrastructure/worldhouse_settlement_gameplay_intent.md`. Each was fetched from both refs and has an identical blob SHA (`811d1cb…`, `dd17c5b…`, `ef68116…`). The 178-line gameplay-intent page and both index/engineering edits are already byte-for-byte represented in `main`; no content move is needed. Branch remains untouched; retirement not approved. |
| `docs/multi-system-resource-coordination` | **Reviewed — useful content harvested; older snapshot superseded** | Branch-vs-`main` reports three commits ahead and 928 behind, with two changed paths: `ai_manager.md` and `multi_settlement_resource_coordination.md`. The latter's 197-line branch version is retained in the 206-line canonical `main` page, with added current-status/evidence-boundary notes and historical labels. The 777-line branch AI Manager snapshot is an earlier version of the current 1,104-line page; line comparison shows the old material is carried forward except a few statements replaced by newer, more accurate status/mission wording. No unique content requiring a transplant was identified. Branch remains untouched; retirement not approved. |
| `docs/worldhouse-settlement-gameplay-intent` | **Reviewed — gameplay content reconciled; provenance entry awaits owner decision** | Seven branch-side commits and seven changed paths. The `worldhouses.md` page is represented by the renamed/current `worldhouse_settlement_gameplay_intent.md`; substantive content matches, with only title/status/boundary wording revised. Settlement infrastructure, Terraforming Seeds, Player View, and wiki/index content are carried forward in current pages or related current pages. The branch's 2026-11-22 Worldhouse harvest/provenance entry is absent from current `docs/wiki/migration_log.md`; if approved, adapt it and update the page reference to `infrastructure/worldhouse_settlement_gameplay_intent.md`. No application-repo edit made pending approval. Branch remains untouched; retirement not approved. |
| `reconcile/rails7-docs-into-rails8` | **Reviewed — all content represented in current main** | Fresh comparison shows one branch-side commit and 42 changed paths (documentation/reference only). Of those, 38 files have identical blob SHAs on branch and `main`, including the 1,375-line migration log and new `lunar_construction_equipment.md`. The four differing files are earlier snapshots; current `main` retains the branch content and adds later material. The few old UI07 Admin/Player lines were superseded by the current three-part Admin mission-tooling model and current Player mission-profile policy. No missing content or code was identified. Branch remains untouched; retirement not approved. |
| `main-backup-old` | **Code/docs reconciled; tax/fee design and legacy wording cleanup remain open** | ResourceDeposit model/migration/factory/spec are already in current `main` (migration/factory/spec exact; model differs only in Rails 8 enum syntax). Marketplace branch code is older than main; main has safer nil-price handling and separates lookup from condition creation. Most useful regression coverage is in open PR #6. Its misnamed `Logistics-and-Hauling.md` contains an EVE Online-derived PLEX fee schedule; do not transplant its rates or treat them as policy. Current `main` now has an explicit 2026-12-22 disclaimer in `05-launch-and-operational-fees.md` that the historical rates are not adopted, and `financial_engine.md` records provisional optional charges (sales tax, listing fee, port lease, reprocessing/refining, docking, repair) with authority, triggers, valuation, payer, recipient, and rates left open. However, the old SCC/broker/sales/transaction/corporate rates remain visible in the legacy fee tables and player/admin audience bullets beneath the disclaimer, so the page still needs a careful wording cleanup after the design review. The old branch's `GUARDRAILS.md` also contains a potentially useful service-economy idea: player/docked-craft processing services may charge usage fees, and player infrastructure contributions may earn storage/processing fees while paying rent for space. The current provisional page captures related docking/repair/port/processing charges but does not clearly preserve this player-provider/space-rental relationship; verify whether it is already documented elsewhere before deciding whether to harvest. No code needs transplanting. Branch itself not retired. |
| `original-incomplete-java-version` | **Permanently protected — historical Java-era GalaxyGame** | Two unique commits modify only whitespace/formatting in `src/fileManager/readSAV.java` and `src/galaxy/sun.java`; no functional code changes. The branch preserves an early Java-era version of GalaxyGame and its historical provenance. It is not a source to harvest into current Rails GalaxyGame and must not be merged, harvested, or deleted as part of this cleanup. |
| `worktree-2025-12-18T01-13-33` | **Reviewed — backup artifacts only** | One branch-side commit; nine added files all have `.old`, `.old2`, or `.new` backup suffixes. They are obsolete controller/model/migration/seed/spec/TerraSim snapshots. Current equivalents or successor architecture exist for simulation controller, Item specs, TerraSim Simulator and its service specs; old Resource, Domes, and TerraSim prototypes have no active counterpart. No unique active behavior or design content needs recovery. Branch remains untouched; retirement not approved. |
| `backup-lost-main` | **Reviewed — old task files are completed/cancelled and current intent is preserved** | Tree comparison finds nine files removed from current `main`: five completed Shell/Seal Printing task records and four cancelled Job-model-unification tasks. The cancellation decision is preserved in current `docs/agent/tasks/TASK_OVERVIEW.md` and architecture docs; completed work is reflected in current code/history. No unique active code or design needs transplanting. Branch remains untouched; retirement not approved. |
| `docs-planetary-phase1` | **Reviewed — old mission v1/UI snapshot; no active content to transplant** | No branch-only commits; 2,403 behind `main`. 161 paths exist only in the old tree: 142 task docs, nine v1 mission/contract/market JSONs, one generated AOL-732356 system JSON, old tileset config/JS, and four agent status/rules docs. Of 169 task Markdown files, 125 have exact basename matches in agent-tasks; mission-specific exceptions (mission-plan optimization, mission/AI Manager alignment, operational escalation) have date-prefixed equivalents in the agent-tasks phase08 archive. Remaining unmatched tasks are old UI/terrain/testing/completed work orders, categorized in the July 4 agent-tasks review and superseded by current docs/code. Current Missions V2 guidance explicitly says v1 material is a source of reusable examples, not a one-for-one conversion. The Super-Mars/AC-B1 and wormhole v1 packages are historical, not active mission definitions; AOL-732356 is a replaceable generated instance, not canonical Eden. No active content needs transplanting; retain history only. |
| `planetary-view-phase1` | **Reviewed — legacy UI prototype/assets only** | Two commits ahead of `docs-planetary-phase1`, no commits ahead of `main`; 2,401 behind. Shares the same 142 old task docs and nine v1 mission/contract/market JSONs. Adds only an in-memory placeholder `AiDecision` model with hardcoded sample decisions, an older canvas/tileset `surface_view.js`, a `.current` monitor-view snapshot, CSS/view prototypes, and legacy Freeciv-style tileset assets/specs. These do not represent current runtime code; current UI and mission architecture are newer. No active code or documentation needs transplanting. |
| `upgrade/rails-8.2` | **Reviewed — old review register content reconciled** | No branch-only commits; 16 behind `main`. Its only file present on the branch but removed from current `main` is `docs/wiki/NEEDS_REVIEW.md`. Its 404-line register is represented in `agent-tasks/projects/galaxyGame/NEEDS_REVIEW.md`; the one non-identical Dec 20 travel/movement section is now represented by `docs/wiki/engineering/travel_and_movement.md` and the Dec 19 Travel/Movement capability-review draft. No content needs transplanting. Branch remains untouched; retirement not approved. |

## Review notes: first completed branch

### `chore/remove-application-needs-review-register`

- Unique tip commit: `5e5d548f94e6c2a282af0fd8e543d612b281ac66`.
- PR #3: merged into `develop`; merge commit `23c25464508df8f3ece4ff75ad5f37b628483acc`.
- The change removes only `docs/wiki/NEEDS_REVIEW.md` (403 lines).
- The PR states the review register belongs in `agent-tasks`, not the application repository.
- Current `main` reflects the deletion. No branch content needs to be moved.
- Review complete for content reconciliation; branch retirement is not authorized or performed.

## Review notes: second branch completed

### `docs/harvest-multi-settlement-resource-coordination`

- Unique tip commit: `1248dd71515dba5232b3aa2a51b45e5e08eda2ea`, “Link AI Manager wiki to resource coordination reference”.
- Its tip commit adds a two-line cross-link in `docs/wiki/services/ai_manager.md`.
- Branch-vs-`main` comparison reports two commits ahead and two behind the merge base, with the resource-coordination page added and AI Manager link modified.
- A fresh branch-vs-`main` comparison reports exactly two branch-side changed paths: `docs/wiki/services/ai_manager.md` (+2) and `docs/wiki/services/multi_settlement_resource_coordination.md` (+205).
- Both files were fetched from both refs and have identical blob SHAs: AI Manager `6397c6b2d4a9ccbbb835a009e011c759fdef32e5`; resource coordination `3cc529e62f15b3f9f3144f004f3c31c1f3763faf`. The content is byte-for-byte identical.
- The resource-coordination page's own provenance note says its design was harvested from `docs/multi-system-resource-coordination` on 2026-12-22. This provides a clear handoff to the next source-branch review.
- The tip commit is `1248dd71515dba5232b3aa2a51b45e5e08eda2ea`, “Link AI Manager wiki to resource coordination reference”; its diff is exactly the two-line cross-link now present in `main`.
- The branch comparison reports two commits ahead and two behind the merge base. Its complete net file list is the two paths above; no additional branch-side net files are reported.
- The branch's older infrastructure index and Worldhouse engineering page snapshots differ from current `main`, but are older content, not branch-side additions to transplant. Current `main` carries later Worldhouse material.
- **Conclusion:** all net useful content from this branch is already represented in `main`; no move or code change is needed. Content review is complete. The GalaxyGame branch itself has not been merged, renamed, or deleted; retirement remains unapproved.

## Review notes: third branch completed

### `docs/harvest-worldhouse-gameplay-intent`

- Branch-vs-`main` comparison reports three commits ahead and one behind the merge base, with exactly three branch-side changed paths:
  - `docs/wiki/infrastructure/README.md` (+6 / -1)
  - `docs/wiki/infrastructure/worldhouse_engineering.md` (+4)
  - `docs/wiki/infrastructure/worldhouse_settlement_gameplay_intent.md` (+178)
- Each path was fetched from both refs. All three have identical blob SHAs and byte-for-byte identical content on the branch and current `main`:
  - Infrastructure index: `811d1cbe0fa3c8ed5a67eea813ab601d938f0d84`
  - Worldhouse engineering: `dd17c5b4fb09ba83ec6f9490e21fca7d20138b6e`
  - Worldhouse gameplay intent: `ef68116d5b5bbb65e08707dd803c071900c6d01e`
- The branch-side gameplay-intent page is not missing from the canonical wiki; its entire current content is already in `main`. The index and engineering-file changes are likewise already represented.
- **Conclusion:** all net content reported by the comparison is already reconciled into `main`; no move or code change is indicated. The GalaxyGame branch has not been merged, renamed, or deleted. Retirement remains unapproved.

## Review notes: fourth branch completed

### `docs/multi-system-resource-coordination`

- Branch-vs-`main` comparison reports three commits ahead and 928 behind the merge base, with exactly two branch-side changed paths: `docs/wiki/services/ai_manager.md` (+7 / -5) and `docs/wiki/services/multi_settlement_resource_coordination.md` (+196).
- The resource-coordination reference on this branch is 197 lines / 18,805 characters. The canonical `main` version is 206 lines / 20,641 characters. The main version explicitly records that its design was harvested from this branch on 2026-12-22. A line-level comparison shows the substantive requirements and safety constraints carried forward; `main` adds a current-status/evidence-boundary section and relabels the old source findings as historical and requiring revalidation. The removed “source verified” labels are appropriately qualified rather than lost content.
- The branch's AI Manager page is a 777-line / 79,925-character earlier snapshot; current `main` is 1,104 lines / 138,482 characters. Line-level comparison shows the earlier page's substantive content is carried into the current page, with the few old lines not carried forward replaced by newer, more accurate wording (including updated strategic/inter-settlement status, corrected cross-link paths, later HLT sequencing, and more precise Rake framing). Current `main` also contains later owner-confirmed design, EngineV2 sequencing, and source-reconciliation notes.
- The branch version of the resource page and the old AI Manager snapshot have different blob SHAs from current `main`, but this is expected: `main` contains the harvested content plus later edits. No unique useful content requiring a separate transplant was identified in the branch-side net diff.
- **Conclusion:** useful design content from this branch has been harvested and reconciled; older source-status assertions are superseded by explicit historical/evidence boundaries. No move or code change is indicated. The branch has not been merged, renamed, or deleted; retirement remains unapproved.

## Review notes: fifth branch reviewed; one documentation move remains

### `docs/worldhouse-settlement-gameplay-intent`

- Branch-vs-`main` comparison reports seven commits ahead and 950 behind the merge base, with seven branch-side changed paths: `docs/wiki/README.md`, `docs/wiki/infrastructure/README.md`, `docs/wiki/infrastructure/settlement_infrastructure.md`, `docs/wiki/infrastructure/worldhouses.md`, `docs/wiki/migration-log.md`, `docs/wiki/technical/biology/terraforming_seeds.md`, and `docs/wiki/ui/02_player_view_architecture.md`.
- `docs/wiki/infrastructure/worldhouses.md` (176 lines / 13,124 characters) has been replaced by the canonical `docs/wiki/infrastructure/worldhouse_settlement_gameplay_intent.md` (179 lines / 13,597 characters). A line comparison found only four old-only lines: the former title, its former status wording, and one link context. The substantive Worldhouse/settlement gameplay intent is carried forward.
- `docs/wiki/infrastructure/README.md` now links the renamed canonical page. Its old L1 magnetic-dipole summary is represented by the dedicated `artificial_magnetosphere.md` page; the old chemical hard-gate statement is superseded by current AI Manager/mission sequencing guidance.
- `docs/wiki/infrastructure/settlement_infrastructure.md` is substantially expanded in current `main`. The old Worldhouse/Settlement distinction, multi-structure orbital-settlement concept, and per-structure-market open question remain in the current page, with updated wording and additional design/code evidence.
- The branch's Worldhouse/Seed relationship section in `terraforming_seeds.md` has been reorganized. Current `terraforming_seeds.md` now has explicit sections for Worldhouse forms, keeping design layers distinct, atmospheric profiles, containment, and owner-confirmed Seed/Worldhouse gameplay. The former fixed-tier/binary framing is not retained; its useful distinction between a Seed's purpose and a Worldhouse's physical/environmental form is preserved in current owner-confirmed wording.
- The branch's Player View changes are represented in the current expanded `ui/02_player_view_architecture.md` and the related `player/space_and_surface_operations.md`. Current pages retain the separate Space context, Individual Craft Tracking, Fleet Manager, reusable Route Planner, distributed craft/operations, communications constraints, and Phobos/Deimos alternatives, with later corrections and expanded scope. The old wording is not a missing design requirement.
- `docs/wiki/README.md` and the infrastructure index have been updated to current page names and current wiki navigation. The old hyphenated `migration-log.md` path was renamed to `migration_log.md` in current `main`.
- **Outstanding content:** the branch adds a 2026-11-22 migration/provenance entry describing the Worldhouse and settlement gameplay harvest, the new page, related updates to Settlement Infrastructure / Terraforming Seeds / Player View, and the explicit non-adoption of rigid Seed-versus-Worldhouse and background-only interaction framing. That entry is not present in current `docs/wiki/migration_log.md` (searched by title and distinctive phrases). The current log contains other 2026-11-22 records, but not this harvest record. Recommend transplanting/adapting this record into `docs/wiki/migration_log.md`, updating the page reference to `infrastructure/worldhouse_settlement_gameplay_intent.md`. No application-repository edit has been made; this move awaits authorization.
- **Conclusion:** gameplay and index content is reconciled; the migration-history record is the one identified missing documentation item. Keep this branch's review status open until that record is either moved or explicitly declined. The branch has not been merged, renamed, or deleted.

## Review notes: sixth branch completed

### `reconcile/rails7-docs-into-rails8`

- Fresh branch-vs-`main` comparison reports one branch-side commit, 16 commits behind, and 42 changed paths. The changes are all documentation/reference paths; no application code, tests, or runtime configuration appears in the branch-side file list.
- All 42 paths were fetched from both refs. **38 files have identical blob SHAs** on the branch and current `main`, including `docs/wiki/migration_log.md` (1,375-line branch-side addition), `docs/wiki/engineering/lunar_construction_equipment.md` (84-line new page), and the other updated wiki/reference pages.
- Four files differ because current `main` has since evolved them:
  - `docs/wiki/infrastructure/worldhouse_engineering.md`: branch 272 lines, current main 276; line-level comparison found no branch-only content, only four current additions.
  - `docs/wiki/services/ai_manager.md`: branch 1,102 lines, current main 1,104; no branch-only content, only two current additions.
  - `docs/wiki/ui/03_admin_and_ai_manager.md`: branch 629 lines, current main 633; no branch-only content, only four current additions.
  - `docs/wiki/ui/07_mission_profiles_tasks_and_execution.md`: branch 217 lines, current main 235. The eight branch-only lines describe an earlier two-part Admin/Player responsibility framing. Current main has a revised three-part Admin model (shared catalog, NPC plan management, run monitoring) and explicitly describes Player-owned profiles and the shared execution system; the earlier intent is superseded rather than missing.
- The changed `docs/wiki/README.md`, engineering, infrastructure, logistics, markets, technical, UI, and migration-log paths that were not among those four have exact branch/main blob matches.
- **Conclusion:** all branch-side content is represented in current `main`, either byte-for-byte or in later revised wording. No content move or code change is needed. The branch has not been merged, renamed, or deleted; retirement remains unapproved.

## Review notes: seventh branch reviewed; legacy fee note needs disposition

### `main-backup-old`

- Branch-vs-`main` comparison reports two branch-side commits, 2,404 behind the merge base, and 18 changed paths: 11 old wiki pages, `docs/README.md`, and six application/model/spec files.
- **ResourceDeposit code is already present in current `main`:** `20260518120000_create_resource_deposits.rb`, the FactoryBot factory, and the model spec have identical blob SHAs. `resource_deposit.rb` differs only in Rails 8 enum declaration syntax (`enum :status, { ... }` in current main versus the older `enum status: { ... }`); its model behavior/validations are otherwise the same. No transplant is needed.
- **Marketplace implementation in the backup branch is older than current main.** Current main guards both `nil` and non-positive NPC prices (`npc_price && npc_price > 0`), while the backup's `npc_price > 0` would raise for nil. The backup's `current_market_condition` creates a row on lookup; current main uses a read-only `find_by` and creates a condition in the order-placement path. Do not restore the older behavior.
- The backup Marketplace spec contains useful synthetic NPC matching examples, but the open PR #6 branch already adds focused coverage for the synthetic NPC order's attributes, 1,000-unit cap, zero and nil bid handling, buy-side no-match, and enum-backed sell-order matching. This functionally covers the backup's main sell-matching regression intent. The backup's test expecting `current_market_condition` to create a missing row is obsolete under current main's lookup semantics. Keep PR #6 open for its own validation/review; do not transplant the old spec wholesale.
- The ResourceDeposit model, migration, factory, and spec therefore do not represent missing application code. No runtime test was executed as part of this read-only branch audit.
- The 10 older wiki references have current counterparts under the lowercase canonical structure: AI Manager Logic, Atmospheric Harvesting, Celestial Systems, Financial Engine, Market & AI Bootstrapping, Player Roles and Alignment, Resource & Market Logistics, Scenario Super-Mars, System Blueprints, and System Commands. These current pages have updated status/evidence and revised design; old assumptions should not be copied back over them. The branch's root `docs/README.md` is an older Rails 7-era overview; current main has a newer root docs index.
- **Tax/fee design is not yet resolved:** `docs/wiki/Logistics-and-Hauling.md` is misnamed; it contains an EVE Online-derived PLEX fee schedule (SCC surcharge 0.5%, broker fee 0.3%, sales tax 3.37%). The owner does not want to copy EVE's system or adopt those rates as GalaxyGame policy. This does not mean the broader tax/fee concept is rejected. The owner wants a practical model, not a copied EVE fee schedule. Current candidate mechanics are sales tax (percentage of market transaction value), market listing fee (percentage of listing value), lease/port charge for player-owned assets kept connected to a port, and reprocessing/refining fee (percentage of the value of materials processed). Personal income tax is not a core mechanic; if ever adopted, it may only make sense at a player's designated home location because players are mobile. Real-world sales/consumption, property/land, corporate/business taxes, and service fees are references for analysis, not a checklist to implement. Colony-government taxation and settlement-level charges administered through the AI Manager remain distinct possible layers; a corporation owning multiple settlements may potentially set shared charges across them. These are current design directions, not a completed ruleset. Existing references in `docs/GUARDRAILS.md` and `docs/wiki_reorganization/economy/05-launch-and-operational-fees.md` must be reviewed in that broader context. Do not transplant the EVE schedule or delete generic transaction-tax concepts by assumption. Any application-repository documentation edits remain a separate change requiring authorization.
- Other older pages contain assumptions now explicitly superseded or marked legacy: e.g. the old 0.80 warehouse threshold versus the current 0.70 code-verified cap, a fixed Earth import price used as a universal ceiling, and stale AI/system-command status claims. The current wiki marks the old resource/market notes as supporting/legacy and identifies the canonical market page as authority.
- **Conclusion:** no application code needs moving from this branch. The EVE-derived PLEX schedule should not be transplanted, but the tax/fee design question is not closed; real-world tax and local-fee models still need comparative design review. The branch has not been merged, renamed, or deleted; retirement remains unapproved.

## Review notes: eighth branch completed

### `original-incomplete-java-version`

- Branch-vs-`main` comparison reports two commits ahead and 3,296 behind, with exactly two changed paths: `src/fileManager/readSAV.java` and `src/galaxy/sun.java`.
- Neither file exists on current `main`. The SAV reader is legacy Java code dated December 8, 2015, parsing FreeCiv SAV map rows into the old Java `galaxy.map`/biome types. The `sun` class is a small Java star-data holder.
- The two unique commits were inspected:
  - `ef611b1dd5999e6cb1b538b3b80071e8c54d7a07` (“Update readSAV.java”) changes indentation/whitespace and the final newline only.
  - `21c93bc2ffab3d07c239b65f04fa225164728880` (“Update sun.java”) changes formatting and line layout only.
- No functional code changes, current Rails implementation dependency, or unique design documentation was identified. There is no reason to transplant these files into the active Rails application.
- **Conclusion:** no content move is needed. This branch is permanently protected historical provenance for the early Java-era GalaxyGame. Do not harvest it into the current Rails application, merge it, or delete it.

## Review notes: ninth branch completed

### `worktree-2025-12-18T01-13-33`

- Branch-vs-`main` comparison reports one branch-side commit, 3,087 behind, with nine added backup-artifact paths. Every path has a `.old`, `.old2`, or `.new` suffix:
  - `simulation_controller.rb.old`
  - `resource.rb.old`
  - `terra_sim.rb.new`, `terra_sim.rb.old`, `terra_sim.rb.old2`
  - `20240915001138_create_domes.rb.old`
  - `seeds copy.rb.old`
  - `item_spec.rb.old`
  - `terra_sim_spec.rb.old`
- `simulation_controller.rb.old` is a small Plant/Environment simulation controller; current `simulation_controller.rb` is a much newer celestial-body/TerraSim controller.
- `resource.rb.old` is an old Colony-owned resource model with random market pricing; no current `Resource` model exists. Current inventory/item/resource-deposit architecture is different.
- The three TerraSim snapshots are older prototype implementations. `terra_sim.rb.new` is a simple `TerraSim::Simulator` prototype, superseded by the current `galaxy_game/app/services/terra_sim/simulator.rb` and the current sphere-specific simulation services. The two `.old` variants are earlier, incompatible APIs. The old service spec targets `TerraSim` and its old instance-variable setters; current specs target `TerraSim::Simulator` and its component services.
- `create_domes.rb.old` creates a legacy `domes` table tied to `colony`; no matching current migration exists. Current Worldhouse/structure architecture is distinct. Do not restore this migration.
- `seeds copy.rb.old` is a manually assembled celestial-body dataset and helper implementation. Current `db/seeds.rb` builds Sol and Gaia through `StarSim::SystemBuilderService` from JSON. The old file is not the current source of truth and should not be merged into seeds.
- `item_spec.rb.old` is an older spec snapshot with commented-out examples and outdated setup. Current `item_spec.rb` has newer base-craft/inventory relationships and updated assertions; no unique active test behavior was identified.
- **Conclusion:** the branch contains only historical backup snapshots, not missing active code or design documentation. No file should be restored or transplanted. The branch has not been merged, renamed, or deleted; retirement remains unapproved pending the final branch inventory and local-state checks.

## Review notes: tenth branch completed

### `backup-lost-main`

- Tree comparison from this 689-commit-behind snapshot to current `main` identifies nine files that existed on the backup tree but were removed from current `main`:
  - Five completed Shell/Seal Printing task records (ConstructionJob geometry columns; service migration; two factory/status fixes; one moved-to-done stub).
  - Four cancelled May 1 Job-model-unification tasks (add construction types, migrate columns, replace ConstructionJob references, drop construction_jobs).
- The four cancelled tasks explicitly say the proposed unification was architecturally wrong: `ConstructionJob` is a permanent separate model for surface construction, while `Job` remains for manufacturing/processing. This decision is preserved in current `docs/agent/tasks/TASK_OVERVIEW.md`, `docs/architecture/simulation/construction_system.md`, and `docs/wiki/infrastructure/regolith_construction_and_printed_enclosures.md`.
- The completed Shell/Seal Printing records are historical task reports for work now reflected in the active ConstructionJob/service implementation and commit history. They do not contain missing current design or code.
- **Conclusion:** no transplant needed. All nine branch-only task records are completed or cancelled history; the durable architectural decision remains in current main. The branch has not been changed or deleted.

## Review notes: eleventh branch completed

### `upgrade/rails-8.2`

- Current `main` is 16 commits ahead; the branch has no unique commits. The only file still present in this branch tree but removed from current `main` is `docs/wiki/NEEDS_REVIEW.md` (404 lines).
- The old register's 404 lines were compared with `agent-tasks/projects/galaxyGame/NEEDS_REVIEW.md` (1,921 lines). All but one 2026-12-20 travel/movement section are exact line matches in the external register.
- That remaining section is now represented in current `docs/wiki/engineering/travel_and_movement.md` and `agent-tasks/projects/galaxyGame/tasks/backlog/drafts/travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md`. The current page preserves the three distinct movement domains, authoritative-state boundary, open implementation questions, HLT responsibility boundary, and explicit no-dispatch status.
- **Conclusion:** the old application-repo review register was externalized to agent-tasks; its final travel/movement content was reconciled into the current wiki and draft. No additional transplant needed. The branch has not been changed or deleted.

## Review notes: twelfth and thirteenth branches completed

### `docs-planetary-phase1` and `planetary-view-phase1`

- Both branches have **zero commits ahead of current `main`**; `docs-planetary-phase1` is 2,403 commits behind and `planetary-view-phase1` is 2,401 behind. `planetary-view-phase1` is exactly two commits ahead of `docs-planetary-phase1`.
- The old tree comparison identifies 161 paths present only in `docs-planetary-phase1` and 162 in `planetary-view-phase1`. The substantive non-task/non-asset paths are the same: old `simple_tileset_loader.js`, `surface_view.js`, `data/galaxy_game_tileset.json`, nine v1 mission/contract/market JSON files, one generated `aol-732356.json`, and old `docs/CURRENT_STATUS.md` / `docs/agent` rules/status files. The planetary-view branch additionally has `app/models/ai_decision.rb`.
- **Mission/data review:** the nine v1 JSONs describe the old Super-Mars / Alpha Centauri B-1 asteroid relocation, slag-propulsion, wormhole-discovery, contract, and market-manifest scenario. Current `docs/wiki/technical/missions_v2_current_plan_and_intent.md` explicitly says v1 missions are sources of reusable operational examples, not scripts to copy wholesale or convert one-for-one. Current mission data is under `galaxy_game/data/json-data/missions_v2/` (guides, profiles, tasks). The old v1 files are not current mission definitions and should not be copied into the active V2 library.
- Current Mars and orbital-body docs retain the useful broad settlement/asteroid-conversion concepts but explicitly qualify the old Phobos/Deimos relocation data: Tug Mk1 is for suitable smaller asteroids, not whole-moon relocation; Atlas/Moon Mover remains a separate proposed larger-body concept; no Mars moon path is selected. The old mission's fixed three-asteroid Phobos Pattern, 90% slag-propulsion claims, costs, durations, and AC-B1 targets are not validated current performance requirements.
- The old `aol-732356.json` is not in the current tree. Current `docs/architecture/systems/aol-732356.md` explicitly labels AOL-732356 as a historical generated instance, not the canonical definition of Eden; the selected Eden system may be replaced. No restoration of the old JSON is warranted.
- **Task-doc migration:** the old branch tree contains 169 Markdown files under `docs/agent/tasks/`; 125 have exact basename matches in the current agent-tasks repository. The mission-specific exceptions were also located under dated names in `projects/galaxyGame/tasks/review/phase08-shipyards/` (mission-plan optimization, mission/AI Manager alignment, operational escalation). The unmatched set consists of old UI/terrain/testing/completed records; the July 4 agent-tasks content-type review classified the old planetary-view UI task as superseded and identified most early review-folder content as stale or non-actionable. No task file should be restored to the application repository.
- `planetary-view-phase1` adds an `AiDecision` class that is explicitly an in-memory placeholder with hardcoded Mars/Europa sample decisions, not an ActiveRecord model; the canvas `surface_view.js` is an older nine-tile image renderer; the `.current` monitor view and SCSS are UI snapshots; the large `public/tilesets` collection is a legacy Freeciv-style asset set. These are superseded by current UI architecture and are not current runtime dependencies.
- **Conclusion:** no active code, current mission definition, or required documentation needs transplanting from either branch. The old mission/data/UI content remains in Git history because both branch tips are ancestors of `main`. Branches remain untouched; retirement can be considered only in the final retirement phase after local-state checks and explicit authorization.

## Owner clarification — settlement and colony taxation (2026-12-22)

The EVE Online PLEX fee schedule (0.5% surcharge, 0.3% broker fee, 3.37% sales tax) is an example of an existing game's arrangement, not fixed GalaxyGame policy and not a set of rates or mechanics to copy. The owner's practical candidate charges are: (1) sales tax, a percentage of market transaction value; (2) market listing fee, a percentage of listing value; (3) lease/port charge for player-owned assets kept connected to a port; and (4) reprocessing/refining fee, a percentage of the value of materials processed. These are proposed mechanics, not finalized implementation rules. Personal income tax is not a core candidate; it was an example of local tax variation and could only be considered optionally at a player's designated home location, given player mobility. Colony-government taxation and settlement-local charges remain distinct concepts; settlement charges may be administered by the AI Manager, and a corporation owning multiple settlements may potentially set shared charges across them. Real-world tax/service arrangements should inform the review without becoming a requirement to reproduce them. Authority, taxable bases and valuation, collection timing, recurrence (especially port leases), exemptions, revenue destinations, and interactions between colony, corporation, and settlement levels remain open.

This clarification supersedes any overly broad reading of the earlier note that all settlement-fee concepts were rejected. It does not authorize treating the currently described arrangement as final. The application documentation containing the EVE-derived rates has not been edited; it needs a substantive tax/fee design review before documentation is corrected. Any GalaxyGame repository edits require a separately scoped authorization.

## Review note: Worldhouse provenance entry — recommendation pending owner approval

The tip commit on `docs/worldhouse-settlement-gameplay-intent` (`acca7bd9222c4a21b70ff07653ab317066cdf493`, “docs: align migration-log.md with Worldhouse intent”) adds an 11-line entry to `docs/wiki/migration_log.md`. The entry documents the 2026-11-22 harvest from the frozen Worldhouse structural, environmental-volume, and Terraforming Seed references; creation of the Worldhouse gameplay-intent wiki page; alignment links from Settlement Infrastructure, Terraforming Seeds, and Player View Architecture; and the boundary that the page records design intent rather than verified implementation.

The current `main` migration log does not contain this specific 2026-11-22 provenance entry (current blob `8c1021aa57eab07e7c6e48e3576fa6ee77dd06ba`). Later 2026-11-26 Worldhouse engineering entries and subsequent updates contain substantial evolved design and implementation context, but they do not replace the historical record of the original 2026-11-22 harvest. The branch entry's page link, `infrastructure/worldhouses.md`, is stale; the current canonical page is `infrastructure/worldhouse_settlement_gameplay_intent.md`.

**Completed 2026-12-23:** With owner approval, adapted the 11-line historical record into the canonical `docs/wiki/migration_log.md` on GalaxyGame `main`, correcting the former `infrastructure/worldhouses.md` link to `infrastructure/worldhouse_settlement_gameplay_intent.md` and clarifying that the entry records the original design-intent harvest, not verified implementation. The update preserves the original harvest date and source context while distinguishing later engineering updates. No application code, simulation data, mission definitions, implementation tasks, tests, or runtime behavior changed. Commit: `f1841256e8b47db460da2d2536c2b8d99430f9f5`.

## Review note: Marketplace NPC matching coverage PR #6

A fresh read of the branch spec and current implementation confirms that the one-file PR is tests-only. The replacement coverage exercises the synthetic NPC buy-order object's returned attributes, the 1,000-unit capacity cap, zero and nil bid rejection, and the integer-backed order enum through `sell?`. The implementation in `Market::Marketplace#find_matching_orders` and `create_synthetic_npc_order`, together with `Market::NpcPriceCalculator` and `Market::Order`, supports those expectations. The buy-side no-match expectation is also consistent with the explicit current implementation boundary.

No source-level mismatch was identified in this pass. The branch still has not been run through Docker Compose RSpec; keep that focused runtime validation as a hard pre-merge gate. PR #6 remains open and untouched.

## Review note: `develop` to `main` fast-forward readiness

A fresh directional comparison (`develop...main`) confirms `develop` is an ancestor of `main`: four commits ahead on `main`, zero commits ahead on `develop`. The four main-only commits are:

- `4697ce4da9308980c17ae1143129192a290134d6` — harvest multi-settlement resource coordination design into the wiki.
- `20a5e4faef4abe601d0c0729479885178139ce6d` — harvest Worldhouse gameplay intent into the wiki.
- `4b81127797d8bc720b2388744b519abd48af4be1` — record provisional optional economic charges design intent.
- `137b17a6ab45ee8dbc18d24f81248082d5d64655` — mark legacy fee rates as unadopted pending design review.

These commits touch seven documentation paths listed in the branch inventory. No develop-only commits need preservation. This is a clean fast-forward candidate from the Git graph; however, the operation has not been performed. Treat it as a separate alignment decision requiring the owner's approval, and perform local safety checks before any local Git operation.

## Review note: `main-backup-old` — fiscal-policy follow-up

The latest current-`main` documentation partially advances the open tax/fee issue. `docs/wiki/logistics/financial_engine.md` now lists optional candidate charges (sales tax, market listing fee, port lease, reprocessing/refining fee, docking charges, and repair charges) and explicitly leaves policy authority, triggers, valuation, payer, recipient, rates, and precedence open. `docs/wiki_reorganization/economy/05-launch-and-operational-fees.md` now warns that the legacy percentages—including the EVE-derived SCC/broker/sales-tax values, the 0.5% transaction tax, and 10% corporate income tax—are not adopted policy.

However, those old percentages still appear in the legacy fee table and player/administrator audience-guide bullets below the disclaimer. The disclaimer prevents treating them as policy, but the remaining presentation is contradictory and should be reconciled after the design direction is settled. Do not transplant the old EVE schedule.

The old branch's `docs/GUARDRAILS.md` (lines 216–217) mentions player/docked-craft processing services charging usage fees, and player infrastructure contributions earning storage/processing fees while paying rent to the base owner for space. A follow-up search found the broader service-economy concepts already represented in current `docs/architecture/intent/DUAL_ECONOMY_INTENT.md` (player service payments, DC foothold services, infrastructure-hosting fees) and `docs/architecture/patterns/planetary_patterns/INTERPLANETARY_BASE_TIMELINE_COST_ANALYSIS.md` (processing fees, L1 station usage, fuel-depot storage/transfer/distribution fees). The current `financial_engine.md` also records port lease, docking, repair, and processing charges. No additional general service-fee content needs transplanting from the old GUARDRAILS snapshot. One narrower distinction is not explicitly reconciled: whether a player who contributes equipment/storage/processing capacity at another owner's base pays a separate space-rental charge to that base owner while earning usage revenue. Keep that as a design question only if the owner still wants this specific provider/tenant arrangement; do not harvest the old wording as an approved rule. No application-repository edit has been made.

## Remaining review / disposition items

1. Approve or decline the recommended adaptation of the 2026-11-22 Worldhouse harvest/provenance entry into current `docs/wiki/migration_log.md`; the branch's original link is stale and must point to `infrastructure/worldhouse_settlement_gameplay_intent.md` if approved.
2. Conduct a substantive tax/fee design review around the owner's current candidate mechanics: sales tax (% of market transaction value), market listing fee (% of listing value), lease/port charge for player-owned assets kept connected to a port, and reprocessing/refining fee (% of material value processed). Treat personal income tax as optional and, if considered at all, potentially limited to a player's designated home location; it is not a core candidate. Clarify who sets and receives each charge (colony, settlement/AI Manager, corporation), valuation, timing/recurrence, exemptions, and economic effects. Use real-world tax/service models as references, not templates; do not copy EVE's PLEX schedule or rates. Review existing references in `docs/GUARDRAILS.md` and `docs/wiki_reorganization/economy/05-launch-and-operational-fees.md` in that context; do not edit GalaxyGame documentation until separately authorized.
3. Complete focused Docker RSpec validation for open PR #6 (`test/recover-marketplace-npc-matching-coverage`) before any merge decision.
4. Keep `rails7-deprecated` as the preserved Rails 7 baseline and `original-incomplete-java-version` as permanently protected historical Java-era provenance. `develop` is four commits behind current `main`; fast-forward alignment is separate and has not been performed. `fix/factory-before-build` is a known, authorized, active RSpec-fix branch created by Claude under the agreed workflow, six commits ahead of `develop` and four behind `main`. Preserve it while work is active; schedule independent guideline-based review after the RSpec fixes are complete.
5. Only after the remaining disposition decisions, discuss other branch retirement candidates. Before any deletion, verify local clone/worktree/uncommitted state and obtain explicit user approval. No GalaxyGame branch has been deleted, merged, or renamed during this audit.

Update this file after each branch review with evidence, exact content disposition, unresolved questions, and any proposed next action. Do not convert a candidate into a deletion decision merely because it is behind or has no unique commits.


## Remote refresh — 2026-12-22 (after initial branch inventory)

A fresh GitHub read found **18 remote branches**, one more than the original 17-branch inventory. The additional branch in the audit inventory is `fix/factory-before-build` (`f71ba79563f070bd8c23cc4ec1fc2174f1674d16`). Its current tip is six commits ahead of `develop` (`23c25464508df8f3ece4ff75ad5f37b628483acc`) and zero behind `develop`; comparison with current `main` (`137b17a6ab45ee8dbc18d24f81248082d5d64655`) shows six commits ahead and four behind. The branch contains ten changed paths relative to `develop`: five application files and five spec/factory files. Its commit sequence addresses the planet-factory `before(:build)` nil errors and several RSpec failures/fixtures, plus related application fixes. This is known, authorized active work created by Claude under the agreed workflow rules; the user confirms the workflow was followed. It is **not** unexpected, orphaned, or a cleanup candidate. Full file-by-file reconciliation remains a separate audit activity. After the RSpec-fix work is complete, the branch must receive an independent review against the project review guidelines, likely by this assistant because Grok and Claude participated in the work directly with the user or through Qwen. That review should assess correctness, regressions, test coverage, and whether application-code changes should remain with the test fixes or be separated. Runtime validation and independent review are future gates; neither is represented as complete here.

The same refresh shows `develop` is now four commits behind `main` (zero ahead). The previous two-commit figure was accurate for the earlier snapshot but is stale. A directional `develop...main` comparison identifies the four commits and seven changed documentation paths listed in the inventory row. The earlier “no changed-file divergence” wording was incorrect: the empty file list from the reverse comparison reflected that the behind branch had no commits ahead, not that the commits on `main` changed no files. No branch was changed, merged, renamed, or deleted during this refresh.

PR #6 (`test/recover-marketplace-npc-matching-coverage`) remains open and unchanged, with the same one-file tests-only scope and validation request. A fresh comparison against current `main` shows its head is one commit ahead and two behind; keep it separate from `fix/factory-before-build` and preserve it pending focused Docker RSpec validation/review.

The refreshed remote branch inventory still includes the protected historical branches `rails7-deprecated` and `original-incomplete-java-version`. The original audit rows remain historical findings; re-check any branch head or PR state before a later disposition decision. GitHub cannot establish local clone/worktree/uncommitted state.


## Authoritative remote refresh and disposition matrix — 2026-12-23

This section supersedes earlier branch-count, ref-SHA, ahead/behind, and pending-Worldhouse-provenance statements above wherever they differ. The GitHub branch endpoint currently returns **18 remote branches**. Current canonical refs are:

- `main`: `f1841256e8b47db460da2d2536c2b8d99430f9f5`
- `develop`: `23c25464508df8f3ece4ff75ad5f37b628483acc`
- `fix/factory-before-build`: `f71ba79563f070bd8c23cc4ec1fc2174f1674d16`
- `test/recover-marketplace-npc-matching-coverage`: `6319188d3a6a863962ceaa046431ef5e601608ce`

### Refreshed alignment and active work

- **`develop` → `main`:** directional comparison confirms `develop` is an ancestor of `main`, now **five commits behind** and zero ahead. The five main-only commits touch eight documentation paths: `docs/wiki/infrastructure/README.md`, `docs/wiki/infrastructure/worldhouse_engineering.md`, `docs/wiki/infrastructure/worldhouse_settlement_gameplay_intent.md`, `docs/wiki/logistics/financial_engine.md`, `docs/wiki/migration_log.md`, `docs/wiki/services/ai_manager.md`, `docs/wiki/services/multi_settlement_resource_coordination.md`, and `docs/wiki_reorganization/economy/05-launch-and-operational-fees.md`. The fifth commit is the 2026-12-23 Worldhouse provenance restoration (`f1841256...`). This remains a clean remote fast-forward candidate, not an approved or performed operation.
- **`fix/factory-before-build`:** unchanged at the recorded tip; six commits ahead of `develop`, zero behind, with the same ten changed paths. It remains known, authorized, active Claude RSpec-fix work. Preserve untouched until the fixes are complete, then conduct the planned independent guideline-based review. Do not merge, delete, or treat it as an orphan.
- **PR #6 / `test/recover-marketplace-npc-matching-coverage`:** PR remains open, unmerged, and mergeable; one tests-only file (`galaxy_game/spec/models/market/marketplace_spec.rb`, +58/-13). The branch is one commit ahead and now three behind current `main`. Its stated Docker Compose focused RSpec run remains outstanding; preserve it separately from the Claude RSpec-fix branch.
- **`main`:** canonical supported Rails 8 branch; preserve.
- **`rails7-deprecated`:** preserve as the Rails 7 historical baseline.
- **`original-incomplete-java-version`:** permanently preserve as early Java-era project history.

### Branch disposition matrix

| Remote branch | Current disposition | Evidence / remaining gate |
|---|---|---|
| `main` | **Canonical — preserve** | Current supported Rails 8 branch. |
| `develop` | **Integration branch — alignment pending** | Ancestor of `main`; five commits behind, zero ahead. Fast-forward only with explicit owner approval and local safety checks. |
| `fix/factory-before-build` | **Active work — preserve** | Authorized ongoing RSpec-fix branch. Independent code/spec review after work completes. |
| `test/recover-marketplace-npc-matching-coverage` | **Open PR — preserve** | PR #6; focused Docker RSpec validation and review pending. |
| `rails7-deprecated` | **Protected historical baseline** | Preserve; do not merge into Rails 8. |
| `original-incomplete-java-version` | **Permanently protected history** | Preserve; no harvesting or deletion. |
| `backup-lost-main` | **Content reconciled; retirement candidate only** | Old completed/cancelled task records are represented in current task/architecture documentation. Verify local state and obtain approval before any retirement. |
| `chore/remove-application-needs-review-register` | **Content reconciled; retirement candidate only** | PR #3 merged; its sole register deletion is reflected in current history. |
| `docs/harvest-multi-settlement-resource-coordination` | **Content reconciled; retirement candidate only** | Wiki page and AI Manager cross-link are represented in current `main`. |
| `docs/harvest-worldhouse-gameplay-intent` | **Content reconciled; retirement candidate only** | Gameplay-intent page and index/engineering links are represented in current `main`. |
| `docs/multi-system-resource-coordination` | **Source harvest complete; historical snapshot** | Useful resource-coordination design is carried into the current wiki; no unique transplant identified. |
| `docs/worldhouse-settlement-gameplay-intent` | **Content and provenance reconciled; retirement candidate only** | Canonical gameplay-intent page and related links are current. The missing 2026-11-22 provenance record was restored to `docs/wiki/migration_log.md` in commit `f1841256...`; original obsolete page link was corrected. |
| `reconcile/rails7-docs-into-rails8` | **Content reconciled; retirement candidate only** | Historical documentation content is represented in current `main`; differing snapshots are superseded. |
| `main-backup-old` | **Historical source; disposition review not fully closed** | No application code transplant needed. Legacy EVE-derived fee tables still need careful policy wording reconciliation; player-provider/tenant space-rental distinction remains an explicit design question only if owner wants it. Do not treat old rates as policy. |
| `worktree-2025-12-18T01-13-33` | **Backup artifacts only; retirement candidate only** | Nine old/new backup-suffix files reviewed; no unique active behavior or design content identified. |
| `docs-planetary-phase1` | **Historical v1 mission/UI snapshot; retirement candidate only** | Old task and v1 mission/contract/market packages reviewed; current Missions V2 guidance treats them as historical examples, not one-for-one active definitions. |
| `planetary-view-phase1` | **Legacy UI prototype; retirement candidate only** | Placeholder model, old canvas/tileset/UI snapshots and assets; no active content to transplant identified. |
| `upgrade/rails-8.2` | **Historical review-register snapshot; retirement candidate only** | Its old application review register is represented in agent-tasks/current docs; no remaining content transplant identified. |

“Retirement candidate only” means content review currently shows no known active content requiring transplantation. It is **not** deletion authorization or a claim that local state is safe. Before any branch retirement: inspect local clone/worktree references, uncommitted and unpublished work, confirm the exact remote ref and its latest content, then obtain Tracy's explicit approval. No branch has been deleted, renamed, merged, or otherwise retired as part of this refresh.

### Worldhouse provenance closeout

The former pending item asking whether to restore the 2026-11-22 provenance entry is complete. The entry is now at the top of current `docs/wiki/migration_log.md`, with the canonical page reference corrected to `infrastructure/worldhouse_settlement_gameplay_intent.md`. The change preserves documentation history and explicitly does not claim the described simulation/automation capabilities are implemented. GalaxyGame commit: `f1841256e8b47db460da2d2536c2b8d99430f9f5`.

### Next audit sequence

1. Keep the two active test efforts separate: await completion of `fix/factory-before-build` and its later independent review; separately await PR #6's focused Docker RSpec validation.
2. Leave the `develop` → `main` fast-forward as a distinct owner-approved alignment decision.
3. If proceeding toward branch retirement, first resolve the remaining `main-backup-old` fee-table wording/design question, then perform local safety checks for each proposed candidate and request explicit approval. Do not batch-delete branches based solely on this remote matrix.
