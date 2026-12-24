# WVU Hydra Maintenance — Post-Vacation Return Plan

**Prepared:** 2026-12-23  
**Resume target:** After the user's two-week vacation (approximately 2027-01-06; confirm actual return date).  
**Scope:** Resume maintenance planning and branch housekeeping. No branch promotion, renaming, or cleanup is authorized during the vacation.

## 1. Storer — implementation is running; finish closeout first

- [x] Ruby 3.4.13 implementation completed on `hydra-storer:develop`, created from `rails_7_fcrepo_6_solr_9`.
- [x] User confirms the updated Storer site is running and has replaced the older version.
- [x] First draft of the Storer application wiki completed.
- [x] Canonical Ruby implementation task is in `projects/hydra-storer/tasks/completed/`.
- [x] Removed the duplicate stale copy from `projects/hydra-storer/tasks/backlog/current/`.
- [x] Updated Storer README and handoff so they no longer claim the site is still awaiting its initial Docker build.
- [ ] Independently review the changes on `develop`; verify the generated `Gemfile.lock`, build evidence, service health, and catalog behavior. The current handoff records user confirmation, not independently retained runtime logs.
- [ ] Review/finalize the wiki draft in the Storer repository's `docs/wiki/`; verify the root README links to the wiki index.
- [ ] Add the Storer changelog/runtime-alignment entry.
- [ ] Update the final handoff with exact evidence, review disposition, and any remaining findings.

**Branch boundary:** Keep `develop` as the implementation branch for now. Do not promote it to `main`, rename the Rails 5 branch to `rails5-deprecated`, or consolidate branches until the user explicitly resumes that work.

Project-specific status and handoff:
- `projects/hydra-storer/README.md`
- `projects/hydra-storer/summaries/HANDOFF-2026-12-23.md`
- `projects/hydra-storer/tasks/completed/2026-12-23-HIGH-MAINTENANCE-STORER-RUBY-3.4.13-UPGRADE.md`

## 2. Existing Storer drafts — retain as drafts; do not treat as completed

These tasks were created but remain unapproved drafts. They were not dispatched and must not be marked completed merely because the Ruby update is running:

- `2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md`
- `2026-12-17-MEDIUM-MAINTENANCE-STORER-FCREPO-HEALTHCHECK-ALIGNMENT.md`
- `2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md`
- `2026-12-18-HIGH-DOCUMENTATION-STORER-WIKI-AND-DEPENDENCY-BASELINE.md`

The documentation draft is partially fulfilled by the first wiki draft, but its dependency/runtime baseline and final review requirements have not been demonstrated as complete. On return, compare it with the Storer wiki work and either finish it, narrow it, or explicitly supersede/archive it. Do not create duplicate wiki work.

## 3. Shared maintenance drafts — review disposition after return

The following shared tasks remain drafts, not active work:

- `2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md`
- `2026-12-17-PHASE1-REMOVE-DOCKER-COMPOSE-VERSION-DECLARATIONS.md`
- `2026-12-17-PHASE2-VALIDATE-REFERENCE-APPLICATIONS.md`

On return, review whether these are still needed in light of the completed Ruby remediation and the actual state of the applications. Preserve useful findings, remove obsolete scope, and only then promote/dispatch any work. Do not treat draft status as a failure to close a task: these were never approved or dispatched.

## 4. Cross-site branch cleanup — resume after vacation

- Review each site's branch topology and current working state before changing names or deleting branches.
- Preserve each established Rails 7 baseline and the intended `develop` lineage.
- For Storer, the intended eventual transition remains: Rails 7-derived `develop` is the forward line; when explicitly approved, promote the Rails 7 line to `main` and rename the former Rails 5 `main` to `rails5-deprecated`.
- Apply the established per-site branch lifecycle consistently, but do not assume every repository has identical branch names or pending work.
- Record findings and decisions in the appropriate project folders, not ad hoc root reports.

## 5. Suggested order on return

1. Storer independent review, wiki finalization, changelog, and closeout.
2. Reconcile the Storer and shared maintenance drafts listed above.
3. Resume cross-site branch inventory, cleanup, and promotion planning.
4. Once maintenance work is under control, return to GalaxyGame and the other personal projects.

## Task lifecycle audit

- The Storer Ruby implementation task is completed and has one canonical completed-path copy; the duplicate stale `backlog/current` copy was removed.
- The Storer infrastructure and documentation tasks listed above remain drafts by design; they were not dispatched and are not falsely marked completed.
- The cross-collection audit and Phase 1/Phase 2 tasks also remain drafts by design.
- Storer's README and handoff now distinguish completed implementation and user-confirmed running status from pending independent review, wiki/changelog closeout, and deferred branch work.
