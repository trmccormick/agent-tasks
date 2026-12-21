# Git Branching and Integration Workflows

**Scope:** Reusable decision guidance for Git-based projects coordinated through agent-tasks.

**Status:** Knowledge and decision framework. A project's own documented branch policy and the selected task's exact starting branch remain authoritative. This page does not prescribe `main`, `develop`, GitFlow, or any one branching model for every repository.

**Shared branch lifecycle authority:** The standardized version-transition workflow is defined in [`rules/BRANCH_LIFECYCLE.md`](../../rules/BRANCH_LIFECYCLE.md). For repositories explicitly established on that workflow, the previous major baseline is preserved as `<technology><version>-deprecated`, the active supported baseline is `main`, and task-specific branches start from verified `develop`; reviewed work enters `develop` only after explicit human approval, while promotion to `main` is a separate authorized release decision. This is not a mandate to normalize every repository. For repositories not established on that workflow, follow their explicit project branch policy and the task's verified base/integration instructions. If the correct base or applicable policy is unclear, stop and ask. Every task records the exact base branch and SHA, integration target, and release target.

## ACDA branch topology and normal PR path

For `wvulibraries/hydra_acda_portal_public`, the intended normal topology is:

```text
main <- develop <- task/<feature-or-patch>
```

Read the arrows as integration flow: a task-specific feature or patch branch is created from `develop`, reviewed through a PR into `develop`, and `develop` is subsequently promoted to `main through the project's separately authorized release/integration process. Thus `main` is the downstream release/default branch, `develop` is the shared development/integration branch, and the new feature/patch branch is the isolated work branch. A patch does not automatically start from `main` merely because it addresses a security issue.

Before branching:
- If the task clearly names the source branch, task branch, and PR target, verify the current local checkout and remote state against those instructions. If they match and the working tree is safe, proceed; do not ask for redundant confirmation or switch away from a correctly prepared checkout.
- If the task does not clearly establish the source branch, report the current local branch, working-tree state, relevant remote branch/tip, and proposed source SHA, then wait for the user's confirmation before creating the task branch.
- If the local checkout or remote state conflicts with explicit task instructions, stop and report the discrepancy. Do not silently accept the local branch, switch branches, or substitute another base.
- In every case, create the new task branch from the verified source branch tip/SHA and verify its initial commit before editing.

For ordinary ACDA feature and patch work, the explicit task values should therefore normally be: source/base `develop`; a new task-specific feature/patch branch created from that verified `develop` tip; PR target `develop`. The later `develop` to `main` promotion is a separate integration/release step and is not authorized by opening or merging the task PR.

**Security-alert exception:** If a vulnerability is evaluated against `main`, a PR into `develop` alone may not clear the alert on `main`. Do not silently change the normal patch-branch base to `main`, merge all of `develop` into `main`, or cherry-pick/synchronize branches. First establish the alert's evaluated branch and compare current branch histories; then stop for an explicit human decision on the safe path to get the correction into `main` and keep `develop` consistent. A separately authorized hotfix branch from `main` is an exception to the normal topology, not the default.

## 1. The questions that must be answered

Before implementation, establish these independently:

1. **Starting point:** Which exact existing branch and commit should the task branch start from?
2. **Work branch:** Which task-specific branch will isolate the changes?
3. **Review/integration target:** Which branch receives the reviewed work?
4. **Release/deployment target:** Which branch or tag is used to release or deploy?
5. **Verification target:** Which branch, manifest, environment, or service must show the intended result?

These roles may be the same branch, but do not assume they are. A development integration branch, a default branch, and a production deployment branch can have different purposes.

A task must name its exact starting/base branch. Apply the shared selection rule above when drafting; before editing, verify that the branch exists, record its current tip, create the task-specific branch from that tip, and verify the new branch points to the intended starting commit. If the branch state is ambiguous, stop and ask rather than guessing.

## 2. Normal feature and maintenance work

Use the repository's documented normal development path:

1. Verify the repository, working tree, current branch, remote state, and relevant project guidance.
2. Confirm the task's exact base branch and current tip.
3. Create a dedicated task branch from that verified tip.
4. Implement and validate on the task branch.
5. Open the review request against the documented integration target.
6. Merge only through the project's authorized review process.
7. Follow the separately documented release/deployment process.

Do not implement directly on a shared base or integration branch merely because it is the normal destination. A task-specific branch provides isolation, reviewability, and a clear change boundary.

## 3. Critical security and production hotfixes

Some projects need a documented exception for urgent fixes. For example, a critical vulnerability may affect the repository's default branch while routine development happens on a separate integration branch.

A project may authorize this pattern:

1. Confirm the issue affects the release/default branch or another explicitly identified critical target.
2. Verify the affected code/dependency state and the exact target branch tip.
3. Create a narrowly scoped hotfix branch from that target.
4. Make the minimum necessary correction and run appropriate validation.
5. Review and integrate the hotfix into the critical target using the project's required approval process.
6. Propagate the same correction into any active development/integration branches that need it.
7. Verify the fix independently on each required branch and environment.
8. Verify the original security or operational signal against the branch/service that actually evaluates it.

This is a **project-authorized exception**, not a universal permission to bypass normal review, branch protection, CI, or human approval. The task must state the critical target, review target, propagation target, validation, and approval gates. Do not infer that every high-severity alert qualifies for a direct-to-release-branch workflow.

### Default-branch security alerts

A security alert's presence on a repository does not by itself establish which branches or deployed environments are affected. Determine the alert provider's actual branch and manifest coverage, repository default branch, configuration, and the evidence identifying the affected dependency.

If the alert is evaluated against the default branch, a fix merged only into a separate development branch may leave the alert unresolved. Conversely, a successful alert dismissal or clearance does not prove that all deployed environments or other branches are fixed.

Record separately:
- where the alert was reported;
- which manifest/lockfile and dependency path it identifies;
- which branch or branches are evaluated;
- where the correction was implemented and integrated;
- whether the alert cleared; and
- whether the correction was propagated to other required branches.

Do not claim that Dependabot or another scanner checks only one branch without verifying the repository and scanner configuration. Default-branch coverage is a common case, not a universal assumption.

## 4. Propagating a hotfix across divergent branches

After a hotfix is integrated into one branch, determine how it should reach the other required branches. Do not assume a merge, cherry-pick, rebase, or branch synchronization is automatically correct.

Before choosing the Git operation:

- compare the branch tips and merge base;
- inspect commits on each side and identify unrelated changes;
- inspect the hotfix diff and its dependencies;
- determine whether the branches share the relevant history;
- check project policy for merge commits, cherry-picks, and release synchronization; and
- identify conflicts or changes that would be pulled across with the proposed operation.

Choose the smallest safe operation consistent with the project's history and integration policy. A cherry-pick may be appropriate for an isolated correction when branches have intentionally separate histories; a merge may be appropriate when the project expects branch histories to be reconciled. Neither is a default answer.

After propagation, verify the actual resulting code and commit ancestry on the receiving branch. A matching commit message is not proof that the same correction is present. A successful merge is not proof that the application still works.

Never use a critical hotfix as an excuse to pull unrelated branch changes across, overwrite work, or perform an unapproved broad synchronization.

## 5. Divergence is evidence to investigate, not a reason to guess

When branches are ahead/behind or have diverged:

1. Record the branch tips and merge base.
2. Review the commits unique to each branch.
3. Identify whether divergence is expected, accidental, or undocumented.
4. Determine which branch is authoritative for each workflow role.
5. Assess the exact effects of candidate merge/cherry-pick/rebase operations.
6. Present the evidence and recommended path for approval when the operation is consequential or not already authorized.

Do not describe a branch as merely stale when it contains unique commits. Do not assume that the branch with the newest timestamp is authoritative. Do not reset, force-push, rebase shared history, or discard commits to make branches appear aligned without explicit authorization.

## 6. Keep branch policy project-specific

The shared wiki explains the decision framework. The project repository or its canonical project guidance should define the actual policy, including:

- branch roles and their purpose;
- normal task starting branches and review targets;
- release/deployment branch and procedure;
- any critical-hotfix exception;
- required propagation destinations;
- validation environments and evidence;
- merge/cherry-pick/rebase conventions; and
- who authorizes consequential integration or deployment actions.

Task files should state the exact branch details needed for that task and link to the project policy. Do not copy this entire page into tasks or create a shared branch policy that silently overrides project conventions.

## 7. Reusable lessons

- **Starting branch is not integration target.** State both explicitly.
- **Integration target is not necessarily release target.** Verify the release path.
- **Fixing a development branch does not necessarily fix the default branch.** Check where the issue is evaluated.
- **Fixing the default branch does not automatically update development.** Plan and verify propagation.
- **Diverged branches need history inspection.** Never choose a Git operation based only on branch names.
- **A merged change needs receiving-branch verification.** Confirm content, tests, and relevant operational signals.
- **Urgency does not remove governance.** Use a narrowly scoped, documented hotfix exception with explicit authorization.

## Related guidance

- [Operational guardrails](../../rules/GUARDRAILS.md)
- [Task and review workflow](../../README.md)
- [Review process and lessons](REVIEW_PROCESS.md)
