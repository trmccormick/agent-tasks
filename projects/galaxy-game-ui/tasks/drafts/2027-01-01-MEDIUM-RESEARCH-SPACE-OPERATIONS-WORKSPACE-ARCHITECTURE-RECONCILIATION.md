---
status: draft
resume: false
priority: MEDIUM
type: research
system_domain: PLAYER SPACE
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Reconcile the Space Operations Workspace Architecture and Interactions

## Objective

Perform a read-only architecture and interaction review of the current GalaxyGame Space UI against the established GalaxyGame design intent, the supplied EVE Dashboard JavaScript references, and the completed backend/UI contract audit. Recommend a coherent workspace direction and identify the precise revisions needed in the separate Individual Craft Tracking, Fleet Manager, and Route Planner tasks.

This is a planning/research task only. It does not authorize UI implementation, API changes, edits to the application wikis, or promotion/dispatch of any implementation task.

## Read first

- `agent-tasks/rules/GUARDRAILS.md`
- `agent-tasks/projects/galaxy-game-ui/README.md`
- `agent-tasks/projects/galaxy-game-ui/SESSION_GUIDANCE.md`
- `galaxyGame/docs/wiki/ui/02_player_view_architecture.md`
- `galaxyGame/docs/wiki/player/space_and_surface_operations.md`
- Current `galaxy-game-ui` Space, Fleet Manager, Route Planner, navigation, layout, JavaScript, and styling source.
- Existing draft/hold tasks for Individual Craft Tracking, Player Fleet Manager, Player Route Planner, and Craft Operations Interactions.
- The completed Space API/backend contract audit report and its source findings.
- The actual EVE Dashboard source modules `fleet_map.js`, `chain.js`, and `fleet_builder.js` (inspect the local `~/Documents/git/eve-dashboard` source where available; use the supplied copies as the reference if local paths differ).

## Review questions

### 1. Workspace layout and navigation

Reconcile the older fixed-layout assumptions in the UI wiki and held tasks with the current owner direction:
- Reconsider the permanent far-left global application navigation in the Space context; evaluate a focused top navigation without creating two competing left-side navigation areas.
- Evaluate whether a three-pane workspace remains useful, which panes should be persistent or contextual, and how it behaves at available screen widths.
- The centre workspace should present one selected visualization at a time with a clear view switcher; do not assume that all map visualizations should be stacked vertically.
- Keep the distinction between navigation views and operational-management screens clear.

Do not silently overwrite established wiki intent. Identify conflicts and recommend the smallest explicit wiki/task decisions needed to reconcile them.

### 2. Map and navigation responsibilities

Evaluate the current GalaxyGame renderers and the three EVE modules as separate references:
- `fleet_map.js`: fleet/craft-centred spatial navigation, marker selection, pan/zoom, route overlays, and contextual navigation.
- `chain.js`: a separate wormhole-topology workspace with independently selectable systems and connections, graph layout, and connection detail.
- `fleet_builder.js`: fleet composition and assignment interactions, adapted to spacecraft and autonomous assets rather than EVE characters.

Keep these concepts distinct:
- astronomical geography and physical system positions;
- wormhole connectivity and route topology, independent of physical distance;
- system-local spatial navigation;
- operational fleet/craft presence and movement.

Do not assume that IAU sky constellations, GalaxyGame system groupings, and wormhole topology are interchangeable. Identify which grouping/coordinate concepts the current data actually supports.

### 3. Multiple fleets and independent craft

Treat fleets and individual craft as first-class operational display subjects:
- Multiple fleets may be active simultaneously.
- A craft may operate independently or be assigned to a fleet; do not require a one-craft fleet.
- Fleet membership is an operational relationship and does not imply co-location, formation, a shared route, or travel together.
- Fleet members may be distributed across systems and local destinations while contributing to one operation.
- Fleet and craft markers should use a consistent GalaxyGame visual language, using asset/fleet names rather than character portraits. Evaluate the owner-preferred named marker with a green circular indicator and dark/background marker treatment.
- Selecting a fleet should expose its membership and the actual positions/states of its craft. Selecting a craft should expose its individual state and assigned operation/fleet where applicable.
- Do not invent a single physical fleet location when its members are distributed. Recommend how a fleet-level map representation should work in that case and identify any owner decision required.

Assess whether fleet-level and craft-level selection, detail panels, status, routes, and navigation can share components without collapsing their different meanings.

### 4. Task and data boundaries

Reconcile the architecture with the actual backend/UI audit findings:
- Main GalaxyGame owns authoritative domain state, simulation, backend/API services, and asset identity.
- galaxy-game-ui owns views, renderers, presentation, navigation, interaction, and UI adapters.
- Existing fixture-backed data must remain visibly distinct from authoritative/live state.
- Do not invent API endpoints, fields, persistence, route execution, or simulation behavior.
- Separate route authoring/reusable navigation paths from fleet operational itineraries and from individual craft tracking.
- Respect delayed communications: distinguish last-reported state, data age, planned/estimated events, command delivery, and confirmed execution where supported.
- Keep planetary Surface Operations out of spacecraft Fleet Manager scope.

Identify which current fields/services can support each proposed UI element directly, after transformation, through a future adapter, or not yet at all. Verify units and coordinate frames rather than assuming them.

## Deliverable

Produce one concise, evidence-based architecture review containing:

1. Current implementation inventory: what exists, where it lives, and what is fixture-only or unverified at runtime.
2. A recommended workspace/navigation layout and view-switching model, with alternatives only where an owner decision is genuinely needed.
3. A responsibility matrix for Galaxy View, Wormhole Network, System/Planetary views, Fleet Manager, Individual Craft Tracking, and Route Planner.
4. Fleet/craft marker, selection, grouping, distributed-membership, and detail-panel behavior.
5. A comparison of the useful EVE module patterns with the current GalaxyGame implementation; identify patterns to adapt, avoid, or defer.
6. A backend/UI data-readiness summary grounded in the completed audit, including unresolved coordinate/unit and operational-state gaps.
7. A short, specific change list for each existing held/draft task. Preserve separate task boundaries; do not merge all Space work into one implementation task.
8. A list of explicit owner decisions that cannot be settled from source or existing design intent.

For every material finding, identify the source file/wiki/task and distinguish source-verified behavior from design intent, inference, or unverified runtime behavior. Do not repeat the API audit wholesale; use its results only where they affect the UI architecture.

## Scope and safety boundaries

- Read-only inspection and written findings only. Do not edit application code, tests, fixtures, JSON, CSS, JavaScript, routes, controllers, APIs, or either application's wiki.
- Do not edit, promote, move, archive, or dispatch existing task files as part of this research.
- Do not create a new UI/API contract or select an implementation technology.
- Do not import EVE Online mechanics, character/pilot identity, security status, signature scanning, kill intelligence, or backend assumptions.
- Do not run database reset, drop, purge, seed, or migration commands. If any schema-changing command appears necessary, stop and report it.
- Do not switch branches or use `rg`.
- Do not claim browser/runtime verification unless the page was actually run and inspected. Record any runtime checks as not performed if the environment is unavailable.

## Closeout

Return the review findings and proposed task-by-task revisions to Tracy. Leave all implementation tasks in their existing locations and statuses. This research draft itself remains draft-only and is not authorization to dispatch implementation.
