---
status: active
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
Task: <agent-tasks>/projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md

STEP 0 — VERIFY THE EXISTING ACTIVE TASK:
  Run from the agent-tasks repository root.

  1. Confirm the canonical task file is present and tracked:
       git status --short -- projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md
       git ls-files --error-unmatch projects/wvu_hydra_maintenance/tasks/active/2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md

  2. Confirm there is exactly one copy under the shared maintenance task tree:
       find projects/wvu_hydra_maintenance/tasks -name "2026-12-17-HIGH-MAINTENANCE-ORCID-RUBY-AND-FEDORA7-ALIGNMENT.md"

  3. Preserve all existing modifications and session evidence. Do not move, duplicate, stage, commit, or otherwise alter task lifecycle state as part of this dispatch. Migration into the ORCID project workspace is a separate, history-preserving handoff decision; do not perform it without explicit authorization and owner/session coordination.

LIFECYCLE: draft → backlog (approved) → active → completed
  - This task is already active. Do not repeat a backlog-to-active move.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies after an explicitly authorized move.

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

## Current Task State

This task is already dispatched and recorded as `status: active` in `projects/wvu_hydra_maintenance/tasks/active/`. Do not treat it as a draft or approved-backlog item, and do not repeat the promotion or dispatch lifecycle. Continue only within the scope and guardrails below. The task's eventual move into `projects/hydra-orcid/tasks/active/` is a separate tracking-workspace migration and must preserve the existing file, history, owner, and session references; do not duplicate or move it during implementation.

## Objective

Assess and address the remaining Ruby runtime and Fedora 6.4→7 compatibility blockers in `hydra_orcid` (openreg.lib.wvu.edu), using the completed Folklife runtime-alignment work as the primary, recent working baseline.

ORCID is a metadata-only application. Its scope is metadata records and their JSON representation; media objects, binary files, main files, thumbnails, and image, PDF, audio, or video workflows are not part of this application task.

Preserve the existing metadata behavior while aligning the Ruby runtime and addressing concrete Fedora 6.4-to-7 compatibility issues that are actually relevant to ORCID. Use the completed Folklife implementation as the primary runtime baseline for shared runtime/container concerns only; do not import Folklife-specific media, file-processing, or content-processing architecture or dependencies.

## Guardrails

- Treat these as legacy Hydra applications maintained only as needed to preserve service and support migration to WVU Knapsack (Hyku); do not broaden into modernization.
- Inspect the actual application repository and deployed/runtime evidence. Distinguish checked-in configuration from deployed state; record unknowns rather than guessing.
- Treat the completed Folklife implementation as the primary technical baseline for this task. Inspect the actual Folklife repository and the work completed yesterday, not merely its task description or older report. Compare ORCID's core runtime and Docker configuration directly against the resulting working files. Reuse/copy the Folklife Dockerfiles and Compose setup wherever applicable; make only ORCID-specific substitutions and document every deviation with evidence. PEC, WVCP, Storer, and Strother are secondary comparison evidence when a specific difference needs checking; do not treat the five applications as interchangeable or assume every one has the same deployment state.
- Keep Fedora 7 work focused on concrete Fedora 6.4→7 breaking changes present in this application. Do not conduct a generic Fedora 7 compatibility study.
- Preserve ORCID's existing metadata-only behavior and JSON metadata representation.
- Inspect the actual ORCID metadata models, metadata associations, import paths, controllers, services, and jobs relevant to metadata ingestion, persistence, retrieval, and presentation.
- Do not add or retain media-object, main-file, binary-storage, thumbnail, image, PDF, audio, or video investigation or acceptance scope; these are not ORCID requirements.
- Do not introduce Folklife-specific media, import, extraction, processing, MFCS, or other dependencies.
- Keep changes limited to preserving existing functionality and resolving verified runtime/Fedora compatibility issues.
- Reuse the working Folklife Docker/Compose foundation rather than redesigning it. Keep only necessary ORCID-specific differences, and do not assume ORCID must adopt PostgreSQL or other application architecture.
- No production changes, deployment, destructive data operations, branch changes, commits, or pushes without explicit authorization.
- Do not repeat the completed broad Hydra application inventory. This task is limited to the named application.

## Application-Specific Note: Active-Fedora Gem Tracking Strategy — Resolved Decision

The accepted strategy is intentional and must not be reopened as an unresolved design investigation:

- **ORCID:** tracks the live Samvera repository, `github.com/samvera/active_fedora.git`, branch `fedora6-cjcolvar-rebase`.
- **Other WVU Hydra applications, including Folklife:** use the WVU-preserved `wvulibraries/active_fedora` snapshot at commit `9b5352009407a6254b9e3db408d2c9554efeaf55`, preserving the same Samvera branch after it was merged and deleted upstream.

This is a known difference in dependency tracking, not a requirement to migrate ORCID to the WVU fork. Preserve ORCID's existing source unless direct implementation evidence identifies a concrete Fedora 7 blocker. Do not spend task scope re-deciding whether the strategy is intentional or synchronizing the fork. At closeout, record the actual Gemfile source/ref and any concrete compatibility issue encountered; any proposed source change requires separate evidence and approval.

## Required investigation and work

1. Establish the repository baseline: default/working branch, commit, Ruby and Rails versions, Gemfile/lockfile state, Docker images, Compose configuration, Fedora/Solr versions, and relevant deployment configuration. Ruby 3.3.5 has been reported as verified on both `main` and `develop`; record the exact evidence/commands and confirm that runtime alignment work has not yet begun. Treat Ruby 3.3.5 as the starting baseline, not as an implemented upgrade.
2. Inspect ORCID's metadata-only behavior. Trace JSON metadata ingestion, validation, persistence, retrieval, and presentation through the actual metadata models, controllers, services, and jobs. Document relevant Fedora interactions and external dependencies only where they are part of metadata behavior. Distinguish confirmed behavior from unverified or unavailable runtime behavior. Do not investigate media or binary-file workflows.
3. Preserve the accepted ActiveFedora tracking decision stated above. Verify the actual Gemfile source/ref as part of baseline capture and note any concrete compatibility blocker if encountered; do not reopen the tracking-strategy decision or plan a source migration absent a separate approved change.
4. Perform a direct, file-by-file comparison with the completed Folklife implementation from yesterday. Inspect the actual current `hydra_folklife` and `hydra_orcid` repositories. Compare core Ruby and Rails versions, `Gemfile`, `Gemfile.lock`, `Dockerfile`, `Dockerfile.dev`, and the exact development/production local Compose files. Record exact paths and relevant version/configuration differences.
5. Use Folklife's working Dockerfiles and Compose setup as the copy/reuse baseline. Determine which files can be copied directly and which require only ORCID-specific substitutions (service/container names, ports, database settings, mounts, environment, and application-specific commands as applicable). Avoid redesigning the working setup. Any deviation from Folklife must be tied to a verified ORCID requirement; do not add unnecessary services or dependencies.
6. Extract the concrete Fedora 7 changes and gotchas encountered and resolved in yesterday's Folklife work. Check ORCID for the same conditions, including Fedora image/runtime selection, service networking/name resolution, authentication and client behavior, startup/readiness, and any relevant API/configuration differences. Apply only the changes that are applicable to ORCID; clearly distinguish shared Fedora 7 requirements from Folklife-specific import behavior.
7. Review Solr only to the extent needed for ORCID's actual catalog/search behavior. Carry forward the Folklife/PEC ICU classpath lesson where the ORCID schema or runtime requires it: compare the actual Solr image, startup command, module JAR/classpath, configset/schema, core initialization, environment, mounts, and volume state before changing schema or adding arbitrary configuration. Do not carry over Folklife-only extraction/import requirements.
8. Establish ORCID's actual database architecture and deployment configuration from its repository/runtime evidence; do not assume it must adopt patterns from other applications. Record unknowns clearly.
9. Implement only the narrowly required, evidence-supported changes after documenting a safe local validation plan. If a required decision or external dependency is unresolved, stop and request direction rather than guessing.
10. Run targeted local/container validation and record what was and was not tested. Do not claim deployment parity from a local build alone.

## Acceptance criteria

- ORCID's metadata-only scope is confirmed against actual application code; no media or binary-file workflow is included in this task.
- JSON metadata ingestion, validation, persistence, retrieval, and presentation paths are documented, and targeted metadata operations are validated.
- Fedora connectivity and any Fedora-backed metadata persistence behavior relevant to ORCID are tested.
- No media-object, main-file, binary-storage, thumbnail, image, PDF, audio, or video acceptance criterion is included.
- No unnecessary Folklife-specific services, dependencies, mounts, or processing workflows are introduced.
- Retain the existing Ruby, Rails, Docker, Compose, Fedora, ActiveFedora, Solr, and deployment acceptance criteria.

- The current repository and deployed runtime baselines are recorded with evidence.
- ORCID's existing ActiveFedora source/ref is recorded and preserved in accordance with the accepted live Samvera branch strategy. A source change is out of scope unless a concrete Fedora 7 blocker is demonstrated and separately approved.
- The task includes an evidence-backed, direct comparison of ORCID with yesterday's completed Folklife implementation, covering Ruby/Rails, Gemfile/lockfile, Dockerfiles, and development/production local Compose configuration, with exact paths and relevant versions recorded.
- Folklife's Dockerfiles and Compose setup are reused/copied wherever applicable; every ORCID-specific substitution or deviation is identified and justified. No unnecessary service, package, dependency, mount, or architecture is introduced.
- Fedora 7 changes and gotchas discovered and resolved during the Folklife work are checked against ORCID. Shared applicable corrections are reused; Folklife-only behavior is excluded.
- The Ruby target and any required changes are justified against ORCID's own dependency graph and the working Folklife baseline; secondary reference applications are used only for specific comparisons.
- Every Fedora 6.4→7 incompatibility addressed is tied to a verified application-specific cause; unresolved items are explicitly listed.
- ORCID's actual database architecture and deployment configuration are established; assumptions imported from other applications are explicitly flagged as such.
- Targeted container tests/smoke checks cover application boot, Fedora connectivity, JSON metadata operations, and catalog/search behavior affected by the change, to the extent the local environment supports them. Do not include media-object association tests.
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

## 📝 HUMAN TASK-SPECIFICATION REVIEW CHECKLIST (Re-review Required)

The previous checklist disposition is stale: it described media scope that does not belong to ORCID, asserted a clean working tree and no overlapping active task without current evidence, and marked all items passed before the current corrections were incorporated. Do not carry forward the former PASS/GO claims. Re-run the independent specification review after these corrections; this checklist does not report implementation/runtime test results.

- [ ] Scope is limited to metadata-only ORCID runtime/Fedora maintenance; no media/binary workflow remains.
- [ ] Acceptance criteria are measurable and testable for metadata-only behavior.
- [ ] Baseline accurately records Ruby 3.3.5 on `main` and `develop` as the starting state, with direct evidence captured; runtime alignment is not represented as started or completed.
- [ ] ActiveFedora's accepted live Samvera branch strategy is stated as resolved, not an open investigation.
- [ ] Task status, canonical path, dispatch path, and lifecycle instructions consistently identify the task as already active.
- [ ] No claim about working-tree cleanliness, absence of overlap, runtime validation, or implementation completion is made without fresh evidence.
- [ ] Independent reviewers have re-reviewed this corrected specification and their actual dispositions are recorded.
