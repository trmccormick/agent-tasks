# Project Genesis

Tracking workspace for a small standalone SimEarth recreation experiment.

## Project intent

Genesis began as a discussion and test application: could an agent use selected capabilities already developed in GalaxyGame to create a modern, standalone SimEarth-like experience, while correcting some of the original game's shortcomings?

Keep the scope deliberately small. The goal is to streamline and adapt existing planetary system generation, planetary simulation, and UI capabilities—not build a second GalaxyGame or a comprehensive scientific simulator.

Design constraints:

- Prefer reuse/adaptation of existing capabilities over rebuilding them.
- Use credible starting conditions for known worlds.
- Simplify planetary processes for gameplay, but make material sources, destinations, and limits understandable.
- Do not reproduce GalaxyGame's full logistics, economy, settlement, or industrial simulation.
- Distinguish design intent, implementation, test coverage, and runtime verification.
- Consider common gems only after a shared module has proven useful in both applications.

## Tracking layout

- `status.md` — concise current snapshot and next action.
- `SESSION_GUIDANCE.md` — project execution and scope constraints.
- `tasks/backlog/drafts/` — unapproved task drafts only.
- `tasks/backlog/current/` — approved tasks awaiting human dispatch.
- `tasks/active/` — tasks actually dispatched and in progress.
- `tasks/completed/` — completed task records.
- `summaries/` — dated durable session and inspection records.
- `handoffs/` — agent handoffs and execution evidence.

New tasks must follow the canonical `TASK_TEMPLATE.md`, `rules/GUARDRAILS.md`, and review/promotion gates in the agent-tasks workspace. A draft is not authorization to implement.

The source project is maintained separately. Keep private source locations, repository identifiers, credentials, and detailed source-specific implementation findings out of this public tracking workspace.