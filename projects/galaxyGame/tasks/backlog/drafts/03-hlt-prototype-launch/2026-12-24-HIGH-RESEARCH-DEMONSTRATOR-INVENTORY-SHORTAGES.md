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

# TASK: Trace the three reported inventory-shortage failures
**Status**: DRAFT
**Priority**: HIGH
**Type**: read-only investigation
**Created**: 2026-12-24
**Last Updated**: 2026-12-24

## Agent Dispatch Interface

Copy this task's dispatch instructions exactly, substituting only the absolute local `agent-tasks` checkout path.

```text
You are a Read-only Investigation Agent.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-INVENTORY-SHORTAGES.md

STEP 0 — VERIFY AND MOVE THE TASK:
Run from the agent-tasks repository root.
1. Inspect the source with:
   git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-INVENTORY-SHORTAGES.md
   git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-INVENTORY-SHORTAGES.md
   If untracked, stage the source first with git add.
2. Move it with git mv to:
   projects/galaxyGame/tasks/active/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-INVENTORY-SHORTAGES.md
3. Verify the destination is tracked, the source is absent, and exactly one copy exists:
   find projects/galaxyGame/tasks -name "2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-INVENTORY-SHORTAGES.md"
4. Change YAML status from draft to active.
5. Record the Git-state inspection, any staging, git mv, verification, and status change in the task evidence.

Preserve all pre-existing changes. Never use plain mv or cp for task lifecycle moves. If resume: true, follow the Progress / Resume block and set resume: false.

READ FIRST, in order:
1. rules/GUARDRAILS.md
2. projects/galaxyGame/README.md
3. projects/galaxyGame/SESSION_GUIDANCE.md (if present)
4. projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md
5. GalaxyGame docs/wiki/README.md and only the relevant linked pages
6. This task

Read the GalaxyGame checkout and local ignored mission data in place. Do not copy, stage, edit, or commit data/json-data. This is read-only: do not run Rake, tests, migrations, seeds, or any command that mutates the application database or game state. Do not change GalaxyGame source, specs, wiki, mission data, or branches.

Save the specified evidence report under projects/galaxyGame/summaries/. Follow SESSION_CLOSEOUT.md at closeout.
```

**Authority:** Read-only investigation and reporting only. No implementation, task creation, Rake execution, test execution, database changes, or application-repository Git writes.


## Objective

Determine why the solar-rig, thermal-extraction, and gas-separator deployment tasks reported inventory shortages, using the exact run inputs and inventory lookup rules. Do not assume one shared shortage cause.

## Context

The project status records a Qwen-reported run of `luna_mission:execute` across nine phases and 20 tasks, with 11 reported passes, nine reported failures, and process exit code 0. The exact producing source revision and the relationship between the local worktree and committed Rake sources must be established from retained evidence. The committed `luna_mission:execute`, `missions_v2:demonstrator`, and `missions_v2:hlt_prototype_bootstrap` entry points are distinct and must not be conflated.

This task is one bounded part of the decomposed baseline investigation. Read the workstream README for sequencing and dependencies. The local `data/json-data/` tree is gitignored and must be inspected in place only.

## Authority and exclusions

- Read-only investigation and reporting only.
- Do not run any Rake task, test, seed, migration, or application command that can mutate state.
- Do not modify GalaxyGame source, specs, mission JSON, blueprints, operational data, wiki, database, or branches.
- Do not stage, copy, or commit ignored `data/json-data/` files.
- Do not create follow-up task files.
- Do not turn a reported symptom into a root cause without direct evidence.
- Use VERIFIED, REPORTED, and UNRESOLVED labels consistently.

## Files and evidence

Read only the files needed for this task, including:
- `projects/galaxyGame/status.md` and the preceding evidence reports.
- GalaxyGame `lib/tasks/luna_mission.rake`, `lib/tasks/missions_v2_demonstrator.rake`, and `lib/tasks/hlt_prototype_bootstrap.rake`.
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` and only the invoked service/model code relevant to this task.
- The exact local mission profile, plan, phase, task, manifest, unit blueprint, and operational data selected by the run.
- Retained Qwen prompt/output, shell history, terminal output, logs, and Git state where relevant.

Do not assume every listed file exists in the local checkout. Report missing or ambiguous evidence.

## Implementation steps

1. Read the execution-identity-and-sequence report and identify the exact task references, requested unit types, mission manifest/profile, inventory-seeding path, and execution revision. If the exact inputs are unavailable, stop and report the gap.

2. For solar-rig deployment, trace the task's requested hardware/unit key and quantity through the manifest, inventory seeding, and deployment lookup/consumption code.

3. Repeat that trace separately for thermal-extraction deployment.

4. Repeat that trace separately for gas-separator deployment.

5. For each task, distinguish missing manifest entry, metadata/key mismatch, quantity shortfall, inventory attached to the wrong entity, already-consumed stock, or lookup logic mismatch. Do not claim a cause without source and data evidence.

6. Compare the three findings only after each trace is complete. Identify a common cause only if the same verified data/lookup defect explains all affected tasks.

## Required evidence report

Save the report to:

`projects/galaxyGame/summaries/2026-12-24-RESEARCH-DEMONSTRATOR-INVENTORY-SHORTAGES.md`

The report must include:
- Scope and exact checkout/source revision examined.
- Evidence paths and relevant identifiers/line references.
- Findings labeled VERIFIED, REPORTED, or UNRESOLVED.
- Clear separation of direct observation from inference.
- Explicit evidence gaps and stop conditions encountered.
- No speculative repair prescription.

Task-specific report sections: Three-case table: task reference; required item/key/quantity; manifest source; seeded inventory source; lookup/consumption code; evidence; finding label; bounded follow-up.

## Acceptance criteria

- [ ] All three failures have separate traces from task reference and required item through manifest, seeded inventory, and lookup/consumption logic.
- [ ] Each conclusion is labeled VERIFIED, REPORTED, or UNRESOLVED.
- [ ] Any shared cause is demonstrated rather than inferred from the common 'inventory shortage' symptom.
- [ ] No source/data changes, Rake execution, tests, or database operations occur.

## Stop conditions

- The execution-identity/sequence report is missing or lacks exact task references and inputs.
- The local manifest, task, or inventory data is unavailable.
- The cause can only be established by rerunning the mission or changing database state.

When a stop condition is reached, do not improvise a substitute. Record the exact gap in the report and close the task with an evidence-based handoff.

## Dependencies

Blocked by `2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-EXECUTION-IDENTITY-AND-SEQUENCE.md`.

**Blocks**: The final baseline synthesis is blocked until all four evidence reports are complete. No implementation task is authorized by these investigations.

## Completion handoff

Provide the report path, a concise finding summary, the evidence classification, and any owner decision required. Do not paste large command output into chat.

## Progress / Resume

- **Done so far**: Task decomposed from the broad demonstrator baseline/triage investigation.
- **Next step**: Independent draft review, human review, then final readiness check before any promotion or dispatch.
- **Last verified fact**: Project status reports 9 phases / 20 tasks / 11 pass / 9 fail / exit code 0; exact producing source is not yet reconciled.
- **Local-only commits**: N/A — no GalaxyGame Git writes are authorized.
- **Owning session**: Human-selected read-only investigator.

