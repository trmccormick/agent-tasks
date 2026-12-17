---
status: draft
resume: false
priority: HIGH
type: maintenance
system_domain: LEGACY_HYDRA_RUNTIME
mvp_alignment: MIGRATION_SUPPORT_AND_APPLICATION_STABILITY
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: USSWV Hydra Head
Task: <agent-tasks>/projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md \
              projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md
       test ! -e projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md && test -f projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from approved to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record.

LIFECYCLE: draft → backlog (approved) → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/wvu_hydra_maintenance/tasks -name "2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md"
    Exactly ONE result should exist.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/wvu_hydra_maintenance/README.md (if present)
  3. <agent-tasks>/projects/wvu_hydra_maintenance/SESSION_GUIDANCE.md (if present)
  4. Read the shared WVU Hydra Maintenance README and relevant reports when this is a shared-maintenance task.
  5. Read the task file and inspect the application repository directly before acting.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention. For routine maintenance, provide a concise evidence-based handoff at closeout.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the task sections below.

## 🟡 DRAFT STATUS NOTE

This task is a draft awaiting independent review and human final review. It is not approved for implementation or dispatch.

**Current state:** `tasks/backlog/drafts/`
**Next step:** Independent review → human final review → designated final checker → promotion on PASS.
**Do not implement** until the task is promoted to the approved backlog and explicitly dispatched.

## Objective

Assess and address the remaining Ruby runtime and Fedora 6.4→7 compatibility blockers in `hydra-usswv` (usswv.lib.wvu.edu), using the completed Folklife runtime-alignment work as the primary recent working baseline. Reuse its verified runtime and Docker/Compose foundation wherever applicable, while preserving USSWV-specific behavior and configuration.

This task covers the USSWV application only. Establish the current Ruby baseline and determine the appropriate alignment target using the verified WVU reference baseline. Separately identify and address concrete Fedora 6.4→7 breaking changes affecting this application. The task is not satisfied by changing Ruby alone or by assuming Fedora 7 is a drop-in replacement for this specific app.

## Guardrails

- Treat these as legacy Hydra applications maintained only as needed to preserve service and support migration to WVU Knapsack (Hyku); do not broaden into modernization.
- Inspect the actual application repository and deployed/runtime evidence. Distinguish checked-in configuration from deployed state; record unknowns rather than guessing.
- Treat the completed Folklife implementation as the primary technical baseline. Inspect the actual Folklife repository and resulting working files, not merely its task description or older reports. Compare USSWV's core runtime and Docker configuration directly against Folklife; reuse/copy the working foundation wherever applicable and justify every USSWV-specific deviation. PEC, WVCP, Storer, and Strother are secondary comparison evidence when a specific difference needs checking; do not assume all applications are interchangeable.
- Keep Fedora 7 work focused on concrete Fedora 6.4→7 breaking changes present in this application. Do not conduct a generic Fedora 7 compatibility study.
- Preserve application-specific packages, integrations, data, and deployment conventions unless a verified incompatibility requires a narrowly scoped change.
- No production changes, deployment, or destructive data operations. This task explicitly authorizes only the repository branch normalization and task-specific branch creation described below, including the required remote-ref/default-branch updates after successful preflight. Do not make unrelated branch changes, force-push, discard commits, or perform unrelated commits/pushes.
- Do not repeat the completed broad Hydra application inventory. This task is limited to the named application.

## Repository branch baseline and task-specific branch

**Observed local repository state supplied for this task (verified by the user on 2026-12-17):**
- `main` points to `d865f81` and contains the legacy Rails 5 baseline.
- `rails_7_fcrepo_6_solr_9` points to `127f9486681fec879e9f142a6022e459dba79aa6` and contains the Rails 7 / Fedora 6 / Solr 9 baseline.
- A local `develop` branch has been created and pushed. Both `develop` and `origin/develop` point to `127f9486681fec879e9f142a6022e459dba79aa6`, exactly matching `rails_7_fcrepo_6_solr_9` and `origin/rails_7_fcrepo_6_solr_9`.
- The user is currently checked out on `develop`.

**Required preflight and branch normalization before implementation:**

1. Inspect the actual `hydra-usswv` repository before changing refs: `git status --short`, `git branch -avv`, `git remote -v`, branch commit SHAs and ancestry, and the GitHub repository's configured default branch. Verify that the observed branch contents still match the supplied state. Check CI and deployment references for use of the old branch names.
2. Confirm the working tree is clean and that local and remote branch histories can be reconciled safely. Preserve any pre-existing user work; do not stash, reset, clean, overwrite, or discard it.
3. Preserve the existing Rails 5 `main` history under the agreed name `rails5-deprecated`. Do not use `legacy/rails5`.
4. Make the verified Rails 7 / Fedora 6 / Solr 9 baseline the canonical `main` branch by renaming `rails_7_fcrepo_6_solr_9` to `main`. Keep the existing `develop` branch; it is intentional and must not be deleted or recreated. Verify that `develop` remains at the intended Rails 7 baseline commit. Update remote refs and the GitHub default-branch setting consistently, and update only CI/deployment references that are verified to require the canonical branch name. Preserve all commit history; do not force-push.
5. Verify local and remote branch names and SHAs, the repository default branch, and the preserved Rails 5 history before creating the task branch. If any baseline, history, protection rule, remote state, or deployment/CI dependency is ambiguous or unsafe, stop and report findings rather than improvising.

**Task implementation branch (explicit and required):**
- Source branch: `develop` (the verified Rails 7 / Fedora 6 / Solr 9 baseline).
- New working branch: `maintenance/usswv-ruby-fedora7-alignment`.
- After preflight/normalization, verify that `develop` still points to the intended Rails 7 baseline. Create `maintenance/usswv-ruby-fedora7-alignment` directly from `develop`, not from `main`, `rails5-deprecated`, or the obsolete `rails_7_fcrepo_6_solr_9` name.
- Before making application changes, verify that the new task branch's starting SHA exactly matches the verified `develop` SHA. Do not implement directly on `develop`, `main`, or `rails5-deprecated`.

The branch normalization and creation of the named task-specific branch from `develop` above are explicitly authorized by this task. No production deployment or destructive data operation is authorized.

## Required investigation and work

1. Complete and verify the repository branch normalization and create `maintenance/usswv-ruby-fedora7-alignment` from the verified `develop` branch as described above. Record the original and resulting branch names/SHAs, confirm the task branch started at the exact `develop` SHA, record the GitHub default branch, and note any verified CI/deployment-reference updates. Then establish the implementation baseline on `maintenance/usswv-ruby-fedora7-alignment`: commit, Ruby and Rails versions, Gemfile/lockfile state, Docker images, Compose configuration, Fedora/Solr versions, and relevant deployment configuration.
2. Perform a direct, file-by-file comparison with the completed Folklife implementation. Inspect the actual `hydra_folklife` and `hydra-usswv` repositories. Compare Ruby/Rails versions, `Gemfile`, `Gemfile.lock`, `Dockerfile`, `Dockerfile.dev`, and the development/production local Compose files. Record exact paths and relevant version/configuration differences. Reuse Folklife's working Dockerfiles and Compose setup wherever applicable; make only USSWV-specific substitutions and justify every deviation. Then identify the appropriate Ruby target and required gem/native-extension changes from USSWV's own dependency graph and the verified working baseline.
3. Extract the concrete Fedora 7 changes and gotchas encountered and resolved during the Folklife work. Check USSWV for the same conditions, including image/runtime selection, service networking/name resolution, authentication and client behavior, startup/readiness, and relevant API/configuration differences. Identify only the Fedora 6.4→7 breaking changes that actually affect USSWV, tying each proposed change to code/configuration or reproducible evidence.
4. Verify USSWV's actual ActiveFedora source/ref and resolved revision against the established WVU Hydra peer configuration; record the exact source and commit rather than relying on a Gemfile declaration alone. Review Solr only where relevant to USSWV's actual catalog/search behavior. Where a plugin/classpath issue appears, compare the effective Solr image, startup command, module JAR/classpath, configset/schema, core initialization, environment, mounts, and volume state against a working sibling before changing configuration.
5. Implement only the narrowly required, evidence-supported changes after documenting a safe local validation plan. If a required decision or external dependency is unresolved, stop at a clear finding and request direction rather than guessing.
6. Run targeted local/container validation and record what was and was not tested. Do not claim deployment parity from a local build alone.

## Acceptance criteria

- The repository branch baseline is normalized and verified: Rails 5 history preserved as `rails5-deprecated`, Rails 7 baseline established as canonical `main`, the existing `develop` branch retained, and `maintenance/usswv-ruby-fedora7-alignment` created from `develop` with its starting SHA verified to match.
- The current repository and deployed runtime baselines are recorded with evidence.
- The Ruby target and any required changes are justified against USSWV's dependency graph and the completed Folklife implementation; the direct file-by-file comparison records exact paths and justified deviations.
- Every Fedora 6.4→7 incompatibility addressed is tied to a verified application-specific cause; unresolved items are explicitly listed.
- Targeted container tests/smoke checks cover application boot, Fedora connectivity and core repository operations affected by the change, to the extent the local environment supports them.
- Results and any deployment-only validation still required are documented.

- All changes remain limited to this application and the approved runtime/Fedora compatibility scope.
- No unverified production/deployment claims; no production operations performed.
- Provide a concise evidence-based handoff listing changed files, tests/commands and results, original/resulting branch names and SHAs, remote/default-branch verification, remaining risks, and recommended next step.

## Dependencies and related work

- Shared reference findings: `projects/wvu_hydra_maintenance/reports/2026-12-16-folklife-solr-import-and-acda-runtime-findings.md` (use only relevant, verified comparisons).
- The broad eight-application inventory is already complete; this task must not recreate it.
- No dependency on changing the five already-aligned applications.

## Human draft review checklist

- [ ] Scope is limited to the named application and its verified runtime/Fedora blockers.
- [ ] Acceptance criteria are measurable and testable.
- [ ] Application baseline and deployment evidence requirements are clear.
- [ ] No overlap with an existing active task.
- [ ] Independent reviewer disposition is GO.
