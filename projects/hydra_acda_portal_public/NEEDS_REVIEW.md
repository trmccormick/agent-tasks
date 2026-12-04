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

**Status**: OPEN — visual defect documented from the owner-provided screenshot; technical cause and fix remain unverified. See `tasks/backlog/drafts/2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md`. The first draft received a Stage 1 REVISE disposition for template conformance and was replaced on 2026-12-04. The revised task requires independent re-review. No application code or production deployment has been changed.
