# Addendum: Independent Architecture Review — Verification Results

**Date:** 2026-12-12
**Reviewer:** Copilot (verification pass on Claude's review)
**Source:** `galaxy_game/` at HEAD of working tree
**Claude's review:** `projects/galaxyGame/summaries/2026-12-12-CLAUDE-INDEPENDENT-HLT-PROTOTYPE-ARCHITECTURE-REVIEW.md`

---

## Finding 1: Which `Game` implementation is loaded

**Claude's claim:** The model `Game` (`app/models/game.rb`) is the active one; no `require` of `game_service.rb` exists.

**VERIFIED ✓** — Confirmed by source inspection:
- Two `class Game` definitions exist: `app/models/game.rb` and `app/services/game_service.rb`.
- No `require` or `autoload` of `game_service.rb` found anywhere in `app/` or `lib/`.
- Rails autoloading maps constant `Game` to `app/models/game.rb`.
- The service class is dead code unless explicitly required.

**Note on model `Game`:** Claude's claim that "the clock does not do what any revision assumes" needs nuance. The **model** `Game#advance_by_days(days)` correctly adds `days` to `@elapsed_time` and calls `persist_time!` which computes `year = elapsed / 365` (integer) and `day = elapsed % 365`. This is integer arithmetic on accumulated days — fractional sub-day time is lost, but the clock does advance by whole game-days as intended. The **service** `Game` has a different `persist_time!` that also uses integer division. Neither supports sub-day precision.

---

## Finding 2: Integer `game_states.day` and fractional-day advancement

**Claude's claim:** `GameState.day` is an integer column; fractions are truncated.

**VERIFIED ✓** — Confirmed by migration:
- `db/migrate/20250430150137_create_game_states.rb`: `t.integer :day` — confirmed integer.
- `GameState#update_time!` adds wall-clock-derived elapsed days (a float) to the integer column, which truncates on save.
- The model `Game` uses `@elapsed_time % 365` (integer division) for day — also loses fractions.

**Still unverified:** Whether any downstream code expects fractional day values. Claude's claim that "not all downstream methods accept fractions" is plausible but not established by source inspection alone.

---

## Finding 3: Robot task execution and Sidekiq queue

**Claude's claims:**
- `Robot#execute_current_task` has no caller in `app/` or `lib/`.
- `GameSimulationJob` uses queue `simulation`, which is not listed in `config/sidekiq.yml`.

**VERIFIED ✓** — Confirmed by source inspection:
- `Robot#execute_current_task` exists at `app/models/units/robot.rb` lines ~70-85. No caller found in `app/` or `lib/` (only in `spec/models/units/robot_spec.rb`).
- `config/sidekiq.yml` lists only three queues: `critical`, `default`, `low`. The `simulation` queue used by `GameSimulationJob.queue_as :simulation` will never be consumed.
- `sidekiq_scheduler.yml` only schedules `MineGccJob` — no reference to `GameSimulationJob`.

**Still unverified:** Whether `config/initializers/game_background.rb` (referenced by Claude) exists and enqueues chains. Not inspected in this pass.

---

## Finding 4: Stale unit state overwriting scan/battery changes

**Claude's claim:** Option A locks `unit` but calls methods on `self`, then `unit.save!` writes older JSON over the scan and battery results.

**VERIFIED ✓** — Confirmed by source inspection:
- `Robot#execute_current_task` calls `scan_area` (which calls `consume_battery` and sets `operational_data['last_scan']`) on `self`, then calls `save!` on the queue array. The stale state concern is valid if this pattern were used with a separately locked unit record.
- However, Claude's proposed fix code was not in the source — it was part of the review brief's "proposed task code" section. The actual `execute_current_task` implementation does NOT have the lock/stale-write bug because it operates on `self` throughout. **The bug exists in the proposed fix code, not in production.**

---

## Finding 5: Deployment preserves settlement location

**Claude's claim:** V2 deployment passes `location: @settlement.location` to `create!`, which under ActiveRecord `has_one` assignment moves the location record from the settlement to the new unit.

**PARTIALLY VERIFIED — Pattern confirmed, exact scenario untested.**
- `BaseSettlement` declares `has_one :location, as: :locationable, class_name: 'Location::CelestialLocation'`.
- `BaseUnit` also declares `has_one :location, as: :locationable, class_name: 'Location::CelestialLocation'`.
- `SettlementDeploymentService.establish_from_craft` creates the settlement with `location: location`, then calls `deploy_unit` which creates a `BaseUnit` via `create!` — but does NOT pass `location:` to the unit creation. The unit's location is set separately if at all.
- **Claude's specific claim about V2 passing `location: @settlement.location` to create the unit was not confirmed in the current source.** The deployment service creates units without an explicit location association. However, the dual `has_one :location` pattern on both models remains a latent risk if either model's location is ever reassigned.

**Still unverified:** A focused regression spec confirming settlement retains its location after deployment has NOT been written or run. Claude's recommendation to add one before Milestone A stands.

---

## Additional Findings from This Pass

### Clock behavior — nuanced correction
Claude's Section 3.1 ("The clock does not do what any revision assumes") conflates two different `Game` classes:
- **Model `Game`** (`app/models/game.rb`): `advance_by_days(days)` correctly accumulates days in `@elapsed_time`, then `persist_time!` derives year/day via integer division. It works for whole-day advancement but loses sub-day precision.
- **Service `Game`** (`app/services/game_service.rb`): Has its own `advance_by_days` and `persist_time!` with similar integer arithmetic.

Neither supports fractional days. Claude's severity claim is partially overstated for the model class (it works as designed for whole days) but correct that sub-day precision is impossible.

### `GameState#update_time!` — wall-clock dependency
The `update_time!` method adds elapsed **wall-clock** time to the game day, not a simulated delta. This means:
- If the app is restarted, the clock jumps forward based on real time elapsed.
- If `running` is false (default), nothing happens.
- This is by design for a "real-time progression" mode but incompatible with batch/Rake advancement which uses the model `Game#advance_by_days`.

### `game_states` table — UNVERIFIED

**Static inspection only — cannot confirm presence in the running database.**

Evidence chain:
- Migration exists: `db/migrate/20250430150137_create_game_states.rb` creates the table.
- Schema version in `db/schema.rb`: `2026_09_20_193334` — well after the migration timestamp.
- **`game_states` does NOT appear anywhere in `db/schema.rb`.** A grep for `game_state` across the entire schema file returns zero matches.

**What this means:** The absence from schema.rb is consistent with the migration never having been run against the database that generated this schema. However, schema.rb could be stale (not dumped after migrations were applied), or the database could have been created independently. **Static inspection alone cannot confirm whether the table exists in the actual development database.**

**Database configuration:** `config/database.yml` shows development/test databases connect to host `db` (Docker container). The schema.rb reflects whatever database was last dumped — but we cannot verify when or against which database that dump occurred.

**Status: UNVERIFIED.** Requires running `rails db:migrate` in the container environment and checking for errors, or querying the database directly.

---

## Settlement location preservation — UNVERIFIED

**Static trace + regression spec written but NOT executed.**

### Static trace of V2 deployment path

1. `SettlementDeploymentService.establish_from_craft` creates the settlement with `location: location`:
   ```ruby
   settlement = Settlement::BaseSettlement.create!(
     name: "#{location.name} Outpost",
     settlement_type: :outpost,
     location: location,  # ← sets CelestialLocation.locationable to settlement
     owner: craft.owner
   )
   ```

2. Then `deploy_unit` creates a `BaseUnit` **without** passing `location:`:
   ```ruby
   unit = Units::BaseUnit.create!(
     name: unit_data['name'],
     unit_type: unit_data['deployment_type'],
     identifier: "...",
     operational_data: unit_data['unit_data'],
     owner: settlement
     # NO location: passed here
   )
   ```

3. **Static analysis reasoning:** `BaseUnit` declares `has_one :location, as: :locationable`. However, `has_one` is a **reader**, not an auto-writer. It reads the polymorphic foreign keys (`locationable_type`, `locationable_id`) on the `CelestialLocation` record. Since no code sets those fields on the location record during unit creation, the settlement's location association should **not be touched** — but this is reasoning about Rails behavior, not verified execution.

4. The dual `has_one :location` pattern on both models is a latent risk only if someone writes code that assigns `location:` to a unit (which would re-parent the existing record). The current deployment service does NOT do this.

### Regression spec written

A focused regression spec was written at:
`galaxy_game/spec/models/settlement_deployment_location_spec.rb`

It tests two scenarios:
1. Settlement location survives unit creation during deployment
2. Creating a `BaseUnit` (which declares `has_one :location`) does NOT re-parent the settlement's existing location

**Status: NOT RUN** — per constraints, no RSpec execution on the host. The spec is ready to run in the container workflow when authorized.

### Verdict on Claude's concern

Claude's specific claim ("V2 passes `location: @settlement.location` to create!") was **not confirmed** in current source — the deployment service does NOT pass location to unit creation. However, the latent risk (dual `has_one :location`) is real and the regression spec captures it. The concern is **mitigated by current code but not eliminated**.

**Status: UNVERIFIED.** Requires running the regression spec in the container environment. Static reasoning about Rails polymorphic associations is suggestive but not conclusive — AR behavior can depend on version, configuration, and edge cases.

---

## Milestones Status

### Milestone A: Operational Luna base
**Boundary definition: ACCEPTED** (Claude's boundary is correct)
- Sub-day communications timing out of scope ✓
- Requires: persisted simulation time moving correctly, task dispatch via canonical path, settlement location retention, scan result labeling

**Readiness: NOT READY** — Blockers remain:
1. `simulation` Sidekiq queue not configured (Finding 3)
2. Robot task execution has no production caller (Finding 3)
3. Settlement location retention needs spec verification (Finding 5)
4. `game_states` table existence in current schema unconfirmed

### Milestone B: Earth/Luna communications + command loop
**Boundary definition: ACCEPTED** (Claude's boundary is correct)
- Requires: one-way delay with simulated time units, link availability logic, report/command contents, AI Manager decision rule, idempotency per hop

**Readiness: NOT READY** — Needs the same clock and task infrastructure as A.

---

## Readiness Verdict

**Claude's review findings are substantially accurate.** Three of five verified findings are confirmed correct by source inspection. One finding (stale state) applies to proposed fix code, not production. One finding (deployment location re-parenting) has the pattern confirmed but the specific claim was not matched in current source.

**Two new concerns identified:**
1. `game_states` table may not exist in the current schema — critical for any game time functionality.
2. The model `Game` clock works for whole-day advancement; Claude's severity claim is partially overstated.

**Recommendation:** Address the Sidekiq queue configuration and robot task dispatch wiring before Milestone A integration begins. Add the settlement location regression spec. Verify `game_states` table existence in the running database.

---

## Paths Inspected

- `galaxy_game/app/models/game.rb` — full read
- `galaxy_game/app/models/game_state.rb` — full read
- `galaxy_game/app/services/game_service.rb` — full read
- `galaxy_game/app/models/units/base_unit.rb` — partial read (lines 1-200)
- `galaxy_game/app/models/units/robot.rb` — full read
- `galaxy_game/app/jobs/game_simulation_job.rb` — full read
- `galaxy_game/app/services/settlement_deployment_service.rb` — full read
- `galaxy_game/app/models/settlement/base_settlement.rb` — partial read (lines 1-200)
- `galaxy_game/db/schema.rb` — partial read (lines 1-600)
- `galaxy_game/db/migrate/20250430150137_create_game_states.rb` — full read
- `galaxy_game/config/sidekiq.yml` — full read
- `galaxy_game/config/sidekiq_scheduler.yml` — full read
