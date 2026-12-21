# Project Genesis

Project workspace for the SimEarth-inspired planetary macro-simulation game.

## Project intent

Build a scientifically grounded planetary simulation in which global environmental systems interact over time. Preserve the existing prototype and its prior work; planning and implementation must begin with repository evidence, not assumptions or a rewrite.

Core design constraints:

- Model atmosphere, hydrosphere, geosphere, and biosphere as interacting systems.
- Preserve physical accounting: matter has an origin, transfers and transformations must be traceable, and the simulation must not create material from nothing.
- Keep orbital/spatial mechanics (StarSim) and planetary/environmental simulation (TerraSim) as clear domain boundaries.
- Prefer bounded, independently verifiable tasks over broad rewrites.
- Distinguish documented design intent, code that exists, and behavior verified by tests or runtime evidence.

## Tracking layout

- `status.md` — concise current snapshot and next action.
- `SESSION_GUIDANCE.md` — project execution and environment constraints.
- `tasks/backlog/drafts/` — unapproved task drafts only.
- `tasks/backlog/current/` — approved tasks awaiting human dispatch.
- `tasks/active/` — tasks actually dispatched and in progress.
- `tasks/completed/` — completed task records.
- `summaries/` — dated durable session and inspection records.
- `handoffs/` — agent handoffs and execution evidence.

New tasks must follow the canonical `TASK_TEMPLATE.md`, `rules/GUARDRAILS.md`, and review/promotion gates in the agent-tasks workspace. A draft is not authorization to implement.

The source project is maintained separately from this tracking workspace. Keep private source locations, repository identifiers, credentials, and detailed source-specific implementation findings out of this public tracking repository.
