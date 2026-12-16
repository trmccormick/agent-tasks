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
- **Source (starting) branch:** `develop`. This is the required source branch from which the task branch must be created; it is not merely the eventual PR target.
- **New task-specific working branch:** `task/2026-12-03-rails7-gem-security-audit`. This is the branch on which all task work and commits must occur.
- **Pull-request target:** `develop`; open the PR when the audit's approved dependency changes are implemented and ready for shared development-VM testing.
- **Base-branch evidence at task revision:** GitHub reported `develop` at `57174fa1eb8fb94830fcf32e68c334aab1fb5233` when this task was reconciled on 2026-12-16. This is a reference snapshot only; verify the live branch tip and confirm that it is what the development VM runs before creating the feature branch.

### Branch divergence and security-hotfix boundary — verified snapshot 2026-12-16

The application branches were observed to be **diverged**, not simply behind/ahead:

- `main`: `5fcaa8e7f13e` — "Changed listening ports to only listen on localhost."
- `develop`: `57174fa1eb8f` — "Updated published ports to only listen locally on the VM."
- GitHub compare reported `develop` four commits ahead and two commits behind `main`; merge base: `d091ba1e6811a2dd95fcb98da1dd49eb31f0ccef`.
- The observed commits unique to `develop` included the Ruby 3.3.14 CircleCI image correction, GPG batch-mode fix, and a prior main-to-develop merge. The two observed commits unique to `main` were the December 14 performance/robots update and December 15 localhost-listening update.

This is a dated evidence snapshot, not an instruction to reconcile branches. Recheck live tips and ancestry at implementation time. Do not merge, cherry-pick, rebase, or otherwise synchronize `main` and `develop` as part of this Rails 7 audit. If the divergence affects dependency compatibility, CI, or the development VM baseline, record the concrete impact and stop for a human decision rather than assuming either branch is a safe substitute for the other.

The December 15 Dependabot alert-remediation task is a **separate, narrowly scoped critical-security work item**. Its potential `main` hotfix path and subsequent controlled propagation to `develop` do not change this audit's normal `develop`-based feature-branch workflow, and this audit must not duplicate or independently implement those alert fixes. Coordinate the dependency inventory to avoid duplicate work, but preserve each task's approval gates and scope. A PR from this audit to `develop` does not clear alerts reported against `main`.

Before changing any application file, follow the ACDA branch-creation sequence in the shared wiki and these task-specific values:

1. The intended topology is `main <- develop <- task/2026-12-03-rails7-gem-security-audit`: `develop` is the source/base and PR target; `main` is downstream. The task branch is created from `develop`, not from `main`.
2. Fetch current remote references and inspect the application repository's working tree, current local branch, and live remote branch tips. Do not disturb existing local work; if the working tree is not safe for branch creation, stop and report it.
3. Because this task explicitly specifies `develop` as its source branch, compare the current local checkout and relevant remote state with that instruction. If the local checkout is already correctly set up on the intended source and the working tree is safe, proceed without asking for redundant confirmation or switching branches. Verify the live remote `develop` tip and that it remains the branch used by the ACDA development VM; record its exact SHA as the **source/base SHA**. If the checkout or remote state conflicts with the task, stop and report the discrepancy rather than silently switching or substituting a branch.
4. Create the new task branch `task/2026-12-03-rails7-gem-security-audit` directly from the verified `develop` source/base SHA. For example: `git switch -c task/2026-12-03-rails7-gem-security-audit <verified-develop-source-sha>`.
5. Verify and record that the new task branch's initial commit is exactly the verified source/base SHA. If it does not match, stop before editing.
6. Perform all task changes and commits on the new task branch, never directly on `develop` or `main`. The later promotion path is task branch PR to `develop`, followed by a separately authorized `develop` to `main` integration/release process. Do not perform that promotion as part of this task.

The PR target remains `develop`, but that does not define the branch's starting point by itself: the required starting point is the verified live `develop` source/base SHA specified above.

Run targeted local checks on the task branch. When the approved changes are ready for shared development-VM testing, push the feature branch and open a PR targeting `develop`. Include the branch names, base SHA, commits, validation performed, and remaining test needs in the PR/handoff. Follow the project's PR/development-VM testing process. Do not update the shared development VM, merge the PR, or deploy without the required human/project authorization.

If the named development branch is missing or the live development VM/repository state makes the base ambiguous, stop and report the exact Git state. Do not reset, clean, stash, overwrite, or discard existing work to force branch creation.

Report the development VM branch verification, feature branch name and starting SHA, PR URL/target when opened, resulting commit SHAs, validation evidence, remaining testing needs, and final working-tree state in the handoff.

## Shared branching and PR workflow

Follow the agent-tasks [Git Branching and Integration Workflows wiki](https://github.com/trmccormick/agent-tasks/blob/main/docs/wiki/GIT_BRANCHING_AND_INTEGRATION.md), including its ACDA topology `main <- develop <- task/<feature-or-patch>`, conditional local-branch verification/confirmation rule, PR review/integration process, and explicit exception handling for alerts on `main`. This wiki is workflow guidance, not a substitute for the ACDA-specific branch decisions above: this task's verified `develop` source/base SHA, task branch, and `develop` PR target remain authoritative. If the live repository state conflicts with the task's dated snapshot, stop and resolve the discrepancy before editing.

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
