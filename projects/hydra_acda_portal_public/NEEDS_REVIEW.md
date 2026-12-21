# Needs Review

Short-list of items flagged for planning review or human decision.

---

## Entry template

### [DATE] — [task name or file]
**What happened**: 
**What I already checked**: 
**What needs a second opinion**: 
**Status**: OPEN / RESOLVED (date + how)

---

## Current entries

### 2026-11-30 / updated 2026-12-03 — Ruby runtime security update

**What happened**: The original review entry proposed Ruby 3.4.13, but the immediate maintenance work has since been tested on ACDA's current Rails 7 application using Ruby 3.3.14, following the established update approach used for the other Rails 7 applications. The earlier 3.4.13 target is superseded for this immediate change; do not treat it as the current target.

**What I already checked**:
- The ACDA `develop` working tree has been updated locally to Ruby 3.3.14.
- The local development container reports Ruby 3.3.14 and the application setup completed; no application data imports were performed.
- The intended tracked change set is `Dockerfile`, `Dockerfile.dev`, and `hydra/Gemfile`.
- `hydra/Gemfile.lock` remains ignored and is deliberately excluded from this commit pending the separate lockfile review below.
- At the time of the original entry, the three tracked files had not yet been committed/pushed. This statement is superseded by the owner's 2026-12-03 confirmation that DevOps applied the Ruby update to both development and production VMs; the deployed commit/image identifiers are not recorded here.

**What needs follow-up**:
1. Record the exact deployed application commit/image and Ruby runtime output from DevOps if needed for a future audit; do not repeat the completed rollout.
2. Proceed to the Rails 7 gem security/compatibility audit under the existing draft task.
3. Keep the ignored lockfile policy/build-context question open and separate from the completed VM rollout.

**Status**: OWNER-REPORTED DEPLOYMENT COMPLETE (2026-12-03) — DevOps applied Ruby 3.3.14 to both development and production VMs. The earlier commit/push-pending status is superseded; exact deployed commit/image identifiers and live runtime output are not recorded. The ignored lockfile policy remains OPEN.


### 2026-11-19 — Bulkrax PR #1293: non-Hyrax path docs and fixes

**What happened (contemporaneous Slack notice, 2026-11-19)**: The message was a direct follow-up to the ACDA/Bulkrax issue discussed during Notch8 office hours over Slack on November 18, the previous day. At 1:03 PM on November 19, LaRita Robinson told Tracy that she had added specs for Bulkrax's non-Hyrax path, documentation for that path, and commits that had existed only on the older branch to make moving to Bulkrax 10 more feasible. She explicitly said the PR was **not merged yet** and described the work as coming soon. At 1:09 PM she supplied PR [#1293](https://github.com/samvera/bulkrax/pull/1293) and the guide [Using Bulkrax without Hyrax](https://github.com/samvera/bulkrax/wiki/Using-Bulkrax-without-Hyrax). This is the historical state of the announcement, not the PR's current state.

**Current verification (2026-11-30)**:
- PR #1293 was subsequently merged into Bulkrax `main` on November 19, 2026 (merge commit `6041819e0ef2c34f04c7a831f1b291343503a012`). This is later than LaRita's 1:03 PM announcement that it was not yet merged. The PR records later same-day review fixes as well.
- The upstream README documents non-Hyrax CSV import/export specs for a minimal Rails app using a stand-in object factory.
- Upstream explicitly notes that this coverage is limited: it does not cover every parser, collections, file sets, or a repository-backed Fedora/Solr workflow.
- ACDA's reviewed migration branch pins commit `1960bacc48fbb48c5d6f697a9849ddb1a823f867` from `hydra-rails-7-support`. Confirm the actual target branch Gemfile/lockfile before changing it.
- LaRita's message anticipated Bulkrax 10.1. Do not treat that as a released version without checking RubyGems/tags at implementation time; the release history checked for this review showed 10.0.1 as the latest published version.

**What needs follow-up**:
1. Map PR #1293 changes and the non-Hyrax guide to ACDA's custom object factory/configuration.
2. Select a published version containing the changes, or document why a commit pin is temporarily required.
3. Test ACDA-specific CSV import/export, parent/child relations, re-imports, multi-value fields, permissions, and file attachment behavior.
4. Keep this separate from the ActiveFedora removal work, while verifying the two workstreams together.

**Status**: RESOLVED as an upstream-waiting item (2026-11-30): PR #1293 was subsequently merged into upstream main; this does not change the historical fact that it was still open when LaRita messaged at 1:03 PM. OPEN as an ACDA implementation/upgrade task; see `tasks/backlog/drafts/2026-11-30-HIGH-BULKRAX-NON-HYRAX-UPGRADE-AND-VALIDATION.md`.

### 2026-11-30 — Strategic alternatives: Bulkrax, Blacklight, and Spotlight

**What happened**: In the November 18 Notch8 office-hours discussion over Slack, the ACDA/Bulkrax non-Hyrax issue was raised. LaRita Robinson's November 19 message was a direct follow-up. In addition to describing her non-Hyrax specs/documentation and PR #1293 work, she said she believes ACDA may be the only application using Bulkrax this way and advised considering alternatives. The possible alternative name was initially recalled as “Seeklight,” but Tracy now believes the product meant was **Spotlight**, the Project Blacklight Rails engine. This identification is plausible but should be confirmed with LaRita before treating it as her exact recommendation.

**ACDA's role clarified by Tracy (2026-11-30)**: ACDA is primarily a search/discovery portal aggregating descriptive data from multiple sources. One important source is WVU Libraries pages: ACDA pulls data from those pages, which WVU Libraries hosts. That is not the only source; ACDA also hosts some of the data/pages involved. The source of metadata, location of ACDA's public-facing page, and location of the underlying digital object can vary. ACDA is not intended to be its own comprehensive preservation system, but it is also inaccurate to characterize all of its data or pages as externally hosted. Map local versus external data and object locations before drawing storage or preservation conclusions.

**What I already checked**:
- Project Blacklight Spotlight is a Rails engine that extends Blacklight. It adds exhibit/curation and collection-presentation capabilities; it is not a replacement for Blacklight and is not a preservation repository.
- Compare current Blacklight with Blacklight plus Spotlight for curated exhibits, thematic collection pages, and partner-facing presentation. Do not assume Spotlight is necessary for ordinary search or facets.
- JSTOR Seeklight is a separate product: an AI-assisted archival processing/description tool within JSTOR Digital Stewardship Services. Do not conflate it with Spotlight. Reopen Seeklight research only if LaRita confirms that was the product she meant.
- Bulkrax's upstream non-Hyrax test coverage is limited and does not by itself establish that ACDA's full workflow is supported.

**What needs a second opinion / decision**:
1. Confirm the extent to which ACDA is an exceptional non-Hyrax Bulkrax use case and what upstream support/maintenance can realistically be expected.
2. The ACDA Bulkrax upgrade is required regardless of this strategic exploration. Assess long-term maintenance options only as a separate future decision; do not make replacing Bulkrax a prerequisite for or substitute for the required upgrade.
3. Confirm with LaRita whether she meant Project Blacklight Spotlight or JSTOR Seeklight.
4. Compare current Blacklight with Blacklight+Spotlight against ACDA's actual discovery needs: search, facets, result/item pages, external content links, partner/collection landing pages, and curated exhibits.
5. Establish whether ACDA needs curated exhibit authoring and collection storytelling, or primarily a searchable catalog with mixed local and external content. Do not assume Spotlight is needed.
6. Map the multiple data sources and hosting boundaries: metadata from WVU Libraries and other sources, records/pages/data ACDA hosts itself, and locations of underlying digital objects.
7. Assess Spotlight version compatibility with ACDA's Rails/Ruby versions, Solr/Blacklight configuration, upgrade burden, and customization effort.
8. Keep JSTOR Seeklight as a distinct, conditional alternative only if confirmed; it is not the same product as Spotlight.
9. Keep PostgreSQL/ActiveRecord migration findings separate from the platform/presentation exploration.

**Status**: PARTIALLY RESOLVED (2026-12-01 / reaffirmed 2026-12-03) — standalone Blacklight is the preferred direction; a generic Blacklight-versus-Spotlight evaluation is no longer required. No Spotlight adoption, Seeklight adoption, or platform replacement is authorized. Remaining work is limited to mapping source/hosting responsibilities and assessing longer-term Bulkrax maintenance separately from the required upgrade. See `tasks/backlog/drafts/2026-11-30-HIGH-ARCHITECTURE-OPTIONS-BULKRAX-BLACKLIGHT-SEEKLIGHT.md`.

### 2026-11-30 — ACDA project wiki, history, and educational audience

**What happened**: Tracy clarified that ACDA needs a durable project wiki, with the wiki serving as the source of project intent and task files kept lightweight. The project history and what the portal actually does need to be documented, not left scattered across task drafts and an outdated README.

**What I already checked**:
- The public application README describes ACDA's purpose and early history but also contains outdated implementation details (ActiveFedora, Fedora, the old Acda model, Sidekiq/Redis and old service assumptions). It should not be treated as current architecture.
- The current public educational resources page has scavenger hunts and teacher guides for grades 6–8 and 9–12, plus a middle-school Civil Rights lesson and a high-school post-WWII lesson. Middle- and high-school students are therefore confirmed audiences, but not the only audiences.
- Public project sources document the 2021 NEH planning grant, April 2022 prototype debut, 2023 NEH expansion grant, and 2025 Congressional Archives for Education initiative.
- The initial 2022 prototype announcement names three partners; the current Partners page lists a broader group.
- A first set of wiki pages has been created under `wiki/` in this project folder: overview, history, educational mission/audience, what the portal does, and data sources/content responsibilities. See [wiki/README.md](wiki/README.md).

**What needs a second opinion / decision**:
1. Confirm the canonical publication location for the wiki. The current pages are in the agent-tasks project workspace; GitHub denied creation of a documentation branch in the application repository, so they have not been published there.
2. Reconcile Praneeth Byna's requested final-day handoff notes with repository commits, branches, and open work when received.
3. Review the historical project white paper and current grant/project materials in more depth before expanding the timeline.
4. Map each partner/source system's CSV schema, URL patterns, supplied thumbnails, downloadable files, and object-hosting responsibilities.

**Status**: OPEN — initial wiki foundation created in the project workspace; publication location and deeper partner/system documentation remain to be resolved.


### 2026-12-01 — ACDA discovery role and preferred Blacklight direction

**What happened**: Tracy clarified that ACDA is a discovery application for data and archival materials held across other sites, including WVU Libraries repositories such as the WVU Knapsack Hyku instance. ACDA aggregates descriptive data and provides discovery across sources; it is not itself being migrated into Knapsack. Some ACDA data/pages and presentation assets may be hosted locally, so its role is not merely an outbound-link directory.

**What is now the preferred direction**:
- Retain ACDA as a standalone Blacklight discovery application.
- Use ACDA to aggregate/index metadata from multiple source sites and link through to authoritative source records/objects as appropriate.
- Existing reviewed Blacklight work is a useful foundation and should be reused.
- Spotlight is not the default choice. Revisit only if a demonstrated requirement for curated exhibit authoring or collection storytelling justifies it.
- Keep the required Bulkrax non-Hyrax update separate; this decision does not remove or defer that work.
- Keep ACDA separate from WVU Knapsack's data migration. Knapsack is one potential/source repository in ACDA's discovery landscape, not ACDA's destination.

**What remains to verify later**:
1. Map the specific source sites and protocols/feeds ACDA uses, including which metadata is harvested, indexed, or locally maintained.
2. Distinguish source metadata, ACDA's normalized record, ACDA-hosted public page, local derivatives, and authoritative object location for each source.
3. Verify how each source's identifiers, URLs, update cadence, and access restrictions are handled.
4. Keep any shared Hydra Head runtime coordination separate from ACDA's Ruby 3.3.14 maintenance. Identify an affected application only where a concrete runtime/deployment dependency is established. The sites are being retired and existing transition arrangements are already in place; no per-site wikis or broad site inventory/documentation project is needed.

**Status**: RESOLVED for the platform-direction question (2026-12-01): standalone Blacklight is the preferred direction; Spotlight is conditional, not an active competing option. OPEN for source-by-source integration mapping and the narrow operational coordination of the Ruby security update with currently running Hydra Head sites. No separate Hydra Head wiki or inventory task is required. See the ACDA discovery architecture wiki.


### 2026-12-03 — Review ACDA's ignored Gemfile.lock policy

**What happened**: During the Ruby 3.3.14 runtime update on the application's `develop` branch, the local `hydra/Gemfile.lock` was updated to record Ruby 3.3.14. Git refused to stage it because `.gitignore` line 20 explicitly ignores `hydra/Gemfile.lock`. `git ls-files hydra/Gemfile.lock` returned no tracked path, and repository history shows commit `35038f0` ("Ignore Gemfile.lock") introduced the ignore rule. The reason for that decision is not currently known.

**What I already checked**:
- The root `Dockerfile` and `Dockerfile.dev` both use `COPY ./hydra/Gemfile ./hydra/Gemfile.lock /home/hydra/`.
- Therefore, a Docker build using either Dockerfile requires `hydra/Gemfile.lock` to exist in the build context at build time. An ignored, untracked lockfile will not be present in a clean clone unless it is generated or supplied before the image build.
- The local lockfile currently records Ruby 3.3.14, matching `hydra/Gemfile` and the locally running `acda_portal` container.
- The immediate Ruby runtime update is being kept to the three tracked files: `Dockerfile`, `Dockerfile.dev`, and `hydra/Gemfile`. The lockfile is not being force-added as part of this update.

**What needs a second opinion / decision**:
1. Determine why ACDA intentionally stopped tracking `hydra/Gemfile.lock` in commit `35038f0`.
2. Confirm whether the lockfile is generated or otherwise supplied in CI, production image builds, and deployment workflows.
3. Decide whether ACDA should continue excluding the lockfile, restore it to version control, or change the Docker build process so a clean checkout can build reliably without a committed lockfile.
4. If the lockfile remains ignored, document the expected generation/resolution process and how dependency versions are kept reproducible across environments.

**Status**: OPEN — deferred for later review. Do not force-add the lockfile or change the ignore rule as part of the current Ruby runtime update.


### 2026-12-03 — ACDA task sequencing and staffing after developer departure

**What happened**: Praneeth Byna's last day was Monday, 2026-11-30. Tracy is now the sole developer for backend, infrastructure, dependency, integration, and release work. Two frontend developers are available for some related work.

**What I already checked**:
- The ACDA task directory currently has 14 draft task files plus the sequencing README, no `tasks/active/` directory, two files under `tasks/completed/`, and four under `tasks/retired/`.
- The drafts folder previously had no README defining execution order. A sequencing README has now been added.
- Frontend availability should be used for bounded UI work only; capacity and assignment must be confirmed rather than assumed.

**What needs follow-up**:
1. Reconcile Praneeth's final handoff notes, commits, branches, and pull requests when the notes are available.
2. Re-audit task assumptions against the current application branches before dispatch.
3. Review `tasks/completed/QWEN_TASK_RAKE_IMPLEMENTATION.md`: despite its location under `completed/`, its content still says ready for implementation and relies on the retired `Acda`/Fedora model. Do not treat it as completed evidence for the current ActiveRecord implementation. Decide whether to annotate, move to retired, or replace it after checking the repository history and current Rake task files.
4. Create frontend implementation tasks only for confirmed, bounded user-facing work; the existing public-portal UX documentation draft is not an implementation task.

**Status**: OPEN — sequencing guidance added; task/handoff audit remains to be completed before dispatch.


### 2026-12-03 — ACDA Ruby rollout to both VMs

The owner confirms that DevOps applied the ACDA Ruby `3.3.14` runtime update to both development and production VMs. This closes the immediate runtime rollout work for planning purposes. It does not close the separate `hydra/Gemfile.lock` policy/build-context issue, the Rails 7 gem audit, or the PostgreSQL/ActiveRecord modernization work. ACDA uses PostgreSQL; no MySQL update is applicable to this application.


### 2026-12-03 — Pre-existing record-page citation layout overlap

**What happened**: The owner supplied a screenshot of a public ACDA record page (record identifier `P-1014-40791`). The main metadata column visibly extends into the right-hand Chicago citation panel. In particular, the Contributing Institution value runs behind citation text, while the citation panel is constrained to a narrow area. The owner identifies this as a pre-existing issue that should be addressed.

**What I already checked**:
- The screenshot confirms a visible overlap between the main record metadata and the citation panel.
- The issue is recorded separately from the Ruby runtime rollout, Rails dependency maintenance, and PostgreSQL/ActiveRecord modernization.
- The screenshot does not identify the responsible CSS rule, grid structure, template, or browser/viewport conditions.

**What needs a second opinion / investigation**:
1. Reproduce the same record or an equivalent long-institution-name record on the current application branch and, where possible, the live site.
2. Record viewport/browser conditions and inspect the record-page template, citation partial/component, Bootstrap grid structure, and relevant styles.
3. Determine whether the cause is column sizing, grid nesting, floats, fixed widths, overflow, positioning, or breakpoint behavior before changing code.
4. Verify the correction at desktop, tablet, and mobile widths, including long titles, institution names, and citation text.
5. Confirm whether a frontend developer can take this bounded UI task; do not assume capacity.

**Status**: PENDING REVIEW (2026-12-03) — Draft task created at `tasks/backlog/drafts/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md`. Includes investigation notes on Bootstrap grid structure, potential causes (missing row wrapper, CSS overrides, responsive breakpoint issues), and the sanitization fix already applied to `ChicagoCitationService.format()`. Task submitted to Perplexity for independent technical review. Awaiting review disposition (GO/REVISE/STOP) before promotion to `backlog/current/`.


**Status**: OPEN — visual defect documented from the owner-provided screenshot; technical cause and fix remain unverified. See `tasks/backlog/drafts/2026-12-03-HIGH-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md`. No application code or production deployment has been changed.

---

### 2026-12-03 — Full branch, Rails 8, and draft task audit

**What happened**: Tracy requested a complete review of current branches for any Rails 8 work, an update to NEEDS_REVIEW.md with findings about continued work, and a full review of all older incomplete tasks in agent-tasks related to ACDA.

**Evidence gathered (VERIFIED this session)**:
- **Rails 8 search**: Searched all branches (`git branch -a`), commit history (`git log --all --oneline`), `hydra/Gemfile`, `Dockerfile*`, and the entire application codebase for Rails 8 references. **Result: No Rails 8 work exists.** Current state is Rails 7.0.8 on `develop`/`main`. The `feature/postgres-migration` branch targets PostgreSQL/ActiveRecord migration, not Rails 8. All other branches are frontend/UI, service refactor, or obsolete.
- **Branch state**: `main` at `d091ba1`, `develop` at `81847db` (merge sync), `feature/postgres-migration` diverged 45+ commits ahead of main. Several stale branches remain: `frontend-prod-update`, `frontend-updates`, `fix-rspec-tests`, `propshaft`, `Rails_5_Version_deprecated`, `rails_6_fcrepo_6_solr_9`.
- **Draft task inventory**: 15 draft tasks in `tasks/backlog/drafts/`. All are well-formed and follow TASK_TEMPLATE.md conventions. No structural issues found. The README.md sequencing is correct.
- **Stale files in `tasks/completed/`**: Two files need disposition:
  - `QWEN_TASK_RAKE_IMPLEMENTATION.md` — Status says "Ready for implementation" but file is in completed/. References old `Acda` model, Fedora attachment APIs. Superseded by identifier integrity and URL/preview/thumbnail drafts.
  - `2026-08-12-MEDIUM-BUG-THUMBNAIL-SIZING-SEARCH-RESULTS.md` — Status says "ACTIVE" but file is in completed/. References Hyku partner sites, `.full-size-responsive` CSS. Superseded by the URL/preview/thumbnail behavior draft.
- **Retired tasks**: 3 files properly documented as superseded in `tasks/retired/2026-11-30-RETIRED-STALE-LEGACY-TASKS.md`.
 
**What needs a second opinion / decision**:
1. Confirm disposition for the two stale files in `tasks/completed/`: move to retired, annotate as superseded, or delete?
2. The `feature/postgres-migration` branch reconciliation is overdue — SHAs and divergence figures from prior reviews are stale. This should be the first approved task once sequence position 3 is reached.
3. Several obsolete branches (`propshaft`, `Rails_5_Version_deprecated`, `rails_6_fcrepo_6_solr_9`) may be candidates for cleanup after main branch reconciliation.
4. The draft task inventory (15 files) is comprehensive but large. Consider whether any drafts can be consolidated or retired based on current priorities.

**Status**: OPEN — Rails 8 confirmed absent from all branches and codebase. Two stale completed-task files need disposition. Branch reconciliation overdue. All 15 draft tasks verified as well-formed.

---

### 2026-12-03 — feature/postgres-migration branch full review

**What happened**: Tracy requested a full review of the `feature/postgres-migration` branch to understand current state, what changes have been made (Fedora removal, ActiveFedora removal, standalone Blacklight application), and update status.md and NEEDS_REVIEW.md for project state tracking.

**Evidence gathered (VERIFIED this session):**
- Branch has **902 total commits**, divergence point `3fe34ae`, **~57 unique commits** not on main
- File changes: **+2,109 insertions, -8,718 deletions** across **109 files**
- Latest commit: `c4603ea` — "steps for migration"
- Branch is **NOT reconciled with main**

**Core architecture verified from code:**
- `CongressionalRecord < ApplicationRecord` replaces `Acda < ActiveFedora::Base` with ActiveStorage attachments (image_file, thumbnail_file, pdf_file, audio_file, video_file), AccessControl rows (one row = one permission grant), computed visibility/permissions mirroring Hydra::AccessControls exactly
- `Bulkrax::CongressionalRecordFactory` handles 3 critical incompatibilities: permitted_attributes uses column_names not properties.keys; permissions applied after save; field_supported? checks real AR columns not method_defined?
- Solr indexing via SolrIndexJob with after_commit callbacks; #to_solr builds same document shape as old Acda#to_solr
- Identifier assignment via assign_id callback, clear_empty_fields on save
- congressional_records route added for Bulkrax polymorphic_path
- find_by_computed_id fallback for reimport matching by real identifier

**What was removed (~8,718 lines):** All Fedora infrastructure (fcrepo/, Dockerfile.fcrepo, fcrepo XML/config), ActiveFedora gems (active-fedora, active-triples, hydra-head), Hydra dependencies (ControllerBehavior, Ability, User, IndexingService, SolrService), old Acda model and all ActiveFedora-only dead code, Fedora-era import scripts (8 files), old services (automatic_import_service.rb, import_library.rb), Fedora attachment jobs (6 files), old Acda factory, old indexer, fcrepo config files, hydra_config initializer, Sidekiq cleanup script, unused fcrepo image from CircleCI, dead rake tasks, dead Ldp::HttpError tests

**What was added (+2,109 lines):** ARCHITECTURE.md, DEVELOPMENT.md, MIGRATION_SUMMARY.md, QUICKSTART.md, 4 DB migrations, CongressionalRecord + AccessControl models, CongressionalRecordFactory, SolrIndexJob, audio_player_controller.rb (was missing), congressional_records.rake tasks, audio_player_controller_spec.rb

**What was modified:** Gemfile (removed AF gems, added cancancan), CircleCI config, docker-compose.yml/dev (removed fcrepo, added good_job), routes, controllers (catalog, record, viewers → ActiveStorage), models (ability→CanCan, user→user_key, search_builder, solr_document), specs (updated to stub CongressionalRecord; removed Acda_spec.rb, thumbnail job specs, import_library_spec.rb, automatic_import_service_spec.rb)

**Critical gaps on this branch:**
1. No CongressionalRecord model spec
2. No Bulkrax factory spec
3. Thumbnail generation not adapted (still Fedora-specific jobs)
4. Migration task scaffolded but not fully implemented
5. Reindex task exists but untested against real data
6. Solr permission sync gap (AccessControl changes may not trigger parent reindex)
7. No identifier collision handling (empty string PK risk)
8. No ActiveStorage persistence verification
9. No PostgreSQL healthcheck verification
10. No production cutover plan

**What needs a second opinion / decision:**
1. The branch is ~57 commits ahead of main and NOT reconciled — reconciliation should be the first approved task (sequence position 3 in drafts/README.md)
2. Two critical test gaps exist: no CongressionalRecord model spec, no Bulkrax factory spec — these are the highest priority items after reconciliation
3. The thumbnail generation gap is acknowledged as deferred per model comments but blocks full pipeline verification
4. Several obsolete remote branches remain that should be cleaned up after reconciliation

**Status**: OPEN — branch review complete. Branch has substantial Fedora/ActiveFedora removal work verified from code but is NOT reconciled with main and has critical test gaps. See status.md for full details.


### 2026-12-15 — Critical Dependabot high-vulnerability remediation draft: pending Qwen final pass

**What happened**: The ACDA Dependabot remediation draft received a GO from Grok's GitHub-aware independent review. The disposition is limited to readiness for human final draft review; it does not authorize promotion or implementation.

**What I already checked**:
- Current task: `tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md`.
- Grok verified the public ACDA application repository and the relevant agent-tasks project guidance/template.
- The review found no mandatory corrections and confirmed that the draft preserves the six human decisions, Stage 2 evidence gate, narrow remediation scope, and stop conditions.
- Grok could not locate the original Copilot, Perplexity, and Gemini report artifacts in the repository, so its reconciliation was against the task and recorded review concerns rather than the full original reports.
- The task remains in `backlog/drafts/`; no promotion or implementation is authorized.

**What needs follow-up**:
1. After Qwen finishes the other task, have Qwen perform the designated final-pass check of this draft, incorporating only justified final adjustments.
2. Recheck all readiness requirements and review-gate details against the current task template and ACDA project guidance.
3. Once the owner has reviewed and explicitly approved promotion, have Qwen complete the authorized final-checker promotion to `tasks/backlog/current/`.
4. During promotion, update the dispatch `Task:` path and all affected references from `backlog/drafts/` to `backlog/current/`. Keep the draft path unchanged until that authorized promotion occurs.

**Status**: OPEN — Grok GO received; held overnight pending Qwen availability and the owner's final review/approval. Qwen is currently working on a separate task. Do not start a competing Qwen session, promote, or dispatch this task tonight.

### 2026-12-15 — ACDA Dependabot draft: final-checker continuation paused for owner review

**What happened**: The initial Copilot final-checker report said PASS/ready for promotion but had not yet read `rules/GUARDRAILS.md`, the ACDA project `status.md`, or the live ACDA checkout. The owner correctly withheld approval and requested those checks. Copilot then completed a continuation pass, reading those files and performing read-only checks in the ACDA checkout. Qwen has since stopped for the night; no further work or promotion is to occur until the next session.

**Additional evidence recorded by Copilot (continuation pass)**:
- Read `rules/GUARDRAILS.md` and the ACDA project `status.md`.
- ACDA checkout reported branch `develop`, HEAD `b6ef65ebd08034bd9d159436188a5b9943c27e56`.
- ACDA working tree was **not clean**: modified `Dockerfile` and `Dockerfile.dev`; untracked two screenshots and `scripts/dev-setup.sh`. These are pre-existing application-repository changes and must be preserved. No application-repository changes were made during the check.
- Copilot reported that the task does not assert a fixed HEAD/default branch and defers branch/alert facts to live investigation. It also reported no conflict with applicable GUARDRAILS.
- Copilot accepted Grok's GO as limited to readiness for human final draft review. Grok did not have the original Copilot, Perplexity, and Gemini report artifacts, so its review was not a full report-by-report reconciliation. The original external reviews were technical/template reviews based on supplied material, not repository-aware verification; do not interpret their GO dispositions as confirmation of current repository facts or current advisory/version facts.
- Copilot's continuation report says it verified all eight Task Readiness Checklist items and left the Human Draft Review Checklist to the owner. It reports no task corrections and no new commit; it identifies `b2b42e58` as the task revision. Treat this as Copilot's reported evidence, not an independent re-run by this log.
- Copilot's report does not establish that the Dependabot alert records have been inspected; that remains an intended investigation step in the task. The lockfile policy and branch alignment remain explicit human decision gates.

**Remaining concerns / next-session checks**:
1. Owner review of Copilot's continuation report is still required. The task is **not approved for promotion**.
2. Before any promotion decision, inspect the actual current task checklist to confirm the eight readiness items are ticked only where evidence supports them; do not infer that the report's table changed the task file.
3. Keep the original Copilot, Perplexity, and Gemini reports' availability limitation explicit. If those reports are not retained in the review package, record that full finding-by-finding reconciliation cannot be claimed. Do not recreate missing findings from memory.
4. The ACDA checkout had unrelated/pre-existing local changes. Any later repo-aware work must preserve them and re-check branch, HEAD, and `git status --short` at the time of execution; the reported values above are a snapshot, not a permanent baseline.
5. No changes were made to the task or application repo in this continuation. No promotion, dispatch, dependency edit, or implementation is authorized. Resume in the morning with owner review and decide whether the draft is ready for promotion.

**Status**: OPEN — Copilot continuation reports PASS/ready for promotion, but owner approval is outstanding. Qwen stopped for the night. Keep the task in `tasks/backlog/drafts/`; do not promote or dispatch until the owner explicitly approves.

### 2026-12-16 — ACDA Dependabot remediation task promoted to backlog/current/

**What happened**: The owner approved promotion and the designated final checker executed the authorized move from `tasks/backlog/drafts/` to `tasks/backlog/current/`. The YAML status was changed from `draft` to `backlog`. The Agent Dispatch Interface `Task:` path was updated from `backlog/drafts/` to `backlog/current/`. Stale draft-path references in Step 0, the Draft Status Note, verification rule, and review gate were corrected. A PROMOTED STATUS NOTE replaced the DRAFT STATUS NOTE.

**What I already checked**:
- Owner ticked all eight Task Readiness Checklist items (commit af7b38cd). The owner's checklist ticks are authoritative; the final checker did not re-tick them.
- Final-checker verified: GUARDRAILS compliance (Rules 0–13b), ACDA live repo state (branch `develop`, HEAD `b6ef65e`, working tree preserved), Grok GO with its report-availability qualification, and all concrete paths in the task body.
- No corrections were needed beyond the promotion-related path/status updates listed above.
- The task remains a draft for implementation purposes — it is approved backlog awaiting human dispatch to `active/`.

**What needs follow-up**:
1. Human dispatches the task from `backlog/current/` to an agent with explicit approval.
2. Implementing agent executes Step 0 (move to `active/`), inspects Dependabot alerts, and produces the Stage 2 evidence report before any dependency edits.

**Status**: PROMOTED (2026-12-16) — Task is now at `tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md` with `status: backlog`. Awaiting human dispatch. No implementation started.

**Hold lifted (recorded at merge)**: The owner ticked the readiness checklist (`af7b38cd`), approved promotion, and the task was promoted in `6b0dad58`. The hold and "do not promote" statements in the continuation entry above are historical.


### 2026-12-16 — Rails 7 gem audit draft: structural correction (Agent Dispatch Interface)

**What happened**: The final-checker report identified one critical readiness defect: the draft task was missing the Agent Dispatch Interface section required by TASK_TEMPLATE.md. This entry records the minimal correction made and its verification.

**What I already checked**:
- Read TASK_TEMPLATE.md canonical Agent Dispatch Interface requirements (lines 1-200).
- Verified all referenced files exist: GUARDRAILS.md ✓, README.md ✓, SESSION_GUIDANCE.md (project does not have one — template handles conditionally) ✓, status.md ✓, NEEDS_REVIEW.md ✓.
- Confirmed the correction was placed immediately after YAML frontmatter, before any task content.
- Verified all required fields: agent role ✓, project name ✓, task path ✓, Step 0 instructions ✓, lifecycle guidance ✓, READ FIRST references ✓, synthesis/handoff report guidance ✓.
- Confirmed the section does NOT change YAML status (remains `draft`), does NOT move the task to active/, and does NOT authorize implementation.
- Diff verified: only the Agent Dispatch Interface section was added (+78 lines). No other content changed.
- Copilot's PASS WITH NOTES and Grok's APPROVE remain valid as content reviews; neither reviewer had access to verify template structure, which is a separate readiness requirement.

**What needs follow-up**:
1. Owner review of the corrected draft task before deciding on promotion.
2. If approved, the owner sends the revised task to the designated final checker with the final-pass handoff authorizing promotion on PASS.
3. The final checker will update all path references from `backlog/drafts/` to `backlog/current/` during promotion.

**Canonical template used**: TASK_TEMPLATE.md (Agent Dispatch Interface section).
**Correction applied**: Added the complete Agent Dispatch Interface section immediately after YAML frontmatter in the draft task file.
**Verification result**: Template compliance verified. All required elements present. No scope or prerequisite changes.

**Status**: READY FOR OWNER APPROVAL — structural defect corrected. Task remains in `tasks/backlog/drafts/` with `status: draft`. Awaiting owner's explicit promotion approval. No implementation, dispatch, or lifecycle movement occurred.


### 2026-12-16 — Rails 7 gem security audit draft: Copilot cross-application follow-up

**What happened**: Copilot completed a targeted follow-up review of the draft task `tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md`, focusing on potential implications for other WVU Hydra Head applications. Verdict: **PASS WITH NOTES**.

**What the review established**:
- ACDA's audit may identify security advisories, dependency maintenance risks, or build/deployment concerns relevant to other Hydra Heads.
- Shared technology names do not establish shared exposure. Actual resolved dependency versions, affected functionality, runtime versions, and deployment/build arrangements must be verified per application.
- The December 3 task should remain ACDA-specific. Cross-application investigation and remediation are not approval prerequisites and are outside this task unless separately authorized.
- Copilot's suggested reporting language is already present in the current draft's Scope section; no further edit to that task file is needed.

**Cross-application disposition**:
- Do not copy ACDA's gem updates wholesale to other Hydra Heads. Rails, Ruby, Blacklight, Hydra integration, dependency resolution, and deployment baselines differ.
- If the ACDA audit finds a concrete advisory or operational issue, use it as a lead to check only the other applications plausibly affected, comparing their actual resolved versions and deployed state.
- Reuse the reporting clause in other tasks only when they independently audit security/dependencies or shared build/deployment concerns and could reasonably discover cross-application findings. It is not a blanket requirement for every Hydra Head maintenance task.
- No other application's task or dependency baseline is changed by this review.

**Next step**: Send the December 3 draft for a Git-aware review by Grok. Grok should inspect the current draft and relevant ACDA repository evidence through GitHub URLs/repository paths, not local filesystem paths. The review remains limited to draft correctness, scope, sequencing, and whether its cross-application reporting clause is proportionate.

**Status**: COPILOT FOLLOW-UP COMPLETE — PASS WITH NOTES (2026-12-16). Draft remains in `backlog/drafts/`; no promotion, dispatch, implementation, or application-repository changes are authorized.


## 2026-12-16 — ACDA task-specific application branch workflow

The shared workflow in `rules/GUARDRAILS.md` Rule 12 requires every implementation task to name an exact existing starting/base branch and a task-specific feature branch. The implementation agent must verify the live base and working tree, create the task branch from that base before editing application files, and keep all changes on that branch. No direct implementation on shared branches; integration and deployment remain separately gated.

Applied the task-specific branch plan to both outstanding ACDA maintenance tasks:

- **December 3 Rails 7 gem audit (draft):** base `develop`; task branch `task/2026-12-03-rails7-gem-security-audit`. Branch-tip SHA recorded as a dated reference snapshot only; agent must verify the live tip before branch creation. Draft remains in `tasks/backlog/drafts/`.
- **December 15 Dependabot remediation (current):** base `main`, because the reported alerts were on the default branch; task branch `task/2026-12-15-dependabot-high-vulnerabilities`. Investigation remains read-only; branch creation occurs only after human approval of the evidence-based remediation plan. Existing human decisions about eventual remediation destination, alert-clearing branch, synchronization, and lockfile policy remain unchanged.

The ACDA drafts README now points to this task-specific branch requirement. The canonical `rules/GUARDRAILS.md` Rule 12 already contains the general per-task feature-branch rule; no change to the global rule was necessary.

No application repository was modified. No application branch was created, pushed, merged, or deployed. The December 3 task remains a draft; the December 15 task remains in approved backlog and awaits human dispatch. Recheck the live application branch tips and working-tree state before either task begins implementation.


## 2026-12-16 — Corrected ACDA development-VM branch and PR workflow

The owner clarified the intended application workflow: ACDA's development VM runs `develop`. Every ACDA task branches from the live `develop` tip, implements and performs targeted local checks on its own task-specific feature branch, then opens a PR targeting `develop` when ready for shared development-VM testing. The PR/testing handoff does not authorize updating the shared VM, merging, or deploying.

This correction supersedes the earlier December 16 note that named `main` as the December 15 Dependabot task's feature-branch base. The two task plans are now:

- **December 3 Rails 7 gem audit (draft):** base/PR target `develop`; feature branch `task/2026-12-03-rails7-gem-security-audit`.
- **December 15 Dependabot remediation (current):** base/PR target `develop`; feature branch `task/2026-12-15-dependabot-high-vulnerabilities`. Dependabot alert evaluation/clearing on `main` remains a separate investigation and human decision; it does not change the development branch base or authorize integration to `main`.

Updated `rules/GUARDRAILS.md` Rule 12 and `TASK_TEMPLATE.md` so future implementation tasks identify the development VM and its actual integration branch, branch from that live branch, and open a PR to it when ready for testing. This establishes the standard workflow for future repository/task updates; it does not automatically rewrite every existing repository task or deploy any feature branch.

Before either ACDA task creates its feature branch, the agent must verify that the live development VM is running `develop`, verify the live branch tip, and preserve the existing ACDA working tree. No application branch was created and no application code or shared VM was changed.

### 2026-12-16 — ACDA Rails 7 gem audit draft: Grok Git-aware review and template remediation

**What happened**: Grok completed the independent Git-aware review of `tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md` against the pinned `agent-tasks` package revision `f1f273641359644d5810a48176e2463f9959eda2`. Disposition: **REVISE**. The substantive audit scope, ACDA architecture alignment, `develop`-based feature-branch/PR workflow, ignored lockfile handling, cross-application boundary, and separation from the December 15 Dependabot task were assessed as sound. The blocker was mandatory template nonconformance.

**Grok's evidence boundary**:
- Grok directly inspected the task, `TASK_TEMPLATE.md`, ACDA project README, `status.md`, `NEEDS_REVIEW.md`, drafts README, and shared branching wiki at the pinned agent-tasks revision.
- It did not claim access to a live ACDA checkout or VM deployment identifiers, and the complete original Copilot report was unavailable for finding-by-finding reconciliation.
- Its branch SHA/divergence evidence was a dated 2026-12-16 snapshot, not a guarantee of current live state.

**Corrections applied to the Rails 7 draft**:
- Added YAML `resume: false`.
- Restored the full canonical Agent Dispatch Interface immediately after YAML, with the documented ACDA project and current draft-path substitutions.
- Restored the canonical DRAFT STATUS NOTE, HUMAN DRAFT REVIEW CHECKLIST, and Task Readiness Checklist. All review/readiness boxes remain unchecked for the appropriate human/final-checker evidence.
- Added explicit baseline-versus-post-change test reporting and required dependency-group disposition tracking (`approved`, `implemented`, `deferred`, `rejected`) with rationale/evidence.
- Added a review/implementation authorization gate, task-appropriate commit restrictions, and structured completion-report/handoff fields.
- Explicitly excluded the separate December 15 Dependabot alert-specific investigation/remediation from duplicate implementation in this audit.

**Verification after revision**:
- The revised task was fetched back from GitHub and checked for `status: draft`, `resume: false`, the Agent Dispatch Interface immediately after YAML, all three mandatory draft sections, baseline/post-change distinction, disposition tracking, review gate, commit instructions, completion report, and handoff summary.
- The task remains at `tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md`. No application repository files or branches were changed; no implementation was dispatched.

**What needs follow-up**:
1. Human review of the template restoration and the revised task content.
2. After human review, obtain the next independent review required by the project review sequence. The Grok REVISE disposition is now addressed structurally, but it is not itself a GO and does not authorize promotion.
3. Keep the task in drafts with `status: draft` until the independent review sequence and human final review are complete, followed by the authorized final-checker handoff.
4. At implementation time, re-verify the live ACDA `develop` tip, development VM branch/commit, local working tree, and branch ancestry; the recorded SHA/divergence remains a dated snapshot only.

**Status**: GROK REVISE — mandatory template gaps corrected and GitHub read-back checks pass (2026-12-16). Awaiting human review and subsequent independent re-review. No promotion, dispatch, implementation, commit, push, or deployment is authorized by this review.

### 2026-12-16 — ACDA Rails 7 gem audit draft: Grok re-review path correction

**What happened**: Grok's post-revision re-review returned **REVISE** because the restored Agent Dispatch Interface contained ten task-file path references ending in `.md.md`. Grok confirmed that the required template sections were present and that the substantive scope, branching plan, and project alignment remained sound.

**Correction applied**:
- Replaced all ten doubled-extension occurrences with the exact task filename ending in a single `.md`.
- No other task wording or substantive content was changed.
- Commit on `agent-tasks` `main`: `48d1139da8ba8c84befbcca07d1c910818c538be`.
- GitHub read-back confirmed zero remaining `.md.md` occurrences and an exact match to the intended path-only replacement.

**Current state**:
- The task remains at `tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md` with `status: draft` and `resume: false`.
- The human review checklist and final-checker readiness checklist have not been checked or promoted as part of this correction.
- No application repository, branch, dependency, VM, or deployment was changed.

**Next step**: Hold for Qwen's designated final checks against the corrected task and current template/project guidance. Qwen should verify all readiness items against direct evidence and perform the authorized promotion to `tasks/backlog/current/` only if every required check passes. If any check fails or is unverifiable, leave the task in drafts and report the exact gap. No implementation dispatch is authorized by this correction.

**Status**: GROK REVISE CORRECTION APPLIED — awaiting Qwen final-checker pass; not yet promoted or dispatched.

### 2026-12-16 — ACDA Rails 7 gem audit: promotion landed; review log reconciled

**Repository evidence checked**:
- The Rails 7 audit is present on `main` at `tasks/backlog/current/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md`; the former `tasks/backlog/drafts/` path is absent.
- Current task blob: `257e1f8cefe9ffabbdcf8d37ac78232543dace30`.
- YAML is `status: backlog` and `resume: false`.
- The task contains one populated Agent Dispatch Interface; the duplicate interface containing unresolved template placeholders was removed during the promotion edit.
- The promotion/content change is present in commit `5c1ed37b5ff51de5362c5aaf35b7a2386f9e4a6d`. That commit also contains a separate Folklife review-note update; it is not an ACDA application-code change.
- The current task's implementation gate remains explicit: no application inspection or dependency changes until the owner dispatches the task. Dependency groups still require evidence and approval; no implementation is authorized by backlog promotion.

**Correction to the review history**:
- The previous entry above saying “awaiting Qwen final-checker pass; not yet promoted” is historical and was superseded by the committed promotion.
- The promotion was carried out in the shared checkout by Copilot during the final-check workflow; do not attribute the repository changes to Qwen. The Qwen session does not need to be resumed solely to repeat the move.
- The promotion commit removed the duplicate stale Agent Dispatch Interface and changed the task lifecycle state/path. The current task's remaining unchecked HUMAN DRAFT REVIEW CHECKLIST is preserved as recorded; this log does not mark owner-owned review boxes on the owner's behalf.
- The promotion commit did not update this ACDA `NEEDS_REVIEW.md`; this entry reconciles the record after GitHub read-back.

**Separate concurrent Folklife work**:
- Folklife's import/runtime fixes and verification are recorded in its own project status and review files. The Tomcat/Fedora 7 vulnerability item is identified there as an image/rebuild and DevOps/infrastructure action, not an ACDA or Folklife application-code remediation. Keep that work separate from this ACDA Rails 7 gem audit.
- No ACDA application repository, branch, dependency, VM, or deployment was changed as part of the planning-task promotion.

**Current disposition**: PROMOTED — task is in `tasks/backlog/current/` with `status: backlog`, `resume: false`. Await explicit owner dispatch before implementation.

### 2026-12-20 — Grok read-only review: Rails 7 gem audit and Dependabot remediation

**Review evidence:** Grok reviewed the public `trmccormick/agent-tasks` repository on `main` at commit `25601a146b090a2210572802391d3332c58f2746` (2026-12-21T04:18:49Z). It confirmed access to both task files and the ACDA project README, drafts README, `TASK_TEMPLATE.md`, `REVIEW_AGENT_GUIDE.md`, and `rules/GUARDRAILS.md`. This was a read-only review of the public planning repository; it did not inspect the private ACDA application repository, the development VM, or Tracy's local checkout. No task dispatch or implementation was performed.

#### Task 1 — Rails 7 gem security audit

**Exact file:** `tasks/backlog/current/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md`  
**Reviewed blob:** `257e1f8cefe9ffabbdcf8d37ac78232543dace30`  
**Grok disposition:** READY WITH NOTES, subject to reconciling the task's internal readiness contradiction.

**What Grok verified:** YAML status was `backlog`, `resume: false`, priority HIGH; the task had been promoted to `current/`; the dispatch interface, scope boundaries, branch strategy, acceptance criteria, and human approval/commit gates were substantially complete. The intended task branch is based on verified live `develop`, with PR target `develop`; the dated 2026-12-16 branch-divergence snapshot is historical and must not be treated as current. Dependabot remediation remains a separate work item.

**Contradiction found and corrected:** The promoted task still contained a draft title/status and an unchecked readiness checklist whose final statement said it was NOT READY for promotion or implementation dispatch until every box was checked. The task is already promoted, so this was not merely cosmetic: the task's own dispatch gate contradicted its lifecycle state and Grok's verdict. On 2026-12-20, the task was updated to remove stale draft wording, clarify the single dispatch-time path substitution, and replace the obsolete promotion checklist with a completed dispatch-readiness record. The record explicitly distinguishes verified planning-file evidence from live application/VM state.

**Remaining dispatch-time checks:** Verify current remote `develop` and `main` tips, confirm the exact commit used by the ACDA development VM, and inspect the application checkout/working tree before creating the task branch. If those facts conflict with the task's stated topology or make the base ambiguous, stop and return the evidence for human decision.

**Status:** Reconciled as an approved backlog task, but **NOT DISPATCHED**. Tracy must explicitly authorize dispatch. No dependency changes, commits, push, PR, VM update, branch synchronization, or deployment is authorized by this review.

#### Task 2 — Dependabot critical remediation

**Exact file:** `tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md`  
**Reviewed blob:** `ce01dafa982b35167d50a5b1320d65d2da6d5374`  
**Grok disposition:** READY FOR DISPATCH AS WRITTEN.

**What Grok verified:** YAML status `backlog`, `resume: false`, priority CRITICAL; promotion note records 2026-12-16 and promotion commit `af7b38cd`; readiness checklist is complete. The task requires read-only Stage-2 evidence gathering before any dependency edit, followed by an explicit approval checkpoint. Its feature/hotfix branch and PR handling must follow the task's verified branch/alert evidence; critical priority does not silently authorize changing the task's base branch or synchronizing `main` and `develop`.

**Remaining investigation evidence:** At dispatch, identify the exact Dependabot alert IDs, packages, CVEs/advisories, affected resolved versions, fixed versions, current alert states, and branches on which the alerts apply. Verify live branch tips and determine whether a safe remediation exists under the current ignored-lockfile policy. The Stage-2 report must present the evidence and decisions for approval before edits.

**Status:** Ready for human dispatch, but **NOT DISPATCHED**. Tracy must explicitly authorize dispatch. No dependency edits are permitted before the Stage-2 evidence report and approval. No branch synchronization, VM update, PR merge, or deployment is authorized.

#### Cross-task decisions and guardrails still open

1. Decide the implementation sequence between the critical Dependabot remediation and the broader Rails 7 gem audit. Coordinate inventories to avoid duplicate changes, but preserve the tasks as separate work.
2. Keep the ignored `hydra/Gemfile.lock` policy unresolved until its build/CI/deployment behavior is investigated. Do not force-add it or change the ignore rule under either task.
3. Do not infer live application branch state or VM deployment state from the planning repository's dated snapshots.
4. Do not merge, rebase, cherry-pick, or otherwise synchronize `main` and `develop` without a separate explicit decision.
5. Neither review is permission to dispatch. Both tasks remain in `backlog/current/` until Tracy explicitly authorizes a dispatch.

**Status:** Grok review findings recorded; Task 1's internal readiness contradiction corrected in the task file. Task 1 is approved backlog / awaiting dispatch-time verification; Task 2 is ready / awaiting dispatch. Both remain undispatched.

