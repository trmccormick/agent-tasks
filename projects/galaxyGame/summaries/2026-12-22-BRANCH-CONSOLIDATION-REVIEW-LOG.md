# GalaxyGame branch consolidation review log

**Started:** 2026-12-22  
**Application repository:** `trmccormick/galaxyGame`  
**Coordination repository:** `trmccormick/agent-tasks`  
**Tracking branch:** `main`  
**Purpose:** Preserve a durable, branch-by-branch record of content review before any branch retirement.

## Governing rules

- Review every branch for unique code, documentation, data, tests, configuration, and useful history before deciding its disposition.
- A commit being absent from another branch's ancestry does **not** prove its content is absent. Squash merges, cherry-picks, and equivalent edits can make content present under different commit IDs.
- Compare actual file contents and relevant diffs against current `main` and `develop`; inspect related pull requests and historical context.
- If useful content is missing, identify exactly what should be moved and where. Do not move it until the appropriate destination and method are clear.
- Do not delete, rename, merge, or otherwise retire any application-repository branch during this review without Tracy's explicit approval.
- Do not infer local clone, worktree, uncommitted, or unpublished state from GitHub. Local safety checks remain necessary before any eventual deletion.
- Keep `main` as the active supported Rails 8 branch, `rails7-deprecated` as the preserved Rails 7 baseline, and `develop` as the integration branch. New task branches should be based on `develop`; promotion to `main` remains a separate approval.
- Keep the open Marketplace regression-test PR separate from general branch cleanup until its focused validation and review are complete.

## Baseline observed on GitHub

Latest refs from the remote audit:

- `main`: `20a5e4faef4abe601d0c0729479885178139ce6d`
- `develop`: `23c25464508df8f3ece4ff75ad5f37b628483acc`
- `rails7-deprecated`: exists; preserve.
- `test/recover-marketplace-npc-matching-coverage`: open PR #6; preserve pending validation/review.

At the time of the audit, `develop` was two commits behind `main` and had no unique commits relative to it. A fast-forward is a possible later alignment action, but it has **not** been performed.

Remote GitHub state is not a substitute for checking local clones, worktrees, and uncommitted changes.

## Branch inventory and review status

The remote inventory contained 17 branches:

| Branch | Current review status | Content / disposition notes |
|---|---|---|
| `main` | Canonical | Active Rails 8 branch; preserve. |
| `develop` | Baseline checked; alignment pending | Two commits behind `main`, no divergence observed. Fast-forward not performed. |
| `rails7-deprecated` | Preserve | Historical Rails 7 baseline. |
| `test/recover-marketplace-npc-matching-coverage` | Preserve; PR review pending | Open PR #6; tests-only recovery from historical Marketplace behavior. Focused Docker RSpec validation still required. |
| `chore/remove-application-needs-review-register` | **Reviewed — content reconciled** | Its sole change deleted `docs/wiki/NEEDS_REVIEW.md`. PR #3 is merged; deletion is reflected in current history. No code or documentation needs moving. Do not delete branch yet. |
| `docs/harvest-multi-settlement-resource-coordination` | **Partially reviewed — content appears represented** | Compared with `main`: two commits on each side of merge base; branch diff lists `docs/wiki/services/multi_settlement_resource_coordination.md` (205 lines added) and a 2-line AI Manager cross-link. Both files exist on `main`; the resource-coordination page content and AI Manager page were identical in direct branch-vs-main file reads. This indicates content is already represented despite divergent commit ancestry. Complete review of all branch-specific history/context before final disposition. |
| `docs/harvest-worldhouse-gameplay-intent` | Not yet reviewed | Three unique commits reported; inspect actual changed content against current wiki. |
| `docs/multi-system-resource-coordination` | Not yet reviewed | Three unique commits reported, old/diverged ancestry. The canonical resource-coordination page on `main` says it harvested design from this branch; verify whether anything useful remains outside that harvest. |
| `docs/worldhouse-settlement-gameplay-intent` | Not yet reviewed | Seven unique commits reported; current Worldhouse gameplay intent page is on `main`, but inspect all remaining branch content and history. |
| `reconcile/rails7-docs-into-rails8` | Not yet reviewed | One unique commit reported; comparison showed 54 changed files. Inspect for any still-useful documentation or source material before deciding. |
| `main-backup-old` | Not yet reviewed; preserve for now | Two unique commits reported. Historical source for PR #6's recovered Marketplace regression tests; inspect all remaining code/docs before disposition. |
| `original-incomplete-java-version` | Not yet reviewed; preserve for now | Two unique commits reported. Historical source; inspect what it contains before deciding. |
| `worktree-2025-12-18T01-13-33` | Not yet reviewed | One unique commit reported, titled “removal of old backup files”; inspect exact diff and history. |
| `backup-lost-main` | Candidate only — no content audit yet | No commits ahead of `main`, 689 behind in prior comparison. Verify content/tree and local references before any disposition. |
| `docs-planetary-phase1` | Candidate only — no content audit yet | No commits ahead of `main`, 2403 behind in prior comparison. Verify content/tree and local references before any disposition. |
| `planetary-view-phase1` | Candidate only — no content audit yet | No commits ahead of `main`, 2401 behind in prior comparison. Verify content/tree and local references before any disposition. |
| `upgrade/rails-8.2` | Candidate only — no content audit yet | No unique commits and 16 behind `main` in prior comparison. Branch name is historical; inspect actual tip/content and local state before any disposition. |

## Review notes: first completed branch

### `chore/remove-application-needs-review-register`

- Unique tip commit: `5e5d548f94e6c2a282af0fd8e543d612b281ac66`.
- PR #3: merged into `develop`; merge commit `23c25464508df8f3ece4ff75ad5f37b628483acc`.
- The change removes only `docs/wiki/NEEDS_REVIEW.md` (403 lines).
- The PR states the review register belongs in `agent-tasks`, not the application repository.
- Current `main` reflects the deletion. No branch content needs to be moved.
- Review complete for content reconciliation; branch retirement is not authorized or performed.

## Review notes: second branch in progress

### `docs/harvest-multi-settlement-resource-coordination`

- Unique tip commit: `1248dd71515dba5232b3aa2a51b45e5e08eda2ea`, “Link AI Manager wiki to resource coordination reference”.
- Its tip commit adds a two-line cross-link in `docs/wiki/services/ai_manager.md`.
- Branch-vs-`main` comparison reports two commits ahead and two behind the merge base, with the resource-coordination page added and AI Manager link modified.
- Direct file reads show `docs/wiki/services/multi_settlement_resource_coordination.md` and `docs/wiki/services/ai_manager.md` are identical between this branch and `main`.
- Therefore, the visible content from the branch diff is already represented in `main`, even though its commits are not in the same ancestry.
- The branch's older versions of the infrastructure index and Worldhouse engineering page differ from current `main`; current `main` contains newer Worldhouse gameplay cross-link/section material. These are not branch additions to transplant.
- Status remains **partially reviewed** until related historical context and the full two-commit branch delta are accounted for.

## Next review sequence

Continue with documentation branches first, because their content may have been harvested into the canonical wiki:

1. Finish `docs/harvest-multi-settlement-resource-coordination`.
2. `docs/harvest-worldhouse-gameplay-intent`.
3. `docs/multi-system-resource-coordination`.
4. `docs/worldhouse-settlement-gameplay-intent`.
5. Then review `reconcile/rails7-docs-into-rails8`, `main-backup-old`, `original-incomplete-java-version`, and `worktree-2025-12-18T01-13-33`.
6. Finally audit the apparently stale/behind branches and `upgrade/rails-8.2`.

Update this file after each branch review with evidence, exact content disposition, unresolved questions, and any proposed next action. Do not convert a candidate into a deletion decision merely because it is behind or has no unique commits.
