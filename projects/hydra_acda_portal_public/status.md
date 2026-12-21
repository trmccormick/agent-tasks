# ACDA Portal — Project Status & Task Tracking
**Last Updated:** 2026-12-20 — Grok completed a read-only review of the two current ACDA maintenance tasks at `agent-tasks/main` commit `25601a146b090a2210572802391d3332c58f2746`. Both remain undispatched; see the 2026-12-20 handoff and `NEEDS_REVIEW.md`.

**Repository:** https://github.com/wvulibraries/hydra_acda_portal_public  
**Current maintenance branch:** `develop`  
**Modernization branch under separate review:** `feature/postgres-migration`


## Session Work Summary — 2026-12-03

**Infrastructure & Fixes Completed:**
1. **Bundle install in startup** — Added `bundle install` to `scripts/startup.sh` to ensure git-based gems (like `active_fedora`) are checked out during container startup before Rails server boots. Prevents `Bundler::GitError` on application startup.
2. **Citation sanitization** — Replaced Loofah `:strip` scrubber with Rails `full_sanitizer` in `ChicagoCitationService.format()` to remove all HTML tags (including `<del>`, `<s>`) from citation output, ensuring clean formatted text.
3. **Docker container verified** — All services (PostgreSQL, Fedora, Solr, Memcached, GoodJob, Rails) running and stable at `localhost:3000`.

**Task Management:**
- **Citation Layout Task Created**: `tasks/backlog/drafts/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md` — Identified pre-existing public record-page UI defect where main metadata overlaps right-hand citation panel (record `P-1014-40791`). Drafted scope, guardrails, and investigation notes. Flagged potential causes (missing row wrapper, CSS overrides, responsive breakpoints) for implementation agent.
- **Review Workflow Executed**: Draft submitted to Perplexity (web reviewer, no git access) with three-file package (REVIEW_AGENT_GUIDE.md, TASK_TEMPLATE.md, draft task). Perplexity identified issues. Owner routing findings to implementation agent for decision on revision vs. promotion.

**Review Workflow Learning:** Web reviewers (Perplexity, Gemini, Microsoft 365 Copilot) perform first-pass independent specs review without git access → GO/REVISE/STOP. Only after GO does task move to git-aware implementation agent (Qwen/OllamaExecutor).


## Immediate maintenance sequence — Ruby runtime, then Rails 7 gems

The immediate ACDA maintenance work is being performed on `develop`, following the same order used for the other Rails 7 applications.

- Ruby 3.3.14 was built and tested locally in the ACDA development container; the owner now confirms DevOps applied the Ruby runtime update to both the development and production VMs (2026-12-03).
- The intended tracked runtime files were `Dockerfile`, `Dockerfile.dev`, and `hydra/Gemfile`. The exact deployed application commit/image identifiers have not been recorded in this status file.
- `hydra/Gemfile.lock` remains ignored by Git. The local lockfile/build-context policy and clean-build implications remain open in `NEEDS_REVIEW.md`; VM rollout does not resolve that reproducibility question.
- The next maintenance work is a security and compatibility audit of gems on the existing Rails 7 baseline. Do not combine this with Rails 8 or the PostgreSQL/ActiveRecord modernization.
- ACDA uses PostgreSQL, not MySQL. The Library Directory MySQL version/update must not be attributed to ACDA.

See [tasks/backlog/drafts/README.md](tasks/backlog/drafts/README.md) for the controlling sequence and [the Rails 7 gem audit task](tasks/backlog/current/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md).


## Source of project intent

The canonical ACDA project wiki is now being established under `wiki/` in this project folder. Start with [wiki/README.md](wiki/README.md), then consult the project overview, history, educational mission, portal behavior, and data/content responsibility pages.

The wiki is the durable source of project purpose, history, domain rules, architecture intent, and decisions. This file tracks current review state and work packages. Tasks should remain concise and link to wiki pages rather than repeat project context.

## Project identity and purpose

ACDA is the **American Congress Digital Archives Portal**, a collaborative, non-partisan, multi-source discovery portal for congressional archival materials. It supports research, teaching, civic education, and public access. The live site explicitly provides educational resources for grades 6–8 and 9–12, alongside a broader audience of K–12 educators, researchers, archivists, and the public.

ACDA is a standalone Rails application, not Knapsack. It aggregates descriptive data from multiple sources. WVU Libraries is an important source, but not the only one; ACDA also hosts some of its own data/pages. The source of metadata, ACDA public page, and underlying digital object can differ by record. ACDA is primarily a discovery portal, not a comprehensive preservation repository; equally, it must not be described as exclusively an outbound-link directory.

## Current modernization context

The modernization goal is to remove ActiveFedora as an ACDA application dependency and move ACDA-managed record metadata to PostgreSQL/ActiveRecord, while retaining Solr/Blacklight discovery. The reviewed `feature/postgres-migration` branch:
- Replaces the old `Acda < ActiveFedora::Base` model with `CongressionalRecord < ApplicationRecord`.
- Adds PostgreSQL-backed record metadata, AccessControl rows, and ActiveStorage attachments.
- Adds a custom Bulkrax factory for the ActiveRecord model.
- Removes Fedora service/dependency configuration from the final application branch.
- Retains Solr/Blacklight indexing and discovery.
- Includes a staged migration checkpoint where Fedora and PostgreSQL coexist to transfer metadata and files before the final Fedora-free application state.

At the earlier review snapshot, this branch was 45 commits ahead of `main` and 3 commits behind. Recheck current SHAs and divergence before reconciliation. No actual environment data migration or production cutover has been verified by this review.

## feature/postgres-migration branch — full review (2026-12-03)

**Branch state (VERIFIED):**
- Total commits: **902** | Divergence point: `3fe34ae`
- Commits unique to branch (not on main): **~57**
- File changes: **+2,109 insertions, -8,718 deletions** across **109 files**
- Latest commit: `c4603ea` — "steps for migration"
- Branch is **NOT reconciled with main**

### What the branch does (VERIFIED from code)

**Core changes:**
1. **New models**: `CongressionalRecord < ApplicationRecord` (replaces `Acda`) and `AccessControl < ApplicationRecord` (one row = one permission grant, CHECK constraints on agent_type/access_level)
2. **ActiveStorage attachments**: `image_file`, `thumbnail_file`, `pdf_file`, `audio_file`, `video_file` — replaces Fedora file storage
3. **Permission system**: `access_controls` table with `agent_type` (person/group), `access_level` (discover/read/edit), `agent_name` — mirrors Hydra::AccessControls method names exactly
4. **Bulkrax factory**: `Bulkrax::CongressionalRecordFactory` handles 3 critical incompatibilities:
   - `permitted_attributes` uses `column_names` instead of ActiveFedora's `properties.keys`
   - Permission attributes applied AFTER initial save (FK doesn't exist before save)
   - `field_supported?`/`field_multi_value?` check real AR columns (not `method_defined?` which fails on fresh processes)
5. **Solr indexing**: `SolrIndexJob` with `after_commit` callbacks; `#to_solr` builds same document shape as old `Acda#to_solr`
6. **Identifier assignment**: `assign_id` callback on create, `clear_empty_fields` on save
7. **Routes**: Added `congressional_records` route for Bulkrax entry links (polymorphic_path)
8. **Reimport handling**: `find_by_computed_id` fallback matches existing records by real identifier (not bulkrax_identifier which is per-importer-run scoped)

**Removed (~8,718 lines):**
- All Fedora infrastructure: `fcrepo/`, `Dockerfile.fcrepo`, fcrepo XML/config files
- ActiveFedora gems: `active-fedora`, `active-triples`, `hydra-head`
- Hydra dependencies: `Hydra::Controller::ControllerBehavior`, `Hydra::Ability`, `Hydra::User`, `ActiveFedora::IndexingService`, `SolrService`
- Old Acda model, acda_file, thumbnail_processable concern, all ActiveFedora-only dead code
- Fedora-era import scripts: `cron_import.rb`, `delete_project.rb`, `delete_record.rb`, `delete_records.rb`, `delete_records_noprompt.rb`, `destroy_tombstones.rb`, `explode_fcrepo_solr.rb`, `import.rb`
- Old services: `automatic_import_service.rb`, `import_library.rb`
- Fedora attachment jobs: `download_and_set_thumbs_job.rb`, `download_dlg_image_job.rb`, `generate_image_thumbs_job.rb`, `generate_pdf_thumbs_job.rb`, `generate_thumbs_job.rb`, `import_record_job.rb`
- Old Acda factory, old indexer, fcrepo config files, hydra_config initializer
- Old docs/wiki/ (entire folder), Sidekiq cleanup script, unused fcrepo image from CircleCI
- Dead Acda migration rake tasks, dead Ldp::HttpError tests

**Added (+2,109 lines):**
- Documentation: `ARCHITECTURE.md`, `DEVELOPMENT.md`, `MIGRATION_SUMMARY.md`, `QUICKSTART.md`
- DB migrations: `create_congressional_records.rb`, `create_access_controls.rb`, check constraints, ActiveStorage record_id string migration
- Models: `congressional_record.rb`, `access_control.rb`
- Factory: `bulkrax/congressional_record_factory.rb`
- Jobs: `solr_index_job.rb`
- Controllers: `audio_player_controller.rb` (was missing)
- Rake tasks: `lib/tasks/congressional_records.rake`
- Spec: `audio_player_controller_spec.rb`

**Modified:**
- Gemfile: Removed active-fedora/active-triples/hydra-head; added `cancancan` explicit dependency
- CircleCI config: Removed fcrepo image, updated build steps
- docker-compose.yml/dev: Removed fcrepo service, added good_job
- Routes: Added congressional_records resourceful route
- Controllers: catalog_controller.rb (dropped Acda fallback), record_controller.rb, viewers (ActiveStorage instead of Fedora)
- Models: ability.rb (CanCan), user.rb (user_key), search_builder.rb, solr_document.rb
- Specs: Updated to stub CongressionalRecord; removed Acda_spec.rb, thumbnail job specs, import_library_spec.rb, automatic_import_service_spec.rb

### What is NOT yet done on this branch (GAPS)

1. **No CongressionalRecord model spec** — No direct replacement model test exists
2. **No Bulkrax factory spec** — No dedicated factory test for CongressionalRecordFactory
3. **Thumbnail generation not adapted** — `queue_pending_thumbnails` helper exists but depends on ProcessThumbnailJob/DownloadAndSetThumbsJob which are still Fedora-specific (deliberately deferred per model comments)
4. **No migration task implementation** — `congressional_records:migrate` rake task scaffolded but not fully implemented for data transfer
5. **No reindex task verification** — `congressional_records:reindex` exists but not tested against real data
6. **No Solr permission sync tests** — AccessControl changes may not trigger parent record reindex (callback gap)
7. **No identifier collision handling** — Empty string PK risk when source identifier is nil
8. **No ActiveStorage persistence verification** — Volume mounts, backup/restore coverage untested
9. **No PostgreSQL healthcheck verification** — Docker compose healthcheck may still reference wrong database name
10. **No production cutover plan** — No runbooks for migration, rollback, smoke tests

### Branch reconciliation status

- **Divergence point**: `3fe34ae` (replacing vimeo video with youtube)
- **Main tip**: `d091ba1` (CircleCI GPG fix) + merge commit `4908bce`
- **Migration tip**: `c4603ea` (steps for migration)
- **Branch is NOT reconciled** — main commits since divergence include Ruby 3.3.14 rollout, CircleCI fixes, thumbnail sizing fix, Bulkrax retry fix, goodjob migration
- **Reconciliation required before merge** — must verify no conflicts in Gemfile, docker-compose, CircleCI config, and model/controller changes

## Import and processing context

Sarah Almond generally receives CSV files from the institutions/systems hosting the data; those source systems are expected to provide the CSV. Sarah uploads the CSV to ACDA. Bulkrax imports the records, but it is only one part of the ingestion system. ACDA's custom jobs/processors continue after import and handle partner-specific retrieval and media work. Depending on the source, ACDA may reuse a supplied thumbnail, retrieve a PDF, extract its first page, generate a full-size image and thumbnail, and store assets needed for ACDA presentation. Solr/Blacklight then supports public discovery.

This workflow varies by partner and source system. A successful Bulkrax import alone does not establish that the full pipeline completed successfully. See [wiki/data-sources-and-content.md](wiki/data-sources-and-content.md).

## Bulkrax work — required continuation

The Bulkrax update remains required regardless of the separate longer-term architecture exploration. ACDA must move from its legacy pin to a verified upstream version containing the non-Hyrax changes from LaRita Robinson's PR #1293, while preserving and testing ACDA's custom ActiveRecord factory and downstream processing.

The ACDA/Bulkrax issue was discussed during Notch8 office hours over Slack on November 18, 2026. LaRita's November 19 message was a direct follow-up. At 1:03 PM she said PR #1293 was not yet merged; it was merged into Bulkrax `main` later that day (merge commit `6041819e0ef2c34f04c7a831f1b291343503a012`). The actual target release/tag must be verified; do not assume an anticipated 10.1 release exists or that a release published before the PR merge contains its changes. Do not add Hyrax merely to support Bulkrax.

A separate strategic review may consider longer-term Bulkrax sustainability and whether Spotlight adds value to Blacklight for curated exhibits. That research does not cancel the required Bulkrax upgrade or authorize replacing Bulkrax, Blacklight, or the application.

## Review findings requiring verification

1. **Bulkrax non-Hyrax integration:** Map PR #1293 and the non-Hyrax guide to ACDA's custom factory/configuration; verify the correct released version and test real ACDA imports/exports.
2. **Model/factory tests:** No direct replacement `CongressionalRecord` model spec or dedicated Bulkrax factory spec was found in the reviewed branch.
3. **Legacy behavior parity:** Old URL formatting, preview derivation, partner-supplied thumbnail reuse, and automatic thumbnail generation need end-to-end verification.
4. **Downstream job integration:** Verify when imported records trigger partner-specific processing and how failures/retries are handled. This is a verification need, not a confirmed failure.
5. **Solr permissions:** Verify that changes to AccessControl rows reindex the parent record.
6. **Identifier integrity:** Verify blank/invalid identifiers and collisions before relying on normalized identifiers as PostgreSQL primary keys.
7. **Migration integrity:** Decide whether timestamps must be preserved; validate batching/streaming, ActiveStorage persistence, backups, and restore.
8. **Operational configuration:** Verify Docker PostgreSQL healthcheck database name and the correct Solr reindex procedure for the new model.
9. **Branch reconciliation:** Audit current `main` and `feature/postgres-migration` tips before integrating missing main commits.
10. **Source/hosting responsibilities:** Map partner CSVs, source metadata, ACDA-hosted pages/data, locally stored derivatives, and authoritative object locations.

These are review findings and work items, not proof that all are confirmed production defects. Each requires implementation-time verification.

## Developer handoff — 2026-11-30

Praneeth Byna's last day was Monday, November 30, 2026. He was asked to document the work he had been handling; that handoff material is expected and has not yet been reconciled here. Tracy is currently the sole developer carrying backend, infrastructure, dependency, integration, and release work. Two frontend developers are available for some related work; confirm their capacity before assigning bounded frontend tasks. Keep backend/infrastructure implementation sequential and retain integration and release ownership with Tracy.

The current branch review and draft work packages preserve some of the implementation context, but they are not a complete inventory of everything Praneeth worked on. When his notes arrive, reconcile them against commits, branches, pull requests, and the actual repository state. Distinguish completed work, partial work, uncommitted/local work if reported, and follow-up tasks. Do not assume every recent repository change was his.

## Recent work completed — 2026-12-03

**CircleCI & Docker maintenance** (passed testing):
- **Upgraded CircleCI config to version 2.1** — Fixed deprecation warning and migrated from `type: cache-save` to `save_cache:` step syntax (commits: `32ed1ea` develop, `d091ba1` main)
- **Fixed Ruby version mismatch** — Updated CircleCI image from Ruby 3.3.5 to 3.3.14 to match Dockerfile specifications, resolving "Your Ruby version is 3.3.5, but your Gemfile specified 3.3.14" bundler error (commits: `03ec7b0` develop, `58c3e43` main)
- **Fixed CircleCI GPG key timeout** — Added `--batch` and `--yes` flags to gpg dearmor command to prevent interactive prompts causing 10+ minute timeouts in CI pipeline (commits: `f36cf38` develop, `d091ba1` main)
- **Merged develop to main** — Coordinated all three fixes across branches with merge commit `4908bce`

This was ad-hoc maintenance work in response to CI/CD failures. No formal task file was created; work was tracked and completed in this session.


## Cherry-picked Ruby/CircleCI fixes to postgres-migration branch — 2026-12-03

Four commits from `main` were cherry-picked onto `feature/postgres-migration`:

| Commit | Description |
|--------|-------------|
| `32ed1ea` | Upgrade CircleCI config from version 2 to 2.1 |
| `6334ba3` | Update Docker and Ruby dependencies: Ruby 3.3.14, Gemfile updates |
| `58c3e43` | Fix Ruby version mismatch: Update CircleCI image to Ruby 3.3.14 |
| `d091ba1` | Fix CircleCI GPG key prompt timeout |

**Result:** The migration branch now has the same Ruby 3.3.14 runtime and CircleCI v2.1 config as `main`. No conflicts occurred during cherry-pick.

**Remaining on main not yet pulled:** Advisory board additions (3 commits), wiki reorganization, .vscode gitignore, contributor additions — these are low-priority documentation changes that can wait until after branch reconciliation.

## Full branch, Rails 8, and draft task audit — 2026-12-03

A comprehensive review was conducted of all branches, the application codebase for Rails 8 references, NEEDS_REVIEW.md, and all draft/incomplete tasks in agent-tasks.

### Rails 8 findings (VERIFIED)
- **No Rails 8 work exists** in this repository. Searched all branches (`git branch -a`), commit history (`git log --all --oneline`), `hydra/Gemfile`, `Dockerfile*`, and the entire application codebase.
- Current state: Rails 7.0.8 on `develop`/`main`. Confirmed in `hydra/Gemfile`: `gem "rails", "~> 7.0.8"`
- The `feature/postgres-migration` branch targets PostgreSQL/ActiveRecord migration, not Rails 8
- All other branches are frontend/UI, service refactor, or obsolete
- The draft task `2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md` correctly states Rails 8 is out of scope

### Branch state (VERIFIED)
| Branch | Status | Latest commit |
|--------|--------|---------------|
| `main` | Active, stable | `d091ba1` CircleCI GPG fix |
| `develop` | Active maintenance | `81847db` merge sync with main |
| `feature/postgres-migration` | Under review | 45+ commits ahead of main; not reconciled |
| `frontend-prod-update` | Stale | Unmerged frontend work |
| `frontend-updates` | Stale | Unmerged frontend work |
| `fix-rspec-tests` | Stale | Has unmerged RSpec expansion |
| `propshaft` | Obsolete | Rails asset pipeline branch |
| `Rails_5_Version_deprecated` | Obsolete | Historical |
| `rails_6_fcrepo_6_solr_9` | Obsolete | Historical |

### Draft task inventory (VERIFIED)
- **15 draft tasks** in `tasks/backlog/drafts/`. All are well-formed and follow TASK_TEMPLATE.md conventions.
- No structural issues found. The README.md sequencing is correct.
- Priority breakdown: 12 HIGH, 3 MEDIUM
- Documentation drafts (3): UX mapping, project history verification, architecture documentation
- Implementation drafts (12): reconciliation, model tests, identifiers, Bulkrax upgrade, migration integrity, URL/preview/thumbnails, Solr sync, post-import jobs, gem audit, citation layout overlap, partner CSV ingestion

### Stale files in `tasks/completed/` requiring disposition
| File | Issue |
|------|-------|
| `QWEN_TASK_RAKE_IMPLEMENTATION.md` | Status says "Ready for implementation" but file is in completed/. References old `Acda` model, Fedora attachment APIs. Superseded by identifier integrity and URL/preview/thumbnail drafts. |
| `2026-08-12-MEDIUM-BUG-THUMBNAIL-SIZING-SEARCH-RESULTS.md` | Status says "ACTIVE" but file is in completed/. References Hyku partner sites, `.full-size-responsive` CSS. Superseded by the URL/preview/thumbnail behavior draft. |

### NEEDS_REVIEW.md update
A new entry was added documenting: Rails 8 confirmed absent, stale completed-task files needing disposition, overdue branch reconciliation, and obsolete branch cleanup candidates.

## Task tracking

- The controlling draft sequence is [tasks/backlog/drafts/README.md](tasks/backlog/drafts/README.md). The Ruby 3.3.14 VM rollout is now owner-confirmed complete; the next maintenance item is the Rails 7 dependency audit, followed by modernization-branch reconciliation and migration-dependent work.
- The Rails 7 dependency audit is now represented by `tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md`.

- There are **no active implementation tasks** after retiring stale task files on 2026-11-30.
- New work remains staged as drafts under `tasks/backlog/drafts/`.
- Do not dispatch or activate drafts without Tracy's explicit approval.
- Keep task files lightweight; project history, rationale, and architectural intent belong in the wiki.
- Retired legacy tasks and reasons are recorded in `tasks/retired/2026-11-30-RETIRED-STALE-LEGACY-TASKS.md`.

## Wiki documentation continuation — draft work packages

The initial wiki pages are a starting point, not yet a fully verified project reference. The following documentation-only drafts are staged for Qwen review/execution after human approval. They target the wiki under this `agent-tasks` project folder; they do not authorize writes to the WVU Libraries application repository.

1. `tasks/backlog/drafts/2026-11-30-MEDIUM-DOCUMENTATION-VERIFY-PROJECT-HISTORY-AND-EDUCATIONAL-MISSION.md` — verify project origin, timeline, audiences, and grades 6–8 / 9–12 educational resources.
2. `tasks/backlog/drafts/2026-11-30-MEDIUM-DOCUMENTATION-MAP-PUBLIC-PORTAL-USER-EXPERIENCE.md` — document verified public search, browse, record, educational, and media journeys.
3. `tasks/backlog/drafts/2026-11-30-HIGH-DOCUMENTATION-PARTNER-CSV-INGESTION-AND-ASSET-PROCESSING.md` — document partner-provided CSVs, Sarah's upload, Bulkrax import, custom downstream processing, and partner-specific assets.
4. `tasks/backlog/drafts/2026-11-30-HIGH-DOCUMENTATION-ARCHITECTURE-AND-MODERNIZATION-HISTORY.md` — distinguish legacy, default-branch, migration-branch, and intended architecture.

Run these sequentially, not as a parallel wiki rewrite. Each task requires evidence, updates to wiki navigation, and unresolved questions in `NEEDS_REVIEW.md`. Keep all tasks in draft status until Tracy reviews and approves them through the normal task lifecycle. Qwen should receive one approved task at a time.

## Current draft work packages

The [draft README](tasks/backlog/drafts/README.md) is the controlling sequence. The principal implementation drafts, in planned order after the runtime and Rails 7 dependency work, are:

1. Reconcile feature/postgres-migration against current develop and main branch tips; do not assume an integration target before reviewing SHAs.
2. ActiveRecord model and Bulkrax factory test coverage.
3. Identifier assignment and uniqueness.
4. Bulkrax non-Hyrax upgrade and ACDA-specific validation.
5. Post-import job triggers, retries, and failure handling (`2026-12-03-HIGH-POST-IMPORT-JOB-RELIABILITY.md`).
6. Legacy URL, preview, thumbnail, and media-processing behavior.
7. Solr access-control index synchronization.
8. PostgreSQL/ActiveStorage migration integrity and cutover readiness.

The architecture research draft is narrowed to source/hosting responsibility mapping and longer-term Bulkrax sustainability. Standalone Blacklight is the preferred direction; Spotlight is conditional. Documentation drafts remain lower priority and must follow verified code and behavior.

## Required guardrails

- ACDA is standalone; do not conflate it with `wvu_knapsack`.
- No reintroduction of ActiveFedora as an application dependency.
- No Hyrax dependency added to make Bulkrax work.
- Code wins when documenting current implementation; the wiki records approved intent. Record discrepancies rather than silently rewriting history.
- Separate code implementation from actual data migration and production cutover.
- No destructive data operation, force-push, or production migration without explicit approval.
- Do not treat Bulkrax import success as proof of end-to-end media processing and discovery success.


## Architecture direction clarified — 2026-12-01

ACDA is a **multi-source discovery application**, not a repository migration target for WVU Knapsack. Its role is to discover and aggregate descriptive data about materials held across other sites, including WVU Libraries repositories such as the WVU Knapsack Hyku instance. ACDA may also host some of its own data/pages and locally managed presentation assets; do not reduce it to an outbound-link directory.

The preferred modernization direction is to retain ACDA as a **standalone Blacklight application**. This fits the existing discovery work already reviewed and allows ACDA to search/index metadata from multiple source sites while linking users to the authoritative source records and objects where appropriate. Spotlight is not the default direction: reconsider it only if a concrete requirement for curated exhibit authoring or collection storytelling emerges. No platform replacement or Spotlight adoption is authorized.

Keep ACDA distinct from the WVU Knapsack data migration. Knapsack may be one of ACDA's sources; ACDA is not being folded into Knapsack.

The ACDA Ruby 3.3.14 rollout is now owner-reported complete on both development and production VMs. Next, review and maintain dependencies on the existing Rails 7 baseline. PostgreSQL/ActiveRecord modernization remains a later, separately sequenced workstream. Rails 8 is deferred until the Rails 7 baseline and modernization state are understood. Existing draft documentation work should record the discovery architecture and source boundaries without reopening the settled Blacklight preference.

The immediate ACDA runtime work is Ruby 3.3.14 on the current Rails 7 baseline. Do not carry forward the superseded Ruby 3.4.13 target in ACDA task planning. Any shared Hydra Head runtime coordination is a separate, narrowly scoped operational check and must be based on the actual runtime and deployment path of each affected application. The Hydra Head sites are being retired and their transition arrangements are already in place; do not create individual site wikis or a broad inventory project. ACDA remains a separate standalone Blacklight application.


## DevOps runtime rollout confirmation — 2026-12-03

The owner reports that DevOps updated ACDA on both its development and production VMs with the Ruby runtime change. The project target was Ruby `3.3.14`. ACDA's database is PostgreSQL; it does not share Library Directory's MySQL 8.4.13.1 update. The exact deployed image/build identifiers and runtime command output have not yet been recorded here. The ignored `hydra/Gemfile.lock` policy remains an independent reproducibility issue and is not resolved merely by the VM rollout.


## Pre-existing public record-page layout defect — 2026-12-03

The owner supplied a screenshot of an ACDA public record page showing the main metadata column extending underneath the right-hand Chicago citation panel. The Contributing Institution value visibly overlaps citation text, and the citation panel is constrained to a narrow column. This is documented as a pre-existing UI issue, not as a confirmed regression from Ruby/Rails, PostgreSQL, or asset-pipeline changes.

A template-compliant draft records the observed behavior, evidence boundary, investigation/fix scope, lifecycle gates, and acceptance criteria:
- `tasks/backlog/drafts/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md`

The screenshot establishes the visible overlap but not its technical cause. Reproduction and inspection of the actual record-page markup, Bootstrap layout, and CSS are required before selecting a fix. Keep this issue separate from dependency maintenance and PostgreSQL/ActiveRecord modernization. No application code or production deployment was changed as part of documenting it. The initial draft received a Stage 1 REVISE disposition and was replaced with a template-compliant revision on 2026-12-04; the revised draft still requires independent re-review.


## Critical Dependabot security follow-up — 2026-12-15

GitHub's push output after `407f71d..5fcaa8e` on `main` reported **two high-severity Dependabot vulnerabilities** on the repository default branch. The alerts have not yet been inspected; affected packages, advisory IDs, dependency paths, and fixed versions are unknown. The push notification does not establish that the latest commit introduced either finding.

A critical-priority draft was created at:
`tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md`

The task remains a draft for later review and scheduling. No remediation, dependency changes, or deployment have been started. Keep this alert-specific work distinct from the broader Rails 7 dependency audit while coordinating to avoid duplicated inventory.


## Session Log — 2026-12-16 (Dependabot draft final-checker continuation; held for owner)

- **Task:** `tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md`.
- **Final-checker evidence reported by Copilot:** read `rules/GUARDRAILS.md`, ACDA `status.md`, task/template/project guidance, and `NEEDS_REVIEW.md`; reported all eight Task Readiness Checklist items verified and no justified task corrections.
- **ACDA checkout snapshot reported by Copilot:** branch `develop`; HEAD `b6ef65ebd08034bd9d159436188a5b9943c27e56`; working tree had modified `Dockerfile` and `Dockerfile.dev`, plus two untracked screenshots and `scripts/dev-setup.sh`. Preserve these pre-existing changes. Recheck live state before any future repo-aware action.
- **Review boundary:** Grok's GO was limited to readiness for human final draft review. Grok did not have the original Copilot, Perplexity, and Gemini report artifacts, so complete finding-by-finding reconciliation cannot be claimed. Those external reviews were technical/template reviews from supplied material, not repository-state verification.
- **Not verified yet:** the actual Dependabot alert records and advisory/fixed-version details. These remain investigation work, not proof of a task defect.
- **Decision:** Copilot reports PASS, but the owner has not approved promotion. Keep the task in `backlog/drafts/`; do not dispatch, promote, or implement. The actual task checklist should be inspected by the owner at the next session rather than relying solely on Copilot's report table.
- **No ACDA application changes:** this session's checks were read-only. Existing local changes remain untouched.
- **Next:** owner review in the morning; if explicitly approved, perform the separately gated promotion and update canonical dispatch references. Until then, no promotion.

## Update — 2026-12-16 (hold lifted, task promoted)

- The owner approved promotion after the session log above. The task is now in `tasks/backlog/current/` with `status: backlog`.
- Not yet dispatched; no ACDA application changes.


## Task review reconciliation — 2026-12-20

Grok completed a substantive, read-only review of the two ACDA maintenance tasks using the public `agent-tasks` repository at commit `25601a146b090a2210572802391d3332c58f2746`. The review did not inspect the private application repository or local working tree, and it made no changes.

- **Rails 7 gem security audit:** `tasks/backlog/current/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md`. Grok found the task scope and dispatch interface substantially complete, but the task had retained draft language and an unchecked readiness checklist that explicitly prohibited dispatch. The task has now been reconciled: stale draft wording was removed, the checklist was converted into a completed dispatch-readiness record with its evidence limits stated, and the live application/development-VM baseline remains a required dispatch-time verification. This task is **not dispatched**; explicit human authorization is still required.
- **Dependabot critical remediation:** `tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md`. Grok found it **ready for dispatch as written**, with its investigation-first Stage-2 evidence checkpoint and approval gate intact. This task is also **not dispatched**; explicit human authorization is required. No dependency edits may occur before its Stage-2 report and approval.

The two tasks remain separate. Do not synchronize `main` and `develop`, change the ignored `hydra/Gemfile.lock` policy, update a VM, merge a PR, or deploy under either task without the task-specific authorization. Exact review findings, snapshot SHA, task blob SHAs, and remaining decisions are recorded in `NEEDS_REVIEW.md` and the 2026-12-20 ChatGPT Free Web handoff.
