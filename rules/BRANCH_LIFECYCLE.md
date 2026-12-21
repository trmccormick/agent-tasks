# Standardized Application Branch Lifecycle

**Applies to:** Application repositories explicitly established or assigned to this workflow.  
**Authority:** This file defines the reusable branch lifecycle. `rules/GUARDRAILS.md` establishes the mandatory safety and authorization constraints; project `SESSION_GUIDANCE.md` may document a deliberate project-specific alternative without weakening those constraints.  
**Purpose:** Keep the active supported baseline unambiguous, preserve the previous major-version baseline under an identifiable name, and separate task integration from release promotion.

## 1. Branch meanings

For repositories using this standardized lifecycle:

- **`main`** is always the currently active, supported version/baseline.
- **`develop`** is the integration branch for ongoing work based on the active `main`.
- **Task branches** are short-lived, task-specific implementation branches created from the verified current `develop` tip.
- **Version-specific deprecated branches** preserve earlier major-version baselines for historical reference and, where needed, maintenance. They are not normal integration or release targets.

Do not use a generic `main-deprecated` name. It does not identify which version was preserved and becomes ambiguous after subsequent upgrades.

## 2. Major-version transition and naming

When a project promotes a new major runtime, framework, or package baseline:

1. Identify the exact technology/package and version represented by the existing active `main`.
2. Preserve the existing `main` under the name `<technology><version>-deprecated`, using the actual prior baseline. Examples: `rails7-deprecated`, `rails5-deprecated`, `node6-deprecated`.
3. Promote the already-selected and verified upgraded line to `main`.
4. Create `develop` from that new `main`.
5. Verify the resulting local and remote refs, commit identities, default branch, upstream tracking, and repository protections.

Examples:

| Upgrade | Previous `main` becomes | New `main` represents |
|---|---|---|
| Rails 7 → Rails 8 | `rails7-deprecated` | Rails 8 |
| Rails 5 → Rails 7 | `rails5-deprecated` | Rails 7 |
| Node 6 → Node 8 | `node6-deprecated` | Node 8 |

Use the actual version in the old `main`; do not infer it from an upgrade branch's name, task title, or intended target. The technology identifier should be concise, lowercase, and recognizable. This convention is for major baseline transitions, not routine patch/minor updates.

The upgraded branch must already be selected and validated as the intended new supported baseline. This naming rule does not itself establish that an upgrade is technically ready or authorize its release.

## 3. Normal task development and integration

After the repository has been established on this lifecycle:

1. Inspect the repository and identify the current `develop` tip.
2. Create a unique task-specific branch from that exact `develop` SHA. Record the branch name, base branch, and base SHA in the task.
3. Implement and verify only the task's bounded scope on that task branch.
4. Submit the task branch through the project's required review process.
5. Merge the reviewed task branch into `develop` only after the human explicitly approves that integration.
6. Run the required integrated verification on `develop` and record evidence.
7. Keep `main` unchanged during ordinary task integration.

A reviewer GO, task completion, successful local tests, or permission to merge into `develop` does not authorize promotion to `main`.

## 4. Release promotion

Promoting the integrated `develop` branch to `main` is a separate release decision.

- Require explicit human authorization for the specific release/promotion.
- Verify the exact `develop` and `main` SHAs, test evidence, release scope, working-tree state, and any project-specific deployment/release requirements.
- Preserve the previous `main` history. If it is being superseded by another major baseline, assign its own version-specific deprecated name before updating `main`.
- Do not merge, fast-forward, force-update, rename, push, or deploy as an assumed consequence of task approval.

## 5. Establishment and exceptions

This lifecycle is not retroactively mandatory for every repository.

- Apply it when the project owner establishes or explicitly assigns the repository to this workflow.
- If a project already has documented branch roles or a different release model, follow its current project guidance until the owner approves a transition.
- Do not create `develop`, rename branches, or normalize branch names merely because the branch is absent or a task mentions an upgrade.
- For repositories not yet established on this lifecycle, use the exact base and integration path explicitly documented by project guidance and the task. If none is clear, stop and ask; do not invent a branch topology.
- A project-specific alternative must be documented clearly enough that task authors and implementers can identify the base branch, integration target, and release authority.

## 6. Mandatory preflight and preservation

Before any branch transition, task branch creation, merge, or release promotion, inspect the actual repository state. At minimum:

- Repository identity, current checkout, local and remote branches, and upstream tracking.
- Working-tree and index status, including untracked and ignored work when relevant.
- Commit tips, ancestry, divergence, and unique commits on candidate branches.
- The exact candidate base SHA and the intended source/target refs.
- Default branch and available branch protection/ruleset information.
- Existing open work or active sessions that could be affected.

Then:

- Preserve all existing commits, refs, uncommitted work, and unrelated branches.
- Never reset, force-push, discard work, overwrite refs blindly, or silently delete branches.
- Do not assume two similarly named branches have identical histories.
- Use history-preserving branch rename/ref operations and verify both local and remote outcomes. If the available tool cannot safely perform the intended rename or update, stop and report the limitation rather than approximating it or claiming success.
- Do not commit, push, merge, change the default branch, alter protections, or deploy without the authorization required for that action.
- If the represented version, intended baseline, branch ancestry, working-tree safety, or operation semantics are unclear, stop and ask the human.

## 7. Task-file requirements

Every implementation task must state:

- **Task starting/base branch:** exact branch name.
- **Base commit SHA:** exact verified SHA.
- **Integration target:** normally `develop` for repositories on this lifecycle.
- **Release target:** normally `main`, explicitly separate from task integration.
- **Branch lifecycle status:** whether the repository is established on this workflow or follows a documented project-specific alternative.

Task authors must verify these values against the live repository when drafting/finalizing the task. The executor must re-check them immediately before creating the task branch. If the branch state changes or the intended base is no longer clear, stop and resolve the discrepancy before editing.
