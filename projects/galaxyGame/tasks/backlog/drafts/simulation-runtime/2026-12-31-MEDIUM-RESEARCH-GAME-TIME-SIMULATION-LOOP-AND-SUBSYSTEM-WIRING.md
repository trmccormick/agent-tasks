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

# Research game-time simulation loop and subsystem wiring

**Status:** Draft — read-only source, configuration, wiki, caller, and spec reconciliation. Not approved for promotion or dispatch.

## Objective

Determine how the current GalaxyGame application schedules and coordinates time-dependent subsystem work around the authoritative game clock, and compare that behavior with the current owner-confirmed direction. Establish which subsystem paths are active, partial, disconnected, duplicated, or unverified across Sidekiq, StarSim, AI Manager checks, and maintenance. Use the existing TerraSim runtime task for the detailed TerraSim service-entrypoint and elapsed-time contract; do not repeat that trace here.

Keep responsibilities distinct: lightweight game-time/state checks and event detection belong to the coordinated simulation path; the AI Manager evaluates what should happen; substantive independent work may then be dispatched asynchronously. Do not turn every check into a Sidekiq job or make unrelated missions mutually exclusive execution slots.

## Current source evidence

GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b` (read-only; focused source/config review on 2027-01-01):

- `GameSimulationJob` is initially enqueued by `galaxy_game/config/initializers/game_background.rb` after application initialization outside test/console. It returns without rescheduling when the game is paused or when elapsed time is less than one whole game day; it schedules the next run only after successful processing.
- `GameSimulationJob` declares queue `:simulation`, but `galaxy_game/config/sidekiq.yml` lists only `critical`, `default`, and `low`. The checked-in development and production Compose worker commands both run Sidekiq with that config and add no explicit `:simulation` queue argument. Deployed process arguments remain unverified.
- Two files define the same top-level `Game` constant: `galaxy_game/app/models/game.rb` and `galaxy_game/app/services/game_service.rb`. The service file is included in explicit autoload/eager-load paths but its filename convention implies `GameService` while it defines `Game`. `GameSimulationJob` calls `Game.new(game_state: ...)`; actual Rails boot/eager-load and constant resolution remain unverified. The detailed resolution and TerraSim caller trace belong to the existing TerraSim/01 task.
- The model-path `Game#advance_by_days` invokes `GameState#update_time!` and processes settlements, units, and planets. The service-path definition processes settlements, manufacturing jobs, and free crafts, persists its own elapsed-time calculation, and defines but does not call `process_planets`. The separate `GameSimulation` class advances time and calls `TerraSim::Simulator#calc_current(days_elapsed)`; the current Simulator method accepts no elapsed-time argument. Do not duplicate the detailed TerraSim entrypoint analysis owned by TerraSim/01.
- `GameState#update_time!` retains fractional elapsed days and resets `last_updated_at`. `GameController#index`, `#get_time`, and `#state` call it when running, allowing read/request paths to advance the stored clock without invoking the corresponding subsystem processing. `set_speed` changes the speed without first settling the previous-rate interval; `toggle_running!` resets the baseline on resume but not on pause; `jump_time` directly changes the stored date without coordinated subsystem processing.
- `GameState` maps integer speed values 1–5 to 300, 120, 60, 30, or 10 real seconds per game day. These are code facts, not approved balance targets.
- `config/schedule.rb` contains daily housekeeping and commented wormhole entries. `config/sidekiq_scheduler.yml` contains only the `MineGccJob` cron. The job directory includes `TerraSimJob` and `IdleTerraSimJob`; their normal production callers and detailed elapsed-time semantics are part of TerraSim/01.
- `MaintenanceMonitorService` methods inspected so far log a message and return true; they do not demonstrate an end-to-end due-check → task creation → repair execution → completion/rescheduling loop.
- Focused specs exist for `GameState`, both `Game` paths, `GameSimulation`, and `GameController`. The current `spec/jobs` listing contains no `GameSimulationJob` spec. These specs do not establish worker startup, queue consumption, class resolution, or recurring scheduling.

These are source/configuration observations, not runtime reproduction. No RSpec, Rake, application boot, worker, or simulation job was run. The exact production caller path, deployed Sidekiq arguments, autoload resolution, and runtime scheduling remain to be traced or explicitly left unverified.

## Required investigation

1. Read `docs/wiki/README.md` first, then the current Game Time and Simulation Loop, StarSim, AI Manager, Admin Dashboard, and relevant maintenance/communications wiki pages. Extract established intent separately from DIRECTION and OPEN decisions.
2. Recheck the exact current `develop` revision. Trace `GameState`, `GameSimulationJob`, the background initializer, and every caller of game-time advancement. Reuse the class-resolution and TerraSim entrypoint findings from [TerraSim runtime entrypoints and elapsed-time contract](../terrasim/01-runtime-entrypoints-and-time-contract.md); do not repeat that detailed audit. If the TerraSim task has not established actual Rails class resolution, record the dependency and leave the production advancement path unverified rather than guessing.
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
- runtime call graph for clock advancement, referencing the TerraSim/01 class-resolution finding or explicitly recording it as unresolved;
- clock/baseline/fractional-time/pause/rate/persistence trace;
- Sidekiq and scheduler process/queue map;
- subsystem map for StarSim/TerraSim, AI Manager, maintenance, and communications;
- current spec coverage and gaps;
- VERIFIED / REPORTED / PROPOSED / UNRESOLVED classifications;
- smallest justified follow-up and explicit owner decisions that remain open.

## Acceptance criteria

- [ ] The production game-time advancement path is established, or its unresolved dependency on the TerraSim/01 class-resolution finding is stated precisely.
- [ ] Clock baseline, fractional interval, pause/resume, rate, persistence, and restart behavior are traced.
- [ ] Sidekiq process startup, configured queues, scheduler activation, and recurring job paths are verified or explicitly left unverified.
- [ ] StarSim/TerraSim, AI Manager, and maintenance processing are mapped without conflating their responsibilities.
- [ ] Current specs and untested integration behavior are identified precisely.
- [ ] No code, spec, schema, scheduler, wiki, UI, data, or runtime changes occur.

## Dependencies

Use the current [Game Time and Simulation Loop wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/game_time_and_simulation_loop.md) as the intent source. Coordinate with the completed AI Manager runtime-entrypoint review and the current HLT bootstrap → Manager handoff review package; do not duplicate their Manager-specific decision or mission-handoff analysis.

This draft is planning/review material only. It does not authorize promotion, dispatch, implementation, or changes to the GalaxyGame repository.
