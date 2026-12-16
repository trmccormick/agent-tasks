# NEEDS_REVIEW — ActiveFedora Fork Maintenance

**Project:** `active_fedora`  
**Project created:** 2026-12-16  
**Review state:** Initial project scaffold and first task draft awaiting independent review

## Review targets

1. `projects/active_fedora/README.md`
2. `projects/active_fedora/status.md`
3. `projects/active_fedora/tasks/backlog/drafts/README.md`
4. `projects/active_fedora/tasks/backlog/drafts/2026-12-16-INVENTORY-AND-ASSESS-WVU-ACTIVEFEDORA-FORK.md`

## Review objectives

1. Confirm that the project boundary is appropriate: fork-level maintenance belongs here, while consuming-application integration and validation remain with the relevant application / WVU Hydra Head maintenance work.
2. Check that the initial task is investigation-first and does not prematurely prescribe upstream adoption, a rebase, cherry-picks, backports, or fork replacement.
3. Check that the task requires reconstructing the original compatibility failure that motivated the WVU fork.
4. Check that the task requires verification of current branches, commits, tags, fork point, ancestry, and fork divergence.
5. Check that selective cherry-picking/backporting from upstream `main` is explicitly considered if full upstream adoption is not compatible.
6. Check that consuming applications are inventoried and compatibility is not inferred from one application alone.
7. Check that the legacy maintenance cohort is defined by each application's actual main/default branch still using Rails 7, Fedora, and ActiveFedora—not by an intended future architecture.
8. Check that ACDA's application-specific dependency profile and Bulkrax history are not flattened into a generic Hydra Head profile, and that its current default branch is distinguished from any modernization branch.
9. Check that the task keeps Rails 8 migration, Fedora removal, and standalone Blacklight modernization out of scope.
10. Check that branch setup is explicit: work in the WVU ActiveFedora repository starts from its verified `main` branch and uses a task-specific branch; no work occurs directly on the default branch.
11. Check that the task has sufficient evidence, validation, and deliverable requirements to support a later maintenance decision.

## Evidence available at project creation

Repository metadata and branch heads were checked on 2026-12-16:

- WVU fork: https://github.com/wvulibraries/active_fedora — default branch `main`; observed head `3ce77e394d586de523c91af2c59a2aeb1fa2a6b3`.
- Upstream: https://github.com/samvera/active_fedora — default branch `main`; observed head `8ef178a82290f3885790a76745e484522dd4cc25`.

These observations establish repository identity and branch names, not compatibility, the fork point, or the full divergence. The task must re-verify repository state at execution time.

A previously recorded fork SHA, `9b5352009407a6254b9e3db408d2c9554efeaf55`, is a historical lead only.

## Important context

The WVU fork exists because initial testing of an updated upstream ActiveFedora version against the WVU application environment failed. The exact failure has not yet been reconstructed in this project.

The agreed approach is conditional:
- Test upstream `main` and relevant releases against the actual consuming applications.
- If compatible, evaluate controlled upstream adoption.
- If not, identify the specific incompatibility and consider selective upstream fixes/backports.
- Continue maintaining the fork only to the extent that verified WVU-specific requirements remain.

## Boundaries

- This is a read-only review of the project scaffold and draft task.
- Do not edit files, implement changes, create branches, commit, push, or modify repository state.
- Do not claim that repository history or application compatibility has been inspected unless it has actually been inspected.
- Do not treat unknown information as a confirmed defect; identify what the Git-aware investigation must verify.
- Do not expand the task into a portfolio-wide application upgrade.
- Do not promote the draft task. It remains in `tasks/backlog/drafts/` through independent review and the human final-readiness gate.

## Expected review result

Assess the project scaffold and draft task for completeness, scope, evidence discipline, workflow compliance, and readiness for the next review stage. Separate mandatory corrections from optional improvements. Preserve the current lifecycle state pending human review and approval.
