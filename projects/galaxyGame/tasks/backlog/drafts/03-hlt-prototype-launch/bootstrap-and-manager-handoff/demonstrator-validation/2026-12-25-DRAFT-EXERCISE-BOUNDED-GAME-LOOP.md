# Exercise the Demonstrator Game Loop in Bounded Steps

**Status:** Draft — planning/review only  
**Priority:** After baseline scenario preparation; Manager runtime ownership must be understood  
**Objective:** Define a separate developer-facing Rake workflow that advances the actual simulation/game loop for a bounded interval and reports observable state.

## Scope

Inspect the production simulation clock/runtime and identify the real loop entry point. Define a Rake command that can advance a prepared scenario in explicit bounded steps or duration, using that real runtime. Report meaningful checkpoints before and after each interval, such as simulation time, Manager tick/health, queued work, task/job state, asset state, inventory deltas, and relevant communications status where those are observable.

Provide at least two exercise profiles/modes:
- a short smoke interval for quick developer feedback;
- a longer bounded interval for observing delayed work, logistics, or report/command cycles.

The modes must differ only in explicit duration/step configuration, not in fake state mutations or alternate simulation rules.

## Exclusions

- Do not make this Rake task the permanent production loop or replace the runtime scheduler.
- Do not make Manager decisions, assign work, deploy assets, or operate robots directly from Rake.
- Do not advance an unbounded or wall-clock-dependent run.
- Do not treat a successful command exit or printed counters as proof of actual behavior.

## Verification

- Focused RSpec tests cover argument validation, step/duration bounds, and failure propagation.
- A bounded smoke exercise in an isolated scenario confirms the real loop entry point is called.
- Compare persisted before/after state and report the actual simulation-time advancement.
- Confirm Manager/runtime errors stop or visibly fail the run.
- Keep accelerated behavioral assertions in separate integration tests.

## Acceptance criteria

- Command has explicit bounded inputs and a documented maximum.
- Short and longer modes use the same real loop path.
- Reports distinguish attempted ticks from successful persisted effects.
- No scripted Manager/robot shortcut occurs.
- Rake exits after the requested interval and leaves the scenario inspectable.

## Stop conditions

Stop if the real production loop owner, Manager tick lifecycle, or safe isolated scenario cannot be identified. Do not invent a replacement scheduler.
