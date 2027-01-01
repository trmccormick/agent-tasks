# Game Time and Simulation Runtime

**Status:** Draft planning/research workstream — not approved for promotion or dispatch.

This workstream reconciles the authoritative game clock, coordinated simulation advancement, background-worker scheduling, and subsystem processing. It is distinct from the AI Manager's decision/task-execution architecture: the simulation loop supplies consistent game-time intervals and checks; the AI Manager evaluates decisions; substantive independent work may be dispatched asynchronously.

## Current authority

- [Game Time and Simulation Loop](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/game_time_and_simulation_loop.md) — current direction, Admin/Player boundary, shared clock, and open cadence/offline/concurrency decisions.
- [StarSim architecture](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/design/starsim_and_protection_classes.md) — celestial state and position-processing intent.
- [AI Manager service architecture](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md) — decision, task, acquisition, and orchestration boundaries.

## Draft

- [Game-time simulation-loop and subsystem-wiring research](2026-12-31-MEDIUM-RESEARCH-GAME-TIME-SIMULATION-LOOP-AND-SUBSYSTEM-WIRING.md) — read-only audit of scheduler behavior, clock consumers, subsystem cadence, Sidekiq queues, AI Manager checks, maintenance, and current caller paths. The detailed TerraSim service-entrypoint and elapsed-time contract remains in the existing [TerraSim runtime task](../terrasim/01-runtime-entrypoints-and-time-contract.md).

No numeric simulation rate, tick interval, runtime architecture, or implementation is selected by this draft. It authorizes no code, spec, schema, scheduler, or UI changes.
