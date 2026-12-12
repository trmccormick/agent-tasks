# Independent Architecture Review: HLT Prototype

**Date:** 2026-12-12
**Reviewer:** Claude
**Revisions reviewed:** `agent-tasks` 159c688, `galaxyGame` 24bc606
**Type:** Review only. No application code changed, nothing committed.

## Recommendation

**Do not start integration planning yet. Run one short correction pass first.** The latest clarification rests on two wrong premises (which `Game` class runs, and whether game time can hold fractions). Its task-queue code would also lose data. These are technical fixes and need no new owner direction.

## Scope and limits

- **Missing documents.** These two were not found in the working tree or git history. Nothing was substituted for them.
  - `2026-12-12-GROK-INDEPENDENT-UNIT-DEPLOYMENT-AND-ROBOT-RUNTIME-REVIEW.md`
  - `2026-12-12-REVISED-HLT-UNIT-DEPLOYMENT-AND-ROBOT-RUNTIME-PROPOSAL.md`
- **Reading depth.** The final clarification was read in full. The corrective addendum was read in the relevant sections. The third and fourth revisions were searched and sampled, not read in full.
- **Runtime.** Rails was not booted and no specs were run. Two checks were executed: a minimal Zeitwerk 2.8.3 loader over copies of the two `Game` files, and a Ruby argument-arity check.
- Paths below are relative to `galaxy_game/`.

## 1. Confirmed findings (source-verified)

- Two `class Game` definitions exist: `app/models/game.rb` and `app/services/game_service.rb`.
- `Units::BaseUnit` disables STI, so a reload through a `BaseUnit` query does not return a `Robot`.
- `Robot#execute_current_task` has no caller in `app/` or `lib/`. It is exercised in `spec/models/units/robot_spec.rb`.
- Tasks live in `operational_data['task_queue']`. `base_units` has no `lock_version`. The latest document marked this unverified; `db/schema.rb` is in the repo and settles it.
- `scan_area` returns a hardcoded string.
- V2 `deploy_unit_from_effect` looks up cargo by `metadata->>'unit_type'`, consumes it and creates units inside a transaction. It does not itself set `mobility_type`.
- No communications message tables or light-delay code were found. The only `api` namespace route is assets.

## 2. Disagreements

| Claim | What the source shows |
|---|---|
| The service `Game` is the active one (fourth revision §3, addendum) | **The model is.** Rails autoloading maps `Game` to `app/models/game.rb`. No `require` of `game_service.rb` was found. |
| `GameState.day` is a float, so fractions persist (final §1.1) | **It is an integer** (`db/schema.rb`, `db/migrate/20250430150137_create_game_states.rb`). The source of the error is a stale comment in `game_state.rb`. |
| `@elapsed_time` preserves simulation time (final §1.3) | That is the service class. The model starts at `0.0` and never saves it. |
| All downstream methods accept fractions (final §1.2) | Not established. See 3.2. |
| Single worker is typical (final §2.1) | `config/sidekiq.yml` sets concurrency 5 (10 staging, 20 production). |
| Rake scripts not located (B-4) | `lib/tasks/luna_mission.rake` exists and already writes `unit_type` metadata. Whether it is the intended HLT script is unverified. |
| No orbital position implementation exists (fourth revision) | `OrbitalRelationship#current_orbital_position` exists but uses wall-clock `Time.current`. Mean-anomaly code also exists in `mission/transit_engine.rb` and `orbital_mechanics/transfer_calculator.rb`. Reuse for craft is unverified. |

## 3. Defects, in order of impact

### 3.1 The clock does not do what any revision assumes

In the live path, `Game#advance_by_days(days)` calls `GameState#update_time!`. That method:

- ignores `days` and adds elapsed **wall-clock** time;
- does nothing when `running` is false (the default);
- writes a float into an integer column, which truncates, then resets `last_updated_at`, discarding the remainder.

So Rake or API advancement runs processing for `days` without moving persisted time by `days`. Calls made more often than once per game day can leave the clock frozen. The proposed `advance_by_seconds` inherits all of this.

### 3.2 The canonical processing path is largely inert

- `process_units` calls `operate`, which returns unless `@unit_info` is set. It is set in `before_validation`, so a freshly loaded unit does nothing.
- `process_units` never calls `execute_current_task`. The third revision (§8, step 2.1) included that wiring; the final dependency graph G-1a to G-1d omits it. **Adding or keeping `process_units` will not run a robot task.**
- `consume_resources` on `BaseUnit` is private and takes no argument, so the `respond_to?` guard skips it.
- No `process_tick` definition was found for `Job`, `ConstructionJob` or structures. The model guards these calls, so they do nothing.
- The service version calls `structure.process_tick` unguarded and queries `Job` status `'active'`, which is not in the enum. **"Merge service methods into model" (OD-7 A) would import broken code.** Port behaviour with specs, not by copying.
- `BaseSatellite#process_tick` subtracts `power_usage` once per call, regardless of `time_skipped`. Sub-day stepping would drain the battery faster.
- Specs in `spec/integration/` already comment that `advance_by_days` does not tick material or component jobs.

### 3.3 The scheduled job will not run as configured

- `GameSimulationJob` uses queue `simulation`. `config/sidekiq.yml` lists only `critical`, `default` and `low`, and the compose files start Sidekiq with that file.
- `perform` returns before rescheduling when the game is stopped or less than one day has passed. The chain then ends.
- `config/initializers/game_background.rb` enqueues a chain from every non-test, non-console process, so duplicate chains are possible once the queue is consumed.

### 3.4 Loading `game_service.rb` is itself a fault

In the loader reproduction, eager loading raised `Zeitwerk::NameError` (expected `GameService`). `config/environments/production.rb` enables eager loading, and test does when `CI` is set. Expect a boot failure there; confirm in the real app.

### 3.5 Proposed task code (final §2 to §3)

| Problem | Effect |
|---|---|
| Option A locks `unit`, but calls `move_to` / `scan_area` on `self` | `self` saves the scan and battery change, then `unit.save!` writes its older JSON over them. **Result and battery drain are lost.** |
| No `rescue` in either option | Option A rolls back the claim and retry count, so it retries forever with no recorded error. Option B leaves the task `executing` permanently. |
| Failure branch is `queue.unshift(task)` without removing it | Duplicate entry, if the branch is ever reached. |
| Completed and exhausted tasks are removed | Contradicts §3.2, which says they stay visible. History is lost. |
| Selection is "status is `queued`" but retrying tasks are `failed` | Retries are never picked up (Option B; Option A also checks for `queued`). |
| `assign_task` takes no lock | A concurrent assignment can be overwritten. |
| Stale recovery reads `started_at` | Nothing sets it, and a JSON-stored time is a string. |

`SELECT ... FOR UPDATE` also does not block plain reads, contrary to the explanation given.

### 3.6 Light delay is converted with the wrong unit (addendum, Correction 1)

The table divides 2.56 by **real** seconds per game day. Light delay is **simulated** time: a game day is 24 simulated hours (`hours_elapsed = days * 24`), so 2.56 s is about 0.00003 days at every speed. The document's 0.0427 days would be about an hour of game time. 2.56 s is also the round trip; each one-way Earth/Luna leg is about 1.28 s. The proposed `advance_by_seconds` repeats the error.

### 3.7 Deployment may detach the settlement's location

Both the settlement and `BaseUnit` declare `has_one :location, as: :locationable`. V2 passes `location: @settlement.location` to `create!`. Under ActiveRecord `has_one` assignment, that moves the location record to the new unit, and the settlement's delegated `celestial_body` becomes nil. **Read from source, not executed. Confirm with a spec before Milestone A.**

### 3.8 Smaller items

- `discharge_battery` never raises, so a scan "succeeds" on an empty battery.
- `HeavyLander` calls `assign_task(:deploy_from_craft, location: location)` against a one-argument method, which raises `ArgumentError`. `BaseTransport#recall_units!` calls it on all units. Both matter only if those paths are used.
- V2 builds `operational_data` from blueprint physical properties. Whether unit data later supplies `mobility_type` is unverified. `Robot` validation requires it.

## 4. Recommended corrections

1. **Fix the clock first.** Persist one high-resolution simulated-time value, advance it only by the delta passed in, and derive year and day from it. The job converts real time to that delta.
2. **Choose the model `Game` explicitly** and remove or rename the service file in the same change. Port only the behaviour the prototype needs.
3. **Add an explicit task dispatch step.** Load the unit as `Units::Robot`, lock and execute on that same instance, give each task an ID, keep finished tasks in a history, and record failures outside the rolled-back work. This may need less than moving robot behaviour into `BaseUnit`, but the persistence requirement (AD-3) must still be tested.
4. **Spec the V2 deployment** for location retention, cargo consumption, `mobility_type` and behaviour after reload.
5. **Fix the queue and rescheduling** before relying on the job. Milestone A can call the canonical method directly if that is stated.
6. **Restate delay** as one-way simulated seconds.
7. **Restore orbital position** to the dependency graph. AD-8 requires it and the final graph drops it.

## 5. Can independent development begin?

**Yes, in a narrow set:**

- the deployment spec (3.7);
- the clock design and its specs;
- a task lifecycle spec against `Units::Robot`;
- blueprint and unit JSON inspection;
- communications model design, on paper.

API serialization should wait for the task and time shapes. "Robot behaviour changes on BaseUnit" should wait for correction 3.

## 6. Milestone A

**The boundary is right; the definition is not yet sufficient to implement end to end.** Add these acceptance checks:

- persisted simulation time moves by exactly the requested amount;
- the task runs because the canonical path dispatched it, not because a test called the robot;
- the settlement still has its location after deployment;
- the scan result is labelled a stub.

Sub-day advancement is **not** a Milestone A prerequisite, although the final §5.1 still lists it (P1) while §5.2 says A does not need it. A correct whole-day clock **is** required.

Settling the clock and `Game` choice is needed for robot integration. Porting every service method is not.

## 7. Milestone B

**The boundary is right; it is not sufficiently defined.** Still needed: one-way delay and time units, how link availability is decided, report and command contents, the AI Manager's minimum decision rule, and idempotency for each hop. The existing AI Manager services and the Earth/Luna responsibility split were not inspected in this review.

## 8. Blockers and decisions

**Technical blockers:** the clock (3.1), task dispatch (3.2), and, if confirmed, location re-parenting (3.7). Milestone B also needs sub-day time and orbital position.

**Already established** (from the review brief and the fourth revision §1, which records AD-1 to AD-10 as approved; approval itself was not independently checked):

- model `Game` is canonical, with required responsibilities consolidated (AD-1, AD-2), so OD-7 should not be reopened;
- V2 inventory deployment (AD-4);
- `unit_type` with documented temporary compatibility (AD-5), which largely settles OD-6;
- scan first (AD-6), which settles OD-4;
- persistent delayed communications and dynamic orbital position (AD-7, AD-8);
- two milestones, with a seeded satellite for A, which covers OD-1 to OD-3.

**Implementation team choices:** time representation, locking and retry design, dispatch mechanism, API serialization, blueprint inspection (OD-8), and EscalationService sequencing (OD-5) unless the owner wants it in scope.

**Possible owner question:** must Milestone A show a moving satellite, or only seeded identity and initial conditions? The brief implies the latter, which would place dynamic position in B.

**Must wait for integration:** end-to-end robot execution, robot and task API, report generation, the transmission path and the AI Manager loop.

## Source files inspected

Some in full, others by targeted search or excerpt.

- `app/models/`: `game.rb`, `game_state.rb`, `units/base_unit.rb`, `units/robot.rb`, `concerns/battery_management.rb`, `orbital_relationship.rb`, `job.rb`, `construction_job.rb`, `settlement/base_settlement.rb`, `location/celestial_location.rb`, `craft/base_craft.rb`, `craft/satellite/base_satellite.rb`, `craft/transport/base_transport.rb`, `craft/transport/heavy_lander.rb`
- `app/services/`: `game_service.rb`, `planet_update_service.rb`, `ai_manager/task_execution_engine.rb`, `ai_manager/task_execution_engine_v2.rb`
- `app/jobs/game_simulation_job.rb`, `app/controllers/game_controller.rb`
- `config/`: `application.rb`, `routes.rb`, `sidekiq.yml`, `initializers/{zeitwerk,game_background,sidekiq}.rb`, `environments/*.rb`
- `db/schema.rb`, the game state migration, `lib/tasks/luna_mission.rake`, the game specs, and the root `docker-compose*.yml` files
