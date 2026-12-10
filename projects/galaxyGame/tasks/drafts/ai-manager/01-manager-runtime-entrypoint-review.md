---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: AI_MANAGER
mvp_alignment: AI_MANAGER_LUNA_SETTLEMENT
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md \
              projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md
       test ! -e projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md && test -f projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "01-manager-runtime-entrypoint-review.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If current is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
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

# TASK: Establish the actual AI Manager runtime entry point and orchestration ownership
**Status**: DRAFT — not approved for backlog promotion or implementation dispatch  
**Priority**: HIGH  
**Type**: architecture  
**Created**: 2026-12-09  
**Last Updated**: 2026-12-09

---

## Prerequisites — READ FIRST (Sequential Order)

1. `rules/GUARDRAILS.md` — repository-wide execution and authorization rules.
2. `projects/galaxyGame/README.md` — GalaxyGame domain and project context.
3. `projects/galaxyGame/SESSION_GUIDANCE.md` — project-specific repository, path, and runtime cautions.
4. `projects/galaxyGame/status.md` — current deployment progression and work-selection constraints.
5. `projects/galaxyGame/tasks/drafts/ai-manager/README.md` — this workstream's purpose, sequencing, and draft boundaries.
6. The linked GalaxyGame wiki pages listed below.
7. This task.

## Context

The canonical AI Manager wiki records `AIManager::Manager#advance_time` as the intended per-game-tick entry point, but the 2026-12-09 source review did not find a production Manager constructor or tick caller. It also records that the default Manager initializer does not inject `SystemOrchestrator`, while location-operation Sidekiq jobs form a separate execution path. The task is to establish the **actual current lifecycle and ownership** from the application checkout, then compare those findings with documented intent.

This is a bounded, read-only planning investigation. It does not authorize runtime wiring, architecture selection, implementation, or expansion of the AI Manager workstream. The current project status keeps AI Manager implementation behind the required deployment progression; this investigation does not change that order.

**Relevant Architecture Docs — read before starting:**

- `trmccormick/galaxyGame/docs/wiki/services/ai_manager.md` — canonical AI Manager responsibilities, Manager lifecycle, Sidekiq's intended role, and the 2026-12-09 source-review findings.
- `trmccormick/galaxyGame/docs/wiki/engineering/game_time_and_simulation_loop.md` — shared game-time and coordinated advancement direction. This page is explicitly DIRECTION, not a required Rails class, job framework, or scheduler design.
- `trmccormick/galaxyGame/docs/wiki/ui/03_admin_and_ai_manager.md` — Admin/pre-player simulation controls and the AI Manager workspace boundary.

The target application repository is **`trmccormick/galaxyGame`**. Inspect the current authorized checkout. Record its actual branch, HEAD commit, and worktree state at the start; do not assume a branch or silently substitute a different checkout.

## Critical Information for This Task

### Architecture gotchas

1. **Class presence is not production wiring.** Finding a class, initializer require, spec, manual script, or Rake caller does not establish that normal application execution constructs or invokes it.
2. **Negative search results need bounded evidence.** Do not claim that a production caller or scheduler is absent based only on Ruby call-site search. Inspect the relevant Rails boot path, initializers, Sidekiq configuration, scheduler/deployment configuration available in the checkout, and enqueue paths. Record exactly what was searched.
3. **Preserve the established Sidekiq intent.** Sidekiq is intended for delegated substantive work that runs asynchronously/concurrently. Lightweight simulation-time checks and event/condition evaluations may belong in game-loop processing. Do not turn every operation into a job or reopen this settled distinction as an architecture choice.
4. **Do not infer the game-loop implementation from the wiki proposal.** The game-time page describes desired coordinated behavior but does not mandate a particular class, job framework, or scheduling implementation. Inspect code and configuration before mapping ownership.
5. **Keep the investigation AI Manager-related.** Trace only the game-time, boot, scheduling, and job paths needed to establish how AI Manager is or is not entered and how its relevant work is reconciled. Do not perform a general audit of every job or subsystem.
6. **Keep coordination concepts distinct.** Distinguish `SystemOrchestrator` (inter-settlement coordination) from `ServiceOrchestrator` (service-state coordination), and distinguish both from `ServiceCoordinator` (mission lifecycle).
7. **Do not choose an architecture.** Per-settlement versus shared Manager lifetime, orchestrator injection/ownership, and the final division of work remain findings or owner questions. Do not implement or prescribe a design to close an evidence gap.
8. **No live execution.** This task is static source/configuration inspection only. Do not boot the application, run Rails console/runner, start or invoke Sidekiq, enqueue jobs, advance simulation time, or access/mutate the database. If runtime behavior is needed to settle a question, record it as unresolved and request a separately authorized verification.

### Known leads — verify, do not assume

The current wiki identifies these names or paths as investigation leads:

- `AIManager::Manager`, `Manager#advance_time`, `ServiceCoordinator`, `ServiceOrchestrator`, `SystemOrchestrator`, and `SharedContext`.
- `galaxy_game/app/services/ai_manager/manager.rb` and `galaxy_game/app/services/ai_manager/system_orchestrator.rb`.
- `LocationOperationsCoordinatorJob` and `LocationOperationsJob`, including their enqueue and rescheduling paths.
- `SafetyNetLogisticsJob` as a separate documented logistics path.
- `GameSimulationJob` and the relevant game-time initializer/configuration as possible clock/scheduling context.
- `galaxy_game/config/initializers/zzz_ai_manager.rb` as a documented load-path lead.

Treat these as leads from the wiki, not proof that the files, call sites, or behavior remain unchanged in the checkout. Verify exact paths and current contents before relying on them. Also inspect relevant scheduler/deployment configuration (for example, Sidekiq schedule/configuration, initializers, Procfile or deployment process definitions, and any checked-in cron/scheduler configuration that actually exists). Do not invent missing files.

### Credentials

N/A. No credentials, database access, or live service access are required or authorized.

## Optional: Status Synthesis / Evidence Report (Required for this task)

Create one Markdown evidence report:

`projects/galaxyGame/summaries/2026-12-09-ARCHITECTURE-AI-MANAGER-RUNTIME-LIFECYCLE.md`

Record the report locally during the investigation. Do not commit or push it without satisfying the Review Gate and receiving the required human authorization.

The report must contain:

- Target application repository, actual branch, HEAD commit, and initial worktree state.
- Step 0 task-move evidence and YAML status change.
- Wiki pages and project guidance read, with the exact revision/commit where available.
- Search commands, inspected directories/configuration categories, and exact negative-search boundaries.
- Source evidence using repository-relative paths and line numbers.
- A concise lifecycle diagram and call-site/entry-point table.
- Verified production paths, test/manual/Rake-only paths, and Admin/pre-player entry points kept distinct.
- The ownership map and unresolved items described under Required Investigation.
- Any genuine code/documentation conflict and the corresponding NEEDS_REVIEW entry, if one is warranted.
- Follow-up recommendations as a list only. Do not create follow-up task files.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

**You MAY NOT commit, push, or mark any task step as "complete" until BOTH of the following conditions are met:**

1. **Reviewer has issued a GO disposition** — a reviewer has assessed your work and disposed it as one of: `GO`, `REVISE`, or `STOP`. See REVIEW_AGENT_GUIDE.md for reviewer authority definitions.
2. **Human authorization** — Requires an explicit human message that authorizes commit (for example, 'commit it') and an explicit human message that authorizes push (for example, 'push it'). Authorization to commit does not imply authorization to push, and authorization to push does not imply authorization to commit.

Confirming a command in an agent's own approval prompt counts as authorization only after a reviewer GO is on record and the human explicitly authorizes that particular operation; before a GO, a click does not authorize commit or push.

### What This Means In Practice

| You CAN do | You CANNOT do |
|---|---|
| Implement changes per task instructions | Commit/push/mark-complete without both conditions above |
| Run tests and verify your changes locally | Assume reviewer GO is sufficient to proceed to commit |
| Create synthesis and evidence artifacts | Proceed to the next task step if review disposition is REVISE or STOP |
| Report results and request review | Override a reviewer's REVISE or STOP disposition |

### Review-Gate Workflow

1. **Complete all implementation and verification steps** listed below this section
2. **Create evidence artifacts** (test output, synthesis reports)
3. **STOP** — save all evidence in the synthesis/evidence report. In chat, provide only the report path and a concise update stating: *"Implementation and verification are complete. Requesting reviewer assessment."* Do not paste the report or raw command output into chat.
4. **Wait for reviewer disposition** (GO / REVISE / STOP)
5. If **REVISE**: address the listed issues, re-test, return to step 3
6. If **STOP**: do not proceed; await human guidance
7. If **GO**: wait for an explicit human message that authorizes commit. Push needs a separate, later human message that authorizes push.
8. Once **both** conditions are satisfied: proceed to Commit Instructions below

> **This checkpoint is NOT optional.** It applies to all implementation tasks regardless of size or perceived risk. The reviewer does not commit directly; only the human authorizes commits.

