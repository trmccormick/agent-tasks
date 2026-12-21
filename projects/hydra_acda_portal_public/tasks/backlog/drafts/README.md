# ACDA Draft Work Plan and Sequence

**Last updated:** 2026-12-03  
**Project:** ACDA Portal — `wvulibraries/hydra_acda_portal_public`  
**Application branch for immediate maintenance:** `develop`  
**Task state:** All files in this directory are drafts. Nothing here is approved for dispatch until Tracy explicitly approves it.

This README is the sequencing authority for the draft tasks in this directory. Read it with the project `status.md` and `NEEDS_REVIEW.md`. The wiki remains the source for project purpose, domain rules, architecture intent, and decisions; task files should stay focused on executable work.

**ACDA application branch and release rule:** ACDA follows the default WVU application model: `main` is the frozen, production-working branch; `develop` is the shared integration/development branch and should remain close to `main`. The ACDA development VM should use `develop`; verify the live deployment and branch tips before implementation. Every task gets its own feature branch from the live `develop` tip, runs targeted local checks there, and opens a PR into `develop` when ready for integration/shared development testing. Accepted task work is merged into `develop` only through the approved PR process. When accumulated work is approved for production, open a separate release PR from `develop` to `main`; production merge/deployment remain separately authorized. Dependabot alert evaluation/clearing on `main` is a separate security concern and does not change the task feature-branch base. No Samvera-style release-model exception is currently recorded for ACDA; do not assume one.

## Relationship to Hydra Maintenance Scope (2026-12-17 Update)

**ACDA is now part of the 8-app WVU Hydra Head maintenance scope** (see `../../../../HYDRA_MAINTENANCE_FINDINGS_2026-12-17.md`). This means ACDA infrastructure and runtime dependencies (Ruby, Fedora, Solr, Postgres, docker-compose) are tracked alongside other active Hydra applications. However, ACDA has its own distinct modernization work (Blacklight conversion, PostgreSQL migration, Bulkrax upgrade) that runs on a separate sequence.

**Coordination expectations:**
- ACDA's Hydra maintenance scope: Align Ruby 3.3.14 → 3.4.13, infrastructure versions, and docker-compose configuration with other 8 apps
- ACDA's project sequence: Proceed with Rails 7 audit (Sequence 2), Bulkrax upgrade (Sequence 4.3), and PostgreSQL migration in ACDA-specific order
- **No conflict:** Hydra maintenance work (remove version declarations, validate reference state) can proceed in parallel with ACDA's modernization
- **Important:** When updating ACDA (any sequence), remove deprecated `version:` field from `docker-compose.yml` as part of Phase 1 cleanup. This aligns with Hydra-wide Phase 1 work (1–2 days, all 8 apps) but can be included in feature branches for Sequence 2+.
- **Bulkrax opportunity:** PR samvera/bulkrax#1293 (non-Hyrax support) is now merged, enabling v8 → v10 upgrade. Ruby 3.4.13 must be verified in production before proceeding.
- See Outstanding Questions #1 in HYDRA_MAINTENANCE_FINDINGS_2026-12-17.md for full coordination strategy

## Staffing and ownership

Praneeth Byna's last day was Monday, 2026-11-30. Tracy is currently the sole developer responsible for backend, infrastructure, dependency, integration, migration, and release work. Two frontend developers are available for some related work.

**Junior developer departure impact:** The jr dev completed significant work on the `feature/postgres-migration` branch before leaving (ActiveFedora removal, Fedora decoupling, PostgreSQL schema changes, still on Rails 7). **Full audit of this branch is essential before proceeding with:**
- Bulkrax v8→v10 upgrade (Sequence 4.3)
- PostgreSQL migration cutover decision
- Rails 8 upgrade planning (Sequence 7)

**Recommendation:** Prioritize Sequence 3 (branch reconciliation) early to understand completed work, partial implementations, and gaps before committing to major dependency upgrades.

Plan accordingly:
- Keep backend and infrastructure work sequential and small enough for one developer to review and integrate safely.
- Delegate only bounded frontend tasks with clear pages/components, expected behavior, responsive/accessibility requirements, and visual acceptance criteria.
- Suitable frontend work may include search/browse presentation, responsive layout, thumbnail display, accessibility, and isolated CSS/JavaScript/view changes.
- Do not assign Ruby/Rails upgrades, Docker/CI, database changes, Bulkrax, background-job integration, Solr indexing, data migration, or release/deployment decisions to frontend developers.
- Do not assume the frontend developers are full-time on ACDA or available concurrently; confirm capacity before assigning work.
- Tracy retains integration, architecture, data integrity, security, and release approval.

## Required sequence

> **Hydra maintenance coordination (2026-12-17):** ACDA's docker-compose.yml is part of Phase 1 (remove version declarations, 1–2 days, all 8 apps). Coordinate this potential change with ACDA's project sequence. Ruby 3.4.13 verification in production VMs is a prerequisite for Phase 2.5 / Bulkrax upgrade. No conflict: ACDA's Bulkrax/PostgreSQL modernization proceeds on its own timeline while Hydra maintenance work provides infrastructure baseline.

### 1. Ruby runtime rollout — owner-reported complete (2026-12-03)

The owner confirms DevOps applied the ACDA Ruby `3.3.14` runtime update to both development and production VMs. Do not dispatch a task to repeat the runtime change. The intended tracked files were `Dockerfile`, `Dockerfile.dev`, and `hydra/Gemfile`; capture exact deployed commit/image identifiers from DevOps if needed for a future audit.

The ignored `hydra/Gemfile.lock` remains a separate open issue. Do not force-add it or assume that a successful VM rollout resolves clean-clone build reproducibility. ACDA uses PostgreSQL, not MySQL; do not apply Library Directory's MySQL update to this project.

### 2. Audit and update dependencies on the existing Rails 7 baseline

The Ruby runtime rollout is complete according to the owner. Proceed with baseline/dependency review only after confirming the deployed `develop` commit and the actual dependency-resolution source; keep the ignored lockfile policy as a separate decision.
- Establish the actual Rails version and dependency state on `develop`.
- Review direct and transitive gems for security advisories, supported versions, and Rails 7 compatibility.
- Separate urgent security fixes from routine upgrades and incompatible modernization changes.
- Review CI and Docker dependency-resolution behavior.
- Investigate the ignored lockfile policy before changing it; see the matching open item in `NEEDS_REVIEW.md`.
- Update and test dependencies in controlled groups. Do not combine this with a Rails major-version upgrade.

Approved backlog task: [Rails 7 gem security and compatibility audit](../current/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md).

### 3. Re-establish the modernization branch baseline (PRIORITY: Audit before Sequence 2.5+)

**Full audit of `feature/postgres-migration` branch is essential before proceeding with major dependency upgrades.** The jr dev completed significant work before departing: ActiveFedora removal, Fedora decoupling, PostgreSQL schema changes (still Rails 7, not yet 8).

- Re-fetch current remote branch tips.
- Compare `develop`, `main`, and `feature/postgres-migration` using current SHAs and commit dates (understand what was done and when).
- Review all commits and file changes since the prior review; identify completed, partial, stale, or superseded work.
- **Detailed audit required:**
  - Which models have been migrated from ActiveFedora to ActiveRecord?
  - Which Fedora integrations have been decoupled or removed?
  - What schema changes were applied? Are they reversible?
  - Which tests cover the new ActiveRecord/PostgreSQL paths?
  - What incomplete work remains (noted in TODOs, FIXMEs, or stubs)?
  - Any known bugs or design decisions deferred to later phases?
- Document findings to inform:
  1. Sequence 2.5 (Rails 7 baseline) — what compatibility work is needed?
  2. Sequence 4.3 (Bulkrax upgrade) — does current migration state block or enable the upgrade?
  3. Sequence 7 (Rails 8 planning) — what Rails 8 work builds on this foundation?
- Do not merge, rebase, force-push, or reconcile branches until Tracy approves a specific plan based on the audit findings.

Draft: [Reconcile PostgreSQL migration branch](2026-11-30-HIGH-RECONCILE-POSTGRESQL-MIGRATION-BRANCH-WITH-MAIN.md).

### 4. Validate the ActiveRecord and Bulkrax foundation

Once branch state is confirmed, work through the migration-dependent tasks in this order:
1. ActiveRecord model and Bulkrax factory tests.
2. Identifier assignment and uniqueness/integrity.
3. Bulkrax non-Hyrax upgrade and ACDA-specific import/export validation.
4. Downstream import processing, job triggers, retries, and failure handling.
5. Legacy URL, preview, thumbnail, and media-processing behavior.
6. Solr access-control synchronization.
7. PostgreSQL/ActiveStorage migration integrity and cutover readiness.

These tasks depend on the actual migration branch and code state. Reconfirm each objective against the code before dispatch; the draft priority labels do not override this sequence.

### 5. Delegate bounded frontend work when a concrete need is verified

The public portal UX documentation draft is not itself an implementation task. After reviewing the current UI and any outstanding handoff notes, create or revise a narrowly scoped frontend task only where there is a confirmed user-facing need. Potential areas include:
- Search and browse result presentation.
- Responsive behavior and accessibility.
- Thumbnail and media presentation.
- Isolated view, CSS, or JavaScript improvements.

Keep frontend tasks independent of the backend migration where possible. Do not assign speculative redesign or framework migration work.

### 6. Complete documentation and architecture review

Documentation drafts can proceed when they support current work and do not block maintenance. Verify facts against code and primary sources; record unresolved questions in `NEEDS_REVIEW.md`. Do not run a parallel rewrite of all wiki pages.

The preferred direction is a standalone Blacklight discovery application. Spotlight is conditional only if a demonstrated need for curated exhibit authoring emerges. Keep this settled direction intact in documentation.

### 7. Defer Rails 8 and production cutover planning (DEPENDS ON: Sequence 3 audit)

Rails 8 evaluation is later work, **contingent on completion of Sequence 3 (branch audit)**. Understanding what the jr dev completed on `feature/postgres-migration` is essential:
- Cannot plan Rails 8 upgrade without knowing what ActiveFedora/Fedora work was already removed
- Cannot assess Bulkrax v8→v10 compatibility with Rails 8 without understanding current migration state
- Cannot commit to Blacklight + Rails 8 target without auditing existing schema changes and test coverage

Do not fold Rails 8 into the current gem maintenance task. Create a separate Rails 8 migration task only after:
1. Sequence 2 (Rails 7 security audit) is complete
2. Sequence 3 (branch audit) documents the state of the postgres-migration work
3. Sequence 4+ (migration tasks) have validated or remediated the foundation

Production data migration, cutover, and deployment require separate validation and explicit approval. No draft in this directory authorizes production operations.

## Draft inventory and disposition

| Draft | Planned position | Notes |
|---|---|---|
| `2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md` | Sequence 2 | Next maintenance candidate after runtime rollout; verify deployed Ruby baseline and lockfile/dependency-resolution behavior first |
| `2026-11-30-HIGH-RECONCILE-POSTGRESQL-MIGRATION-BRANCH-WITH-MAIN.md` | Sequence 3 | **PRIORITY: Essential before Sequence 2.5+.** Full audit of jr dev's postgres-migration work (ActiveFedora removal, Fedora decoupling, schema changes) needed to plan Bulkrax upgrade, cutover decision, and Rails 8 work. |
| `2026-11-30-HIGH-ACTIVERECORD-MODEL-AND-BULKRAX-FACTORY-TESTS.md` | Sequence 4.1 | Depends on confirmed migration branch state from Sequence 3 audit |
| `2026-11-30-HIGH-IDENTIFIER-ASSIGNMENT-AND-UNIQUENESS.md` | Sequence 4.2 | Verify against current model and import path; audit may surface changes |
| `2026-11-30-HIGH-BULKRAX-NON-HYRAX-UPGRADE-AND-VALIDATION.md` | Sequence 4.3 | Required; audit outcome (Sequence 3) may affect upgrade path or scope |
| `2026-12-03-HIGH-POST-IMPORT-JOB-RELIABILITY.md` | Sequence 4.4 | Verify import-triggered jobs, retries, and failure handling with current schema |
| `2026-11-30-HIGH-RESTORE-LEGACY-URL-PREVIEW-AND-THUMBNAIL-BEHAVIOR.md` | Sequence 4.5 | Confirm current media pipeline and schema changes first |
| `2026-11-30-HIGH-SOLR-ACCESS-CONTROL-INDEX-SYNCHRONIZATION.md` | Sequence 4.6 | Verify model callbacks/indexing behavior with new ActiveRecord models |
| `2026-11-30-HIGH-POSTGRESQL-MIGRATION-INTEGRITY-AND-CUTOVER-READINESS.md` | Sequence 4.7 | No cutover without explicit approval; depends on Sequence 3 audit to understand migration state |
| `2026-11-30-HIGH-ARCHITECTURE-OPTIONS-BULKRAX-BLACKLIGHT-SEEKLIGHT.md` | Sequence 6 / revise | Narrow to maintenance options; retain standalone Blacklight, Spotlight conditional, Seeklight only if confirmed |
| `2026-11-30-HIGH-DOCUMENTATION-ARCHITECTURE-AND-MODERNIZATION-HISTORY.md` | Sequence 6 | Verify current branch facts and history; update with Sequence 3 audit findings |
| `2026-11-30-HIGH-DOCUMENTATION-PARTNER-CSV-INGESTION-AND-ASSET-PROCESSING.md` | Sequence 6 | Document full pipeline with new schema and ActiveRecord models |
| `2026-11-30-MEDIUM-DOCUMENTATION-MAP-PUBLIC-PORTAL-USER-EXPERIENCE.md` | Sequence 5/6 | Documentation only; not a frontend implementation task |
| `2026-11-30-MEDIUM-DOCUMENTATION-VERIFY-PROJECT-HISTORY-AND-EDUCATIONAL-MISSION.md` | Sequence 6 | Lower priority than runtime and dependency work |
| `2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md` | Critical security follow-up | Investigate and remediate the two high-severity Dependabot alerts reported on `main`; alert details remain unverified |
| `2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md` | Sequence 0 / separate UI track | Pre-existing visible overlap; investigate actual cause before fixing; not assumed to be a Rails/Propshaft regression |

## Approved task placement

The drafts directory is `tasks/backlog/drafts/`; tasks here remain unapproved and are not dispatchable. After an independent review returns GO and Tracy explicitly approves the move, place a standalone approved task in `tasks/backlog/current/` and change its YAML status from `draft` to `backlog`.

Do not create an ACDA phase/workstream folder just to categorize an individual task. If future ACDA work genuinely requires several related tasks to be dispatched and deployed in a defined sequence, first establish a workstream folder with a `README.md` defining its purpose, scope, prerequisites/dependencies, dispatch order, and deployment/release sequence or checkpoints. Until then, `current/` is the approved default.

The shared rules in `../../../../../rules/GUARDRAILS.md` Rule 12 and the repository-level `../../../../../TASK_TEMPLATE.md` govern the common lifecycle; this README supplies ACDA's project-specific ordering and staffing constraints.

## Task lifecycle and safety

- All files in this directory remain `draft` until Tracy approves them.
- Activate at most one backend/infrastructure task at a time.
- Use the established task lifecycle and move task files with Git rather than copying them.
- Before dispatch, verify task assumptions against the current application branch and update the task if code has changed.
- Keep local development-only changes separate from approved runtime/dependency changes.
- Preserve unresolved decisions in `NEEDS_REVIEW.md`; do not silently resolve historical conflicts.
- No production deployment, destructive data operation, branch rewrite, or migration cutover without explicit approval.


## 2026-12-03 runtime rollout reconciliation

The Ruby 3.3.14 update is no longer a pending implementation/deployment step. Owner confirmation says DevOps applied it to both ACDA VMs. The next active planning priority is the Rails 7 gem audit. The lockfile ignore/build-context question remains open, and ACDA's PostgreSQL architecture remains separate from Library Directory's MySQL maintenance.


### 0. Pre-existing public record-page UI defect — document and investigate

Before assigning unrelated modernization work, retain the owner-reported record-page overlap as a separately tracked UI issue. The supplied screenshot shows record metadata (notably Contributing Institution) extending underneath the right-hand Chicago citation panel.

Draft: [Record-page citation layout overlap](2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md).

This is a pre-existing issue, not a confirmed Rails/Propshaft regression. Reproduce it and inspect the actual view/grid/CSS before choosing a fix. It may be suitable for bounded frontend work after capacity is confirmed. Keep it separate from dependency, database, and deployment work.


## 2026-12-04 draft review reconciliation

The original record-page citation overlap draft received a Stage 1 `REVISE` disposition for missing required task-template sections and ambiguity around reported prior work. It was replaced with `2026-12-03-HIGH-BUG-FIX-RECORD-PAGE-CITATION-LAYOUT-OVERLAP.md`, which restores the required dispatch interface, draft governance sections, readiness checklist, review/commit gates, stop conditions, dependencies, progress/resume, completion report, and handoff summary. The ChicagoCitationService sanitization change is explicitly labeled as reported prior work, not the unresolved layout fix. The revised task remains a draft and requires an independent re-review; it has not been approved for dispatch.
