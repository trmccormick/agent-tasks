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

Project: ORCID Hydra Head
Task: <agent-tasks>/projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md \
              projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
       test ! -e projects/wvu_hydra_maintenance/tasks/backlog/drafts/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md && test -f projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from draft to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record.

LIFECYCLE: draft → backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/wvu_hydra_maintenance/tasks -name "2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md"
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

Assess and address the remaining Ruby runtime and Fedora 6.4→7 compatibility blockers in `hydra_orcid` (openreg.lib.wvu.edu).

This task covers the ORCID/OpenReg application only. Establish the current Ruby baseline and determine the appropriate alignment target using the verified WVU reference baseline from the five already-aligned reference applications. Separately identify and address concrete Fedora 6.4→7 breaking changes affecting this application. Do not infer that its Fedora integration, data, or runtime configuration matches other applications or assume ORCID must migrate to PostgreSQL (database architecture must be established from ORCID's actual configuration, not from ACDA's).

## Guardrails

- Treat these as legacy Hydra applications maintained only as needed to preserve service and support migration to WVU Knapsack (Hyku); do not broaden into modernization.
- Inspect the actual application repository and deployed/runtime evidence. Distinguish checked-in configuration from deployed state; record unknowns rather than guessing.
- Use the five reference applications (Folklife, PEC, WVCP, Storer, Strother) as comparison evidence, not as templates to copy blindly. Do not assume all reference applications have identical configurations.
- Keep Fedora 7 work focused on concrete Fedora 6.4→7 breaking changes present in this application. Do not conduct a generic Fedora 7 compatibility study.
- Preserve application-specific packages, integrations, data, and deployment conventions unless a verified incompatibility requires a narrowly scoped change. Do not assume ORCID must adopt PostgreSQL or other architectural patterns from sibling applications.
- No production changes, deployment, destructive data operations, branch changes, commits, or pushes without explicit authorization.
- Do not repeat the completed broad Hydra application inventory. This task is limited to the named application.

## Application-Specific Note: Active-Fedora Gem Tracking Strategy

**ORCID currently uses a different active-fedora gem source than other reference applications:**

- **ORCID:** `github.com/samvera/active_fedora.git` branch `fedora6-cjcolvar-rebase` (tracks upstream Samvera repository)
- **Other reference applications (USSWV, WVCP, Folklife, etc.):** `wvulibraries/active_fedora` fork, commit `9b5352009407a6254b9e3db408d2c9554efeaf55` (preserved snapshot of the same Samvera branch after it was merged and deleted upstream)

**Investigation required:**

1. Confirm whether ORCID's reliance on the live Samvera branch (versus the WVU-preserved fork) is intentional.
2. Determine whether the two sources have diverged since the WVU fork snapshot was created. If Samvera's branch has received Fedora 7 compatibility updates beyond the snapshot, verify whether the WVU fork should be updated for consistency.
3. Document the tracking strategy decision and any maintenance implications in the implementation handoff.
4. Do not automatically migrate ORCID's gem source; validate that the upstream branch remains compatible and maintained before making a change decision.

## Required investigation and work

1. Establish the repository baseline: default/working branch, commit, Ruby and Rails versions, Gemfile/lockfile state, Docker images, Compose configuration, Fedora/Solr versions, and relevant deployment configuration.
2. Investigate the active-fedora gem tracking strategy: determine whether ORCID's reliance on the live Samvera branch (versus the WVU-preserved fork used by other applications) is intentional, and verify whether upstream changes (particularly Fedora 7 compatibility updates) exist beyond the WVU snapshot. Document the decision and any maintenance implications.
3. Compare the application's Ruby/runtime configuration with the established WVU Hydra reference baseline from the five reference applications. Identify the appropriate Ruby target and required gem/native-extension changes; do not assume the target solely from a sibling.
4. Identify concrete Fedora 6.4→7 breaking changes affecting this application's configuration, client libraries, API usage, authentication, storage, or operational workflows. Tie each proposed change to code/configuration or reproducible evidence.
5. Review Solr integration and dependency/classpath/configset assumptions only where relevant to the identified runtime changes. Validate against a working sibling where useful.
6. Establish ORCID's actual database architecture and deployment configuration; do not assume it must adopt patterns from other applications. Record any unknowns clearly.
7. Implement only the narrowly required, evidence-supported changes after documenting a safe local validation plan. If a required decision or external dependency is unresolved, stop at a clear finding and request direction rather than guessing.
8. Run targeted local/container validation and record what was and was not tested. Do not claim deployment parity from a local build alone.

## Acceptance criteria

- The current repository and deployed runtime baselines are recorded with evidence.
- The active-fedora gem tracking strategy (live Samvera branch versus WVU-preserved fork) is investigated and documented, including whether upstream changes beyond the WVU snapshot are relevant to Fedora 7 compatibility.
- The Ruby target and any required changes are justified against the application and reference baseline from the five reference applications.
- Every Fedora 6.4→7 incompatibility addressed is tied to a verified application-specific cause; unresolved items are explicitly listed.
- ORCID's actual database architecture and deployment configuration are established; assumptions imported from other applications are explicitly flagged as such.
- Targeted container tests/smoke checks cover application boot, Fedora connectivity and core repository operations affected by the change, to the extent the local environment supports them.
- Results and any deployment-only validation still required are documented.

- All changes remain limited to this application and the approved runtime/Fedora compatibility scope.
- No unverified production/deployment claims; no production operations performed.
- Provide a concise evidence-based handoff listing changed files, tests/commands and results, tracking strategy decision, remaining risks, and recommended next step.

## Dependencies and related work

**Reference applications (five aligned implementations):**
- Folklife (wvfolklife.lib.wvu.edu) — primary reference for Fedora 7, Solr 9.8.0 integration
- PEC (Printed Ephemera Collection, pec.lib.wvu.edu) — Solr classpath/plugin reference from 2026-12-16 findings report
- WVCP (hydra-wvcp) — peer Fedora 7 baseline
- Storer (hydra_storer) — runtime reference [verify repository path and current state]
- Strother (hydra_strother) — peer Fedora configuration reference

**Reference findings and guidance:**
- `projects/wvu_hydra_maintenance/reports/2026-12-16-folklife-solr-import-and-acda-runtime-findings.md` (use only relevant, verified comparisons; note that ACDA is architecturally distinct)

**Coordination:**
- The broad eight-application inventory is already complete; this task must not recreate it.
- Two regular Hydra Heads remain (USSWV and ORCID); each has a parallel alignment task. Do not assume USSWV's findings apply to ORCID without verification.
- ACDA is a separate architectural workstream (PostgreSQL-based); do not apply ACDA patterns to ORCID without explicit justification.
- No dependency on changing the five reference applications or the WVU-preserved active-fedora fork unless unresolved Fedora 7 compatibility requires it.

## Human draft review checklist

- [ ] Scope is limited to the named application and its verified runtime/Fedora blockers.
- [ ] Acceptance criteria are measurable and testable.
- [ ] Application baseline and deployment evidence requirements are clear.
- [ ] No overlap with an existing active task.
- [ ] Independent reviewer disposition is GO.
