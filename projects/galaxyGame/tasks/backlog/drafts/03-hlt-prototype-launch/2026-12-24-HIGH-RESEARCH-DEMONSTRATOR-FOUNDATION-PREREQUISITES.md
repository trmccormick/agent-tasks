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

**DRAFT — read-only investigation; not approved for promotion or dispatch.**

When separately approved and dispatched, use the exact local task path below. Do not move this file, change its status, or begin work while it remains in drafts.

```text
You are a read-only GalaxyGame investigation agent.

Task file: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-FOUNDATION-PREREQUISITES.md

Read the project guardrails, GalaxyGame session guidance, HLT Prototype workstream README, the completed run-provenance report, the completed mission-sequence report, and this task before investigating.

Inspect the local GalaxyGame checkout and ignored data/json-data files in place. Do not copy, stage, edit, or commit ignored data. Do not run Rake, tests, seeds, migrations, database-mutating commands, or application operations. Do not modify GalaxyGame source, specs, wiki, mission data, blueprints, operational data, branches, or agent-tasks files.

Write only the requested evidence report under projects/galaxyGame/summaries/. Label findings VERIFIED, REPORTED, or UNRESOLVED. Follow SESSION_CLOSEOUT.md.
```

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
