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

# TASK: Trace the two reported port-capacity failures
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
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-PORT-CAPACITY-FAILURES.md

STEP 0 — VERIFY AND MOVE THE TASK:
Run from the agent-tasks repository root.
1. Inspect the source with:
   git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-PORT-CAPACITY-FAILURES.md
   git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-PORT-CAPACITY-FAILURES.md
   If untracked, stage the source first with git add.
2. Move it with git mv to:
   projects/galaxyGame/tasks/active/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-PORT-CAPACITY-FAILURES.md
3. Verify the destination is tracked, the source is absent, and exactly one copy exists:
   find projects/galaxyGame/tasks -name "2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-PORT-CAPACITY-FAILURES.md"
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

Determine the source-backed cause, or evidence gap, for the PMU and PVE deployment failures attributed to unavailable internal ports. Do not generalize beyond these two failures.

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

1. Read the completed execution-identity-and-sequence report and identify the exact task references, task JSON, unit definitions, and execution revision for the two reported failures: PUH/PPMU deployment (PMU has no available internal ports) and PVE deployment (PVE has no available internal ports). If the prerequisite report is missing or does not identify the exact inputs, stop and report the dependency gap.

2. For each failure, trace the task's deployment/effect configuration into the actual unit blueprint/operational data and the code that calculates or enforces internal-port availability. Identify the precise count, port type, connection state, or lookup condition involved.

3. Distinguish a capacity-definition problem from ports already consumed, incompatible port types, wrong unit selection, stale lookup/state, or an earlier failed deployment. Only name a cause when the local source/data and retained run evidence support it.

4. Record whether the PMU and PVE failures share a demonstrated cause. Do not assume they do because both mention ports.

5. Recommend the smallest follow-up investigation or implementation task for each confirmed cause, but do not create tasks or propose speculative fixes.

## Required evidence report

Save the report to:

`projects/galaxyGame/summaries/2026-12-24-RESEARCH-DEMONSTRATOR-PORT-CAPACITY-FAILURES.md`

The report must include:
- Scope and exact checkout/source revision examined.
- Evidence paths and relevant identifiers/line references.
- Findings labeled VERIFIED, REPORTED, or UNRESOLVED.
- Clear separation of direct observation from inference.
- Explicit evidence gaps and stop conditions encountered.
- No speculative repair prescription.

Task-specific report sections: One row per failure: task reference; task effect; unit/blueprint; port requirements and availability logic; observed evidence; finding label; bounded follow-up.

## Acceptance criteria

- [ ] Both reported failures have separate evidence trails from task reference through relevant unit data and port-checking code.
- [ ] Each finding is labeled VERIFIED, REPORTED, or UNRESOLVED.
- [ ] Any shared root cause is supported by direct evidence; otherwise the cases remain separate.
- [ ] No mission data or application source is changed, and no Rake/tests/database operations are run.

## Stop conditions

- The run identity/sequence report is missing or does not establish the actual task references.
- Relevant local unit/blueprint data is absent.
- The cause depends on runtime state that cannot be recovered from retained evidence without rerunning the Rake.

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

