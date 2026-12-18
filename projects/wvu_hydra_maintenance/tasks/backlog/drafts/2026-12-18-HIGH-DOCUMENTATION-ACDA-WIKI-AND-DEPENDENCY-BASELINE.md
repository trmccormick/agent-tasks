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

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `WVU Hydra Maintenance — ACDA Portal Wiki and Dependency Baseline`, `wvu_hydra_maintenance`, `current` and `2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md` when drafting the task. Use `current` as the default `current`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: WVU Hydra Maintenance — ACDA Portal Wiki and Dependency Baseline
Task: <agent-tasks>/projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md \
              projects/wvu_hydra_maintenance/tasks/active/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/active/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md
       test ! -e projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md && test -f projects/wvu_hydra_maintenance/tasks/active/2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/wvu_hydra_maintenance/tasks -name "2026-12-18-HIGH-DOCUMENTATION-ACDA-WIKI-AND-DEPENDENCY-BASELINE.md.md"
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

Establish or bring current the canonical project wiki for ACDA Portal (`hydra_acda_portal_public`) and produce an evidence-based dependency/runtime baseline to support safe maintenance until migration to WVU Knapsack (Hyku).

## Application identity and starting assumptions

- **Application:** ACDA Portal
- **Repository:** `wvulibraries/hydra_acda_portal_public`
- **Service / public identity:** congressarchives.org
- **Starting role:** Distinct application with an existing substantial wiki and ongoing architecture transition; audit and correct existing documentation rather than creating a duplicate wiki. Bulkrax is in scope here only.

These details are leads from the shared inventory and prior project notes. Verify the current repository, deployment identity, and application status before treating them as current facts.

## Required work

### 1. Repository and documentation preflight

1. Inspect repository remotes, default branch, current branch, commit, and `git status --short`. Preserve all pre-existing changes; never stash, reset, clean, overwrite, or discard user work.
2. Confirm the repository is the intended application and establish whether it remains active and non-migrated.
3. Inspect the root README and all existing documentation/wiki locations. Determine whether `docs/wiki/README.md` exists and whether the root README links to it.
4. If the wiki is absent, create a practical `docs/wiki/README.md` and only the supporting pages needed to provide a useful durable knowledge base. If it exists, audit it and update gaps; do not create a parallel wiki or duplicate existing pages.
5. If the required wiki index is absent during startup, record that fact and proceed with the authorized wiki-creation objective rather than treating the missing file as a blocker.
6. Create a task-specific branch before documentation edits. If `develop` exists, branch from `develop`; if it does not and `main` is the only branch, branch from `main`. If the appropriate base is ambiguous, stop and ask. Do not create a `develop` branch.

### 2. Wiki content

Document only what repository inspection and available operational evidence support. Use a clear distinction between verified facts, reported facts, inferences, and unknowns.

Cover the relevant items below, adapting to this application's actual architecture:

- Application purpose, audience, service URLs, and current migration/retirement context.
- Domain concepts, content/data model, ingest/import workflows, and user-facing capabilities.
- Architecture and repository layout, including major Rails engines/framework components and custom code.
- Runtime stack: Ruby, Rails, database, Fedora, Solr, web/application server, job processing, caches, and other services actually used.
- Docker/Compose and deployment configuration, environment-variable names (never values/secrets), service dependencies, ports, healthchecks, mounts, and persistence.
- Dependency and integration boundaries, including external APIs, institutional systems, and any WVU-specific forks.
- Operational procedures that are verified and safe to document; known issues, constraints, troubleshooting, and testing entry points.
- Migration/retirement constraints: maintenance-only expectations, dependencies on WVU Knapsack (Hyku), and work that should not be undertaken.

Keep pages concise and navigable. Add or update the wiki index and ensure the application root README links to `docs/wiki/README.md`. Do not invent operational procedures or credentials.

### 3. Dependency and runtime audit

Produce a dependency inventory based on actual files and code usage, not README claims alone. Inspect as applicable:

- Ruby and Rails versions; `Gemfile`, `Gemfile.lock`, gem sources, Git/path dependencies, and exact fork refs/commits.
- Direct versus transitive gems; runtime versus development/test-only dependencies; actual require/use sites and initializers.
- Blacklight, ActiveFedora, Hyrax, and other Samvera components only if actually present.
- JavaScript/package manifests and lockfiles, build tools, and front-end libraries.
- Native/system packages, OS libraries, image/document processing tools, and container base images.
- PostgreSQL and other databases; Fedora and Solr versions/configuration; caches; background job systems; search/indexing; storage; mail; and other external services.
- Declared services that appear unused, code dependencies without declared services, stale configuration, and differences between local/development/production definitions.
- Known vulnerabilities or end-of-life components where evidence can be established from available lockfiles and audit tooling. Record tool/date/results and distinguish a scan result from an exploitability assessment.

For each dependency or service, record its purpose, version/source, evidence path, actual usage, environment, and status (required / optional / development-only / transitive / apparently unused / unknown). Do not remove or upgrade anything in this task.

**ACDA-only dependency boundary:** Bulkrax is in scope for this application. Verify its actual version, source/ref, configuration, customizations, routes/jobs/importers, operational use, and any non-Hyrax integration constraints. Do not assume that the historical README accurately describes the current branch.

### 4. Findings and follow-up

1. Update the wiki with verified durable facts and link evidence where practical.
2. Record unresolved questions and any mismatch between repository configuration and deployed runtime.
3. Recommend separate remediation tasks only where a concrete need is demonstrated. State impact, evidence, risk, and suggested priority; do not implement the remediation.
4. Coordinate with existing tasks listed below. Do not duplicate or take ownership of their work.

## Existing-work coordination

- ACDA has an existing application wiki in the repository and an agent-tasks project wiki. Reconcile these documentation locations; do not duplicate them. The application README currently contains historical/stale architecture descriptions, so validate the current branch and tracking tasks before updating architecture claims. Bulkrax belongs in this task only.
- Coordinate shared Fedora/Solr/Compose findings with the existing cross-collection audit rather than repeating its persistence, healthcheck, or volume work.
- Treat legacy Hydra applications as migration-support systems, not candidates for broad modernization.

## Guardrails

- Documentation and read-only dependency investigation only. No runtime upgrades, gem removals, service removals, code refactors, data migrations, production changes, or deployments.
- Do not assume a service is required because it appears in an old README or Compose file. Trace actual configuration and code usage.
- Do not infer deployed state from local Compose files. Record the source and date for any deployed/runtime evidence.
- Never copy another application's dependencies or configuration without verifying they are applicable here.
- Do not expose secrets. Document environment-variable names and secret-management locations only when appropriate; never record secret values.
- Keep the wiki as the durable knowledge base and this task as a concise work order. Do not create scratch documentation or duplicate inventories.
- If repository access, branch state, or runtime evidence is unavailable, document the limitation and stop before making assumptions.

## Acceptance criteria

- Repository identity, active status, branch/default branch, working-tree state, and wiki existence are verified and recorded.
- The canonical `docs/wiki/README.md` exists, is useful and navigable, and is linked from the root README.
- Existing wiki content is updated rather than duplicated; missing wiki content is created only where needed.
- Durable project knowledge covers purpose, architecture, actual dependencies, operational configuration, known issues, constraints, and migration/retirement context.
- Dependency inventory distinguishes direct/transitive, runtime/dev/test, declared/used, service/native/system dependencies, and unknowns, with evidence paths and versions.
- Repository configuration and deployed/runtime state are distinguished; unresolved differences are explicit.
- Bulkrax is audited only here, with version/source/configuration/use evidence.
- No application code, dependency manifests, runtime configuration, data, or production systems are changed.
- Handoff lists changed documentation files, inspected dependency sources, findings, tests/audit commands and results, unresolved questions, and evidence-backed remediation proposals (if any).

## Progress / Resume

- [ ] Repository identity and branch/worktree preflight
- [ ] Wiki existence and documentation audit
- [ ] Wiki created or updated and root README linked
- [ ] Dependency/runtime inventory completed
- [ ] Existing tasks cross-referenced and overlap avoided
- [ ] Evidence-based handoff completed

## Completion report

Provide the canonical wiki index path, supporting pages changed, root README link status, dependency inventory location, key verified findings, known gaps, exact files inspected, branch/commit used, tests or audit commands run, and any proposed follow-up task titles. Do not paste secrets or claim deployment verification without direct evidence.
