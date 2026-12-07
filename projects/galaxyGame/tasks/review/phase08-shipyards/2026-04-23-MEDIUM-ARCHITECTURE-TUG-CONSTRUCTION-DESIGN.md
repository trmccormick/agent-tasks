---
name: "Tug Construction System Design — Superseded"
priority: MEDIUM
phase: phase10+
created: 2026-06-21
status: superseded
type: architecture
---

# SUPERSEDED: Tug Construction System Design

**Disposition:** This task is retained for historical reference only. It is not active backlog, must not be promoted or dispatched, and must not be used as the implementation specification.

**Superseded by:** `projects/galaxyGame/tasks/drafts/l1-large-craft-construction/README.md` and its three task files, especially `03-reusable-mission-task-pattern-and-examples.md`.

## Why it was superseded

The project direction is now to use one generic, data-driven large-craft construction workflow. A build request supplies:

- the craft's physical blueprint reference;
- its separate operational-data reference;
- the selected capable construction facility/location; and
- legitimate mission-specific constraints only.

The tug is the first example of that generic workflow, not a reason to build a tug-specific construction engine or mission-task sequence. The cycler is the second data-driven example using the same workflow.

## Historical material retained as evidence

The original task proposed a tug-specific three-phase construction mission, developer-supplied material quantities and construction duration, hardcoded shipyard bay/robotic-arm assumptions, a tug-only service implementation, and unblocking old pending integration specs. These are historical proposals, not approved requirements.

The old references to `Construction::OrbitalShipyardService` and `galaxy_game/spec/integration/tug_construction_integration_spec.rb` may be useful during the generic contract/code audit. Recheck the current code and tests before relying on them.

## Required handling

- Do not implement the old task's bespoke service recipe, blueprint values, facility counts, three-phase mission, adaptive parameters, or factory-trait proposal.
- Do not assume its old tug capability or deployment narrative is authoritative. Use current active wiki and verified code/data.
- Route any still-valid construction gaps through the generic construction package.
- Keep tug-specific operational/deployment work in the tug mission plan; only construction mechanics are generalized.
- No GalaxyGame runtime code, blueprint, operational data, or mission JSON is changed by this disposition.
