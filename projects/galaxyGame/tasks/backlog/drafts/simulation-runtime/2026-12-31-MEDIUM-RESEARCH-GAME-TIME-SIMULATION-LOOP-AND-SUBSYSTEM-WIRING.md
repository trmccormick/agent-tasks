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

# Research game-time simulation loop and subsystem wiring

**Status:** Draft — read-only source, configuration, wiki, caller, and spec reconciliation. Not approved for promotion or dispatch.

## Objective

Determine how the current GalaxyGame application schedules and coordinates time-dependent subsystem work around the authoritative game clock, and compare that behavior with the current owner-confirmed direction. Establish which subsystem paths are active, partial, disconnected, duplicated, or unverified across Sidekiq, StarSim, AI Manager checks, and maintenance. Use the existing TerraSim runtime task for the detailed TerraSim service-entrypoint and elapsed-time contract; do not repeat that trace here.

Keep responsibilities distinct: lightweight game-time/state checks and event detection belong to the coordinated simulation path; the AI Manager evaluates what should happen; substantive independent work may then be dispatched asynchronously. Do not turn every check into a Sidekiq job or make unrelated missions mutually exclusive execution slots.

## Current source evidence

GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` (read-only):

- `GameSimulationJob` is enqueued once by `config/initializers/game_background.rb`. It returns before scheduling its next run when the game is paused or when fewer than one whole game day has accumulated; self-rescheduling occurs only after the simulation path completes.
- `GameSimulationJob` declares Sidekiq queue `:simulation`; `TerraSimJob` and `IdleTerraSimJob` declare `:low_priority`. The checked-in `config/sidekiq.yml` lists only `critical`, `default`, and `low`. Actual worker startup/queue consumption was not verified.
- Two files define the top-level `Game` class: `app/models/game.rb` and `app/services/game_service.rb`. Their `advance_by_days` methods process different subsystems and update GameState differently. The exact class resolution/call path used by the job is not established by this source read.
- The service-path `Game#advance_by_days` processes settlements, manufacturing jobs, and free crafts, then persists time. It defines `process_planets` but does not call it in the inspected advancement method. The model-path `Game#advance_by_days` calls a different set of methods and invokes `GameState#update_time!`.
- `GameState` uses a fixed integer speed setting (1–5) mapped to 300, 120, 60, 30, or 10 real seconds per game day. This is not the arbitrary Admin-configurable rate described as a proposal in the current wiki.
- `GameSimulationJob` optionally simulates one random idle body on a 10% chance per successful run. Separate `TerraSimJob` and `IdleTerraSimJob` classes exist, but their production scheduling/caller paths are not established by the inspected files.
- `config/schedule.rb` contains daily housekeeping; wormhole jobs are commented out. No TerraSim or game-loop schedule entry was found there.
- `MaintenanceMonitorService` methods inspected so far log a message and return true; they do not demonstrate an end-to-end due-check → task creation → repair execution → completion/rescheduling loop.

These are source/configuration observations, not runtime reproduction. The actual Sidekiq process command, active scheduler, Rails autoload resolution, and full set of production callers remain to be traced.

## Required investigation

1. Read `docs/wiki/README.md` first, then the current Game Time and Simulation Loop, StarSim, AI Manager, Admin Dashboard, and relevant maintenance/communications wiki pages. Extract established intent separately from DIRECTION and OPEN decisions.
2. Recheck the exact current `develop` revision. Trace `GameState`, all top-level `Game` definitions, `GameSimulationJob`, the background initializer, and every caller of game-time advancement. Establish which class/method is actually loaded and invoked in the production Rails process; do not infer from filenames alone.
3. Trace the clock calculation end to end: stored game date/time, running/paused state, speed configuration, wall-clock baseline, fractional elapsed time, manual pre-player advancement, persistence, restart behavior, and read-only time queries. Determine whether intervals can be lost, double-applied, or left unprocessed.
4. Trace worker scheduling and execution: Sidekiq server/client configuration, process commands, Docker/Procfile/deployment setup, scheduler plugin activation, queue subscriptions, retries, uniqueness/locking, and all job enqueues. Distinguish a class existing or an initializer enqueue from a verified active recurring worker.
5. Reconcile the two `Game` advancement implementations and the subsystems each processes. Identify duplicate/obsolete paths, unused methods/parameters, missing calls, and any subsystem that is advanced through more than one route.
6. Trace StarSim scheduling and its relationship to the authoritative game clock. For TerraSim, use the existing [TerraSim runtime entrypoints and elapsed-time contract](../terrasim/01-runtime-entrypoints-and-time-contract.md) as the detailed service-path owner; identify only the scheduler/cadence handoff and any cross-subsystem conflict here. Distinguish game-loop relevant planetary updates from slower environmental simulation.
7. Trace AI Manager time-dependent checks and substantive work dispatch. Identify which checks should be lightweight/event-driven versus asynchronous operations. Verify whether independent work can proceed concurrently while respecting resource/prerequisite constraints. Do not duplicate the HLT Manager handoff audit; report only the shared runtime/clock dependencies it needs.
8. Trace maintenance due checks through condition assessment, task creation, parts/resource availability, repair assignment/execution, persisted completion, and next-due scheduling. Separate stubbed/log-only helpers from actual callers and working paths.
9. Inspect focused specs and integration coverage for clock progression, fractional time, pause/resume, rate changes, worker scheduling, TerraSim persistence, Manager tick ownership, maintenance, and duplicate advancement. State exactly what is covered; do not run tests.
10. Compare current behavior with the wiki's pre-Snap/Admin and post-Snap/shared-universe regimes. Do not select a numeric rate, tick interval, offline-progression policy, concurrency design, or Admin permission model where the wiki leaves it OPEN.
11. Recommend the smallest follow-up boundaries and dependencies. Do not implement or create additional tasks.

## Scope and exclusions

- Read-only source, configuration, wiki, caller, and spec inspection.
- Do not run RSpec, Rake, seeds, migrations, database operations, or simulation jobs.
- Do not modify application code, specs, schema, scheduler configuration, wiki, UI, or data.
- Do not select a new clock architecture, Sidekiq cadence, speed curve, or tick duration.
- Do not turn lightweight checks into background jobs without evidence and a specific need.
- Do not create a second game clock or separate Admin simulation engine.
- Do not conflate the simulation clock with wall-clock time or infer offline progression.
- Do not duplicate the separate HLT bootstrap → AI Manager handoff research; identify only its shared runtime prerequisites.
- Do not duplicate the detailed TerraSim service-entrypoint and elapsed-time trace in the existing Terrasim/01 task.

## Required report

Save a concise evidence-based report under `projects/galaxyGame/summaries/` with:

- exact branch and commit inspected;
- runtime call graph for clock advancement and Game class resolution;
- clock/baseline/fractional-time/pause/rate/persistence trace;
- Sidekiq and scheduler process/queue map;
- subsystem map for StarSim/TerraSim, AI Manager, maintenance, and communications;
- current spec coverage and gaps;
- VERIFIED / REPORTED / PROPOSED / UNRESOLVED classifications;
- smallest justified follow-up and explicit owner decisions that remain open.

## Acceptance criteria

- [ ] The actual production game-time advancement path and loaded `Game` implementation are established.
- [ ] Clock baseline, fractional interval, pause/resume, rate, persistence, and restart behavior are traced.
- [ ] Sidekiq process startup, configured queues, scheduler activation, and recurring job paths are verified or explicitly left unverified.
- [ ] StarSim/TerraSim, AI Manager, and maintenance processing are mapped without conflating their responsibilities.
- [ ] Current specs and untested integration behavior are identified precisely.
- [ ] No code, spec, schema, scheduler, wiki, UI, data, or runtime changes occur.

## Dependencies

Use the current [Game Time and Simulation Loop wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/game_time_and_simulation_loop.md) as the intent source. Coordinate with the completed AI Manager runtime-entrypoint review and the current HLT bootstrap → Manager handoff review package; do not duplicate their Manager-specific decision or mission-handoff analysis.

This draft is planning/review material only. It does not authorize promotion, dispatch, implementation, or changes to the GalaxyGame repository.
