---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-31
---

# Research wormhole route finding and alternative paths

**Status:** Draft — read-only source, wiki, caller, and spec reconciliation. Not approved for promotion or dispatch.

## Objective

Determine the smallest evidence-backed path to make GalaxyGame's existing inter-system wormhole route-finding service conform to the current owner-confirmed navigation intent. Preserve the existing BFS foundation where suitable. Establish whether the service can find valid bidirectional routes, return useful alternatives, and distinguish visible network connections from currently traversable connections.

This task is limited to inter-system connectivity and pathfinding. It does not implement spacecraft transit, intra-system movement, UI presentation, wormhole physics, network expansion, or AI Manager strategy.

## Current source evidence

GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` (read-only):

- `galaxy_game/app/services/wormhole_navigator.rb` defines `WormholeNavigator.find_shortest_path`. It performs breadth-first search and returns one path only.
- Its `neighbors` query filters `Wormhole.where(origin_system_id: ..., status: :stable)` and plucks `destination_system_id`.
- `galaxy_game/app/models/wormhole.rb` instead declares `solar_system_a` and `solar_system_b` associations, a `stability` enum (`unstable`, `stabilizing`, `stable`), and a `wormhole_type` enum that still includes `one_way`.
- The model's `safe_for_travel?` and `can_traverse?` methods contain additional stability, stabilizer, mass-limit, and one-way checks. The navigator does not call these methods and accepts no craft mass or traversal context.
- The canonical Player View wiki says wormholes are bidirectional, that the `one_way` enum/handling is a discrepancy rather than approved gameplay intent, and that players should be able to compare alternative paths rather than receive only a single shortest path.
- No runtime behavior or tests were executed in this planning pass. The exact current caller graph and current spec coverage have not yet been established.

These are source-level observations, not proof of a particular production failure or a settled path-ranking algorithm.

## Required investigation

1. Read `docs/wiki/README.md` first, then the current Player View Architecture and relevant wormhole/network design pages. Identify the exact owner-confirmed route-finding contract and distinguish it from older architecture notes.
2. Recheck the exact current `develop` commit before analysis. Inspect the complete `WormholeNavigator`, `Wormhole` model, schema, relevant associations/scopes, and every production/spec/Rake caller. Record the real call graph and any callers that still use legacy fields.
3. Establish the intended graph representation. Determine how each `Wormhole` row connects `solar_system_a` and `solar_system_b`, and whether both directions must be exposed by the navigation graph. Do not infer adjacency from physical map position, constellation, galaxy membership, or unrelated spatial coordinates.
4. Reconcile route visibility with traversal eligibility. Identify which states/connections should appear on the network map and which qualify for a particular route. Trace the existing stability, wormhole-type, stabilizer, mass-limit, and traversal-state rules. Do not silently remove safety or capacity constraints.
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
