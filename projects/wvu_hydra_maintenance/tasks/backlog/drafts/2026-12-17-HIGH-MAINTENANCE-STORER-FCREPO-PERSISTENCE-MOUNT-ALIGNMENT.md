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

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: Storer Hydra Head
Task: <agent-tasks>/projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md \
              projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md
       test ! -e projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md && test -f projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/wvu_hydra_maintenance/tasks -name "2026-12-17-HIGH-MAINTENANCE-STORER-FCREPO-PERSISTENCE-MOUNT-ALIGNMENT.md"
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

Verify and correct Storer's Fedora repository persistence mounts across its development and production Compose configurations, with particular attention to the production mount currently reported as `fcrepo:/data:cached` under the Fedora 7 Tomcat 10 image. Establish the actual Fedora home/data directory used by the image and application before changing any mount.

## Context and evidence

Qwen's 2026-12-17 side-by-side Compose comparison reported the following:

The Qwen comparison reports that Storer development mounts `./data/logs/fcrepo:/usr/local/tomcat/logs` plus `fcrepo:/usr/local/tomcat/fcrepo-home`, while Folklife development mounts only `fcrepo:/usr/local/tomcat/fcrepo-home`. Storer production reportedly mounts `fcrepo:/data:cached`, while Folklife production uses `./data/fcrepo:/usr/local/tomcat/fcrepo-home`. These are leads from a comparison, not proof that Folklife's exact host-volume strategy should be copied.

Treat Qwen's comparison as an investigation lead. Verify every reported path and behavior against the current Storer checkout and effective runtime configuration before making changes.

## Guardrails

- Storer is a legacy WVU Hydra Head maintained only as needed to preserve service and support migration to WVU Knapsack (Hyku). Do not broaden this task into modernization or architecture redesign.
- Use the completed Folklife configuration as a reference, not as a universal template. Preserve Storer-specific differences that are supported by repository/runtime evidence.
- Verify the exact local Storer repository path; the repository is identified as `hydra-storer` and is deployed at `storercollege.lib.wvu.edu`. Do not infer a local checkout path.
- Before editing, inspect `git status --short`, current branch, local/remote branches, remotes, and relevant commit SHAs. Preserve all pre-existing work.
- Create a task-specific branch before application-repository edits. If `develop` exists, branch from its verified live tip. If `develop` does not exist and `main` is the only branch, branch from `main`. If the appropriate base is unclear or multiple plausible branches exist, stop and ask rather than creating or changing branch strategy. Do not create `develop`.
- Record the selected base branch/SHA and new branch name: `maintenance/storer-fcrepo-persistence-mount`.
- Do not change production, deploy, restart/recreate containers, or modify shared environments. Read-only inspection and Compose configuration rendering are permitted. Any operation that would alter a running stack or data requires separate explicit authorization.
- Do not delete, recreate, relocate, copy, or reinitialize Fedora/Solr volumes or their contents. Preserve existing data and volume identities.
- Do not commit or push without explicit authorization. Do not use reset, clean, stash, force-push, or destructive Git operations.
- Inspect current diffs before editing shared Compose files. These Storer tasks are independent and may touch the same Compose files; preserve unrelated edits and coordinate rather than overwrite another task's work.

## Required work

1. Locate the exact Storer repository checkout and verify its current branch, working tree, remotes, and actual Compose filenames. Do not assume a local path or infer that the report's snapshot is still current.
2. Inspect both Storer Compose files, Dockerfiles/image tags, Tomcat configuration, Fedora configuration, container mounts (if the relevant containers are already running), and the effective Fedora repository home/data directory for the exact Fedora 7 Tomcat 10 image in use.
3. Determine whether the production `fcrepo:/data:cached` mount persists the actual Fedora repository data directory or mounts an unused/wrong location. Confirm whether `/usr/local/tomcat/fcrepo-home` is the effective repository home for this image/configuration rather than assuming from Folklife alone.
4. Inspect development's separate Tomcat logs mount and determine whether it is required, intentionally retained, or redundant. Record the evidence and do not remove it merely to match Folklife.
5. If the production mount is wrong, propose and implement only the narrow Compose correction that maps the existing persistent data source to the verified Fedora repository directory. Preserve the existing named volume and its contents; do not replace it with a new bind mount or copy Folklife's storage source unless the Storer host/runtime layout proves that is correct.
6. Validate Compose rendering and the effective mount mapping without starting, stopping, recreating, or deploying containers. If a safe runtime verification requires container lifecycle changes or data migration, stop and request authorization.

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

- [ ] Exact Storer repository path, branch, commit, working-tree state, and Compose file paths are recorded.
- [ ] The effective Fedora repository home/data directory is established from the actual image/configuration, not inferred solely from Folklife.
- [ ] Development and production mount mappings are documented separately, including the rationale for the development logs mount.
- [ ] The production Fedora data source is mounted at the verified repository data path, or the task documents with evidence why the reported `/data` mapping is valid and no change is needed.
- [ ] Existing Fedora data and volume identity are preserved; no volume is deleted, recreated, copied, or reinitialized.
- [ ] Compose configuration renders successfully and the resulting mount mapping is verified; any runtime/deployment validation not performed is explicitly identified.
- [ ] No production operation, container lifecycle operation, commit, push, or deployment is performed without separate authorization.

## Dependencies and coordination

**Blocked by:** The shared cross-collection audit draft `2026-12-17-HIGH-MAINTENANCE-CROSS-COLLECTION-FEDORA-SOLR-COMPOSE-AUDIT.md` must establish whether this Storer finding is a verified defect and how it compares with the other active applications before this task is promoted for implementation. This dependency is an evidence/review gate, not authorization to change Storer.

**Blocks:** none.

**Related tasks:**
- Folklife runtime/Compose alignment is the reference baseline; it is not a dependency requiring changes to Folklife.
- Folklife is a comparison reference only. Do not assume identical host storage layout. Related Storer healthcheck and Solr volume tasks are independent; coordinate shared Compose-file edits and avoid overwriting changes from another task.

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

**Task branch:** `maintenance/storer-fcrepo-persistence-mount`, created from the verified base branch as described above.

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

