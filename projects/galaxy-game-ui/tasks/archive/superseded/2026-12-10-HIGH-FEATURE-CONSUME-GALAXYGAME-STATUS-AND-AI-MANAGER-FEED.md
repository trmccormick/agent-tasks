---
status: superseded
resume: false
priority: HIGH
type: feature
system_domain: UI_INTEGRATION
mvp_alignment: Luna operational visibility and universe status
local_worker_safe: false
last_updated: 2026-12-10
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: Galaxy Game UI
Task: <agent-tasks>/projects/galaxy-game-ui/tasks/drafts/2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxy-game-ui/tasks/drafts/2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md
       git ls-files --error-unmatch projects/galaxy-game-ui/tasks/drafts/2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md
     If the source is not tracked, stage the source first:
       git add projects/galaxy-game-ui/tasks/drafts/2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxy-game-ui/tasks/drafts/2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md \
              projects/galaxy-game-ui/tasks/active/2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxy-game-ui/tasks/active/2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md
       test ! -e projects/galaxy-game-ui/tasks/drafts/2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md && test -f projects/galaxy-game-ui/tasks/active/2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from draft to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: draft → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find agent-tasks/projects/galaxy-game-ui/tasks -name "2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxy-game-ui/README.md
  3. <agent-tasks>/projects/galaxy-game-ui/SESSION_GUIDANCE.md (if the project has one)
  4. If the source folder has a README.md, read it and follow its dispatch/deployment sequence.
  5. Read the project wiki/design pages linked by this task before acting. They hold durable design intent and technical context.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxy-game-ui/summaries/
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

# Consume GalaxyGame status and AI Manager operational feed in existing views

## Objective

Replace fixture-backed runtime presentation in the existing Galaxy Game UI with data consumed from the authoritative GalaxyGame API. Keep the Rails 8 UI as a separate client: Rails/JavaScript may request and present API data, but must not read the main game's JSON tree, access its database, reproduce domain calculations, or invent operational events.

## Existing UI surfaces to build on

- Public landing page: Galaxy Status, active star systems, expansion/universe summary, and concise recent AI activity.
- Admin AI Manager Overview: selected system/operating context, current objectives and conditions, task-state counts, and recent decisions/activity.
- Admin Decision Log: decision rationale, source/authority, related operation, and actual outcome where available.
- Admin Task Workbench and Mission Execution Monitor/detail: task/mission state and execution history, including requested versus completed work.
- Existing mock provider: `galaxy-game-ui/app/services/mock_ai_manager_api.rb` is explicitly temporary and not a live game API.

Read first: `projects/galaxy-game-ui/README.md`, `SESSION_GUIDANCE.md`, `NEEDS_REVIEW.md`, and current `status.md`; then the UI wiki pages `docs/wiki/README.md`, `docs/wiki/ai-manager-missions-and-tasks.md`, `docs/wiki/data-integration-and-migration.md`, `docs/wiki/interface-pattern-references.md`, and `docs/wiki/interface-and-workflows.md`.

## Required work

1. Inspect the current landing, Admin AI Manager, Decision Log, Workbench, Mission Monitor, controller, routes, JavaScript, and `MockAiManagerApi` code. Preserve existing view design and navigation; do not create duplicate screens.
2. Inspect the paired GalaxyGame API task's reviewed contract and actual available endpoints before wiring any request. Do not invent endpoint paths, response fields, auth headers, or update cadence.
3. Build/reuse one configurable API client/provider boundary in the UI app. Keep API URL/configuration out of view templates, handle authentication using the approved cross-app approach, and centralize request/error/loading behavior.
4. Replace fixture data for the selected live views only after the corresponding API resource is available. Keep mock fixtures isolated as an explicit development/demo provider; never silently fall back to mock values while presenting the screen as live.
5. Treat the three data scopes separately: universe-wide status/expansion data; NPC/organization operational data for Admin oversight; and player-specific data only in authenticated player views with player authorization. Do not filter universe data by the current player unless the API contract requires it.
6. Landing page: show concise universe/system status and a small recent-activity summary from API data. Do not expose private player data or the full admin event stream publicly.
7. Admin AI Manager: consume the full authorized operational event history and show it chronologically with scope, timestamp, event/operation, actor or NPC unit when available, status, and outcome. Make it clear when an event is requested, queued, running, completed, failed, or blocked; never equate a request with completion.
8. Decision Log and execution views: link decisions to their resulting tasks/missions/assets/events using stable API identifiers. Show rationale only when supplied by authoritative decision records; do not generate explanations in JavaScript.
9. Use the backend's documented refresh/streaming mechanism. Handle reconnects, duplicate/out-of-order events, pagination/history loading, stale connections, empty results, permission errors, and API unavailability without inventing status.
10. Keep current mock/demo capability usable through a clearly selected provider or fixture mode while API work is unavailable. Do not copy game JSON into UI fixtures as a production workaround.
11. Add focused tests for API client behavior, scope-aware rendering, loading/empty/error states, and the distinction between live and illustrative sources. Verify the relevant views with the project's prescribed container/browser workflow when available.

## Acceptance criteria

- [ ] Existing landing and Admin views consume authoritative API responses for each connected data slice.
- [ ] No browser JavaScript reads GalaxyGame JSON files or accesses the main game's database.
- [ ] Universe-wide, NPC/organization, and player-specific scopes are not conflated.
- [ ] Public landing content excludes private/player-only and Admin-only event details.
- [ ] Admin event history is chronological, paginated/continuable, and refreshes using the API's documented mechanism.
- [ ] Decision and execution records distinguish requested actions from verified outcomes.
- [ ] API errors, unavailable feeds, empty data, and stale updates are visible and do not trigger misleading mock fallback.
- [ ] Mock provider remains explicitly labeled and isolated for prototype/demo use.
- [ ] Existing navigation and visual design are preserved; no duplicate logging or dashboard screens are created.

## Boundaries and stop conditions

- This is UI consumption work only. Do not implement or alter GalaxyGame backend endpoints, event producers, simulation behavior, or game data.
- Do not assume the backend event feed or AI Manager runtime is complete. If the required API contract/endpoint is unavailable, stop that slice and report the exact dependency; continue only independent UI-client preparation that does not guess the contract.
- Do not modify `missions_v2`, blueprints, operational data, or the AI Manager's decision/execution logic.
- Do not implement a second Player AI Manager. Admin NPC operations and player-owned operations use shared capabilities with different scopes/authority as defined by the wiki.
- Do not add speculative endpoints, hard-coded live values, or client-side domain calculations.

## Dependencies

**Blocked by:** The GalaxyGame operational event-feed/API contract and corresponding endpoints for live feed wiring. Existing UI provider/view inspection and isolated client preparation can proceed independently.
**Blocks:** None.
**Related:** GalaxyGame operational event-feed/API task; AI Manager runtime-entrypoint findings; Luna settlement visibility; separate player/universe data-scope rules.

## Verification

Use the UI project's `galaxy_game` container, not the main game's `web` container. Follow current `SESSION_GUIDANCE.md`; verify targeted tests and relevant screens. Do not commit without explicit human approval.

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


## Supersession disposition — 2026-12-30

This overlapping December 10 UI feature draft is superseded by the surviving [AI Manager live status and operations feed integration task](../../drafts/2026-12-10-HIGH-INTEGRATION-AI-MANAGER-LIVE-STATUS-AND-OPERATIONS-FEED.md). The surviving task now includes this file's distinct requirements for the public landing summary, Admin operational views, explicit universe-wide/NPC/player data scopes, the existing `MockAiManagerApi` fixture provider, a configurable UI provider boundary, and no silent fallback from live data to fixtures.

The paired main-app producer/API task remains separate and draft-only. Main GalaxyGame owns authoritative event production and API exposure; the UI task owns consumption and presentation. Do not re-review or dispatch this superseded companion draft independently.
