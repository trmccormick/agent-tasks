---
status: draft
resume: false
priority: HIGH
type: documentation
system_domain: LEGACY_HYDRA_RUNTIME
mvp_alignment: MIGRATION_SUPPORT_AND_APPLICATION_STABILITY
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `WVU Hydra Maintenance — Wiki and Dependency Baseline Coordination`, `wvu_hydra_maintenance`, `current` and `2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION` when drafting the task. Use `current` as the default `current`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: WVU Hydra Maintenance — Wiki and Dependency Baseline Coordination
Task: <agent-tasks>/projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md \
              projects/wvu_hydra_maintenance/tasks/active/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/active/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md
       test ! -e projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md && test -f projects/wvu_hydra_maintenance/tasks/active/2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/wvu_hydra_maintenance/tasks -name "2026-12-18-HIGH-DOCUMENTATION-WVU-HYDRA-WIKI-AND-DEPENDENCY-BASELINE-COORDINATION.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/wvu_hydra_maintenance/README.md
  3. <agent-tasks>/projects/wvu_hydra_maintenance/SESSION_GUIDANCE.md (if the project has one)
  4. If current is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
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

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.


---

## 🟡 DRAFT STATUS NOTE

This task is a draft awaiting independent review and human final review. It is not approved for implementation or dispatch.

**Current state:** `tasks/backlog/drafts/`
**Next step:** Independent review → human final review → designated final checker → promotion on PASS.
**Do not implement** until the task is promoted to the approved backlog and explicitly dispatched.

## Human draft review checklist

- [ ] Scope is bounded and does not duplicate existing work.
- [ ] Application repository and task paths are verified by the final checker.
- [ ] Acceptance criteria are measurable.
- [ ] Existing project wiki and task dependencies are respected.
- [ ] Independent reviewer disposition is GO.

## Task Readiness Checklist

- [ ] Canonical Agent Dispatch Interface is complete and contains no unresolved placeholders.
- [ ] Step 0 paths and lifecycle commands are accurate after promotion.
- [ ] All repository paths are either verified or explicitly identified as investigation targets.
- [ ] Scope and non-goals are clear.
- [ ] Acceptance criteria and handoff requirements are measurable.


## Objective

Coordinate a bounded documentation and dependency-baseline effort across the eight Hydra Heads currently identified as active and not yet migrated to WVU Knapsack (Hyku). Reconcile the application cohort first, then dispatch one app-specific wiki/dependency-baseline task per confirmed application. The work is documentation and read-only investigation; it does not authorize runtime upgrades, dependency removals, production changes, or deployment.

## Scope and current candidate cohort

Use the December 17, 2026 inventory and project README as starting evidence only. Refresh them against current repository and service ownership evidence before treating the list as authoritative.

| Application | Repository | Candidate treatment |
|---|---|---|
| Folklife | `hydra_folklife` | Wiki audit/update; dependency baseline; reference peer |
| PEC | `hydra-pec` | Create wiki if absent; dependency baseline |
| WVCP / OnView | `hydra-wvcp` | Create wiki if absent; dependency baseline |
| Storer College | `hydra-storer` | Create wiki if absent; dependency baseline; coordinate with existing Storer runtime drafts |
| Strother | `hydra_strother` | Create wiki if absent; dependency baseline |
| ACDA Portal | `hydra_acda_portal_public` | Audit/update existing wiki; dependency baseline; Bulkrax is specific to ACDA |
| USS West Virginia | `hydra-usswv` | Create/update wiki; dependency baseline; preserve existing Ruby/Fedora alignment draft |
| ORCID / OpenReg | `hydra_orcid` | Create/update wiki; dependency baseline; preserve existing active alignment task |

The inventory also mentions `hydra_acda_portal` separately and asks whether it is a distinct architecture. Do not silently add it to the eight-app cohort or treat it as interchangeable with `hydra_acda_portal_public`. Determine its current ownership, deployment relationship, and active/retired status during cohort reconciliation. If it is a separate active application, report that evidence and propose a separate task; do not expand this task set without the human's direction.

## App-specific draft tasks

The following child tasks were created with this coordination plan. All remain drafts and must not be dispatched until Phase 0 confirms the cohort and the human completes the review/promotion workflow.

- [Folklife — wiki and dependency baseline](2026-12-18-HIGH-DOCUMENTATION-FOLKLIFE-WIKI-AND-DEPENDENCY-BASELINE.md)
- [PEC — wiki and dependency baseline](2026-12-18-MEDIUM-DOCUMENTATION-PEC-WIKI-AND-DEPENDENCY-BASELINE.md)
- [WVCP / OnView — wiki and dependency baseline](2026-12-18-MEDIUM-DOCUMENTATION-WVCP-WIKI-AND-DEPENDENCY-BASELINE.md)
- [Storer — wiki and dependency baseline](2026-12-18-HIGH-DOCUMENTATION-STORER-WIKI-AND-DEPENDENCY-BASELINE.md)
- [Strother — wiki and dependency baseline](2026-12-18-MEDIUM-DOCUMENTATION-STROTHER-WIKI-AND-DEPENDENCY-BASELINE.md)
- [ACDA — wiki and dependency baseline](2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md)
- [USSWV — wiki and dependency baseline](2026-12-18-HIGH-DOCUMENTATION-USSWV-WIKI-AND-DEPENDENCY-BASELINE.md)
- [ORCID / OpenReg — wiki and dependency baseline](2026-12-18-HIGH-DOCUMENTATION-ORCID-WIKI-AND-DEPENDENCY-BASELINE.md)

## Required phases

### Phase 0 — Reconcile the cohort and existing work

1. Read the current shared project README, repository inventory, handoffs, reports, and task folders.
2. Inspect each candidate repository's current branch, remotes, working-tree state, root README, documentation tree, and available deployment/runtime references. Preserve all dirty worktrees; do not reset, stash, clean, or overwrite user changes.
3. Verify which applications remain active and non-migrated. Distinguish public/private repositories, duplicate/experimental repositories, and deployment instances.
4. For each application, record whether a canonical `docs/wiki/README.md` exists in the application repository, whether the root README links to it, and whether a separate agent-tasks project wiki exists. Do not confuse these distinct documentation locations.
5. Identify existing active, backlog, and draft tasks. Preserve ownership and sessions. In particular, do not duplicate or absorb the USSWV alignment draft, the active ORCID task, the Storer runtime drafts, or the existing cross-collection Fedora/Solr/Compose audit.

### Phase 1 — App-specific wiki and dependency baselines

Dispatch the eight app-specific tasks only after Phase 0 confirms the cohort. Each task must:
- Create the canonical application wiki if it is absent; otherwise audit and update the existing wiki without duplicating its structure.
- Ensure the application root README links to `docs/wiki/README.md`.
- Document application purpose, user-facing role, domain concepts, architecture, repository structure, runtime/deployment configuration, services, data persistence, operations, known issues, constraints, and migration/retirement context to the extent verified and relevant.
- Establish an evidence-based dependency inventory: Ruby, Rails, Gemfile and lockfile, direct/transitive/runtime/development gems, Blacklight, ActiveFedora/Hyrax where actually present, application-specific integrations, JavaScript/package dependencies, native/system packages, container images, databases, caches, job processors, Fedora, Solr, and other services actually configured or used.
- Distinguish declared dependencies from code usage, transitive dependencies, optional/dev/test dependencies, runtime services, and packages required only at build time.
- Record versions, source/ref/commit for forks, lifecycle/security status where evidence is available, and any mismatches between checked-in configuration and deployed runtime.
- Label claims as verified, reported, inferred, or unknown; cite exact repository paths, commands, and sources.
- Recommend follow-up remediation only when evidence establishes a concrete need. Do not implement upgrades/removals in these tasks.

**Bulkrax boundary:** Bulkrax belongs only in the ACDA application audit. Do not add Bulkrax to other application task checklists or assume it is a shared Hydra dependency. If an unexpected Bulkrax reference is discovered elsewhere, report the exact evidence for human review rather than broadening the task.

### Phase 2 — Synthesize and update shared records

1. Compare the eight app baselines and identify genuine shared patterns versus app-specific differences.
2. Update `REPOSITORY_INVENTORY.md` with verified current information and a clear as-of date; remove stale or contradictory counts.
3. Update the project README's active cohort, task links, and sequencing to agree with the verified inventory. Do not preserve obsolete 7-app/8-app claims or old phase assumptions.
4. Create one concise cross-application baseline report under `reports/` with per-app wiki status, key dependency/runtime facts, unknowns, and evidence links.
5. Propose separate remediation tasks only for verified issues. Keep app-specific remediation in the appropriate app project where one exists; keep cross-app coordination here.

## Coordination with existing work

- Existing cross-collection Fedora/Solr/Compose audit: coordinate rather than repeat its persistence, healthcheck, and Solr-volume investigation.
- Storer: preserve the existing persistence-mount, healthcheck, and Solr-volume drafts; this documentation task does not implement those changes.
- USSWV: preserve `2026-12-17-HIGH-MAINTENANCE-USSWV-RUBY-AND-FEDORA7-ALIGNMENT.md`; this task must not change its branch strategy or runtime scope.
- ORCID: preserve the existing active Ruby/Fedora alignment task and its owner/session; do not change its lifecycle.
- Folklife: treat it as the current comparison reference but verify actual repository files and current runtime. Do not assume every application should copy its configuration.
- ACDA: its architecture and modernization path are distinct; keep it separate from Knapsack and traditional Hydra assumptions.

## Safety and non-goals

- No production changes, deployments, service restarts, data migrations, or destructive data operations.
- No Ruby/Rails/Fedora/Solr upgrade or dependency removal in this workstream.
- No changes to application code or operational configuration; documentation changes only.
- Do not assume Fedora 7 compatibility investigation is needed for apps already using it. Investigate only concrete app-specific facts.
- Do not assume Memcached, Redis, Sidekiq, GoodJob, or any other service is required merely because it appears in an old README or Compose file. Trace actual configuration and code usage.
- Do not create parallel/ad hoc wiki systems. Use the repository's canonical wiki convention and update its index.
- Keep tasks concise; move durable project knowledge into the app wiki and link to it.

## Acceptance criteria

- The active non-migrated cohort is reconciled with evidence, including explicit disposition of `hydra_acda_portal`.
- Exactly one app-specific wiki/dependency task exists for each confirmed in-scope application; existing tasks are preserved and no duplicate implementation tasks are created.
- Each confirmed application has a canonical wiki index, either newly created or audited and updated, linked from its root README.
- Each app has a verified dependency/runtime inventory with actual usage distinguished from declarations and unknowns.
- ACDA alone includes Bulkrax as a named dependency in the task set.
- Shared README and repository inventory have consistent, current cohort counts and task links.
- A concise cross-application baseline report is saved under `reports/`.
- Any remediation recommendations are evidence-backed proposals only; no application runtime or production changes were made.

## Dependencies and sequencing

- Phase 0 must complete before app-specific tasks are dispatched.
- The existing cross-collection Fedora/Solr/Compose audit should be coordinated with, not duplicated by, this work.
- App-specific tasks may run in parallel after cohort reconciliation, subject to repository access and safe worktree/branch preflight.
- For new task work in an application repository, create a task-specific branch before edits: use `develop` if it exists; otherwise use `main` if it is the only branch. If multiple plausible bases or unclear state exist, stop and ask. Never create a `develop` branch merely to satisfy this rule.
- Do not change the branch or lifecycle state of existing active tasks.

## Progress / Resume

- [ ] Phase 0 — cohort and task reconciliation
- [ ] Phase 1 — app-specific wiki/dependency baselines
- [ ] Phase 2 — shared synthesis and inventory update

## Completion report

Provide the updated inventory and README paths, the cross-application report path, each app wiki index path, task links, verified cohort disposition, unresolved questions, and a concise summary of what was not changed.
