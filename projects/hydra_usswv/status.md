# USSWV Hydra Head — Project Status

**Last updated:** 2026-12-17 — GitHub branch normalization complete; VM/DevOps follow-up remains for 2026-12-18. See `handoffs/chatgpt-free-web/2026-12-17-PLANNING-CLOSEOUT.md`.  
**Application repository:** `wvulibraries/hydra-usswv`  
**Tracking repository:** `trmccormick/agent-tasks`  
**Current scope:** Limited maintenance of the legacy USSWV Hydra Head pending migration to WVU Knapsack (Hyku).

## Current snapshot

- **GitHub branch normalization:** Completed 2026-12-17.
- **GitHub default branch:** `main` (already configured as the default; it now points to the Rails 7 baseline).
- **VM follow-up:** Deferred to 2026-12-18 with DevOps. No VM changes or deployment were made tonight.
- **Application implementation:** Not started. No application files were changed.
- **Next action:** Finish the VM-side branch/deployment-reference alignment with DevOps tomorrow, then verify the VM and application state.

## Verified repository branch state

| Branch | Commit | Purpose / state |
|---|---|---|
| `main` | `127f9486681fec879e9f142a6022e459dba79aa6` | Canonical Rails 7 / Fedora 6 / Solr 9 baseline; GitHub default |
| `develop` | `127f9486681fec879e9f142a6022e459dba79aa6` | Preserved unchanged |
| `rails5-deprecated` | `d865f815bca4dd196f91c5c558e8f34240828f80` | Preserved original Rails 5 history |
| `rails_7_fcrepo_6_solr_9` | `127f9486681fec879e9f142a6022e459dba79aa6` | Retained temporarily as a safety/reference branch |

### Completed Git operations

- Renamed the local Rails 5 `main` branch to `rails5-deprecated` and pushed it to GitHub.
- Verified local `rails5-deprecated` and `origin/rails5-deprecated` both point to `d865f815bca4dd196f91c5c558e8f34240828f80`.
- Renamed the local Rails 7 branch `rails_7_fcrepo_6_solr_9` to `main`.
- Replaced remote `main` with the Rails 7 baseline using a lease-guarded force update. The remote was verified to point to `127f9486681fec879e9f142a6022e459dba79aa6`.
- Set local `main` to track `origin/main`.
- Verified remote `develop` and the retained Rails 7 reference branch still point to the same Rails 7 commit.
- GitHub's existing default branch was already `main`; no default-branch setting change was needed.

## VM status and next session

**No VM work was performed on 2026-12-17.** The branch changes above affect GitHub references; they do not change the VM's checkout, running containers, or deployed application.

On 2026-12-18, work with DevOps to:

1. Inspect the VM's current repository checkout, branch, commit SHA, and Git remote.
2. Inspect the deployment/update mechanism for any explicit reference to `rails_7_fcrepo_6_solr_9`.
3. If the VM's deployment process depends on that old branch name, update the reference to canonical `main` in a coordinated maintenance step.
4. Verify the VM is on the intended Rails 7 baseline and perform the agreed application/service checks.
5. Do not remove `rails_7_fcrepo_6_solr_9` until the VM and any deployment automation no longer depend on it.

Do not infer that a GitHub branch update deployed code to the VM. Record the actual VM branch, commit, and verification results after DevOps completes the follow-up.

## Local working-tree note

At the end of the Git branch operation, the application repository showed an untracked `data/` directory. It was intentionally left untouched. No reset, clean, stash, or deletion was performed.

## Related task

The Ruby and Fedora runtime-alignment task remains at:

`projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md`

This branch normalization did not authorize or perform the task's application implementation. The task-specific implementation branch has not yet been created.
