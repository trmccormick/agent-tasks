---
status: draft
resume: false
priority: HIGH
type: dependency-security-and-maintenance
system_domain: RAILS7_DEPENDENCIES
mvp_alignment: APPLICATION_SECURITY_AND_STABILITY
local_worker_safe: false
---
## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `ACDA Portal`, `hydra_acda_portal_public`, `drafts` and `2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md` when drafting the task. Use `current` as the default `drafts`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: ACDA Portal
Task: <agent-tasks>/projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
     If the source is not tracked, stage the source first:
       git add projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md \
              projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
       test ! -e projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md && test -f projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/hydra_acda_portal_public/tasks -name "2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md"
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


---

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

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

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**

---

---


## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: ACDA Portal
Task: <agent-tasks>/projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
     If the source is not tracked, stage the source first:
       git add projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md \
              projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
       test ! -e projects/hydra_acda_portal_public/tasks/backlog/drafts/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md && test -f projects/hydra_acda_portal_public/tasks/active/2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/hydra_acda_portal_public/tasks -name "2026-12-03-HIGH-RAILS7-GEM-SECURITY-AUDIT-AND-UPDATE.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/hydra_acda_portal_public/README.md
  3. <agent-tasks>/projects/hydra_acda_portal_public/SESSION_GUIDANCE.md (if the project has one)
  4. If [BACKLOG_FOLDER] is not current, read that folder's README.md and follow its dispatch/deployment sequence.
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

- The alert-specific investigation and remediation assigned to `2026-12-15-CRITICAL-MAINTENANCE-REMEDIATE-DEPENDABOT-HIGH-VULNERABILITIES.md`; this audit may coordinate inventory findings but must not duplicate or implement that task's alert fixes.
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
- [ ] Baseline test results and pre-existing failures are recorded separately from post-change results; regressions are explicitly identified.
- [ ] Security-relevant dependencies and advisories are identified with authoritative evidence.
- [ ] A Rails 7-compatible update plan is reviewed before implementation.
- [ ] The update matrix records each dependency group as approved, implemented, deferred, or rejected, with rationale and validation evidence.
- [ ] Approved gem updates are applied without bundling unrelated architecture changes.
- [ ] Lockfile behavior is understood; no ignored file is force-added without approval.
- [ ] Relevant tests and local Docker smoke checks pass, or failures are documented and explained against the baseline.
- [ ] `status.md` and `NEEDS_REVIEW.md` reflect completed updates and remaining risks.
- [ ] No production deployment is performed.

## Handoff notes

Tracy is currently the sole developer for backend, infrastructure, dependency, integration, and release work. Keep this task narrow and reviewable. Frontend developers are not assigned to dependency or infrastructure changes. All work remains subject to Tracy's approval.


## Prerequisite update — 2026-12-03

The owner reports that DevOps applied ACDA's Ruby `3.3.14` update to both development and production VMs. The runtime update is no longer pending implementation. Before starting this gem audit, record the deployed `develop` commit/image and determine how the ignored `hydra/Gemfile.lock` is supplied during clean builds and deployments. ACDA uses PostgreSQL; no MySQL change is in scope.

## Review gate and implementation authorization

This is a draft specification, not authorization to inspect/edit application files or implement dependency changes. Independent review and Tracy's human final review must be completed first. The task remains in `tasks/backlog/drafts/` with `status: draft` until the designated final checker receives the revised task with the final-pass prompt and verifies readiness. Promotion to `tasks/backlog/current/` (or an explicitly documented phase folder) is separate from implementation dispatch.

After promotion, implementation may begin only when Tracy explicitly dispatches the task. Before any dependency update, present the baseline, advisory evidence, and proposed group-by-group update matrix for approval. Implement only approved groups. Do not commit, push, merge, update a shared VM, or deploy without the specific human authorization required by project guidance and the Commit Instructions below.

## Commit Instructions

- Work only on the task-specific feature branch created from the verified live `develop` source/base SHA described above.
- Do not commit or push during audit/review or before the proposed update matrix and changes have been approved by Tracy.
- Before any commit or push, confirm both: (1) the required reviewer disposition is GO for the implementation result, and (2) Tracy has explicitly authorized the specific command (commit or push) in a message naming it. Record both authorizations in the completion report.
- Stage only explicitly approved, task-related files; never use `git add .`.
- Never commit ignored `hydra/Gemfile.lock` or change its ignore policy without separate explicit approval.
- Do not merge, cherry-pick, rebase, synchronize branches, update shared VMs, or deploy under this task.

## Completion Report

Complete this report after the authorized audit/update work. If no implementation is authorized, report the audit findings and proposed update matrix without implying changes were made.

- **Completed by / date:**
- **Evidence basis:** direct repository/runtime verification, CI/deployment evidence, or owner-reported fact (identify each).
- **Application repository and task branch:**
- **Verified source/base branch and SHA:**
- **Task branch initial SHA and final SHA (if created/changed):**
- **Baseline:** Ruby, Rails, deployed image/runtime, dependency resolution source, baseline tests and pre-existing failures.
- **Advisories:** advisory identifiers, affected resolved versions, severity, source links, and disposition.
- **Update matrix:** each dependency group and its approved / implemented / deferred / rejected disposition, rationale, exact versions, and evidence.
- **Validation:** post-change tests and Docker smoke checks, clearly compared with baseline.
- **Remaining risks / blockers / deferred incompatibilities:**
- **PR:** URL, source branch, target `develop`, and current status (if opened).
- **Documentation:** exact `status.md` and `NEEDS_REVIEW.md` updates.
- **Authorization record:** reviewer disposition and explicit human commit/push authorization, or N/A if no commit/push occurred.
- **Production impact:** confirm no production deployment or data changes were performed.

## Handoff Summary

HANDOFF SUMMARY: [audit outcome and files changed] | [dependency-group dispositions and test evidence] | [remaining risks / next approval or review step]

