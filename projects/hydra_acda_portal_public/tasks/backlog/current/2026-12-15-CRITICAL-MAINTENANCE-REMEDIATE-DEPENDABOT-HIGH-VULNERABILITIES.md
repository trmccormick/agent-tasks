---
status: backlog
resume: false
priority: CRITICAL
type: maintenance
system_domain: RAILS7_DEPENDENCIES
mvp_alignment: APPLICATION_SECURITY_AND_STABILITY
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**  
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. 

```
You are **Implementation Agent**.

Project: ACDA Portal
Task: <agent-tasks>/projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
     If the source is not tracked, stage the source first:
       git add projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md \
              projects/hydra_acda_portal_public/tasks/active/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/active/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
       test ! -e projects/hydra_acda_portal_public/tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md && test -f projects/hydra_acda_portal_public/tasks/active/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/hydra_acda_portal_public/tasks -name "2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/hydra_acda_portal_public/README.md
  3. <agent-tasks>/projects/hydra_acda_portal_public/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/hydra_acda_portal_public/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**  
Copy it exactly as-is when dispatching this task to an agent.  
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.  
The dispatch interface above is ONLY the bootstrap instructions.

## 🟡 PROMOTED STATUS NOTE (for tasks in tasks/backlog/current/)

**This task was promoted from `tasks/backlog/drafts/` to `tasks/backlog/current/` on 2026-12-16.**

**Previous location**: `tasks/backlog/drafts/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md`
**Current location**: `tasks/backlog/current/2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md`
**Promotion commit**: af7b38cd
**Status**: Approved backlog — awaiting human dispatch to `active/`.
**Do NOT dispatch implementation** until the human explicitly dispatches it from its approved backlog location.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

---

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [x] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [x] All Step 0-N instructions are clear and actionable (not vague)
- [x] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [x] No unresolved placeholders remain in any included task-specific steps
- [x] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [x] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [x] Acceptance criteria are measurable and proportionate to the task
- [x] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, report the exact gap to the human; do not promote without authorization.

**All checkboxes completed by final checker.**

---

# TASK: Investigate and remediate ACDA's two high-severity Dependabot alerts

**Status**: DRAFT — planning and evidence gathering only; no remediation or production operation authorized  
**Priority**: CRITICAL  
**Type**: maintenance  
**Created**: 2026-12-15  
**Last Updated**: 2026-12-15

---

## Context

A push to ACDA's `main` branch was followed by a GitHub notification reporting two high-severity Dependabot vulnerabilities on the repository's default branch. The supplied push output was `407f71d..5fcaa8e  main -> main`. This establishes the reported alert count and branch context only; it does not establish that commit `5fcaa8e` introduced either vulnerability.

The current ACDA project guidance identifies ACDA as a standalone Rails application and records an owner-reported Ruby `3.3.14` rollout to development and production. The Rails 7 framework family is documented, but the exact Rails patch version and the versions actually used by the current default branch, `develop`, CI, image builds, and deployments must be verified from their authoritative sources. The project guide contains historical/stale architecture details; follow its current architecture notice and the current `status.md`, `NEEDS_REVIEW.md`, and draft-sequencing README rather than relying on its older stack inventory.

**Initial evidence boundary**
- Owner-reported: DevOps applied Ruby `3.3.14` to ACDA development and production VMs. This is not independently verified runtime output.
- Project documentation: ACDA uses the Rails 7 family. The exact patch release in each relevant branch/build/runtime is unverified.
- Reported by GitHub notification: two high-severity alerts on the default branch after the stated push. The alert records, packages, advisories, manifests, dependency paths, affected versions, and current status have not yet been inspected.
- Project sequencing documentation: `develop` is the application branch identified for immediate maintenance; the alerts were reported on `main`. The relationship and intended remediation flow must be re-established from current repository evidence and resolved by the human before edits.
- The existing `hydra/Gemfile.lock` is documented as ignored and untracked, and its clean-build/CI/deployment role remains an open project issue. Reconfirm current behavior rather than treating the historical note as live proof.

## Objective

Investigate both reported high-severity alerts, establish the dependency graph and runtime/build impact in the relevant branches and environments, and propose the smallest safe compatible remediation. After a human approves the evidence-based remediation plan, implement and validate only the approved changes. Verify the resulting dependency versions and GitHub alert states independently. If a safe reproducible fix cannot be made under the existing dependency-resolution policy, stop and escalate rather than applying an untracked or non-reproducible workaround.

## Application development branch and PR plan — required task-specific feature branch

- **Application repository:** `wvulibraries/hydra_acda_portal_public`
- **Development VM:** ACDA development VM (verify its live deployment/checkout before implementation).
- **Development integration branch / starting base:** `develop`.
- **Task-specific working branch:** `task/2026-12-15-dependabot-high-vulnerabilities`.
- **Pull-request target:** `develop`; open the PR when the approved remediation is implemented and ready for shared development-VM testing.
- **Separate security context:** The Dependabot alerts may be associated with the GitHub default branch `main`. This is not the development starting branch and does not change the required feature-branch base. The investigation must establish the alert-clearing branch and eventual integration path under the existing human decision gate.
- **Base-branch evidence at task revision:** GitHub reported `develop` at `57174fa1eb8fb94830fcf32e68c334aab1fb5233` when this task was reconciled on 2026-12-16. This is a reference snapshot only; verify the live branch tip and confirm that it is what the development VM runs before creating the feature branch.

The intended ACDA topology is `main <- develop <- task/2026-12-15-dependabot-high-vulnerabilities`: the task-specific patch branch is normally created from `develop`, reviewed by PR into `develop`, and `develop` is subsequently promoted to `main` through a separately authorized integration/release process. The fact that these are critical security patches does not silently change the normal patch-branch base to `main`.

The investigation phase is read-only with respect to application files and does not create or switch branches. After the human approves the evidence-based remediation plan, and before editing any application file, the implementation agent must inspect the repository's working tree and current local branch, compare that checkout with the task's explicit `develop` source branch, and verify the live remote `develop` tip and its relationship to the development VM. If the checkout is correctly prepared and the working tree is safe, proceed without redundant confirmation or branch switching. If it conflicts with the task or remote/deployment evidence, stop and report the discrepancy. Create the named task-specific patch branch from the verified live `develop` tip and verify its starting commit. Perform all approved remediation changes and commits on that task branch, never directly on `develop` or `main`.

Run targeted local checks on the task branch. When the approved changes are ready for shared development-VM testing, push the patch branch and open a PR targeting `develop`, with the base/patch branch names, commits, validation performed, and remaining test needs clearly recorded. Follow the project's PR/development-VM testing process. Do not update the shared development VM, merge the PR, or deploy without the required human/project authorization.

Because the alerts were reported against `main`, a PR into `develop` alone may not clear them. The investigation must establish the alert-evaluated branch and current branch divergence. Do not automatically merge all of `develop` into `main`, cherry-pick the patch to `main`, or create a separate `main`-based hotfix branch. Present the narrowest safe path to get the correction into the alert-evaluated branch and keep `develop` consistent; obtain the human's explicit decision before any cross-branch propagation or exceptional `main`-based hotfix. The normal topology and task-branch source remain `develop` unless an explicit approved task revision authorizes an exception.

If the named base branch is missing, the working tree contains changes that make branch creation unsafe, or the live development VM/repository state makes the base ambiguous, stop and report the exact Git state. Do not reset, clean, stash, overwrite, or discard existing work to force branch creation.

Report the development VM branch verification, feature branch name and starting SHA, PR URL/target when opened, resulting commit SHAs, validation evidence, remaining testing needs, and final working-tree state in the handoff.

## Human decisions required before dependency edits

The investigation must gather evidence and present options, but must not choose these decisions:

1. **Fix destination branch:** Which branch should receive the remediation commit(s): `develop`, `main`, or another explicitly named branch?
2. **Alert-clearing branch:** On which branch must each Dependabot alert be resolved? Confirm the current default branch and the manifest(s) each alert evaluates.
3. **Synchronization:** How should the fix reach the alert-clearing/default branch (for example, PR, merge, or cherry-pick)? Do not merge, cherry-pick, rebase, or otherwise synchronize branches without explicit approval.
4. **Sequence priority:** Does this urgent alert work temporarily take precedence over, or become a bounded first step within, the existing Rails 7 dependency audit? The project sequence currently lists the broad audit as sequence 2 and the Dependabot work as a critical security follow-up. Do not silently rewrite that ordering.
5. **Lockfile policy:** Does any proposed fix require changing the ignored `hydra/Gemfile.lock` policy or Docker/CI resolution behavior? Any such policy change requires a separate explicit decision.
6. **Remediation approval:** The human reviews the Stage 2 evidence/synthesis report and explicitly approves the selected package/version/change set before any dependency manifest or lockfile is edited.

If these decisions cannot be made from the evidence record, leave the task at the investigation checkpoint and request the specific decision. Do not infer approval from the CRITICAL priority or a reviewer GO.

## Scope

### 1. Establish repository and branch state

- Inspect the current application repository default branch, branch heads, working tree, and relevant remotes. Record exact branch names and commit SHAs.
- Inspect current `main`, `develop`, and any branch relevant to the proposed remediation. Establish their relationship using current commit ancestry/diff evidence; do not rely on stale SHAs or historical summaries.
- Identify which branch each Dependabot alert evaluates and which manifest path is associated with it.
- Record whether the reported push commit `5fcaa8e` is still present in relevant history. Determine whether the alert history establishes a relationship to that commit; if not determinable, record that explicitly with reasons.
- Do not create, switch, merge, rebase, cherry-pick, reset, or push branches as part of investigation.

### 2. Inspect both Dependabot alerts

For each alert, record:
- alert number and advisory/CVE/GHSA identifier;
- affected package and complete dependency path, including the direct dependency that introduces a transitive package;
- affected manifest, dependency group, and branch/commit context;
- lockfile or resolved dependency evidence, if available and authoritative;
- vulnerable version range and installed/resolved version;
- patched version or available remediation path;
- GitHub severity, exploit prerequisites, advisory context, and alert state;
- whether the alert remains open and applies to the current default-branch tip.

Use the alert records and authoritative package/advisory sources. Do not invent package names, CVEs, versions, or remediation availability.

### 3. Trace dependency and runtime exposure

- Trace each affected package through the resolved dependency graph to the direct dependency or manifest constraint that introduces it.
- Use package-manager dependency-tree/resolution evidence (for Bundler, capture the relevant gem chain and dependency constraints).
- Determine whether each dependency is used in production, development, test, build tooling, or another execution context.
- Assess application/runtime exposure and exploit prerequisites. Record evidence for any reachability assessment; lack of demonstrated reachability is not proof that the vulnerability is absent.
- Distinguish the dependency graph evaluated by GitHub from the dependency graph installed by CI, Docker builds, development, and deployment.

### 4. Verify actual version and build baselines

- Record Ruby and Rails versions declared by the relevant branch manifests and Dockerfiles.
- Record versions used by CI, image build, and deployment workflows where evidence is available.
- Treat Ruby `3.3.14` as owner-reported deployed to development and production until direct runtime/image evidence is captured.
- Treat Rails 7 as the documented framework family; verify the exact patch release for each relevant branch/build/runtime.
- If branch, manifest, CI, build, and deployed versions diverge, document the divergence and present it for human decision before choosing compatibility targets.
- Check native-extension and application compatibility, not only gem version constraints.

### 5. Establish dependency-resolution authority and lockfile behavior

- Determine how Bundler resolves dependencies in development, CI, clean Docker builds, and deployment.
- Confirm whether `hydra/Gemfile.lock` is tracked, ignored, absent, generated, injected, or otherwise non-authoritative in each context.
- Inspect the applicable `.gitignore`, Docker build context and COPY behavior, CI configuration, startup/build scripts, and deployment process.
- Determine which dependency graph GitHub evaluates for each alert and whether that graph is based on a manifest, lockfile, or another submitted dependency snapshot.
- Do not infer that changing a manifest constraint alone proves the patched version will be installed or that GitHub will clear the alert.

### 6. Produce the required pre-edit evidence checkpoint

Before editing any dependency manifest, lockfile, Dockerfile, CI configuration, or application code, create or update:

`projects/hydra_acda_portal_public/summaries/2026-12-15-EVIDENCE-DEPENDABOT-HIGH-VULNERABILITIES.md`

The Stage 2 evidence/synthesis report must include:
- Step 0 task lifecycle evidence and exactly-one-file verification;
- repository, branch, commit, working-tree, and default-branch evidence;
- both alert records and complete dependency paths;
- advisory and exploit-prerequisite evidence;
- manifest, lockfile, Bundler, CI, Docker, build, and deployment resolution findings;
- actual Ruby/Rails version evidence and any owner-reported/unverified distinctions;
- pre-change test/build/security-check commands identified from repository configuration, with baseline results where safe and feasible;
- candidate remediation options, target versions, compatibility evidence, and expected collateral changes;
- the branch/alert/synchronization and sequence decisions still required;
- a recommended minimal change set and explicit risks.

Stop at this checkpoint and request human review/approval. Do not edit dependency files until the human explicitly approves the selected remediation plan.

### 7. Select and apply the approved minimal remediation

After the evidence report and human approval:
- Select the smallest patched version compatible with the verified Rails/Ruby baseline and the direct dependency constraints.
- Compare a targeted transitive override/constraint with any necessary parent dependency update; document why the chosen path is safest.
- Record unavoidable collateral dependency changes before applying them.
- Change only the approved files and dependencies.
- Preserve the existing lockfile policy unless a separate explicit decision authorizes changing it.
- If the patched version can be achieved only through an ignored/untracked file, or only by changing a lockfile/policy that has not been approved, stop that alert's remediation path and escalate. Do not claim an uncommitted or non-reproducible local resolution as a fix.

### 8. Validate the approved change

Identify actual test, build, and security-scan commands from repository configuration and documentation; do not invent commands. Record the exact commands and execution context.

- Capture a pre-change baseline before edits when the relevant checks can be run safely.
- Validate dependency resolution and confirm the patched version in the dependency graph that the relevant environment actually installs.
- Where applicable, validate native-extension compilation, Docker image build, application boot, initialization, affected functionality, and focused regression tests.
- Run the project's relevant automated tests and targeted advisory/package security checks.
- Define a successful comparison as no new failures relative to the recorded baseline. Record pre-existing failures separately; do not describe the suite as fully passing if baseline failures remain.
- Record coverage limitations and any check that could not be run.

### 9. Verify GitHub alert outcomes and closeout evidence

- Recheck each Dependabot alert after the approved change is present on the branch/manifest GitHub evaluates.
- Record the tested dependency graph's resolved patched version, changed files, exact commit(s), tests/builds/scans, and resulting alert state separately.
- Distinguish an alert resolved because the dependency is fixed from an alert dismissed or suppressed. Dismissal is not remediation.
- If GitHub has not processed updated dependency information, record verification as pending; do not claim resolution.
- Update the required evidence report and provide a concise evidence-based handoff. Record residual risks, unresolved decisions, and follow-up tasks.

## Files Involved

### Initial investigation targets — verify existence and current contents before relying on them

| File or resource | Purpose |
|---|---|
| GitHub Dependabot security page and both alert records | Authoritative alert/advisory state and affected manifests |
| `hydra/Gemfile` on each relevant branch | Direct dependency declarations and constraints |
| `hydra/Gemfile.lock` if present locally or generated | Resolved dependency graph; current tracked/ignored status must be verified |
| `.gitignore` | Lockfile ignore policy |
| `Dockerfile`, `Dockerfile.dev`, Compose/build files | Image build and dependency installation behavior |
| CI configuration and deployment/build scripts | Dependency resolution and runtime/build versions |
| Application dependency and initialization configuration | Runtime compatibility and affected functionality |

### Reference files — read but do not edit unless separately approved

| File | Why it is relevant |
|---|---|
| `projects/hydra_acda_portal_public/README.md` | Current architecture notice and project context; historical sections are explicitly stale |
| `projects/hydra_acda_portal_public/status.md` | Current project status and sequencing facts |
| `projects/hydra_acda_portal_public/NEEDS_REVIEW.md` | Open lockfile/build-context and branch questions |
| `projects/hydra_acda_portal_public/tasks/backlog/drafts/README.md` | ACDA sequencing authority; identifies `develop` for immediate maintenance |
| `projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md` | Related broader Rails 7 dependency audit; avoid duplicating its baseline inventory |

## Acceptance Criteria

- [ ] Both reported high-severity alerts have been individually inspected; each alert's current state, evaluated branch, and affected manifest are recorded.
- [ ] For each alert, authoritative evidence records the package, advisory identifier, vulnerable and patched versions, dependency group/context, and complete resolved dependency chain through the direct dependency that introduces it.
- [ ] The relationship between commit `5fcaa8e` and each alert is determined from evidence, or recorded as undeterminable with reasons.
- [ ] Current default branch, `develop`, relevant branch heads/SHAs, and their relationship are recorded. The human has explicitly decided the fix destination branch, alert-clearing branch, and synchronization method before dependency edits.
- [ ] Ruby and Rails versions for relevant manifests, CI, builds, and deployments are recorded. Owner-reported Ruby `3.3.14` and documented Rails 7 family are distinguished from directly verified version evidence; divergences are escalated for human decision.
- [ ] Runtime/build exposure, exploit prerequisites, reachability assessment, and compatibility implications are assessed with supporting evidence.
- [ ] The dependency-resolution authority for development, CI, clean Docker builds, deployment, and GitHub alert evaluation is identified. The role of any tracked, ignored, absent, or generated lockfile is documented.
- [ ] A Stage 2 evidence/synthesis report is complete and the human has explicitly approved the remediation plan before any dependency manifest, lockfile, Docker, CI, or application file is edited.
- [ ] The selected remediation is the narrowest safe compatible change; target versions, parent-dependency changes, expected collateral changes, and rationale are documented.
- [ ] If a fix cannot be represented in a committed/reproducible artifact under the existing lockfile policy, the affected remediation path is stopped and escalated. No ignored/untracked local-only resolution is represented as remediation.
- [ ] Actual project test, build, and security-scan commands are identified from repository configuration and recorded; no commands are invented.
- [ ] Pre-change baseline results are recorded where checks can safely run. Post-change checks introduce no new failures relative to that baseline, or remaining failures and limitations are explicitly documented.
- [ ] The tested dependency graph demonstrates the patched version. GitHub Dependabot's alert state is verified separately; pending processing is recorded as pending, and dismissal/suppression is not counted as remediation.
- [ ] No unrelated upgrades, unapproved lockfile-policy changes, branch synchronization, production deployment, restart, or data operation occurred.
- [ ] The evidence report and final handoff record changed files, exact commit(s), dependency-resolution evidence, test/build/scan results, alert outcomes, residual risk, and follow-up decisions.

## Stop Conditions — stop the affected remediation path and escalate

- No patched version or safe compatible remediation exists for the verified Rails/Ruby/dependency constraints.
- The proposed fix requires a broad Rails/Ruby/platform upgrade, unrelated dependency churn, or architecture modernization outside this task.
- A fix can only be represented in an ignored/untracked artifact, cannot be reproduced by the authoritative build/deployment process, or requires tracking/changing the lockfile policy without explicit approval.
- The dependency graph evaluated by GitHub cannot be reconciled with the dependency graph installed by the relevant build/deployment process.
- The branch receiving the fix, branch on which the alert must clear, or synchronization strategy remains undecided.
- Relevant version sources disagree and the correct compatibility target cannot be established.
- Validation reveals unacceptable regressions, new failures beyond the baseline, or unresolved native-extension/build/boot/initialization failures.
- Remediation requires branch merge/rebase/cherry-pick, production deployment/restart, destructive data operation, or another action not explicitly authorized.
- The evidence needed to establish a safe fix is unavailable or contradictory.

For any stop, record the alert, evidence, technical blocker, exposure, alternatives, residual risk, and exact human decision required. Do not apply a risky workaround or report the alert as remediated.

## Review Gate

1. Independent task-specification review must return GO before the human's final draft review and final-checker handoff.
2. The designated final checker verifies template compliance, paths, project guidance, and readiness after the human sends the final-pass handoff. The task was promoted to `tasks/backlog/current/` with `status: backlog` on 2026-12-16.
3. During implementation, investigation and baseline evidence are completed before dependency edits. The Stage 2 report is a mandatory human approval checkpoint.
4. A reviewer GO does not authorize implementation, dependency edits, commit, push, branch synchronization, or production activity.
5. Commit and push each require the explicit human authorization described in Commit Instructions. Production operations require separate explicit approval.

## Commit Instructions

> ⚠️ **PRE-COMMIT CHECK**: Before running ANY of the commands below, confirm:
> - [ ] Reviewer has issued GO disposition (not just pending)
> - [ ] Human has explicitly authorized the command I am about to run (commit or push) in a message that names it
> - [ ] Both conditions documented in your completion report
>
> If either condition is unmet, DO NOT proceed. Wait for the missing authorization.

Run git commands on **host only** — never inside the Docker container:

```bash
git add [specific files only — never git add .]
git commit -m "[type]: [spec/file name] — [brief description of root cause and fix]"
git push
```

Do not run commit or push merely because the task is CRITICAL or a reviewer returned GO. The human must explicitly authorize the specific command. Branch synchronization and production deployment are separate actions and are not authorized by commit/push approval.

## Guardrails

- This task remains a draft and non-dispatchable until approved through the ACDA task lifecycle.
- Do not assume the latest push caused either alert.
- Do not invent CVEs, package names, versions, dependency paths, or remediation availability.
- Do not perform a broad Rails, Ruby, or platform upgrade. Rails 8 and PostgreSQL/ActiveRecord modernization remain separate work.
- Do not change the application's dependency-resolution or ignored-lockfile policy without explicit investigation and approval. Never force-add an ignored lockfile as a shortcut.
- Do not dismiss, close, or suppress alerts merely to clear the dashboard.
- Do not make unrelated dependency updates or bundle speculative upgrades into the security fix.
- Do not choose the fix branch, alert-clearing branch, synchronization method, or sequence priority without the human's decision.
- Do not merge, rebase, cherry-pick, force-push, or otherwise synchronize branches without explicit approval.
- Do not perform production deployment, restart, data operation, or infrastructure change. Production rollout requires separate explicit approval after validation.
- Preserve pre-existing working-tree changes. Do not reset, stash, clean, or overwrite developer work.
- Preserve rollback information and identify exact remediation commit(s) and tested artifact(s).

## Dependencies

**Blocked by**: none — investigation may begin after task approval; dependency edits are blocked by the Stage 2 human approval checkpoint and the branch decisions above.  
**Blocks**: none — do not assume this task blocks the broader audit or migration work.  
**Related tasks**: `2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md`

## Workstream / Phase Context

**Phase folder**: none — standalone maintenance/security task; the ACDA drafts README defines the review and sequence context but does not establish a dedicated feature phase for this task.  
**Phase README**: `projects/hydra_acda_portal_public/tasks/backlog/drafts/README.md` (project draft sequence guidance; not a dedicated feature-phase README)  
**Feature branch**: TBD — human decision required after current branch/alert evidence is gathered.  
**Base/integration branch**: TBD — human decision required; do not assume `main` or `develop`.

## Development and Review Path

**Task type**: standalone security maintenance; target branch and integration route require explicit human decision.  
**Development branch**: TBD — project sequencing README identifies `develop` for immediate maintenance, but alerts were reported on `main`; investigate and obtain human decision before edits.  
**Local verification**: identify the actual repository-defined Bundler, test, build, and security-check commands; record exact commands and execution context in the evidence report.  
**Development VM review**: no VM deployment or branch switch is authorized by this task. Any proposed development VM review must be described in the evidence report and separately approved.  
**Review confirmation**: verify patched dependency versions in the authoritative dependency graph, relevant application/build checks, and GitHub alert state on the branch GitHub evaluates.  
**PR target**: TBD — human decision after verifying default branch and desired synchronization path; do not infer from historical guidance.

## Shared branching and PR workflow

Follow the agent-tasks [Git Branching and Integration Workflows wiki](https://github.com/trmccormick/agent-tasks/blob/main/docs/wiki/GIT_BRANCHING_AND_INTEGRATION.md), including its ACDA topology `main <- develop <- task/<feature-or-patch>`, conditional local-branch verification/confirmation rule, PR review/integration process, and explicit exception handling for alerts on `main`. This wiki is workflow guidance, not authorization to choose or synchronize ACDA branches. The task-specific branch, alert-clearing target, PR target, propagation route, and approvals remain subject to the evidence and explicit human decisions required above. In particular, do not infer that this task may bypass normal PR review or integrate directly to `main` merely because it is a critical-security task.

## Documentation

- [ ] No project architecture documentation change is currently authorized.
- [ ] Update the required evidence/synthesis report in `projects/hydra_acda_portal_public/summaries/`.
- [ ] Update `status.md` and/or `NEEDS_REVIEW.md` only after implementation outcomes or decisions are verified and the human authorizes those project-tracking updates.
- [ ] If the lockfile policy or dependency-resolution design requires a durable decision, stop and request a separate documentation/decision task rather than silently changing architecture guidance.

## Progress / Resume

*Updated by the session whenever it stops before the task is finished (SESSION_CLOSEOUT.md section 2a).*

- **Done so far:** Draft revised after Perplexity REVISE review; current project README, draft sequence README, existing Rails 7 audit draft, and current task template inspected.
- **Next step:** Independent re-review of this revised draft; after task approval/dispatch, inspect alert records and current branch/build evidence, then produce the Stage 2 report before any dependency edits.
- **Last verified fact (with command):** GitHub source files fetched from `trmccormick/agent-tasks` main and `wvulibraries/hydra_acda_portal_public` main on 2026-12-15; no live application checkout or Dependabot alert record inspected in this revision.
- **Local-only commits (`git log --oneline origin/main..HEAD`):** N/A — no local application checkout used for this document revision.
- **Owning session / window label:** Human-coordinated task revision; reviewer next: Gemini.

---

## Completion Report

*Filled in by the implementing agent after completion*

**Completed by**: [agent name]  
**Completion date**: YYYY-MM-DD  
**Final test result**: N/A — task is dependency-security maintenance; record actual project check results  
**Evidence basis:** [direct verification / review of pasted evidence / agent report / human assertion] — [one-line source or note]

### What was changed
- [file] — [description of approved remediation]

### Issues discovered
[Record newly discovered issues and unresolved alert/branch/build questions.]

### Follow-up tasks needed
[List follow-up tasks; do not create files without authorization.]

### Lessons learned
[Record reusable findings about dependency resolution, build reproducibility, and validation.]

---

## Handoff Summary

*Filled in at end of session — one scannable line for next agent.*

HANDOFF SUMMARY: [files updated] | [dependency and alert evidence] | [tests/build/scans] | [remaining risk and next human decision]

---

## Acceptance and completion evidence

The evidence report is mandatory and is the authoritative implementation record for this task. Keep raw command output and detailed alert/advisory evidence in that report; the task file should remain the bounded specification and handoff.
