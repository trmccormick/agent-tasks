# GalaxyGame UI Prototype — Task Review and Dispatch Plan

**Status:** Planning and task review only  
**Owner:** Tracy  
**Updated:** 2026-11-21

## Purpose

This document defines how the GalaxyGame UI prototype task queue will be reviewed, ordered, approved, and dispatched. The queue is being reconciled before implementation resumes. A task's presence in `drafts/`, or a previous GO/review disposition, is not permission to dispatch it.

Tracy directs the review and retains approval of task changes and dispatch.

## Current approach

**Keep task files thin.** The wiki holds design intent, architecture, domain behavior, and detailed requirements. Task files should point to the relevant wiki pages and source locations, then state only the specific objective, bounded execution scope, dependencies, exclusions, and measurable acceptance criteria. Do not copy wiki material into tasks or turn tasks into parallel design documents. If the right wiki reference is not known, identify it during review rather than inventing a path.


1. **Review every task file individually.** Work through the existing task files with Tracy, one file at a time. Do not batch-approve, rewrite, promote, archive, or discard tasks without direction.
2. **Use the actual task file as the review unit.** Read its full contents, compare it with current prototype code, current project guidance, and relevant authoritative GalaxyGame wiki decisions. Identify stale assumptions, completed work, conflicts, dependencies, and scope problems.
3. **Reconcile before ordering.** For each file, decide with Tracy whether it should be revised, retained for later, merged into another task, or left in `hold_for_review/`. Keep one task focused on one view or one clearly bounded enabling capability.
4. **Revise the task before dispatch.** Make its objective, implementation scope, exclusions, prerequisites, acceptance criteria, and verification steps specific to the current state. A placeholder is not implementation-ready.
5. **Build the dispatch order from dependencies.** Record the agreed order here as the review progresses. Do not infer approval from priority labels or folder placement.
6. **Dispatch only one task at a time.** Wait for Tracy's explicit selection/approval before moving a task to `active/` or handing it to an implementation agent. No parallel dispatch unless Tracy explicitly changes this rule.

## Agreed review and dispatch sequence

The first coordinated implementation slice is:

1. **Landing page + system JSON reader:** `tasks/drafts/2026-11-19-HIGH-FEATURE-LANDING-PAGE-SYSTEM-OVERVIEW.md`
2. **Player Planetary data integration:** `tasks/drafts/2026-11-19-MEDIUM-FEATURE-USE-LOADED-DATA-PLAYER-PLANETARY-VIEW.md`

The landing page and its supporting Rails-side JSON reader are one task, not separate sequential tasks. The prototype wiki holds the detailed Sol fixture semantics, system-data boundaries, page layout and network-context decisions. The task is currently back in drafts pending an independent final review. Earlier document-only reviews by Perplexity and Gemini were reported as GO on a supplied three-document package; these are supporting context only and do not establish repository correctness or authorize promotion. **The next review must be performed by an agent instance other than the task creator and must be repository-aware**: inspect the actual main GalaxyGame and UI prototype repositories plus relevant authoritative wikis, verify task assumptions against current code/data, and issue GO/REVISE/STOP. The reviewer may be ChatGPT, Claude, Grok, a local Ollama model, or a currently available GitHub Copilot model, provided this session can inspect the required sources. Tracy decides whether premium Copilot models are available.

The previous Earth-only lookup task has been marked superseded and merged into the combined landing-page task. The legacy 2026-10-23 landing-page task remains in `hold_for_review/` as historical reference; it is not a separate implementation step and must not be dispatched as written.

Player Planetary remains a later, separate view task. Reassess its data dependency after the landing-page reader is implemented and the landing page has been reviewed. Do not assume the landing-page payload is automatically the correct Planetary payload.

This sequence is a planning record, not authorization to promote or dispatch. First obtain the independent repository-aware final GO, then wait for Tracy's separate explicit approval to promote. Dispatch requires a further explicit approval.

## Subsequent view-by-view review

After these three items, continue reviewing other prototype view tasks individually. Do not assume the old folder order is the final dispatch order.

For each view task, establish:
- the intended audience and purpose of that view;
- what is already implemented and what remains;
- which values come from existing game JSON lookup data;
- which values, if any, are dynamic state and therefore need temporary mock state;
- the specific visual/interaction outcome and measurable acceptance checks;
- dependencies on the lookup task or another reviewed task.

Keep the established one-view-at-a-time approach. Do not bundle multiple pages into a broad redesign task merely for convenience.

## Implementation boundaries

- The main GalaxyGame application is Rails 7; the separate UI prototype is Rails 8.1. Keep their codebases and runtime assumptions distinct.
- The prototype work is primarily UI work. Do not add models, migrations, general controllers/APIs, persistence, or simulation behavior unless Tracy explicitly approves a separately bounded requirement.
- Reuse existing game JSON definitions and lookup behavior; do not duplicate static game definitions in prototype mock data.
- Mock only dynamic state not supplied by the existing definitions.
- Treat current code as evidence of what exists, not as authority to silently change design intent. Use the authoritative GalaxyGame wiki for design decisions and record unresolved conflicts rather than guessing.
- Do not redo completed work. Verify the current page before writing acceptance criteria.
- Keep tasks small, direct, and testable. Avoid speculative future scope and generic kickoff/compliance work.

The Player Space workspace task was revised in place while remaining in `hold_for_review/`. Its previous fleet/map assumptions (single Sol map first slice, EVE fleet-map-only fallback, and wormhole map out of scope) are superseded by the current wiki direction: one selected craft, two simultaneously visible vertically stacked maps, and a right-side craft/status/route panel. Do not dispatch the separate general craft-operations-interactions draft as a substitute for this focused Player Space view task.\n\nThe Player Space individual-craft task remains separate from the Player Fleet Manager and Player Route Planner tasks. The Route Planner task adapts the EVE Chain Map as the initial route-authoring interface for saved inter-system/wormhole and in-system routes. Fleet Manager uses saved routes in operational context; Craft Tracking displays an individual craft's assigned route. All three tasks remain on hold for review and none is approved for dispatch. The Fleet Manager draft is specifically scoped to spacecraft-based Space Operations (including asteroid and atmospheric harvesting); planetary Surface Operations are a separate interface/activity model and are explicitly out of scope.

## Review record and dispatch order

Maintain this section as Tracy reviews and decides each task. Only record a disposition after it has been discussed and agreed. Record reviewer instance, model/provider if known, environment, actual access, exact branches/commits and sources inspected, and individual disposition. The task creator is not eligible to review.

| Order | Task / view | Review disposition | Dependency / dispatch condition |
|---|---|---|---|
| 1 | `tasks/drafts/2026-11-19-HIGH-FEATURE-LANDING-PAGE-SYSTEM-OVERVIEW.md` — landing page + JSON reader | **Returned to drafts; prior document-only reviews reported GO; independent repository-aware review pending** | First; reviewer instance other than creator inspects both codebases and relevant wikis; GO precedes Tracy's separate promotion approval |
| 2 | `tasks/drafts/2026-11-19-MEDIUM-FEATURE-USE-LOADED-DATA-PLAYER-PLANETARY-VIEW.md` — Planetary data integration | **Revised; dependency to reassess** | Review after the landing page is implemented and reviewed |
| Superseded | `tasks/drafts/2026-11-19-HIGH-PORT-JSON-LOOKUP-SERVICES.md` — Earth-only lookup | **Merged into order 1** | Do not dispatch independently |
| Hold | `tasks/hold_for_review/2026-10-23-CRITICAL-LANDING-PAGE-FOR-PUBLIC-ACCESS.md` — legacy landing task | **Retained as historical reference** | Do not dispatch as written |
| Hold for review | `tasks/hold_for_review/2026-11-13-MEDIUM-FEATURE-PORT-PLAYER-SPACE-WORKSPACE.md` — Player Space individual craft tracking | **Revised 2026-11-21 to match the established stacked-map, single-craft design; not approved for dispatch** | Review the revised task against the updated Player View Architecture wiki before any promotion or dispatch |
| Hold for review | `tasks/hold_for_review/2026-11-21-MEDIUM-FEATURE-ADAPT-PLAYER-FLEET-MANAGER.md` — Player Fleet Manager distributed operations | **New draft 2026-11-21; not approved for dispatch** | Review against the Fleet Manager section of the Player View Architecture wiki; keep separate from individual craft tracking |
| Hold for review | `tasks/hold_for_review/2026-11-21-MEDIUM-FEATURE-ADAPT-PLAYER-ROUTE-PLANNER.md` — Player Route Planner (Chain Map adaptation) | **New draft 2026-11-21; not approved for dispatch** | Review against the Player Route Planner section of the Player View Architecture wiki; separate from Fleet Manager and individual Craft Tracking |

For every reviewed file, record its exact path and one agreed outcome:
- **Revise in drafts** — update the existing task to reflect current decisions.
- **Keep on hold** — retain for later review; no dispatch.
- **Merge** — identify the surviving task and preserve any useful requirements without duplicate work.
- **Retire** — only when Tracy explicitly agrees it is obsolete or completed.

## Task lifecycle

- `drafts/`: working tasks being reviewed or prepared; not approved for implementation by folder location alone.
- `backlog/`: tasks promoted with human approval and queued for execution; still not dispatchable until required final reviews and Tracy's explicit dispatch approval are complete.
- `hold_for_review/`: older or unresolved tasks retained for reference; not dispatchable until brought forward and reviewed.
- `active/`: only the single task Tracy has explicitly approved for dispatch.
- `completed/`: tasks whose work and closeout have been verified.

A document-only technical review is not the final repository-aware review. Where required, inspect the actual codebases and authoritative wikis before promotion. The task creator cannot count as a reviewer. Select reviewers by actual session access and availability; model names are not fixed assignments. When dispatch is approved, follow the task template and the repository's required agent dispatch/closeout instructions. Move the selected task using the prescribed Git lifecycle, update its status, verify there is only one copy, and report the exact task and commit. Do not change task status or promote files merely because a review is complete.

## Approval rule

**Tracy controls the order and the dispatch decision.** The assistant may inspect, compare, identify dependencies, and recommend an order. It must stop for Tracy's direction before changing a task's disposition in a way that promotes, retires, or dispatches it, and before asking an implementation agent to begin work.


## Cross-repository ownership and current port reconciliation — 2026-12-30

The earlier dispatch plan predates the progressive move of frontend implementation into `galaxy-game-ui`. Apply this ownership boundary when reviewing every remaining task:

- Main `galaxyGame` owns authoritative game/domain data, simulation, backend/API services, asset identity, asset generation, and source-side asset delivery contracts.
- `galaxy-game-ui` owns frontend routes/views, JavaScript renderers, presentation, navigation, interaction behavior, and adapters consuming main-app data/assets.
- The API split is not complete. Existing UI lookup services and development JSON mounts are transitional integration mechanisms, not a production API contract. Preserve existing JavaScript behavior and use mock/API discovery to determine the data shape it expects before defining or implementing main-app APIs.

Current source snapshot: Planetary and Space routes/controllers/views/renderers exist; Planetary still supplies hardcoded mock Earth/terrain values; Space mixes a shared JSON lookup with fixture universe/catalog/craft/operation data. No Player Surface route/controller/view/renderer was found. The UI app is Rails 8.1. Recheck source before implementation.

Coordination changes made:

1. Planetary data integration remains a UI draft but no longer depends on the superseded standalone JSON lookup task. It must map current source fields and preserve separate terrain/live-state sources.
2. Surface initial port remains distinct from the later Surface manifest renderer-consumption task in the UI drafts. The main-app Surface manifest task now owns source identity, manifest/data contract, asset availability, and path/serving readiness only. UI consumption is blocked by both initial Surface port and the main-app source contract.
3. The December 12 Space live API/spatial-data review remains cross-repository and read-only. Do not turn it into a frontend-only task or invent backend fields.
4. The November 13 port records require individual reconciliation against current code and existing synthesis/completion evidence. Historical review GO, folder placement, and filename duplicates do not establish current completion or dispatch authorization.

No task is promoted or dispatched by this addendum. The UI project's updated `README.md`, `status.md`, and `tasks/drafts/README.md` are the current task index/snapshot; this document's earlier Rails 7 and initial sequencing statements are stale where they conflict with this addendum.
