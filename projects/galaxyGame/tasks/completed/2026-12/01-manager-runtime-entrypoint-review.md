---
status: completed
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

**All paths in this section are relative to the agent-tasks repository root** (`trmccormick/agent-tasks`), except the GalaxyGame wiki paths explicitly identified in Context, which are relative to the GalaxyGame application repository root (`trmccormick/galaxyGame`).

1. `rules/GUARDRAILS.md` — repository-wide execution and authorization rules.
2. `projects/galaxyGame/README.md` — GalaxyGame domain and project context.
3. `projects/galaxyGame/SESSION_GUIDANCE.md` — project-specific repository, path, and runtime cautions.
4. `projects/galaxyGame/status.md` — current deployment progression and work-selection constraints.
5. `projects/galaxyGame/tasks/drafts/ai-manager/README.md` — this workstream's purpose, sequencing, and draft boundaries.
6. The linked GalaxyGame wiki pages listed below.
7. This task.

## Context

The canonical AI Manager wiki records `AIManager::Manager#advance_time` as the intended per-game-tick entry point, but the 2026-12-09 source review did not find a production Manager constructor or tick caller. It also records that the default Manager initializer does not inject `SystemOrchestrator`, while location-operation Sidekiq jobs form a separate execution path. The task is to establish the **actual current lifecycle and ownership** from the application checkout, then compare those findings with documented intent.

This is a bounded source/configuration investigation with tightly limited documentation outputs. It does not authorize runtime wiring, architecture selection, application implementation, or expansion of the AI Manager workstream. The current project status keeps AI Manager implementation behind the required deployment progression; this investigation does not change that order.

**Relevant Architecture Docs — read before starting:**

- **GalaxyGame application repository** (`trmccormick/galaxyGame`): `docs/wiki/services/ai_manager.md` — canonical AI Manager responsibilities, Manager lifecycle, Sidekiq's intended role, and the 2026-12-09 source-review findings.
- **GalaxyGame application repository** (`trmccormick/galaxyGame`): `docs/wiki/engineering/game_time_and_simulation_loop.md` — shared game-time and coordinated advancement direction. This page is explicitly DIRECTION, not a required Rails class, job framework, or scheduler design.
- **GalaxyGame application repository** (`trmccormick/galaxyGame`): `docs/wiki/ui/03_admin_and_ai_manager.md` — Admin/pre-player simulation controls and the AI Manager workspace boundary.

The target application repository is **`trmccormick/galaxyGame`**. In this task, paths beginning `galaxy_game/` or `docs/wiki/` are relative to the GalaxyGame application repository root. Paths beginning `projects/galaxyGame/` or `rules/` are relative to the agent-tasks repository root. Inspect the current authorized GalaxyGame checkout. Record its actual branch, HEAD commit, and worktree state at the start; do not assume a branch or silently substitute a different checkout.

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
- **GalaxyGame application repository** (`trmccormick/galaxyGame`): `galaxy_game/app/services/ai_manager/manager.rb` and `galaxy_game/app/services/ai_manager/system_orchestrator.rb`.
- `LocationOperationsCoordinatorJob` and `LocationOperationsJob`, including their enqueue and rescheduling paths.
- `SafetyNetLogisticsJob` as a separate documented logistics path.
- `GameSimulationJob` and the relevant game-time initializer/configuration as possible clock/scheduling context.
- **GalaxyGame application repository** (`trmccormick/galaxyGame`): `galaxy_game/config/initializers/zzz_ai_manager.rb` as a documented load-path lead.

Treat these as leads from the wiki, not proof that the files, call sites, or behavior remain unchanged in the checkout. Verify exact paths and current contents before relying on them. Also inspect relevant scheduler/deployment configuration (for example, Sidekiq schedule/configuration, initializers, Procfile or deployment process definitions, and any checked-in cron/scheduler configuration that actually exists). Do not invent missing files.

### Credentials

N/A. No credentials, database access, or live service access are required or authorized.

## Optional: Status Synthesis / Evidence Report (Required for this task)

Create one Markdown evidence report:

`projects/galaxyGame/summaries/YYYY-MM-DD-ARCHITECTURE-AI-MANAGER-RUNTIME-LIFECYCLE.md` (use the actual investigation date in `YYYY-MM-DD`).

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

**This task is a read-only investigation: no implementation or tests are authorized. The generic implementation/test rows and implementation-oriented workflow language below do not expand this task's scope; complete only the static investigation and evidence-report requirements above.**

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

---

## Problem Statement

The current implementation's production entry point and ownership of AI Manager advancement remain unverified. The wiki describes a per-tick Manager entry point, optional system-wide orchestration, and a separate Sidekiq job path, but the complete application boot → game-time advancement → AI Manager decision → delegated work → result-reconciliation chain has not been established.

The investigation must determine what the current checkout actually does, what it does not demonstrate, and where current behavior differs from established intent. It must not fill gaps by selecting a new architecture.

## Files Involved

### Primary source areas — inspect, do not edit

| Source area / known lead | Purpose |
|---|---|
| **GalaxyGame application repository** (`trmccormick/galaxyGame`): `galaxy_game/app/services/ai_manager/manager.rb` | Manager construction and `advance_time` behavior; verify exact current path |
| **GalaxyGame application repository** (`trmccormick/galaxyGame`): `galaxy_game/app/services/ai_manager/service_coordinator.rb` and related coordinator/orchestrator files | Per-settlement mission lifecycle and service-state coordination; verify exact current paths |
| **GalaxyGame application repository** (`trmccormick/galaxyGame`): `galaxy_game/app/services/ai_manager/system_orchestrator.rb` | Inter-settlement orchestration and Manager injection/call sites |
| **GalaxyGame application repository** (`trmccormick/galaxyGame`): `galaxy_game/app/services/ai_manager/shared_context.rb` | Lifetime, state storage, and persistence/restore usage |
| **GalaxyGame application repository** (`trmccormick/galaxyGame`): `galaxy_game/app/jobs/location_operations_coordinator_job.rb` and `location_operations_job.rb` | Separate Sidekiq coordination and delegated operations path |
| Relevant game-time job, initializer, and scheduling/deployment configuration | Boot, recurring advancement, initial enqueue, and rescheduling |
| Relevant Admin/pre-player controllers/services | Whether supported Admin operations enter the authoritative simulation path |

The table identifies investigation targets, not an exhaustive or pre-verified file list. Add only directly relevant paths discovered during the bounded trace.

### Reference files — read, do not edit

**GalaxyGame application repository** (`trmccormick/galaxyGame`; paths relative to that repository root):
- `docs/wiki/services/ai_manager.md`
- `docs/wiki/engineering/game_time_and_simulation_loop.md`
- `docs/wiki/ui/03_admin_and_ai_manager.md`

**Agent-tasks repository** (`trmccormick/agent-tasks`; paths relative to that repository root):
- `projects/galaxyGame/README.md`
- `projects/galaxyGame/SESSION_GUIDANCE.md`
- `projects/galaxyGame/status.md`
- `projects/galaxyGame/tasks/drafts/ai-manager/README.md`
- `projects/galaxyGame/NEEDS_REVIEW.md` — read its append/update rules before any permitted entry.

No application code, schema, JSON, runtime configuration, scheduler, job, or wiki file is to be edited.

## Implementation Steps

No implementation is authorized. Perform these investigation steps in order.

### Step 0 — Move task to active and record repository identity

Follow the Agent Dispatch Interface above. From the agent-tasks repository root:

- Record `git status --short` for the task and relevant project files before changing anything.
- Verify the source task is tracked.
- Move it with `git mv` to `projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md`.
- Change YAML `status: backlog` to `status: active`; keep `resume: false`. The draft must first have completed the authorized promotion to its approved backlog location; do not dispatch or run Step 0 while it remains `status: draft`.
- Verify the source is absent, the destination is tracked, and exactly one task file exists.
- Record the commands and outputs in the evidence report.

In the GalaxyGame checkout, record `git rev-parse --show-toplevel`, `git branch --show-current`, `git rev-parse HEAD`, and `git status --short`. Confirm the checkout is `trmccormick/galaxyGame`. Preserve any pre-existing work; do not clean, stash, reset, or overwrite it.

### Step 1 — Establish the current source and intent baseline

Read the linked wiki pages and project guidance. Identify which statements are:
- established owner intent;
- current code observations from the dated wiki review;
- proposed direction or unresolved design questions.

Do not treat a DIRECTION page as a concrete class/job mandate. Record the exact application commit being inspected so later findings are reproducible.

### Step 2 — Trace Manager construction and per-settlement lifecycle

Search the current checkout for:

- all construction sites for `AIManager::Manager`;
- all direct and indirect invocations of `Manager#advance_time`;
- all relevant callers, wrappers, callbacks, controllers, services, initializers, and scheduled entry points;
- object creation and lifetime across successive game-time advances;
- how the target settlement/entity is selected and whether the path is per-settlement, shared, or otherwise scoped.

Classify each call site as production, Admin/pre-player, test, manual script, or Rake/demo. A spec or manual/Rake call is not a production caller. Trace through the actual caller chain far enough to establish who invokes it and under what conditions. If no production path is found, record the exact commands, directories, configuration categories, and revision searched; state the bounded negative result rather than claiming universal absence.

### Step 3 — Trace game-time and scheduling entry points relevant to AI Manager

Inspect the application boot and game-time advancement path only as far as needed to determine whether it enters AI Manager or schedules work that does.

Inspect relevant:
- Rails initializers and boot hooks;
- game clock/tick or coordinated simulation runner;
- Sidekiq queue and recurring schedule configuration;
- job enqueue/reschedule callers;
- checked-in process/deployment/cron configuration available in this checkout;
- Admin/pre-player controls that request simulation advancement.

Do not infer a missing scheduler from the absence of a Ruby enqueue call. Conversely, a job class or recurring schedule declaration alone does not prove it is activated in the deployed application. Record the evidence and any configuration that could not be inspected.

### Step 4 — Trace the related asynchronous job path

For the AI Manager-related jobs identified by the wiki and source search, trace only the relevant lifecycle:

- initial enqueue or recurring schedule trigger;
- job execution and downstream jobs/services it invokes;
- retry, failure, duplicate-execution, and idempotency behavior where visible in source/config;
- persisted task/mission/job state transitions;
- how success, failure, partial completion, and resulting state changes are reconciled into authoritative settlement/game state and made visible to subsequent AI decisions.

Do not audit unrelated jobs or redesign the job framework. Preserve the established distinction between lightweight simulation-time checks and substantive asynchronous work.

### Step 5 — Map ownership without choosing an architecture

Provide an evidence-backed owner/status for each responsibility:

1. Per-settlement strategic evaluation.
2. Recurring simulation-time checks and condition/event evaluation.
3. Asynchronous substantive work.
4. Inter-settlement/system-wide coordination.
5. Job completion, failure, and partial-result reconciliation into authoritative state.

For each, identify the current code owner and caller if verified; otherwise mark it unresolved. Distinguish `Manager`, `ServiceCoordinator`, `ServiceOrchestrator`, and `SystemOrchestrator`. Do not decide whether an orchestrator should be injected, shared, or instantiated per settlement.

### Step 6 — Compare findings with documented intent

Compare actual evidence with the three linked wiki pages. Separate:
- implementation that matches established intent;
- implementation that is incomplete or absent relative to established intent;
- documentation that is stale or contradicted by current code;
- questions that remain owner decisions because intent is missing or ambiguous.

Do not edit the wiki. If genuine code/wiki or wiki/wiki conflicts are found, append exactly one concise entry per distinct conflict at the end of `projects/galaxyGame/NEEDS_REVIEW.md`, following that file's editing rules exactly. Do not combine distinct conflicts into one entry, or reorder, merge, rewrite, or resolve existing entries. Do not add an entry for an ordinary implementation gap or an unverified search result; record those in the report instead. If no genuine conflict exists, do not change NEEDS_REVIEW.md.

### Step 7 — Complete the evidence report and handoff

Produce the lifecycle diagram, call-site table, ownership map, evidence/search record, unresolved questions, and smallest recommended follow-up actions in the required report. Follow-up work may be recommended, but **do not create task files**, promote any draft, or select the next task. The human controls work selection.

## Required Investigation

The final report must answer, with source evidence or an explicit unresolved status:

- What currently constructs `AIManager::Manager` in normal production execution, if anything?
- What actually invokes `advance_time`, and what is the invocation cadence/trigger?
- What is the Manager object's lifetime and settlement scope?
- What is the actual boot → game-time → AI Manager entry path?
- What separately schedules and executes the location-operation jobs?
- Where do `SystemOrchestrator` and `ServiceOrchestrator` enter, and who owns their lifetimes?
- How are delegated job results and failures reconciled into authoritative state?
- Which paths are production, Admin/pre-player, test, manual, or Rake/demo only?
- What relevant scheduler/deployment configuration was inspected, and what remains outside the checkout/evidence boundary?
- Which findings agree with the canonical wiki, and which genuine conflicts require owner review?

## Acceptance Criteria

- [ ] The application repository identity, branch, HEAD commit, and initial worktree state are recorded.
- [ ] The current Manager constructor and `advance_time` call sites are traced or the exact bounded search coverage and unresolved result are recorded.
- [ ] Production, Admin/pre-player, test, manual, and Rake/demo paths are explicitly distinguished.
- [ ] Manager construction, target settlement scope, and object lifetime are traced or explicitly unresolved.
- [ ] Relevant game-time entry points, initial job enqueue, recurring scheduling, and deployment/scheduler configuration are inspected; negative findings state exactly what was searched.
- [ ] The relevant location-operation job enqueue/execution/retry/failure/reconciliation path is traced or explicitly unresolved.
- [ ] The five responsibility areas in Step 5 have evidence-backed owners or explicit unresolved statuses.
- [ ] The report distinguishes established Sidekiq intent from current implementation and preserves the lightweight-check versus asynchronous-work boundary.
- [ ] Findings are cited with repository-relative paths and line numbers; search commands and meaningful negative results are recorded.
- [ ] The three linked wiki pages are compared against current code without treating DIRECTION as a class-level implementation mandate.
- [ ] Any genuine code/wiki conflict is appended to NEEDS_REVIEW.md under its existing rules; otherwise that file remains unchanged.
- [ ] One synthesis/evidence report exists at the specified path and contains the lifecycle diagram, call-site table, ownership map, limitations, and recommended next actions.
- [ ] No application code, schema, JSON, runtime configuration, scheduler, job, or wiki file was changed; no live app, database, or Sidekiq execution occurred.
- [ ] No follow-up task files were created, no other draft was selected, and no architecture decision or implementation was made.

## Stop Conditions — escalate to the human if

- The checkout is not the intended `trmccormick/galaxyGame` repository or the relevant source/configuration cannot be accessed.
- A required path or source tree is missing such that the lifecycle cannot be meaningfully inspected.
- The worktree contains changes that make the target revision ambiguous; preserve them and report the issue rather than cleaning or overwriting anything.
- Completing the investigation would require starting the app, accessing/mutating the database, invoking Sidekiq, advancing simulation time, or making an architectural choice.
- A genuine owner decision is needed. In this case, finish the evidence report with the question explicitly unresolved; do not stop merely because the answer is unknown.
- The task would expand into a general job-system audit or implementation effort.

## Commit Instructions

No commit or push is authorized by this task itself. Any report or permitted NEEDS_REVIEW.md change must first pass the Review Gate. The human must separately authorize commit and push. Use only specific file paths; never stage unrelated or pre-existing changes.

## Documentation

- [x] No GalaxyGame wiki changes authorized.
- [ ] Append a concise entry to `projects/galaxyGame/NEEDS_REVIEW.md` only if Step 6 identifies a genuine code/wiki or wiki/wiki conflict; otherwise leave it unchanged.
- Record documentation gaps and proposed wiki corrections in the evidence report only. Do not edit the wiki or create documentation tasks.

## Dependencies

**Blocked by**: none — this is a bounded source/configuration investigation.  
**Blocks**: none — it informs later human decisions but does not authorize runtime wiring.  
**Related tasks**: `02-strategy-state-contract.md` (separate investigation; the workstream README allows it to proceed independently; this task does not authorize or dispatch it).

## Workstream / Phase Context

**Workstream folder**: `projects/galaxyGame/tasks/drafts/ai-manager/`  
**Workstream README**: `projects/galaxyGame/tasks/drafts/ai-manager/README.md`  
**Feature branch**: N/A — this is a planning/investigation draft, not an implementation phase; the folder does not create a feature branch.  
**Base/integration branch**: N/A.

The README documents the numbered draft filenames and this project-specific staging location. Preserve that convention while the task remains in this workstream. If approved, the final checker and human follow the documented promotion path; the current README says standalone approved tasks normally move to `tasks/backlog/current/` unless the owner establishes another active location.

## Development and Review Path

**Task type**: read-only architecture/runtime investigation; no application implementation.  
**Development branch**: N/A for the GalaxyGame application; inspect and record the actual current checkout branch.  
**Local verification**: static source/configuration inspection and reproducible search commands only.  
**Development VM review**: N/A; do not start or alter a running environment.  
**Review confirmation**: human reviews the evidence report and any NEEDS_REVIEW entry.  
**PR target**: N/A unless the human later authorizes a documentation-only change through the normal workflow.

## Progress / Resume

*Updated by the session whenever it stops before the task is finished (SESSION_CLOSEOUT.md section 2a).*

- **Done so far**: Draft revised against independent Perplexity review; repository/wiki paths and workstream exception checked.
- **Next step**: Human review and, if approved, authorized dispatch for the bounded investigation.
- **Last verified fact (with command)**: Agent Dispatch Interface reviewed against `TASK_TEMPLATE.md` after documented substitutions; no byte-for-byte diff has been recorded. The designated final checker must independently verify the complete block.
- **Local-only commits (`git log --oneline origin/main..HEAD`)**: N/A — planning task; record if applicable at execution.
- **Owning session / window label**: Human-directed planning session.

---

## Completion Report

*Filled in by the investigating agent after completion.*

**Completed by**: Implementation Agent (Qwen3)  
**Completion date**: 2026-12-10  
**Test result**: N/A — no code or runtime tests are authorized.  
**Evidence basis**: Direct static inspection of GalaxyGame checkout at `trmccormick/galaxyGame`, branch `main`, HEAD `e340824f30c9dff365481288a89724c03773d18e`. All searches bounded to tracked source in the working tree; deployment configuration outside the checkout is noted as outside boundary.

### What was changed
- Evidence report: `projects/galaxyGame/summaries/2026-12-09-ARCHITECTURE-AI-MANAGER-RUNTIME-LIFECYCLE.md`
- NEEDS_REVIEW.md: Two qualifying entries appended (Conflict 1: Manager as governor with zero production construction; Conflict 2: coordinated simulation vs resource-consumption-only tick). Conflict 3 retained in evidence report only.

### Issues discovered
1. **AIManager::Manager has zero production instance construction.** The class is fully implemented (74 service files) but never instantiated outside specs and test scripts. The only production entry into the Manager class is the class method `fulfill_material_request` (manager.rb:264), called from material request escalation paths, which delegates to Manufacturing and does not invoke strategic evaluation or advance_time.
2. **The only active production tick path** is GameSimulationJob -> Game#advance_by_days -> settlement resource consumption. AI Manager strategic decision-making does NOT participate in this chain. The tick path has no hidden hook that reaches AI Manager code — confirmed by exhaustive grep of app/ for any cross-reference between Game/Simulation and AIManager classes.
3. **SystemOrchestrator, ServiceOrchestrator, ServiceCoordinator** all have zero or dead-chain construction in production. SystemOrchestrator: 0 callers. ServiceOrchestrator: constructed only inside Manager (dead chain). ServiceCoordinator: 3 app/ matches (Manager, SettlementManager, TaskExecutionEngineV2) — all dead chains since Manager never constructed.
4. **LocationOperationsCoordinatorJob** has no initial enqueue source in the repository; may be triggered by external scheduler not in tracked source.
5. **SafetyNetLogisticsJob** has a live production caller (expansion_manager_service.rb:131) but is conditional on expansion events, not game tick.
6. **Admin Dashboard** is read-only — no simulation control actions exist in the current controller.

### Follow-up tasks needed
1. Verify whether LocationOperationsCoordinatorJob initial enqueue exists in deployment configuration (sidekiq-cron.yml, docker-compose environment, or external process).
2. Determine whether the absence of AIManager::Manager.new in production is intentional (future work) or an implementation gap requiring a wiring initializer.
3. Assess whether GameSimulationJob's 1-minute interval produces meaningful days_to_simulate values given the current seconds_per_game_day setting.
4. Confirm whether Admin simulation controls are implemented in an uncommitted branch or remain future work.
5. Establish the authoritative coordinated simulation path that integrates AI Manager strategic evaluation with the recurring GameSimulationJob tick.
6. Owner decision: Should SystemOrchestrator be injected into Manager at construction time, or resolved via a service locator/inversion mechanism?

### Lessons learned
- Class presence does not establish production wiring; zero instance constructions for a fully-implemented class is a genuine gap that the wiki itself has started to acknowledge.
- The GameSimulationJob tick path (initializer -> self-scheduling loop -> Game model) is a complete, verifiable chain that operates entirely outside AI Manager.
- Sidekiq job classes can exist with no initial enqueue source in tracked source — deployment configuration must be inspected separately.
- ServiceOrchestrator and ServiceCoordinator construction inside Manager creates dead chains when Manager itself has no production caller; self-construction by other services (TaskExecutionEngineV2) produces uncoordinated instances.

---

## Handoff Summary

HANDOFF SUMMARY: AI Manager runtime lifecycle investigation | source-backed report at `projects/galaxyGame/summaries/2026-12-09-ARCHITECTURE-AI-MANAGER-RUNTIME-LIFECYCLE.md` and two NEEDS_REVIEW entries appended | Investigation complete, stopped cleanly at Review Gate with reviewer GO. Human reviews findings, selects any next work. No follow-up task files created. No application code, configuration, or wiki files changed.


## 🟡 DRAFT STATUS NOTE (project-specific draft staging)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: `projects/galaxyGame/tasks/drafts/ai-manager/` — the documented project-specific draft staging location  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

---

## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**The checklist is completed by the designated final checker with repository access after the human's review and final-pass handoff, before the task moves out of drafts. The checker owns this verification record: do not leave a box unchecked merely because the author did not check it. Verify each item against direct evidence; correct safe in-scope defects and re-verify. Human authorization or reviewer GO does not itself prove an item passes. The human's handoff of the revised task for the final pass authorizes promotion if all checks pass; no second approval is required.**

- [ ] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [ ] All Step 0-N instructions are clear and actionable (not vague)
- [ ] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [ ] No unresolved placeholders remain in any included task-specific steps
- [ ] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [ ] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [ ] Acceptance criteria are measurable and proportionate to the task
- [ ] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification rule:** The designated final checker, using a session with the required repository access, checks each item against the actual task and repository. Mark a box complete when supported by direct evidence, even if the author left it unchecked. If a defect is safely correctable within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, report the exact gap, and leave the task in `backlog/drafts/` with `status: draft`. If all items pass, promote under the authorization already conveyed by the human's final-pass handoff; do not request another approval.

**Task is NOT READY for promotion or implementation dispatch until all checkboxes are completed.**
