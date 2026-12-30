---
status: draft
resume: false
priority: HIGH
type: feature
system_domain: CONTROLLERS
mvp_alignment: Luna operational visibility and observable NPC settlement operation
local_worker_safe: false
last_updated: 2026-12-10
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**One allowed substitution:** before dispatch, replace `<agent-tasks>` with the absolute path of the agent-tasks clone on the machine that will run the task (run `pwd` from the repo root). Fill [project_name], [project], [BACKLOG_FOLDER] and [FILENAME] when drafting the task. Use `current` as the default [BACKLOG_FOLDER]; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, the only substitution is `<agent-tasks>`. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/drafts/ai-manager/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/drafts/ai-manager/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/drafts/ai-manager/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/drafts/ai-manager/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/drafts/ai-manager/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md \
              projects/galaxyGame/tasks/active/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
       test ! -e projects/galaxyGame/tasks/drafts/ai-manager/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md && test -f projects/galaxyGame/tasks/active/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md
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
Copy it exactly as-is when dispatching this task.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.

# Expose the prototype's GalaxyGame status and AI Manager read contract

## Objective

Implement the first focused, read-only API contract that lets the separate Galaxy Game UI display authoritative GalaxyGame information instead of mock fixtures.

## Draft priority note (2026-12-10)

Keep this task **draft**. It is a secondary parallel candidate only after the prototype / Luna Rake path has produced real, verifiable domain outcomes and the relevant authoritative event sources are available. It must not pull AI Manager strategic/runtime implementation ahead of the working Luna Rake baseline.

Preserve the existing producer boundary: do not invent or synthesize AI Manager decisions or operational events. Expose only records that actually exist; report missing event/decision producers as explicit dependencies for owner review rather than filling the feed with assumed activity.


The prototype has established four connected views of the same operational picture:

1. **Public landing-page status feed** — a concise, current Galaxy Status summary visible on the main landing page.
2. **Admin AI Manager overview** — current operating context, objectives/conditions, task and mission state, and recent activity.
3. **Admin decision log** — the decisions that were actually recorded, with rationale/source and links to the operation they concern.
4. **Admin operational event log** — the complete, time-ordered record of observable operational events, visible to the AI Manager/admin in real time or with a clearly documented refresh interval.

GalaxyGame owns all game state and event provenance. The separate UI consumes the API; it must not read GalaxyGame JSON files or game tables directly. This task is about the backend read contract and the real data behind it, not redesigning the prototype UI.

## Existing foundation to reuse

Repository inspection has already identified relevant existing code. Re-verify current branch paths and behavior before implementation; this list is a starting point, not proof that every service is suitable as-is.

- `Lookup::BlueprintLookupService` loads blueprint JSON across components, units, modules, rigs, facilities, items, structures, and crafts. Existing public methods include `find_blueprint`, `all_blueprints`, and `blueprints_by_category`.
- `Lookup::UnitLookupService` loads operational unit definitions from paths configured through `GalaxyGame::Paths`; methods include `find_unit` and `find_units_by_trait`.
- Additional lookup services exist for crafts, modules, structures, rigs, items, materials, logistics, star systems, and planetary geological features. The historical inventory is in `docs/reference/asset-generation/ASSET_GENERATION_LOOKUP_ARCHITECTURE_AUDIT.md`; reconcile with live code before relying on it.
- `Lookup::StarSystemLookupService` loads curated and generated star-system data and has a Ruby seed fallback. Inspect its contract and reuse it where suitable.
- `CatalogService` aggregates blueprint and operational-data entries and can resolve related definition paths. Determine whether its output or the domain lookup services are the right source for each consumer need; do not duplicate loaders.
- `GalaxyGame::Paths` centralizes data paths. Existing lookup/cache behavior varies by service and must not be exposed as API behavior.
- `galaxy_game/config/routes.rb` currently includes an `/api/assets/*path` route and non-versioned solar-system/celestial-body resource routes. Inspect their controllers and response formats before adding overlapping endpoints.
- The separate UI's `MockAiManagerApi` is a fixture provider, not an authoritative source. Its draft consumer contract and view requirements are described in `projects/galaxy-game-ui/tasks/drafts/2026-12-10-HIGH-INTEGRATION-AI-MANAGER-LIVE-STATUS-AND-OPERATIONS-FEED.md`.

## Required work

1. Inspect the existing routes, controllers, serializers/responders, authentication/authorization, and targeted tests. Identify any suitable read endpoints already present before adding routes.
2. Trace the authoritative sources for each of the four UI surfaces. Reuse existing lookup/domain services for static definitions (systems, bodies, blueprints, operational unit/craft definitions); use persisted/runtime state for current status, task/mission progress, decisions, and operational outcomes.
3. Define a stable, documented read contract for the four surfaces:
   - Landing status: current universe/system summary and concise recent activity, with freshness/availability metadata.
   - AI Manager overview: current operating context, active objectives/conditions, task/mission state counts, and recent recorded decisions/events where the underlying records exist.
   - Decision log: chronological recorded decisions, rationale and authority/source where available, related mission/task/operation references, and actual outcome when known.
   - Operational event log: chronological event history with stable event identity, occurrence/recording time as supported, event type, scope, related system/location/settlement, actor/unit when known, related operation/mission/task/asset references when known, and truthful status/outcome.
4. Keep the landing status feed and Admin event log as two views over the appropriate authoritative data—not separate competing event stores. The Admin log must support full history through bounded pagination/cursor or equivalent continuation; the landing page may request a bounded recent summary.
5. Inspect the current infrastructure and choose a practical update mechanism for the Admin event log. A polling/refresh contract is acceptable if that is what the application supports; use push/streaming only if the existing stack supports it and it is justified. Document actual refresh semantics. Do not label the feed real-time unless the implemented mechanism and observed latency justify that claim.
6. Preserve distinct data scopes: universe-wide information, NPC/organization operations, and player-owned/private information. Apply existing authorization conventions; do not attach universe state to the logged-in player or expose private player data through the public status feed.
7. Distinguish decisions/commands/enqueued jobs from work that actually started, completed, failed, became blocked, or was verified. Never report a successful operation merely because a request was accepted.
8. The production AI Manager runtime is not yet confirmed as integrated into the simulation tick. Do not fabricate manager decisions or activity to fill the UI. Expose only real records; represent unavailable/not-yet-produced information explicitly and document the missing producer/dependency. Do not pull full AI Manager runtime integration into this task.
9. Update the canonical GalaxyGame wiki page(s) with the verified contract, data provenance, routes, scopes/authorization, update semantics, and known gaps. Keep this task as the work order rather than duplicating the architecture document.
10. Add focused request/service tests for response shape, authoritative source mapping, chronological ordering and pagination, scope isolation, authorization, freshness/availability, and the distinction between requested and completed outcomes. Validate representative responses against real persisted/source records.

## Boundaries

- Do not modify `missions_v2`, blueprint JSON, operational-data JSON, or mission files. Their current owners/workstreams remain separate.
- Do not rebuild lookup services or duplicate JSON directory scanning. Make only narrowly required corrections if a proven defect blocks the API contract; record unrelated issues for later.
- Do not create a parallel generic event/logging subsystem if existing authoritative event, decision, activity, audit, job, or status records can support the requirement.
- Do not implement the full AI Manager runtime, mission execution engine, NPC workforce scheduler, or economy changes here.
- No UI repository edits in this backend task.
- Do not expose raw filesystem paths, arbitrary file reads, internal cache structures, or unrestricted catalog dumps.
- Stop for owner review if a new player-data permission policy or an unavailable event producer is required.

## Dependencies and related work

- The UI consumer draft is the paired downstream work item; it remains separate and should not be dispatched until the backend contract and real data availability are understood.
- Reconcile the AI Manager runtime investigation and current project status before claiming that Manager-generated decisions/events exist.
- Existing lookup services and `CatalogService` are foundations to reuse, not work items to rebuild.

## Acceptance criteria

- [ ] The four prototype surfaces have one documented, stable backend read contract.
- [ ] Landing-page status is backed by authoritative current data and exposes freshness/availability.
- [ ] Admin overview and decision log use actual persisted/runtime records; absent producers are explicit rather than mocked.
- [ ] Admin operational history is chronological, paginated/bounded, and traceable to authoritative source records.
- [ ] Refresh/streaming behavior is implemented and documented truthfully.
- [ ] Universe, NPC/organization, and player-owned scopes are separated and authorized.
- [ ] Existing lookup/domain services are reused for static definitions; no duplicate data-loading layer is introduced.
- [ ] Requested, queued, executing, completed, failed, blocked, and verified states are not conflated.
- [ ] Focused tests exercise actual response paths and access boundaries.
- [ ] Canonical wiki documentation distinguishes implemented behavior from missing producers and future work.

## Draft review notes

This is a draft for independent review and human review only. It is not approved for promotion or dispatch. No implementation, UI changes, or task dispatch are authorized by this draft.

Review should pay particular attention to:
- Whether the four surfaces match the existing prototype and the UI consumer draft.
- Whether current GalaxyGame records can truthfully populate each field.
- Whether the event log can be populated before the AI Manager runtime is integrated.
- Whether the proposed API scope is minimal and avoids overlap with existing solar-system/celestial-body endpoints.
- Whether the chosen refresh semantics are feasible in the existing Rails deployment.

## Human draft review checklist

- [ ] Acceptance criteria are clear and measurable.
- [ ] Scope is bounded and does not overlap active work.
- [ ] Dependencies and existing runtime status are verified.
- [ ] No unsupported event fields or fabricated producer assumptions remain.
- [ ] Architecture aligns with current code and canonical wiki.
- [ ] Independent reviewer disposition is GO.

## Task readiness checklist

- [ ] Agent Dispatch Interface matches the canonical template and uses the actual draft source path.
- [ ] Step 0 and lifecycle paths are clear and actionable.
- [ ] Evidence/report requirements are proportionate.
- [ ] No unresolved task-specific placeholders remain.
- [ ] Existing routes, lookup services, and consumers are verified.
- [ ] Acceptance criteria and dependencies are measurable and accurate.
