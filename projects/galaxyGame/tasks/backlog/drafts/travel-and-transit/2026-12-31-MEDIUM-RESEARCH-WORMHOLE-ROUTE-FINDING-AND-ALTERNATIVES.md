---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Research wormhole route finding and alternative paths

**Status:** Draft — read-only source, wiki, caller, and spec reconciliation. Not approved for promotion or dispatch.

## Objective

Determine the smallest evidence-backed path to make GalaxyGame's existing inter-system wormhole route-finding service conform to the current owner-confirmed navigation intent. Preserve the existing BFS foundation where suitable. Establish whether the service can find valid bidirectional routes, return useful alternatives, and distinguish visible network connections from currently traversable connections.

This task is limited to inter-system connectivity and pathfinding. It does not implement spacecraft transit, intra-system movement, UI presentation, wormhole physics, network expansion, or AI Manager strategy.

## Current source evidence

GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b` (read-only; focused source/caller review on 2027-01-01):

- `WormholeNavigator#neighbors` queries `origin_system_id`, `destination_system_id`, and `status: :stable`. The current Wormhole model/schema instead expose `solar_system_a_id`, `solar_system_b_id`, `stability`, and `wormhole_type`; the queried columns do not exist.
- The navigator performs BFS and returns one shortest path. No current direct caller or dedicated `WormholeNavigator` spec was found in the inspected tracked application/spec tree. Its query does not apply `Wormhole#safe_for_travel?`, mass limits, stabilizer requirements, or one-way behavior.
- The current model's `Wormhole#safe_for_travel?` and `#can_traverse?` are physical traversal eligibility/state methods. The model has a `one_way` enum and a global `traversed` flag, while the owner-confirmed Player View intent says wormholes are bidirectional. Treat this as a code/design discrepancy, not an approved routing rule.
- The separate `AIManager::WormholeCoordinator` builds a graph from A/B endpoints, evaluates route options, and exposes alternative routes. It is called inside AI Manager `ExpansionService` methods, but the complete production invocation chain is unverified. The graph always adds both directions; route search uses a global visited set that can suppress alternatives; non-traversable edges remain in the graph with a score penalty; and `extract_route_wormholes` returns mock IDs rather than actual edge records. Cost/time estimates and conflict scheduling are fixed/prototype values.
- `Mission::TransitEngine` remains an intra-system transit component and rejects cross-system routes; this graph task does not replace or extend it.
- Current specs cover the Wormhole model and AI Manager WormholeCoordinator; no dedicated `WormholeNavigator` spec exists in the inspected spec tree. Coordinator specs use mocked wormholes and do not establish live player-route/API integration.
- The active Player View wiki records the owner-confirmed route intent: bidirectional network, BFS foundation, and multiple alternative paths. The frozen `docs/architecture/logistics/navigation/WORMHOLE_NETWORK.md` claims live pathfinding across status and mass constraints, but that claim is not supported by current navigator source.

These are source-level observations. No tests, runtime route calls, or UI/API integration were executed. The Player View wiki now records the focused source mismatch and keeps graph planning distinct from physical transit.

## Required investigation

1. Read `docs/wiki/README.md` first, then the current Player View Architecture and relevant wormhole/network design pages. Identify the exact owner-confirmed route-finding contract and distinguish it from older architecture notes.
2. Recheck the exact current `develop` commit before analysis. Inspect the complete `WormholeNavigator`, `Wormhole` model, schema, relevant associations/scopes, and every production/spec/Rake caller. Also inspect `AIManager::WormholeCoordinator` as a separate graph/alternative-route prototype and classify its callers. Record the real call graph and any callers that still use legacy fields; do not merge AI Manager planning with player navigation or physical traversal.
3. Establish the intended graph representation. Determine how each `Wormhole` row connects `solar_system_a` and `solar_system_b`, and whether both directions must be exposed by the navigation graph. Do not infer adjacency from physical map position, constellation, galaxy membership, or unrelated spatial coordinates.
4. Reconcile route visibility with traversal eligibility. Identify which states/connections should appear on the network map and which qualify for a particular route. Trace the existing stability, wormhole-type, stabilizer, mass-limit, one-way, and traversal-state rules. Preserve the owner-confirmed bidirectional player-routing intent separately from the model's current one-way physical-transit behavior. Do not silently remove safety or capacity constraints.
5. Determine whether route finding should accept craft mass or other capability inputs, and where the authoritative eligibility decision belongs. Reuse existing model/domain methods where correct; do not copy a second set of rules into the navigator.
6. Assess the existing BFS implementation and the smallest way to return multiple useful alternatives. Compare simple bounded alternatives (for example, loop-free paths with a bounded count) only as options; do not select a fixed ranking, number of alternatives, or weighted-cost policy without owner intent and source evidence.
7. Inspect existing specs and fixtures. State exactly what is covered and identify the minimum regression cases needed for model-consistent bidirectional traversal, disconnected systems, cycles, stability/eligibility, mass limits, and alternative paths. Do not run tests.
8. Check whether any current API/controller serializer or UI consumer calls this service and what path shape it expects. Keep UI presentation and API redesign out of scope; record only the compatibility constraints needed for a later bounded task.
9. Recommend the smallest follow-up and whether the current service can be repaired in place. Do not implement the recommendation or create further task files.

## Scope and exclusions

- Read-only inspection of current source, schema, wiki, callers, specs, and existing task material.
- Do not run RSpec, Rake, seeds, migrations, database operations, or mission simulations.
- Do not modify code, specs, schema, data, wiki, API, UI, or other task files.
- Do not implement a new pathfinding algorithm or replace BFS merely for sophistication.
- Do not treat physical distance or astronomical map coordinates as wormhole-network adjacency.
- Do not decide player-facing route ranking, a fixed number of alternatives, or new gameplay rules.
- Do not conflate graph pathfinding with spacecraft transit duration, trajectory, launch, arrival, or cargo execution.

## Required report

Save a concise evidence-based report under `projects/galaxyGame/summaries/` with:

- exact branch and commit inspected;
- source/schema/caller/spec matrix;
- current versus owner-intended graph and traversal contracts;
- visibility versus traversability distinction;
- verified defects, compatibility constraints, and unresolved owner decisions;
- minimum regression coverage and smallest justified follow-up.

## Acceptance criteria

- [ ] Current `WormholeNavigator`, `Wormhole` model/schema, and every relevant caller are reconciled at one exact revision.
- [ ] Bidirectional graph traversal is evaluated against current owner-confirmed intent.
- [ ] Route visibility and craft-specific traversability are distinguished.
- [ ] Alternative-path behavior is assessed without inventing ranking policy.
- [ ] Existing specs and missing regression coverage are accurately reported.
- [ ] No code, data, wiki, UI, schema, task lifecycle, or runtime changes occur.

## Dependencies

Use `docs/wiki/ui/02_player_view_architecture.md` as the current player-navigation intent source. Coordinate with `travel-and-transit/2026-12-19-HIGH-ARCHITECTURE-TRAVEL-AND-MOVEMENT-CAPABILITY-REVIEW.md` only for boundaries between inter-system graph routing and physical craft transit. Do not duplicate that task's transit, launch, arrival, or spatial-position audit.

This draft is planning/review material only. It does not authorize promotion, dispatch, implementation, or changes to the GalaxyGame repository.
