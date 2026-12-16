---
status: draft
priority: HIGH
type: dependency-security-and-maintenance
system_domain: RAILS7_DEPENDENCIES
mvp_alignment: APPLICATION_SECURITY_AND_STABILITY
local_worker_safe: false
---

# Draft Task: Audit and Update ACDA Gems on the Rails 7 Baseline

**Project:** ACDA Portal — `hydra_acda_portal_public`  
**Created:** 2026-12-03  
**Status:** Draft — Ruby 3.3.14 rollout is owner-reported complete on both Dev and production VMs (2026-12-03); do not dispatch until Tracy approves and the current deployed branch/dependency baseline is rechecked.

## Objective

Establish a verified dependency baseline on the current `develop` branch, identify security and compatibility issues, and update gems in controlled groups while keeping ACDA on its existing Rails 7 baseline. This task is dependency maintenance, not the PostgreSQL/ActiveRecord architecture migration and not a Rails 8 upgrade.

## Application development branch and PR plan — required task-specific feature branch

- **Application repository:** `wvulibraries/hydra_acda_portal_public`
- **Development VM:** ACDA development VM (verify its live deployment/checkout before implementation).
- **Development integration branch / starting base:** `develop`.
- **Task-specific working branch:** `task/2026-12-03-rails7-gem-security-audit`.
- **Pull-request target:** `develop`; open the PR when the audit's approved dependency changes are implemented and ready for shared development-VM testing.
- **Base-branch evidence at task revision:** GitHub reported `develop` at `57174fa1eb8fb94830fcf32e68c334aab1fb5233` when this task was reconciled on 2026-12-16. This is a reference snapshot only; verify the live branch tip and confirm that it is what the development VM runs before creating the feature branch.

Before changing any application file, the implementation agent must inspect the application repository's working tree and current branch, verify that `develop` is the development VM's integration branch, and confirm the intended starting state. Create the named task-specific branch from the live `develop` tip, then verify that the new branch starts at the intended base commit. Perform all task changes and commits on that task branch, never directly on `develop` or `main`.

Run targeted local checks on the task branch. When the approved changes are ready for shared development-VM testing, push the feature branch and open a PR targeting `develop`. Include the branch names, base SHA, commits, validation performed, and remaining test needs in the PR/handoff. Follow the project's PR/development-VM testing process. Do not update the shared development VM, merge the PR, or deploy without the required human/project authorization.

If the named development branch is missing or the live development VM/repository state makes the base ambiguous, stop and report the exact Git state. Do not reset, clean, stash, overwrite, or discard existing work to force branch creation.

Report the development VM branch verification, feature branch name and starting SHA, PR URL/target when opened, resulting commit SHAs, validation evidence, remaining testing needs, and final working-tree state in the handoff.

## Sequence prerequisite

1. Treat the Ruby 3.3.14 VM rollout as owner-reported complete on both development and production VMs. Before dependency work, confirm the current `develop` commit and the actual deployed image/runtime baseline; do not repeat the runtime update.
2. Do not force-add `hydra/Gemfile.lock`. Its ignored status and build/CI behavior remain a separate open review item in `NEEDS_REVIEW.md`.
3. Confirm the current branch and cleanly distinguish approved tracked changes from unrelated local development changes.

## Scope

- Inspect `hydra/Gemfile`, the available local lockfile, Rails version declarations, Dockerfiles, CI configuration, and dependency-related scripts.
- Establish actual installed/resolved versions where available; do not assume the ignored local lockfile represents CI or production.
- Identify direct and transitive dependencies with security advisories or end-of-support concerns.
- Where the audit identifies security advisories, dependency maintenance risks, or build/deployment concerns that may affect other WVU Hydra Head applications, document the potential cross-application relevance. Do not assume shared exposure without verifying the affected applications' actual dependency and deployment baselines. Cross-application investigation and remediation remain outside this task unless separately authorized.
- Identify gem updates compatible with the current Rails 7 version and Ruby 3.3.14.
- Separate security-critical updates from routine maintenance and from changes that require the later standalone Blacklight/PostgreSQL modernization.
- Check Bundler, asset pipeline, JavaScript package, and CI interactions where dependency changes affect build/runtime behavior.
- Recommend a small, ordered update plan; implement only approved groups.
- Run focused specs and the relevant application test suite, plus Docker build/startup and smoke checks where feasible.
- Record exact versions, test results, blockers, and deferred incompatibilities in the project status/review notes.

## Out of scope

- Rails 8 or any Rails major-version upgrade.
- Reworking ACDA's architecture or changing its preferred standalone Blacklight direction.
- Merging/rebasing `feature/postgres-migration`.
- Implementing PostgreSQL/ActiveStorage migration work.
- Replacing Bulkrax or adding Hyrax.
- Production deployment or production data changes.
- Changing the Gemfile.lock ignore policy without a separate decision.

## Required approach

1. Record the starting branch, commit SHA, Ruby version, Rails version, and dependency resolution source.
2. Review security advisories using authoritative sources and identify affected installed versions.
3. Build an update matrix with current version, target version, reason, Rails/Ruby compatibility, and validation.
4. Prioritize security fixes; avoid opportunistic broad upgrades.
5. Update in small dependency groups, resolving and testing after each group.
6. Review all generated changes. Preserve unrelated local files and do not discard developer work.
7. Verify app boot, web/worker startup, core search pages, background jobs, and relevant specs.
8. Report any update that cannot be safely made on Rails 7 as deferred with a clear reason.

## Acceptance criteria

- [ ] Baseline branch, commit, Ruby, Rails, deployed image/runtime, and dependency resolution are recorded.
- [ ] Security-relevant dependencies and advisories are identified with evidence.
- [ ] A Rails 7-compatible update plan is reviewed before implementation.
- [ ] Approved gem updates are applied without bundling unrelated architecture changes.
- [ ] Lockfile behavior is understood; no ignored file is force-added without approval.
- [ ] Relevant tests and local Docker smoke checks pass, or failures are documented and explained.
- [ ] `status.md` and `NEEDS_REVIEW.md` reflect completed updates and remaining risks.
- [ ] No production deployment is performed.

## Handoff notes

Tracy is currently the sole developer for backend, infrastructure, dependency, integration, and release work. Keep this task narrow and reviewable. Frontend developers are not assigned to dependency or infrastructure changes. All work remains subject to Tracy's approval.


## Prerequisite update — 2026-12-03

The owner reports that DevOps applied ACDA's Ruby `3.3.14` update to both development and production VMs. The runtime update is no longer pending implementation. Before starting this gem audit, record the deployed `develop` commit/image and determine how the ignored `hydra/Gemfile.lock` is supplied during clean builds and deployments. ACDA uses PostgreSQL; no MySQL change is in scope.
