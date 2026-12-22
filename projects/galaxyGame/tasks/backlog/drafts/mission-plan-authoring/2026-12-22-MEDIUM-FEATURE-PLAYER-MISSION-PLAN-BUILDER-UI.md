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
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md \
              projects/galaxyGame/tasks/active/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/mission-plan-authoring/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md && test -f projects/galaxyGame/tasks/active/2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from draft to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-22-MEDIUM-FEATURE-PLAYER-MISSION-PLAN-BUILDER-UI.md"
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

# Player mission-plan builder UI

## Objective

Provide a straightforward Player interface for composing, saving, and assigning mission plans for the Player's own assets by selecting from the shared task and mission-template catalog. The UI must use the same mission definitions and execution capabilities used by NPC AI; it is not a separate Player automation engine.

## Context and design authority

The owner-confirmed architecture is documented in [Mission Profiles, Templates, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md). NPC mission plans are the initial practical use cases while reusable tasks, parameters, prerequisites, and execution are developed. Player authoring follows when those building blocks are ready.

## Scope

- Inspect the current Player mission/profile prototype and the actual shared task/template catalog and plan APIs before changing the UI.
- Let a Player start from an available template or saved profile rather than a blank JSON document.
- Let the Player add/reorder supported tasks, configure exposed parameters, destinations, conditions, and dependencies, and validate the plan.
- Save the result as a Player-owned reusable mission profile, distinct from any active mission run.
- Allow assignment to assets owned by or authorized to the Player, using existing application services and permissions.
- Show task prerequisites, asset/capability requirements, and validation errors in terms the Player can understand.
- Keep remote execution, command delivery, and returned status subject to the established communications model; do not imply instant remote control.
- Make inventory inspection and cargo-transfer requests accessible through the UI where supported, while displaying real inventory locations and asynchronous transfer status.

## Exclusions

- No new Player-specific task engine, mission schema, or duplicate task definitions.
- No editing of the shared Task Library or Admin-managed Mission Template Library by Players.
- No implementation of the logistics simulation, communications network, remote command delivery, or cargo transport mechanics as part of this UI task.
- No instantaneous cargo movement or globally merged inventory.
- No fixed communications/logistics pacing formulas; balance remains open until tested in gameplay.
- No raw JSON editing requirement for ordinary Player workflows.

## Dependencies and sequencing

Blocked until the shared task catalog, mission-plan authoring contract, parameter passing, prerequisite evaluation, execution path, and assignment APIs are stable and verified. Coordinate with the [V2 mission profile loading and authoring package](../missions-v2-profile-loading/README.md). The Admin-managed shared task/template catalog must be available before Player profile composition is implemented.

## Acceptance criteria

- [ ] Player can create a reusable plan from available templates/tasks through a simple guided UI.
- [ ] Supported task parameters, conditions, destinations, and dependencies can be configured and validated without hand-authoring JSON.
- [ ] Saved Player profiles remain distinct from active mission runs and authoritative simulation state.
- [ ] Plans can be assigned only to assets within the Player's ownership/delegated authority.
- [ ] The same task definitions, plan representation, and execution system serve NPC and Player operations.
- [ ] Remote command/status delays and physical cargo-transfer delays are represented honestly when supported; no instantaneous behavior is implied.
- [ ] UI actions use authoritative services and have focused permission, validation, and persistence tests.

## Verification

Inspect the current Player prototype and API contracts before implementation. Test plan creation, saving, validation, assignment authorization, and the distinction between saved definitions and live runs. Do not use mock actions as evidence of real mission execution.

## Completion

This is a future-facing draft. It is intentionally blocked on the shared task/mission execution foundation and requires independent review and human approval before promotion or dispatch.