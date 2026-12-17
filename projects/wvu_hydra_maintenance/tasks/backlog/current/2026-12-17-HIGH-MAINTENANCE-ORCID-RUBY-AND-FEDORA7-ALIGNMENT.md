---
status: approved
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
Task: <agent-tasks>/projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
     If the source is not tracked, stage the source first:
       git add projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md \
              projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
       test ! -e projects/wvu_hydra_maintenance/tasks/backlog/current/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md && test -f projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from approved to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record.

LIFECYCLE: draft → backlog (approved) → active → completed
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

## ✅ APPROVED STATUS NOTE

This task has been reviewed, approved, and promoted from `tasks/backlog/drafts/` to `tasks/backlog/current/`. It is approved for implementation dispatch.

**Current state:** `tasks/backlog/current/` (approved)
**Next step:** Implementation dispatch → completion → promotion to `tasks/active/` → closeout.
**Do not implement** until the task is explicitly dispatched per its Agent Dispatch Interface instructions above.

## Objective

Assess and address the remaining Ruby runtime and Fedora 6.4→7 compatibility blockers in `hydra_orcid` (openreg.lib.wvu.edu), using the completed Folklife runtime-alignment work as the primary, recent working baseline.

ORCID is a hybrid metadata-and-media application. It stores JSON metadata and maintains associated media objects and files through Fedora. Its existing functionality includes media records, main files, and associated image, thumbnail, PDF, audio, and video content.

Preserve and validate this existing architecture while aligning the Ruby runtime and addressing concrete Fedora 6.4-to-7 compatibility issues. Use the completed Folklife implementation as the primary runtime baseline, but do not import Folklife-specific content-processing architecture or dependencies without evidence that ORCID requires them.

## Guardrails

- Treat these as legacy Hydra applications maintained only as needed to preserve service and support migration to WVU Knapsack (Hyku); do not broaden into modernization.
- Inspect the actual application repository and deployed/runtime evidence. Distinguish checked-in configuration from deployed state; record unknowns rather than guessing.
- Treat the completed Folklife implementation as the primary technical baseline for this task. Inspect the actual Folklife repository and the work completed yesterday, not merely its task description or older report. Compare ORCID's core runtime and Docker configuration directly against the resulting working files. Reuse/copy the Folklife Dockerfiles and Compose setup wherever applicable; make only ORCID-specific substitutions and document every deviation with evidence. PEC, WVCP, Storer, and Strother are secondary comparison evidence when a specific difference needs checking; do not treat the five applications as interchangeable or assume every one has the same deployment state.
- Keep Fedora 7 work focused on concrete Fedora 6.4→7 breaking changes present in this application. Do not conduct a generic Fedora 7 compatibility study.
- Preserve ORCID's existing JSON metadata and associated media functionality.
- Inspect the actual `Orcid`, `MediaObject`, and `MainFile` models, their associations, storage configuration, and relevant controllers/services/jobs.
- Establish how JSON imports associate metadata with media objects and how files are stored, retrieved, and presented.
- Verify the existing image, thumbnail, PDF, audio, and video handling paths. Establish which operations use Fedora and whether any additional services or processing dependencies are involved.
- Do not assume that ORCID has no binary-file workflow.
- Do not introduce new Folklife-specific import, extraction, processing, MFCS, or other dependencies unless ORCID's existing architecture demonstrably requires them.
- Keep changes limited to preserving existing functionality and resolving verified runtime/Fedora compatibility issues.
- Reuse the working Folklife Docker/Compose foundation rather than redesigning it. Keep only necessary ORCID-specific differences, and do not assume ORCID must adopt PostgreSQL or other application architecture.
- No production changes, deployment, destructive data operations, branch changes, commits, or pushes without explicit authorization.
- Do not repeat the completed broad Hydra application inventory. This task is limited to the named application.

## Application-Specific Note: Active-Fedora Gem Tracking Strategy

**ORCID tracks the live Samvera branch; other WVU Hydra applications use the WVU-preserved snapshot:**

- **ORCID:** `github.com/samvera/active_fedora.git` branch `fedora6-cjcolvar-rebase` (tracks upstream Samvera repository)
- **Other WVU Hydra applications, including Folklife:** `wvulibraries/active_fedora` fork, commit `9b5352009407a6254b9e3db408d2c9554efeaf55` (preserved snapshot of the same Samvera branch after it was merged and deleted upstream)

**Investigation required:**

1. Confirm whether ORCID's reliance on the live Samvera branch (versus the WVU-preserved fork) is intentional.
2. Determine whether the two sources have diverged since the WVU fork snapshot was created. If Samvera's branch has received Fedora 7 compatibility updates beyond the snapshot, verify whether the WVU fork should be updated for consistency.
3. Document the tracking strategy decision and any maintenance implications in the implementation handoff.
4. Do not automatically migrate ORCID's gem source; validate that the upstream branch remains compatible and maintained before making a change decision.

## Required investigation and work

1. Establish the repository baseline: default/working branch, commit, Ruby and Rails versions, Gemfile/lockfile state, Docker images, Compose configuration, Fedora/Solr versions, and relevant deployment configuration.
2. Inspect the existing metadata-to-media relationship and trace representative paths through:
   - JSON metadata ingestion and association with media objects.
   - Main-file creation and Fedora persistence.
   - Retrieval and delivery of associated files.
   - Image and thumbnail handling.
   - PDF, audio, and video handling where supported by the existing application.
   Document the actual paths, relevant models/services, Fedora interactions, and any external dependencies. Distinguish confirmed behavior from unverified or unavailable runtime behavior.
3. Investigate the active-fedora gem tracking strategy: determine whether ORCID's reliance on the live Samvera branch (versus the WVU-preserved fork used by other applications) is intentional, and verify whether upstream changes (particularly Fedora 7 compatibility updates) exist beyond the WVU snapshot. Document the decision and any maintenance implications.
4. Perform a direct, file-by-file comparison with the completed Folklife implementation from yesterday. Inspect the actual current `hydra_folklife` and `hydra_orcid` repositories. Compare core Ruby and Rails versions, `Gemfile`, `Gemfile.lock`, `Dockerfile`, `Dockerfile.dev`, and the exact development/production local Compose files. Record exact paths and relevant version/configuration differences.
5. Use Folklife's working Dockerfiles and Compose setup as the copy/reuse baseline. Determine which files can be copied directly and which require only ORCID-specific substitutions (service/container names, ports, database settings, mounts, environment, and application-specific commands as applicable). Avoid redesigning the working setup. Any deviation from Folklife must be tied to a verified ORCID requirement; do not add unnecessary services or dependencies.
6. Extract the concrete Fedora 7 changes and gotchas encountered and resolved in yesterday's Folklife work. Check ORCID for the same conditions, including Fedora image/runtime selection, service networking/name resolution, authentication and client behavior, startup/readiness, and any relevant API/configuration differences. Apply only the changes that are applicable to ORCID; clearly distinguish shared Fedora 7 requirements from Folklife-specific import behavior.
7. Review Solr only to the extent needed for ORCID's actual catalog/search behavior. Carry forward the Folklife/PEC ICU classpath lesson where the ORCID schema or runtime requires it: compare the actual Solr image, startup command, module JAR/classpath, configset/schema, core initialization, environment, mounts, and volume state before changing schema or adding arbitrary configuration. Do not carry over Folklife-only extraction/import requirements.
8. Establish ORCID's actual database architecture and deployment configuration from its repository/runtime evidence; do not assume it must adopt patterns from other applications. Record unknowns clearly.
9. Implement only the narrowly required, evidence-supported changes after documenting a safe local validation plan. If a required decision or external dependency is unresolved, stop and request direction rather than guessing.
10. Run targeted local/container validation and record what was and was not tested. Do not claim deployment parity from a local build alone.

## Acceptance criteria

- ORCID's hybrid metadata-and-media architecture is documented from actual application code and runtime evidence.
- JSON metadata ingestion and persistence are validated.
- Metadata-to-media associations are validated.
- Main-file storage and retrieval through Fedora are tested.
- Representative existing media functionality is tested, including applicable image/thumbnail, PDF, audio, and video paths.
- Any media functionality that cannot be tested locally is explicitly identified, with the required deployment validation documented.
- No existing media functionality is inadvertently removed or broken.
- No unnecessary Folklife-specific services, dependencies, mounts, or processing workflows are introduced.
- Retain the existing Ruby, Rails, Docker, Compose, Fedora, ActiveFedora, Solr, and deployment acceptance criteria.

- The current repository and deployed runtime baselines are recorded with evidence.
- The active-fedora gem tracking strategy (live Samvera branch versus WVU-preserved fork) is investigated and documented, including whether upstream changes beyond the WVU snapshot are relevant to Fedora 7 compatibility.
- The task includes an evidence-backed, direct comparison of ORCID with yesterday's completed Folklife implementation, covering Ruby/Rails, Gemfile/lockfile, Dockerfiles, and development/production local Compose configuration, with exact paths and relevant versions recorded.
- Folklife's Dockerfiles and Compose setup are reused/copied wherever applicable; every ORCID-specific substitution or deviation is identified and justified. No unnecessary service, package, dependency, mount, or architecture is introduced.
- Fedora 7 changes and gotchas discovered and resolved during the Folklife work are checked against ORCID. Shared applicable corrections are reused; Folklife-only behavior is excluded.
- The Ruby target and any required changes are justified against ORCID's own dependency graph and the working Folklife baseline; secondary reference applications are used only for specific comparisons.
- Every Fedora 6.4→7 incompatibility addressed is tied to a verified application-specific cause; unresolved items are explicitly listed.
- ORCID's actual database architecture and deployment configuration are established; assumptions imported from other applications are explicitly flagged as such.
- Targeted container tests/smoke checks cover application boot, Fedora connectivity, JSON metadata operations, media object associations, and catalog/search behavior affected by the change, to the extent the local environment supports them.
- Results and any deployment-only validation still required are documented.

- All changes remain limited to this application and the approved runtime/Fedora compatibility scope.
- No unverified production/deployment claims; no production operations performed.
- Provide a concise evidence-based handoff listing changed files, tests/commands and results, tracking strategy decision, remaining risks, and recommended next step.

## Dependencies and related work

**Primary working baseline — Folklife:**
- `hydra_folklife` (wvfolklife.lib.wvu.edu) — inspect the actual repository changes completed yesterday. Use the resulting working Ruby/Rails, Gemfile/lockfile, Dockerfiles, and development/production local Compose configuration as the primary copy/reuse baseline. Review the actual Fedora 7 adjustments and troubleshooting notes from that work. The metadata-import and file/content-processing portions of Folklife are not applicable to ORCID.
- Folklife task: `projects/hydra_folklife/tasks/active/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md`.
- Folklife/PEC Solr and Fedora troubleshooting findings: `projects/wvu_hydra_maintenance/reports/2026-12-16-folklife-solr-import-and-acda-runtime-findings.md`. Use the Solr classpath lesson only if ORCID's actual schema/runtime requires it; do not copy Folklife import/recovery behavior.

**Secondary reference applications (verify actual current state before relying on them):**
- PEC (Printed Ephemera Collection, pec.lib.wvu.edu) — known working Solr classpath/plugin comparison.
- WVCP (`hydra-wvcp`) — additional peer configuration comparison.
- Storer (`hydra-storer` / `hydra_storer`) — verify exact local repository path and current runtime state before using as evidence.
- Strother (`hydra_strother`) — additional peer Fedora configuration comparison.

These are reference applications, not a claim that all five have identical or fully deployment-verified configurations.

**Coordination:**
- The broad eight-application inventory is already complete; this task must not recreate it.
- Two regular Hydra Heads remain (USSWV and ORCID); each has a parallel alignment task. Do not assume USSWV's findings apply to ORCID without verification.
- ACDA is a separate architectural workstream (PostgreSQL-based); do not apply ACDA patterns to ORCID without explicit justification.
- No dependency on changing the five reference applications or the WVU-preserved active-fedora fork unless unresolved Fedora 7 compatibility requires it.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (Completed by Final Checker)

- [x] Scope is limited to the named application and its verified runtime/Fedora blockers. — PASS: Task scoped to `hydra_orcid` only. Explicit exclusions prevent scope creep (Folklife-specific architecture, ACDA patterns, USSWV findings, reference applications).
- [x] Acceptance criteria are measurable and testable. — PASS: 16 specific verifiable requirements covering Fedora connectivity, media testing, dependency tracking, handoff deliverables, deployment boundaries. Each criterion is either directly testable or requires explicit documentation.
- [x] Application baseline and deployment evidence requirements are clear. — PASS: Investigation step 1 requires commit, Ruby/Rails versions, Gemfile/lockfile, Docker images, Compose config, Fedora/Solr versions. Step 8 requires actual database architecture from repository/runtime evidence.
- [x] No overlap with an existing active task. — PASS: No active ORCID or USSWV tasks exist. Working tree clean. Only active WVU task is Folklife (`projects/hydra_folklife/tasks/active/2026-12-14-HIGH-MAINTENANCE-RUBY-UPGRADE-AND-RUNTIME-ALIGNMENT.md`), which serves as baseline, not overlap.
- [x] Independent reviewer disposition is GO. — PASS: Task iterated through review corrections (commits bd32a769, be56ca8f, 42e02f4b, edc35634, 18b41b0d). Folklife baseline committed and available. No unresolved review issues.
