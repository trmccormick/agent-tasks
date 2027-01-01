---
status: draft
priority: medium
last_updated: 2027-01-01
type: research
system_domain: TERRA_SIM
---

# TerraSim runtime entry points and elapsed-time contract

## Purpose

Establish which simulation path is authoritative in normal operation and how elapsed game time reaches TerraSim. This is a read-only source and configuration review. Do not implement or refactor during this task.

## Read first

- `docs/wiki/technical/terrasim.md`
- `docs/wiki/technical/sphere_models_and_interactions.md`
- `docs/wiki/engineering/game_time_and_simulation_loop.md`

## Starting source observations

**Focused source recheck:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`, 2027-01-01. Static source/configuration only; no boot, worker, database, Rake, or RSpec execution.

- `TerraSim::Simulator#calc_current` accepts no elapsed-time argument. `GameSimulation#simulate_body` passes `days_elapsed`; the optional idle-body path in `GameSimulationJob` passes `1`. Both calls are incompatible with the current signature if reached. `TerraSimJob` and `IdleTerraSimJob` call it without an argument.
- `GameSimulationJob` declares queue `:simulation`; `TerraSimJob` and `IdleTerraSimJob` declare `:low_priority`. The checked-in `galaxy_game/config/sidekiq.yml` subscribes to `critical`, `default`, and `low`, so none of those declared queues appears in the configured list. The checked-in development/production Compose worker commands use that config without explicit queue overrides; deployed arguments remain unverified.
- `GameSimulationJob` is initially enqueued by `galaxy_game/config/initializers/game_background.rb`. It calls `Game.new(game_state: ...)`, and reschedules itself only after successful processing; it exits without rescheduling while paused or when less than one whole game day has accumulated.
- Both `galaxy_game/app/models/game.rb` and `galaxy_game/app/services/game_service.rb` define top-level `Game`. The service file is in explicit autoload/eager-load paths, although its filename convention implies `GameService`. The actual loaded class and successful production boot/eager-load behavior are unresolved.
- The model-path `Game#advance_by_days` invokes `GameState#update_time!` and processes settlements, units, and planets through root `PlanetUpdateService`. The service-path definition processes settlements, manufacturing jobs, and free crafts, persists its own elapsed-time calculation, and defines but does not call `process_planets`.
- The separate `GameSimulation` class advances time and calls `TerraSim::Simulator#calc_current(days_elapsed)`; the separate root `PlanetUpdateService` invokes sphere services with elapsed-time arguments and an Atmosphere–Hydrosphere interface. These are distinct paths and neither is established as the canonical production caller.
- `TerraSimJob` and `IdleTerraSimJob` exist, but normal production enqueues/callers were not established in this static review. Admin/controller, Rake/demo, spec, and direct service calls must be classified separately from production scheduling.

These are source/configuration observations, not conclusions about deployed runtime behavior. This task owns the exact `Game` class-resolution and TerraSim caller/elapsed-time trace. The broader simulation-runtime draft should reuse these findings and focus on clock/scheduler/subsystem wiring.

## Review

1. Trace the initializer, Sidekiq configuration/scheduler, job enqueueing, retries, and checked-in deployment/Compose configuration. Establish what the tracked configuration starts and keep deployed process/runtime evidence separate.
2. Resolve the two `Game` class definitions through Rails/Zeitwerk configuration and the actual application boot/eager-load path. Determine which implementation the background job loads, or stop and report the unresolved boot/class collision; do not infer from filenames alone.
3. Trace each actual caller path into TerraSim and compare its argument contract with `TerraSim::Simulator#calc_current`. Establish whether the `GameSimulation`, `GameSimulationJob`, `TerraSimJob`, `IdleTerraSimJob`, and root `PlanetUpdateService` paths are production, operator, test/demo, or uncalled.
4. Compare `TerraSim::Simulator`, `PlanetUpdateService`, and any other production caller. Record differences in sphere order, interface services, temperature updates, elapsed-time handling, and body selection.
5. Classify each path as production, Admin/operator control, test/spec, Rake/demo, or unused/uncalled in tracked source. Do not mistake direct test execution or skipped-day experiments for a production capability.
6. Identify the minimal set of owner decisions needed to choose one authoritative path. Do not choose an architecture or prescribe a scheduler in this research task.

## Deliverable

Update the TerraSim wiki with source-backed findings and add unresolved decisions to the single `projects/galaxyGame/NEEDS_REVIEW.md`. Report exact source paths and distinguish tracked-source evidence from deployment/runtime evidence. No tests need to be run unless a narrow existing test is necessary to establish a caller contract; do not change code or tests.

## Stop conditions

Stop and record the ambiguity if the production boot/configuration path cannot establish which job or class implementation is active, or if resolving the path requires an owner decision.

## Out of scope

- Changing TerraSim method signatures or simulation cadence.
- Replacing or merging `Game`, `GameSimulation`, or `PlanetUpdateService`.
- Adding a new scheduler, job, service, or simulation engine.
- Changing Admin pause/resume/time-jump controls or exposing them to players.
- Scientific calibration or process-model tuning; that belongs in a later evaluation task.
