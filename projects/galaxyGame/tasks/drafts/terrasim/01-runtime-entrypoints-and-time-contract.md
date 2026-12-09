---
status: draft
priority: medium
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

The current source snapshot shows several overlapping paths:

- `TerraSim::Simulator#calc_current` currently has no elapsed-time parameter.
- `GameSimulation#simulate_body` passes `days_elapsed` to `calc_current`.
- `GameSimulationJob` is started from `config/initializers/game_background.rb`, advances a `Game`, and schedules another run after successful processing.
- `TerraSimJob` directly iterates active bodies; `IdleTerraSimJob` selects one body needing simulation. No callers for these two jobs were found in the initial tracked-source search.
- `PlanetUpdateService` independently invokes sphere services with elapsed-time arguments and an additional Atmosphere–Hydrosphere interface path.
- Both `app/models/game.rb` and `app/services/game_service.rb` define a top-level `Game` class. The job's actual loaded implementation and intended ownership need verification.
- `Game#advance_by_days` in the service definition has a `process_planets` helper, but the inspected method does not call it; its `update_planets` argument is not read.
- Admin/controller calls, Rake tasks, specs, and direct service calls are not proof of normal production scheduling.

These are investigation leads, not final conclusions about deployed behavior.

## Review

1. Trace the initializer, Sidekiq configuration/scheduler, job enqueueing, retries, and deployment configuration. Establish the normal production entry point and whether multiple paths actually run.
2. Resolve the two `Game` class definitions and determine which implementation the background job loads in the real application boot path.
3. Trace the active game-time advancement path through the game service into celestial-body processing. Confirm whether TerraSim is invoked, and with what interval.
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
