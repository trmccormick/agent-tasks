# USSWV Hydra Head — Needs Review / Follow-up

**Last updated:** 2026-12-17  
**Next session:** 2026-12-18 with DevOps  
**Application repository:** `wvulibraries/hydra-usswv`

## 1. VM branch and deployment-reference alignment — OPEN

**Priority:** Next action  
**Status:** Deferred; no VM changes made tonight.

The GitHub branch transition is complete, but the VM has not been changed. The supported Rails 7 baseline is now canonical GitHub `main`. The VM and any deployment automation may still refer to the former branch name `rails_7_fcrepo_6_solr_9`.

### Tomorrow's checks with DevOps

- [ ] Inspect the VM's current Git remote and checked-out branch.
- [ ] Record the VM's current commit SHA; compare it with the intended Rails 7 baseline `127f9486681fec879e9f142a6022e459dba79aa6`.
- [ ] Identify the actual deployment/update mechanism (manual Git pull, script, scheduled job, CI/CD, or other).
- [ ] Search that mechanism for explicit references to `rails_7_fcrepo_6_solr_9`.
- [ ] If the VM or deployment automation depends on the old branch name, coordinate the change to `main) with DevOps.
- [ ] Verify the resulting checkout branch and commit.
- [ ] Perform the application/service checks agreed with DevOps and record the results.

**Safety boundary:** Do not assume changing GitHub's branch ref updates the VM. Do not remove the old Rails 7 branch until the VM and deployment automation have been verified not to depend on its name. No production deployment, container rebuild, restart, or data operation was performed as part of the 2026-12-17 GitHub branch normalization.

## 2. Temporary Rails 7 branch retention — OPEN

Keep remote `rails_7_fcrepo_6_solr_9` at `127f9486681fec879e9f142a6022e459dba79aa6` until the VM-side follow-up is complete and DevOps confirms no remaining dependency on that branch name. Decide whether to remove it only after that verification.

## 3. Application maintenance task — NOT STARTED

The draft task remains:

`projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md`

- The GitHub branch normalization portion has been completed and recorded in `status.md`.
- No application implementation or runtime/Fedora changes were made.
- The task-specific implementation branch `maintenance/usswv-ruby-fedora7-alignment` has not been created.
- Continue to respect the task's review, promotion, and dispatch gates before implementation.

## Completed branch state (reference)

| Branch | Verified commit |
|---|---|
| `main` (GitHub default) | `127f9486681fec879e9f142a6022e459dba79aa6` |
| `develop` | `127f9486681fec879e9f142a6022e459dba79aa6` |
| `rails5-deprecated` | `d865f815bca4dd196f91c5c558e8f34240828f80` |
| `rails_7_fcrepo_6_solr_9` (temporary) | `127f9486681fec879e9f142a6022e459dba79aa6` |

The original Rails 5 history is preserved on `rails5-deprecated`. The existing `develop` branch was retained. Local `main` tracks `origin/main`.
