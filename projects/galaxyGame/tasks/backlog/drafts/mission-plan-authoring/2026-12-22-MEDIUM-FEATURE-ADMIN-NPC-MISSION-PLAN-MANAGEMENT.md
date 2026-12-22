---
status: draft
resume: false
creator: "ChatGPT"
priority: MEDIUM
type: feature
system_domain: CONTROLLERS
mvp_alignment: OTHER
local_worker_safe: false
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `GalaxyGame`, `galaxyGame`, `drafts/mission-plan-authoring` and the filename below when drafting the task. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md \
              projects/galaxyGame/tasks/active/2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md && test -f projects/galaxyGame/tasks/active/2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from draft to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-22-MEDIUM-FEATURE-ADMIN-NPC-MISSION-PLAN-MANAGEMENT.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If the task is in a workstream folder, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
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

# Admin access to NPC mission plans and behavior controls

## Objective

Refine the existing Admin AI Manager and mission workspaces so authorized administrators can inspect NPC-authored mission plans and runs, install/select custom missions for NPC operations, and adjust NPC mission behavior through the shared mission system.

## Context and design authority

The owner-confirmed architecture is documented in [Mission Profiles, Templates, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md) and [Admin Dashboard and AI Manager](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/03_admin_and_ai_manager.md).

NPC AI remains the normal author and operator of NPC plans. Admin provides oversight and optional authorized intervention. Admin must not introduce a separate NPC execution engine or duplicate task definitions.

## Scope

- Inspect the current Admin AI Manager, Mission Library, mission monitor, and task/template authoring prototypes before changing screens.
- Provide access to NPC mission plans, their source/owner, assigned assets, current run, task progress, blockers, and outcomes using authoritative records.
- Support installing/selecting a custom mission for an NPC operation using existing supported plan/template/task formats.
- Support authorized edits or overrides to an individual NPC plan where the shared system permits them.
- Keep standing NPC behavior policies/preferences distinct from individual mission-plan edits. Expose policy adjustment only where an authoritative backend contract exists.
- Reuse shared views and APIs where possible; apply Admin authorization and NPC scope at the authoritative application boundary.
- Record who changed/installed/overrode a plan and what changed, using existing audit/event conventions if available.

## Exclusions

- No separate Admin/NPC task engine or alternate mission schema.
- No changes to Player-owned assets, Player mission profiles, or Player permissions.
- No new AI strategy, task execution, plan scheduling, or behavior-policy backend implementation in this UI task.
- No fabricated live status, fake execution controls, or mock actions presented as operational.
- No Rake, data JSON, blueprint, operational-data, or communications/logistics implementation.

## Dependencies and sequencing

Blocked on the shared mission-plan and task-execution contracts being sufficiently stable to identify supported plan formats, parameters, run records, and authoritative actions. Coordinate with the [V2 mission profile loading and authoring package](../missions-v2-profile-loading/README.md). This task may begin with a source-backed UI/API gap review, but implementation must stop where required backend capabilities are absent.

## Acceptance criteria

- [ ] Admin can locate and inspect NPC mission definitions and active/recent runs without conflating reusable definitions with execution state.
- [ ] Admin can install/select a custom NPC mission using the existing supported formats, with validation and clear failure reporting.
- [ ] Individual plan edits/overrides and standing behavior-policy changes are represented as distinct actions and permissions.
- [ ] All controls use the shared mission/task/execution system and authoritative application services.
- [ ] NPC ownership/authority boundaries and an audit trail are enforced server-side.
- [ ] Missing backend capabilities are documented as dependencies rather than simulated.
- [ ] Existing Admin prototype behavior and shared design conventions are preserved where appropriate.

## Verification

Review the relevant wiki and current Admin UI/controller/API implementation. Verify every displayed status/action against an authoritative source. Add focused UI/request/service tests only for implemented behavior; do not claim integration until persistence and authorization are exercised.

## Completion

This is a draft task. Independent review and human approval are required before promotion or dispatch.