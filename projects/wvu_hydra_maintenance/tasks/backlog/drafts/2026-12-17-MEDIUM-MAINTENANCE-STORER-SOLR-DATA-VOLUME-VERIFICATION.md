---
status: draft
resume: false
priority: MEDIUM
type: maintenance
system_domain: LEGACY_HYDRA_RUNTIME
mvp_alignment: MIGRATION_SUPPORT_AND_APPLICATION_STABILITY
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**  
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: Storer Hydra Head
Task: <agent-tasks>/projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md \
              projects/wvu_hydra_maintenance/tasks/active/2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/active/2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md
       test ! -e projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md && test -f projects/wvu_hydra_maintenance/tasks/active/2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/wvu_hydra_maintenance/tasks -name "2026-12-17-MEDIUM-MAINTENANCE-STORER-SOLR-DATA-VOLUME-VERIFICATION.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/wvu_hydra_maintenance/README.md
  3. <agent-tasks>/projects/wvu_hydra_maintenance/SESSION_GUIDANCE.md (if the project has one)
  4. If [BACKLOG_FOLDER] is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/wvu_hydra_maintenance/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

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

Establish whether Storer's broad Solr volume mount `./data/solr:/var/solr` correctly persists the active Solr core data, and make a narrowly scoped Compose correction only if the effective core data path demonstrates a real mismatch.

## Context and evidence

Qwen's 2026-12-17 side-by-side Compose comparison reported the following:

The Qwen comparison reports that both Storer Compose files mount `./data/solr:/var/solr`, while Folklife uses core-specific paths associated with `/var/solr/data/hydra_dev/data`. This difference alone does not establish a Storer defect: `/var/solr` may be the intended persistent Solr home, and the active core/dataDir may differ from Folklife.

Treat Qwen's comparison as an investigation lead. Verify every reported path and behavior against the current Storer checkout and effective runtime configuration before making changes.

## Guardrails

- Storer is a legacy WVU Hydra Head maintained only as needed to preserve service and support migration to WVU Knapsack (Hyku). Do not broaden this task into modernization or architecture redesign.
- Use the completed Folklife configuration as a reference, not as a universal template. Preserve Storer-specific differences that are supported by repository/runtime evidence.
- Verify the exact local Storer repository path; the repository is identified as `hydra-storer` and is deployed at `storercollege.lib.wvu.edu`. Do not infer a local checkout path.
- Before editing, inspect `git status --short`, current branch, local/remote branches, remotes, and relevant commit SHAs. Preserve all pre-existing work.
- Create a task-specific branch before application-repository edits. If `develop` exists, branch from its verified live tip. If `develop` does not exist and `main` is the only branch, branch from `main`. If the appropriate base is unclear or multiple plausible branches exist, stop and ask rather than creating or changing branch strategy. Do not create `develop`.
- Record the selected base branch/SHA and new branch name: `maintenance/storer-solr-data-volume`.
- Do not change production, deploy, restart/recreate containers, or modify shared environments. Read-only inspection and Compose configuration rendering are permitted. Any operation that would alter a running stack or data requires separate explicit authorization.
- Do not delete, recreate, relocate, copy, or reinitialize Fedora/Solr volumes or their contents. Preserve existing data and volume identities.
- Do not commit or push without explicit authorization. Do not use reset, clean, stash, force-push, or destructive Git operations.
- Inspect current diffs before editing shared Compose files. These Storer tasks are independent and may touch the same Compose files; preserve unrelated edits and coordinate rather than overwrite another task's work.

## Required work

1. Locate the exact Storer repository checkout and verify its current branch, working tree, remotes, and actual development/production Compose filenames.
2. Inspect the Solr image/version, startup command, `SOLR_HOME`, `solr.xml`, each relevant `core.properties`, configset/core names, effective `dataDir`, and any environment overrides or entrypoint scripts.
3. Establish the host-side source directory and container-side mount destination for both development and production. Determine which active core data directories are descendants of the mounted path and whether any persistent data path is left outside the mount.
4. Compare with Folklife's core-specific layout only as a diagnostic reference. Do not copy its `hydra_dev` path or change Storer's core naming/dataDir without direct evidence.
5. If a real persistence gap is demonstrated, propose the smallest correction that preserves the existing Storer index data and directory structure. Do not delete, move, copy, reinitialize, or rebuild Solr data as an incidental part of the task.
6. Validate Compose rendering, effective environment/configuration, and path coverage. If confirming the mapping requires starting/recreating containers or manipulating index data, stop and request authorization.

## Files and evidence

**Application repository:** `hydra-storer` (verify the exact local checkout path).

**Likely configuration areas to locate and verify (do not assume filenames):**
- Development Compose configuration.
- Production Compose configuration.
- Fedora and Solr image/version declarations.
- Related Dockerfiles, Fedora/Solr configuration, core descriptors, entrypoint scripts, and environment files as applicable.

**Shared comparison reference:** `hydra_folklife`, local checkout previously identified as `/Users/tam0013/Documents/git/hydra_folklife`, branch `rails7-upgrade`. Verify that checkout and branch still exist before relying on them.

Record exact paths, relevant configuration excerpts, image tags, effective container paths, commands, and results. Clearly distinguish checked-in configuration from runtime observations and from assumptions.

## Acceptance criteria

- [ ] Storer's active Solr core names, effective Solr home, and effective core data directories are established for development and production.
- [ ] The current `/var/solr` mount is shown to cover (or fail to cover) the effective persistent core data paths, with evidence.
- [ ] Any proposed difference from Folklife is explained by Storer's actual core/configuration requirements.
- [ ] If correction is required, it preserves the existing host data source and existing index contents; no data is removed, relocated, or reinitialized.
- [ ] Both Compose configurations render successfully and the mount-to-core path relationship is verified.
- [ ] Runtime/deployment validation not performed is explicitly listed; no production operations or container lifecycle changes occur without authorization.

## Dependencies and coordination

**Blocked by:** The shared cross-collection audit draft `2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md` must establish whether this Storer finding is a verified defect and how it compares with the other active applications before this task is promoted for implementation. This dependency is an evidence/review gate, not authorization to change Storer.

**Blocks:** none.

**Related tasks:**
- Folklife runtime/Compose alignment is the reference baseline; it is not a dependency requiring changes to Folklife.
- Independent from Fedora persistence and healthcheck tasks. Coordinate Compose-file changes and preserve unrelated edits. This task does not authorize Solr schema, plugin, core, or index redesign.

These three Storer drafts are separate bounded tasks, but implementation promotion is gated on the shared cross-collection audit above. After the audit confirms the Storer concern and the human approves the resulting task, each may be dispatched independently. They may touch the same Compose files; inspect the current working tree and diffs before each task, and do not run conflicting edits concurrently.

## Human draft review checklist

- [ ] Scope is limited to the named Storer configuration concern.
- [ ] Acceptance criteria are measurable and testable.
- [ ] Repository path and configuration file paths are treated as verification targets, not invented facts.
- [ ] No overlap with existing active Storer work has been established through repository/task inspection.
- [ ] Independent technical/specification review disposition is GO.
- [ ] Independent Git-aware/repository review coverage is complete.
- [ ] Human final review is complete before final-pass handoff.

## Task Readiness Checklist

The designated final checker must verify each item against the actual Storer repository and this task before promotion. Do not treat the Qwen report alone as proof.

- [ ] Agent Dispatch Interface is complete and its draft paths are correct.
- [ ] Exact Storer repository identity and local path are verified.
- [ ] Existing task inventory confirms no conflicting active task.
- [ ] Every claimed existing application path is verified, or explicitly labeled as a path to locate.
- [ ] Branch setup instructions match the actual repository state and user-approved branch rule.
- [ ] The scope preserves existing Fedora/Solr data and prohibits unauthorized lifecycle/deployment operations.
- [ ] Acceptance criteria are measurable and proportionate to the task.
- [ ] Dependencies and coordination notes are accurate.
- [ ] Required independent review coverage and dispositions are recorded.
- [ ] No unresolved placeholders or unsupported assumptions remain.

## Git branch and review path

**Application repository:** `hydra-storer` (verify owner and exact repository identity from the local checkout/remotes).

**Task branch:** `maintenance/storer-solr-data-volume`, created from the verified base branch as described above.

**PR target:** Use the repository's verified integration branch and documented release model. Do not assume or invent a target if branch state is ambiguous; stop and report.

**Local verification:** Render the relevant Compose configuration and inspect effective mount/healthcheck configuration. Runtime verification is limited to already-running services and read-only inspection unless separately authorized.

**Development/review environment:** No shared VM update or deployment is authorized by this task.

## Progress / Resume

- **Done so far:** Qwen side-by-side Compose comparison identified the differences summarized above.
- **Next step:** Independent review of this draft, then human review and authorized final readiness check.
- **Last verified fact:** Storer is identified as `hydra-storer`, deployed at `storercollege.lib.wvu.edu`; local checkout and current runtime state must be verified by the implementing agent.
- **Local-only commits:** none established.
- **Owning session:** task planning.

## Completion report

To be completed by the implementation agent after authorized implementation and verification.

- **Changed files:**
- **Evidence and commands:**
- **Validation results:**
- **Remaining risks / deployment-only checks:**
- **Recommended next step:**

