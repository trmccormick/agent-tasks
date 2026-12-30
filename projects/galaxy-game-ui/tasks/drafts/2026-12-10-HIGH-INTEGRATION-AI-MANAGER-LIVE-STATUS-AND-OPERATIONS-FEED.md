---
title: "Connect AI Manager Status and Operations Activity to Live Game Data"
status: draft
priority: HIGH
type: integration
project: galaxy-game-ui
created: 2026-12-10
---

# Connect AI Manager Status and Operations Activity to Live Game Data

## Objective

Wire the existing Galaxy Game UI status and Admin AI Manager views to authoritative operational data from the main GalaxyGame application.

The landing page is the concise public-facing status summary. The Admin AI Manager workspace is the operator's detailed view into what the NPC-run industry is doing. Both must reflect the same underlying simulation and AI Manager activity; neither view may invent activity or become an authority for game state.

This task follows the cross-application architecture: GalaxyGame owns simulation state and operational behavior; its API is the data boundary for the separate UI application; UI JavaScript reads that API and renders the data. The UI must not reach into GalaxyGame's database, duplicate domain logic, or create its own authoritative copy of game state.

The operational feed itself must be built by the main GalaxyGame application, exposed through its API, and consumed by this UI. The feed/API producer and the UI consumer are separate responsibilities and may require separately tracked work in their owning repositories. This UI task does not claim that the feed or API contract already exists.

This task is about integrating and presenting API-provided capabilities, not designing a second AI Manager, a parallel event system, or a new logging subsystem.

## Owner-confirmed operating intent

The AI Manager operates NPC-controlled industry, not merely a strategy selector. Its responsibilities include building and staffing NPC operations, processing NPC units, making and executing decisions, managing settlements and their economies, handling imports/exports and logistics, operating harvesting fleets, arranging launches and returns, coordinating maintenance and repairs, and expanding operations as the simulation develops.

Luna is the immediate operational target. The UI integration should first make the Luna operating cycle observable, while preserving the same presentation and data approach for later operations such as Venus harvesting, fleet operations, and expansion.

## Existing UI to preserve and connect

Inspect and reuse the current implementation in the galaxy-game-ui repository, including at minimum:

- Landing page Galaxy Status cards and Recent AI Activity.
- Admin AI Manager Operations Overview.
- Admin AI Manager Decision Log.
- Task Workbench and its execution/activity views.
- Mission monitor, mission detail, chronological activity log, and run history.

Do not create replacement screens or duplicate logs until the existing views and navigation have been reconciled against the current code.

## Required investigation and integration

1. Inspect the current UI controllers, views, routes, JavaScript, service adapters, fixtures, and existing status/decision/activity representations. Identify which screens share data and where mock data is currently supplied.
2. Inspect the main GalaxyGame API and authoritative runtime/event sources. Identify which records represent:
   - Manager decisions and rationale;
   - NPC/unit assignments and work;
   - task and mission execution progress;
   - launches, returns, deliveries, imports, exports, and repairs;
   - operational warnings, failures, retries, and completed outcomes;
   - system/economy/expansion status summaries.
3. Treat the main GalaxyGame API as the only application boundary for live game data. Reuse verified API endpoints and contracts where available; do not assume endpoint names, response schemas, event names, or a transport mechanism. Do not read main-game database tables directly from the UI application.
4. Verify whether the main application already produces and exposes the required operational feed. The main application owns event capture, persistence/history as appropriate, and API exposure. If any of those capabilities are missing, document the exact gap and owning repository for separate backend work; do not implement a UI-side substitute or silently expand this UI task into backend implementation.
5. Define the smallest UI-facing contract from verified API responses. Keep the API contract reusable for other UI features that need game data, rather than creating a feed shape tied only to one screen.
6. Connect the landing page to concise, current status and a limited recent-activity subset returned by the API.
7. Connect the Admin AI Manager workspace to the full chronological operational activity stream and the existing detailed decision/execution views. The full stream must cover Manager decisions and resulting NPC/simulation events across operations, not only one mission's log.
8. Make the relationship between decision, requested action, execution, and authoritative outcome clear. A request or queued job must not be displayed as completed work. Include timestamps and useful links to the related system, unit/asset, task, mission, or operation when the API provides them.
9. Use the update mechanism supported by the actual API/runtime. Do not assume WebSockets, server-sent events, or polling until the current architecture is inspected. Keep UI refresh cadence separate from simulation/game-time advancement.
10. Preserve explicit loading, empty, stale, and error states. Clearly distinguish any remaining mock fixtures from live data; remove mock labels only when the data is genuinely live.

## Acceptance criteria

- Landing-page status and recent activity are sourced from the main game's authoritative API, not hardcoded fixtures.
- Admin AI Manager can inspect the full available operational activity stream across the selected operating scope, with newest/oldest navigation or appropriate bounded history behavior.
- Decision, execution, and outcome are distinguishable; pending or failed work is never presented as successful.
- Existing Overview, Decision Log, Workbench, and Mission Monitor views are reused and linked coherently rather than duplicated.
- Luna's live operating activity can be followed from a Manager decision through NPC/task execution to a verified state change or an explicit failure/block.
- The same event/data contract can represent later Venus harvesting, fleet launches/returns, deliveries, repairs, and expansion without a Venus-only or Luna-only UI implementation.
- API failures, unavailable event sources, stale data, empty history, and authorization failures are represented honestly.
- Verification uses real API responses or a controlled integration test against the main app; fixture-only screenshots do not satisfy live integration acceptance.

## Boundaries

- UI repository scope: inspect and connect the existing UI to verified main-game API contracts. JavaScript is the API consumer; GalaxyGame is the authoritative data producer.
- The main GalaxyGame application owns operational event production, persistence/history, and API exposure. Missing feed or API capabilities must be identified and assigned to main-game work, not implemented as UI-owned substitutes in this task.
- Do not implement AI Manager decision-making, NPC orchestration, mission/task effects, economy transactions, or simulation event production in this UI task.
- Do not add a parallel UI-owned event/logging backend or connect directly to main-game tables.
- Do not invent endpoint contracts or decide the main game's event architecture from the UI repository.
- Do not redesign the Admin AI Manager workspace or landing page absent a demonstrated gap in the existing views.
- Do not expand this into player-facing AI Manager work.
- Do not commit, push, or dispatch implementation without the required owner approval.

## Dependencies and coordination

- The main GalaxyGame runtime must produce authoritative Manager decisions and operational outcomes; the main application's API must expose the required data. Runtime/feed production and API exposure are backend responsibilities, separate from this UI consumer task. The current AI Manager runtime lifecycle investigation and its findings are relevant inputs; verify their latest status before implementation.
- The main GalaxyGame API contract and authorization boundary must be reviewed before wiring the UI. Apply this same API-boundary principle to other UI features that consume game data; do not create feature-specific direct database access paths.
- Coordinate cross-repository gaps through the relevant NEEDS_REVIEW registers. Keep backend event production/runtime wiring separate from UI consumption.
- Luna V2 mission/profile and blueprint work remains the current deployment work. This task must not duplicate or interrupt that work; it is a draft integration task for when the live data source is available.

## Required handoff

Report:
- existing views and components reused;
- exact authoritative API/source fields consumed;
- event/update transport and refresh behavior, with evidence;
- mock data removed or retained and why;
- unavailable source fields/endpoints recorded for the main-game owner;
- integration test evidence for a Luna decision-to-outcome sequence;
- any remaining gaps before the landing and Admin views can be called live.

## Consolidated requirements from the companion December 10 UI draft

This task is the single surviving UI consumer work order. The overlapping `2026-12-10-HIGH-FEATURE-CONSUME-GALAXYGAME-STATUS-AND-AI-MANAGER-FEED.md` has been archived as superseded; its unique constraints are preserved here.

### Data scopes and audience boundaries

Treat these data scopes separately and enforce them at the API/authorization boundary:

1. **Universe-wide/public status:** concise system/universe status, expansion summary, and a limited recent-activity subset safe for public display. Do not expose private player data or the full Admin event stream.
2. **NPC/organization operations:** Admin AI Manager overview, decision log, task workbench, mission execution, and full authorized operational event history. Show the operating context and scope explicitly.
3. **Player-specific information:** only in authenticated Player views and only when the approved API authorization contract permits it. Do not leak Player-specific records into public or Admin feeds, and do not filter universe-wide data by the current Player unless the contract requires that.

### UI provider boundary

- Inspect and preserve the existing `MockAiManagerApi` provider and its controller/spec usage. It is temporary fixture data, not a live API.
- Establish one configurable UI API-client/provider boundary only after the paired main-app API contract is verified. Keep base URL, authentication, request handling, and errors out of view templates.
- Keep fixture mode explicit and selectable for development/demo. Never silently fall back to fixtures while labeling the page as live.
- Use the same presentation contract for mock and live providers where the actual API response supports it; do not let mock-only fields silently become backend requirements.

### Cross-repository dependency

The paired main-app producer task is `projects/galaxyGame/tasks/backlog/drafts/ai-manager/2026-12-10-HIGH-FEATURE-AI-MANAGER-OPERATIONAL-EVENT-FEED-API.md`. It remains draft-only and explicitly secondary until real domain outcomes and authoritative event producers exist. The UI task cannot implement a substitute event system or manufacture decisions/activity. It remains blocked until the main app exposes the required authoritative read contract and the authentication/authorization boundary is reviewed.

The UI task owns only API consumption and presentation. Main GalaxyGame owns event production, persisted outcomes/history where appropriate, and API exposure. A source/API gap must be recorded for the main-app owner rather than patched in the UI.
