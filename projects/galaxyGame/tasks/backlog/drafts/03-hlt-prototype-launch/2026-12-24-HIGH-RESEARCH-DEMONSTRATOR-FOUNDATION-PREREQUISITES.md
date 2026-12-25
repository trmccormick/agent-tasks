---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

# TASK: Compare the volatiles-storage and inflatable-tank foundation prerequisites

## Agent Dispatch Interface

**DRAFT — not approved for promotion or dispatch.** The following lifecycle steps apply only after the owner separately approves this task for dispatch. Dispatch exactly one task at a time; if `tasks/active/` is not empty, stop rather than adding a second active task.

When authorized, run from the `agent-tasks` repository root:

1. Verify the exact source file is tracked and has no unreviewed local changes:
   ```bash
   git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-FOUNDATION-PREREQUISITES.md
   git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-FOUNDATION-PREREQUISITES.md
   ```
2. Confirm `projects/galaxyGame/tasks/active/` is empty. If another task is active, stop and ask the owner; do not move this task.
3. Move this exact file with `git mv` to `projects/galaxyGame/tasks/active/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-FOUNDATION-PREREQUISITES.md`.
4. Change only this task's YAML `status` from `draft` to `active`; verify the source path is absent and exactly one active copy exists.
5. Read the project guardrails, GalaxyGame `README.md`, `SESSION_GUIDANCE.md` if present, the HLT Prototype workstream README, both completed prerequisite reports, and this task.
6. Perform only the read-only investigation below. Do not modify GalaxyGame source, specs, wiki, mission data, blueprints, operational data, database, or branches. Do not run Rake, tests, seeds, migrations, or application commands. Do not create follow-up tasks.
7. Save the evidence report to the exact path specified below and follow `SESSION_CLOSEOUT.md`.

**Task file:** `projects/galaxyGame/tasks/active/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-FOUNDATION-PREREQUISITES.md`

**Authority:** Read-only investigation and reporting only. No implementation, follow-up task creation, task promotion, dispatch, Rake execution, test execution, database changes, or application-repository Git writes.

## Objective

Trace the two reported foundation-prerequisite failures: volatiles-storage deployment and inflatable-tank deployment. Establish the exact predicate and required foundation state for each, then determine whether they use the same mechanism or distinct requirements. Keep the two cases together only for this direct comparison; do not investigate the separate PVE stockpile or LSPU printing failures.

## Required evidence

Use only the exact task references, source revision, and mission inputs established by the completed provenance and mission-sequence reports. Trace the relevant predicate and data path through current source and local mission data. Distinguish direct evidence from inference. If required evidence is unavailable, stop and document the precise gap; do not substitute a similarly named file or infer a cause from task order.

## Files and evidence

- The completed run-provenance report.
- The completed mission-sequence report and its exact task reference(s).
- The producing checkout/source revision established by provenance.
- Only the selected local mission profile, plan, phase, task, manifest, blueprint/operational data, and invoked predicate/service/model code needed for this investigation.
- Retained original output/logs only where needed to distinguish reported behavior from verified execution.

Do not assume every expected file exists. Record exact paths and identifiers examined.

## Authority and exclusions

- Read-only; no source, spec, wiki, mission-data, blueprint, operational-data, database, or branch changes.
- Do not run Rake, tests, seeds, migrations, or application commands.
- Do not stage, copy, or commit ignored data.
- Do not create follow-up tasks.
- Do not propose a speculative repair.
- Do not infer runtime state that cannot be recovered from retained evidence.

## Required evidence report

Save to:

`projects/galaxyGame/summaries/2026-12-24-RESEARCH-DEMONSTRATOR-FOUNDATION-PREREQUISITES.md`

Include:
- Exact checkout and producing source revision.
- Exact task reference and source/data paths.
- Predicate or lookup condition and the relevant values/identifiers.
- Evidence classification: VERIFIED, REPORTED, or UNRESOLVED.
- Direct observation versus inference.
- Missing evidence and stop conditions.
- The smallest justified follow-up area, without creating a task or prescribing an unverified fix.
- Task-specific report table with separate rows for volatiles-storage and inflatable-tank deployment: exact task reference; required foundation state; predicate/source; actual prior task outcome; evidence; whether the predicate is shared; finding label; bounded follow-up.

## Acceptance criteria

- [ ] The selected failure is traced from its exact task reference to the relevant predicate and source/data.
- [ ] Any claimed cause is directly supported; otherwise it is marked REPORTED or UNRESOLVED.
- [ ] Evidence paths, identifiers, and source revision are recorded.
- [ ] No source/data changes, Rake execution, tests, or database operations occur.

## Stop conditions

- The mission-sequence report does not identify the exact task reference or selected inputs.
- The producing source revision or relevant local data is unavailable or ambiguous.
- Determining the cause would require rerunning the mission or mutating application state.
- The finding requires investigation outside this task's named failure.

Stop and report the exact evidence gap rather than broadening scope.

## Dependencies

**Blocked by:** `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-MISSION-SEQUENCE.md`.

**Blocks:** Final baseline synthesis until this report and all sibling failure-family reports are complete.

## Completion handoff

Provide the report path, concise finding, evidence classification, and any owner decision required. Do not paste large command output into chat.

## Progress / Resume

- **Status:** Draft; not approved for promotion or dispatch.
- **Next step:** Independent draft review and human approval.
- **Last verified context:** The original run was reported as nine phases, 20 tasks, 11 passes, nine failures, and exit code 0; provenance and mission sequence must establish the actual inputs.
