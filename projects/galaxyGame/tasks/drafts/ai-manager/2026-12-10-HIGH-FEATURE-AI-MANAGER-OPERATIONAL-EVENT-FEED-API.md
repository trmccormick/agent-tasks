---
status: draft
resume: false
priority: HIGH
type: feature
system_domain: AI_MANAGER
mvp_alignment: Luna operational benchmark and observable NPC settlement operation
local_worker_safe: false
last_updated: 2026-12-10
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md \
              projects/galaxyGame/tasks/active/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
       test ! -e projects/galaxyGame/tasks/backlog/current/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md && test -f projects/galaxyGame/tasks/active/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxyGame/tasks -name "2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If current is not the current folder, read that folder's README.md and follow its dispatch/deployment sequence.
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

# Build and expose the authoritative operational event feed

## Objective

Provide the backend foundation for observing what the NPC-run industry actually does. GalaxyGame owns simulation state and operational events; its API exposes authorized, stable data to the separate UI. The initial acceptance slice is the Luna settlement operation, while the event model must not be Luna-only: later Venus harvesting, fleet launches/returns, cargo delivery, maintenance/repairs, and expansion should fit the same event and status concepts.

## Context and verified starting points

- The AI Manager runtime-entrypoint investigation identified that the production Manager is not yet constructed/integrated into the simulation tick. Do not imply that Manager-generated decisions already exist.
- The separate UI currently uses `MockAiManagerApi`; its records and actions are illustrative fixtures, not simulation state.
- The API is the only production data boundary for the separate UI. Do not expose raw game JSON files or let the UI query game tables directly.
- Universe-wide, NPC/organization, and player-owned data are distinct scopes. Universe state must not be made a property of the logged-in player; player-owned data requires the appropriate authorization.

Relevant sources:
- `projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md` — latest runtime lifecycle investigation; reconcile its actual current status before starting.
- `galaxyGame/docs/wiki/services/ai_manager.md` — AI Manager intent and current implementation status.
- `galaxyGame/docs/wiki/` API, simulation, economy, mission/task, and UI data-source guidance — locate the current authoritative pages before changing them.
- `trmccormick/galaxy-game-ui`: `docs/wiki/ai-manager-missions-and-tasks.md`, `docs/wiki/data-integration-and-migration.md`, and `docs/wiki/interface-pattern-references.md` describe the consumer boundary.

## Required work

1. Inspect existing event, decision, activity, audit, job, and status models/services. Identify authoritative sources and persisted outcomes; reuse them where appropriate rather than creating a parallel logging subsystem.
2. Trace the real Luna operational lifecycle that can currently produce observable events. Separate requested/queued, started, progressed, completed, failed, blocked, and verified state transitions. A decision or command is not proof of execution.
3. Define the smallest stable event contract needed by the UI. Include stable event identity, occurrence/recording time as supported, event type, scope, related system/location/settlement, actor or NPC unit when known, operation/mission/task/asset references when known, outcome/status, and links to authoritative records. Do not invent unavailable fields.
4. Define and enforce three data scopes: universe-wide, NPC/organization operations, and player-owned/private data. Specify authorization and filtering rules from actual application conventions.
5. Expose a focused API read surface for (a) current status/summary and (b) a time-ordered operational event history suitable for the Admin log. Include bounded pagination/cursor or equivalent continuation and a documented update mechanism; choose polling, server-sent events, WebSockets, or another transport only after inspecting the existing stack and operational constraints.
6. Ensure status summaries are derived from authoritative current state and event history, not duplicated fixture counters. Make gaps and stale/unavailable data explicit.
7. Connect actual existing domain events first. Add event production only where the real operation has no authoritative observable record and the source operation is in scope. Do not fabricate AI Manager decisions or mark an action successful merely because it was enqueued.
8. If a required event depends on the not-yet-integrated AI Manager runtime, stop at the verified dependency, document the exact missing producer/owner, and leave the feed contract/API work that can be completed independently clearly separated. Do not pull the full Manager runtime implementation into this task.
9. Add focused tests for event persistence/ordering, scope isolation, authorization, pagination/update behavior, and the distinction between requested and completed outcomes.
10. Update the canonical GalaxyGame wiki with verified contract, event provenance, API routes, authorization, and remaining producer gaps. Keep the task file as the work order, not a duplicate architecture specification.

## Acceptance criteria

- [ ] The source of every exposed event and status field is identified and authoritative.
- [ ] The event feed distinguishes intent, dispatch, execution, and verified outcome.
- [ ] Universe, NPC/organization, and player scopes are explicitly represented and correctly authorized.
- [ ] The API exposes a documented summary/status read and a bounded chronological event-history read.
- [ ] The update/refresh mechanism is selected from inspected infrastructure and documented; no transport is assumed in advance.
- [ ] Existing event/domain infrastructure is reused where suitable; no duplicate generic logging subsystem is introduced.
- [ ] Missing AI Manager runtime producers are reported as dependencies, not replaced with mock events.
- [ ] Tests verify ordering, pagination, access boundaries, and truthful outcome semantics.
- [ ] Wiki documentation reflects what is implemented versus still proposed or missing.

## Boundaries and stop conditions

- GalaxyGame is authoritative. The UI must never become a source of game state.
- Do not implement the full AI Manager runtime, NPC workforce scheduler, mission execution engine, acquisition system, or economy changes as part of this feed task.
- Do not change `missions_v2`, blueprint, or operational-data files; Claude/Grok and the current mission-data work own those areas.
- Do not define player-facing authority or permissions beyond existing approved rules; stop for owner review if the API requires a new policy.
- Do not invent event values, thresholds, timestamps, or outcomes.
- No UI repository edits in this task.

## Dependencies

**Blocked by:** None for inspection and contract definition. Any feed event whose only producer is the unfinished AI Manager runtime remains blocked by that runtime integration and must be explicitly reported.
**Blocks:** The separate UI task that consumes the live status and operational feed.
**Related:** AI Manager runtime-entrypoint investigation; Luna settlement operations; current `missions_v2` work.

## Verification

Use targeted tests only, following GalaxyGame Docker/RSpec guardrails. Verify the API response against persisted source records and access scopes. Do not claim real-time behavior unless the chosen update mechanism is exercised and its latency/refresh semantics are documented.

## 🟡 DRAFT STATUS NOTE

This task is a draft awaiting independent review and the human's final review. It is not approved for promotion or dispatch. Do not implement it until the designated review and final-readiness workflow is complete.

## 📝 HUMAN DRAFT REVIEW CHECKLIST

- [ ] Acceptance criteria are clear and measurable.
- [ ] Scope is bounded and does not overlap active work.
- [ ] Dependencies are verified against current project status.
- [ ] No contradictions remain.
- [ ] Architecture aligns with current code and wiki evidence.
- [ ] Independent reviewer disposition is GO.

## 🔴 CRITICAL: Task Readiness Checklist

- [ ] Agent Dispatch Interface matches the canonical template and has valid substitutions.
- [ ] Step 0 and lifecycle paths are clear and actionable.
- [ ] Evidence/report requirement is proportionate and specified.
- [ ] No unresolved task-specific placeholders remain.
- [ ] Concrete existing paths are verified; investigation leads are labeled.
- [ ] Relevant architecture constraints are linked to the wiki.
- [ ] Acceptance criteria and dependencies are measurable and accurate.

**The designated final checker must verify every item against the repository before promotion. The task is NOT READY for promotion or dispatch until all applicable checks pass.**
