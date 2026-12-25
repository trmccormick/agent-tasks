---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: bug-fix
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md \
              projects/galaxyGame/tasks/active/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md && test -f projects/galaxyGame/tasks/active/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from draft to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/03-hlt-prototype-launch is not current, read that folder's README.md and follow its dispatch/deployment sequence.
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

## Draft status

This task is a draft awaiting independent review and human approval. It is not authorized for implementation or dispatch.

## Task: Connect the public settle entry point to the V2 mission-plan workflow

**Single objective**

Make the existing public `settle` method execute the configured mission plan through the loaders and execution methods already implemented by its prerequisite tasks.

## Verified starting point

Repository: `trmccormick/galaxyGame`  
Branch inspected for drafting: `fix/missions-v2-phase-ref-and-v2-suffix`  
Engine: `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`  
Focused spec: `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

The public `settle` method currently calls `plan_tasks` and `execute_tasks`, but `plan_tasks` does not load the separate mission-plan → phase → task structure. The existing `load_phase_tasks` helper is not part of this workflow. The documented guide expects callers to use a public EngineV2 workflow rather than duplicate orchestration or call private methods.

## Scope

**Edit only:**
- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`

**Implementation steps:**
1. Confirm the prerequisite tasks are merged and reviewed; verify the current public method signatures before editing.
2. Inspect the actual local profile, mission-plan, phase, task, and manifest files and establish exactly how the public engine receives the target body and configured mission. If the public input contract is not already defined by the code/data, stop and report the smallest required owner decision; do not invent a constructor signature or Rake-only input path.
3. Compose the existing loader steps in this order: mission plan → ordered phases → ordered task definitions → parameterized task definitions → task execution.
4. Return the aggregate execution result to the caller.
5. Keep loading and execution orchestration inside the engine. Do not make private helpers public solely for Rake access.
6. Add a focused public-interface spec proving that a small fixture mission plan is loaded and executed in order and that a failed task makes `settle` return false.
7. Run the focused EngineV2 spec.

**Out of scope:**
Rake integration, bootstrap/AI Manager ownership decisions, domain-specific satellite release implementation, mission JSON edits, new scheduling policy, or broad refactoring.

## Acceptance criteria

- [ ] `settle` is the public entry point for the configured V2 mission plan.
- [ ] It executes phase/task references in declared order through the prerequisite helpers.
- [ ] It returns true only when all required tasks succeed; failures propagate as false or an explicit exception.
- [ ] A caller does not need `send`, `execute_task`, or `execute_next_task`.
- [ ] Focused public-interface tests pass.

## Dependencies

**Requires:** Requires reviewed completion of: ordered phase loading, phase task-reference loading, generic parameter substitution, aggregate task results, and unknown-effect failure handling.  
**Blocks:** Any later Rake or AI Manager caller integration.

## Stop conditions

- The inspected code or data contract differs materially from the verified starting point.
- The target-body/profile/mission-plan/manifest input contract is not established by the actual code and data.
- The task cannot be completed within the listed files without unrelated changes.
- A prerequisite is incomplete or its interface differs from what this task expects.
- The required focused test cannot be run using the project's documented environment.
- Do not broaden scope to fix newly discovered issues; report them separately.

## Handoff

Do not commit or push. Provide the exact diff, focused test command and result, and confirmation that out-of-scope files were untouched. Stop for independent review and human approval.
