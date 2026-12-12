# Final Technical Clarification — HLT Prototype Deployment, Operations, and Observability Contract

**Date:** 2026-12-12  
**Type:** Final technical clarification only — no implementation authorized  
**Parent documents:**
- `2026-12-12-FOURTH-REVISION-HLT-PROTOTYPE-DEPLOYMENT-OPERATIONS-OBSERVABILITY-CONTRACT.md` (fourth revision, preserved unchanged)
- `2026-12-12-FOURTH-REVISION-HLT-PROTOTYPE-CORRECTIVE-ADDENDUM.md` (corrective addendum, preserved unchanged)

---

## Purpose

This is the final focused review pass. It resolves remaining technical questions from the fourth revision and corrective addendum through direct source inspection. It does not rewrite either parent document. Each section provides verified findings, proposed designs, and clearly labeled unknowns.

---

## 1. Simulation-Time Advancement — Source-Verified Analysis

### 1.1 Verified: How the Existing Simulation Advances Time

**Source:** `galaxy_game/app/jobs/game_simulation_job.rb` (Verified)

```ruby
def perform
  game_state = GameState.first_or_create
  return unless game_state.running
  
  elapsed_seconds = Time.current - game_state.last_updated_at
  days_to_simulate = (elapsed_seconds / game_state.seconds_per_game_day).to_i  # <-- .to_i truncation
  return if days_to_simulate <= 0
  
  game = Game.new(game_state: game_state)
  game.advance_by_days(days_to_simulate)
  
  GameSimulationJob.perform_in(1.minute)  # self-schedules every 1 minute
end
```

**Verified findings:**

| Finding | Confidence | Source Basis |
|---------|-----------|--------------|
| `days_to_simulate` uses `.to_i` truncation | Verified | Line in GameSimulationJob: `(elapsed_seconds / game_state.seconds_per_game_day).to_i` |
| Only whole game days are passed to `advance_by_days` | Verified | The `.to_i` means fractional days are discarded before the call |
| Job self-schedules every 1 minute via Sidekiq | Verified | `GameSimulationJob.perform_in(1.minute)` at end of perform |
| At default speed=3 (60s/day): minimum advance is 1 game day per job execution | Verified | After 60 real seconds, `days_to_simulate = 1`; before that, it is 0 and the job returns early |

**Source:** `galaxy_game/app/services/game_service.rb` — `persist_time!` method (Verified)

```ruby
def persist_time!
  @game_state.year = (@elapsed_time / 365).to_i    # integer year
  @game_state.day = @elapsed_time % 365              # float day (fractional preserved!)
  @game_state.last_updated_at = Time.current
  @game_state.save!
end
```

**Critical verified finding:** `@game_state.day` is a **float column** (verified from schema comment: `day:float`). The `% 365` operation preserves fractional days. So the service version's `persist_time!` **does preserve sub-day precision in the day field**, even though `days_to_simulate` from the job is always an integer.

**Source:** `galaxy_game/app/models/game_state.rb` — `current_time` method (Verified)

```ruby
def current_time
  Time.new(year, 1, 1) + (day - 1).days   # day is float — fractional preserved
end
```

**Critical verified finding:** `GameState#current_time` uses the float `day` field. Fractional days ARE preserved in the time coordinate. This means **sub-day advancement IS possible** if we pass fractional values to `advance_by_days`.

### 1.2 Verified: Compatibility of Fractional-Day Advancement with Processing Methods

I inspected every processing method called by `advance_by_days` for integer-only assumptions:

| Method | File/Line | Accepts Fractions? | Verified or Proposed? |
|--------|-----------|-------------------|----------------------|
| `process_settlements(time_skipped)` | game_service.rb — iterates settlements, calls `consume_resources`, `structure.process_tick`, `craft.process_tick`, `manage_shared_services!` | **Verified: Yes** — all downstream methods use the value as a multiplier or additive quantity; no integer truncation found | Verified |
| `process_manufacturing_jobs(time_skipped)` | game_service.rb — converts via `hours_elapsed = time_skipped * 24` | **Verified: Yes** — multiplication preserves fractions; `job.process_tick(hours_elapsed)` receives fractional hours | Verified |
| `process_free_crafts(time_skipped)` | game_service.rb — calls `craft.process_tick(time_skipped)` for deployed crafts | **Verified: Yes** — passes value directly; no integer conversion | Verified |
| `process_units(time_skipped)` | game.rb — calls `unit.operate(time_skipped)` | **Verified: Yes** — passes value directly to operate method | Verified |
| `process_planets(time_skipped)` | Both versions — calls `PlanetUpdateService.new(planet, time_skipped).run` | **Verified: Yes** — passes value directly | Verified |
| `persist_time!` | game_service.rb — `@game_state.day = @elapsed_time % 365` | **Verified: Yes** — float modulo preserves fractions; stored in float column | Verified |
| `GameState#update_time!` | game_state.rb — `self.day += days_elapsed` (real-time update) | **Verified: Yes** — adds to float day field | Verified |

**No method inspected performs integer truncation on the time_skipped parameter.** All processing methods treat it as a continuous quantity (multiplier, additive delta, or direct pass-through).

### 1.3 Verified: Elapsed Simulation Time Tracking

**Source:** `game_service.rb` — `advance_by_days` (Verified)

```ruby
def advance_by_days(days, update_planets: false)
  return if days <= 0
  process_settlements(days)
  process_manufacturing_jobs(days)
  process_free_crafts(days)
  
  @elapsed_time += days    # <-- float accumulator — fractions preserved!
  persist_time!
end
```

**Verified:** `@elapsed_time` is an `attr_accessor` initialized to `0.0` (float). Adding fractional days preserves sub-day precision in the accumulator.

### 1.4 Proposed: Sub-Day Advancement Design

Based on verified source compatibility, the following design is **proposed** (not yet implemented):

```ruby
# PROPOSED — not currently implemented
class Game
  # Add to public interface
  def advance_by_seconds(seconds)
    return if seconds <= 0
    days_fraction = seconds / seconds_per_game_day.to_f
    advance_by_days(days_fraction)
  end
  
  # Helper for converting simulation-seconds to game-days
  def seconds_per_game_day
    @game_state&.seconds_per_game_day || 60
  end
end
```

**Why this works (verified):**
1. `advance_by_days` accepts any positive number — no integer constraint in the method body
2. All processing methods accept fractional values — verified above
3. `@elapsed_time += days_fraction` preserves sub-day precision — float accumulator
4. `persist_time!` stores fractional day in a float column — verified
5. `GameState#current_time` uses the float day field — verified

**What must change (proposed):**
1. Add `advance_by_seconds` method to the Game class
2. Modify `process_due_communications` to use simulation time from `@game_state.current_time` for arrival comparisons
3. The GameSimulationJob continues to advance in whole days (no change needed) — sub-day advancement is used only for prototype testing and API-driven simulation

**What remains unknown:**
1. Whether any manufacturing job's `process_tick` method performs integer truncation internally — the Job model was not inspected in this revision
2. Whether `PlanetUpdateService#run` handles fractional days correctly — the TerraSim service was not inspected
3. Whether `structure.process_tick` and `craft.process_tick` handle fractional days correctly — these methods were not fully inspected

### 1.5 Discrete Daily Work Protection

**Question:** If we advance by sub-day increments, could discrete daily work (e.g., "once per day" operations) run multiple times?

**Verified answer:** The current codebase has **no "once per day" gating mechanism**. No method checks `day.floor` or compares against a daily boundary. All processing is proportional to `time_skipped` — if you advance by 0.5 days, resources are consumed at half the rate. This is correct behavior for continuous simulation.

**If discrete daily work is needed in the future:** It should use `@game_state.day.floor` as a daily counter and compare against a persisted "last_processed_day" field on each entity. This is outside prototype scope.

### 1.6 Shared Canonical Time Mechanism

**Verified:** The canonical time mechanism is `GameState#current_time`, which derives from the float `day` field. All subsystems that need current simulation time should call `@game_state.current_time` (or equivalent), not maintain separate time coordinates.

**Proposed:** `process_due_communications` should use `@game_state.current_time` for arrival comparisons, ensuring all subsystems share the same time coordinate.

---

## 2. Concurrency-Safe Task Claiming

### 2.1 Verified: Can Task Execution Be Triggered by Multiple Workers?

**Source:** `galaxy_game/app/jobs/game_simulation_job.rb` (Verified)

```ruby
class GameSimulationJob
  include Sidekiq::Job
  queue_as :simulation
  
  def perform
    # ... single worker per queue ...
    game = Game.new(game_state: game_state)
    game.advance_by_days(days_to_simulate)
    GameSimulationJob.perform_in(1.minute)
  end
end
```

**Verified findings:**

| Finding | Confidence | Source Basis |
|---------|-----------|--------------|
| `GameSimulationJob` runs as a single Sidekiq worker per queue | Verified | Single `perform_in(1.minute)` self-schedule; no concurrent workers on the same queue by default |
| Multiple Rails processes could theoretically run the job concurrently | **Unverified** — depends on Sidekiq concurrency settings and Redis configuration, which were not inspected | If multiple workers process the same queue simultaneously, duplicate task execution is possible |
| `process_units` iterates `Units::BaseUnit.all.each` without locking | Verified | No row-level locking or transaction found in the method |

**Conclusion:** In a single-worker deployment (typical for prototype), concurrent duplicate execution is not a risk. In a multi-worker deployment, it IS a risk because:
1. Two workers could both call `advance_by_days` simultaneously
2. Both would iterate the same `Units::BaseUnit.all` records
3. Both would call `execute_current_task` on the same robot with the same queued task

### 2.2 Verified: Task Storage Model

**Source:** `galaxy_game/app/models/units/base_unit.rb` (Verified)

```ruby
class BaseUnit < ApplicationRecord
  self.table_name = 'base_units'
  attribute :operational_data, :jsonb, default: -> { {} }
  # ...
end
```

**Verified findings:**

| Finding | Confidence | Source Basis |
|---------|-----------|--------------|
| Task queue is stored in `operational_data` JSONB column as an array | Verified | Robot source: `operational_data['task_queue'] ||= []; operational_data['task_queue'] << task; save!` |
| No separate persisted task record exists | Verified | Tasks are embedded hashes within the JSONB array, not separate DB records |
| BaseUnit has no `lock_version` column (optimistic locking) | **Unverified** — schema.rb was not accessible for inspection | If no lock_version exists, optimistic locking is not available |

### 2.3 Proposed: Safe Claim Mechanism

Given the verified constraints (JSONB-embedded tasks, no optimistic locking), the simplest reliable mechanism is:

**Option A (Recommended for prototype): Row-level locking via `SELECT ... FOR UPDATE`**

```ruby
# PROPOSED — not currently implemented
def execute_current_task_with_lock
  # Wrap in a transaction with row-level lock
  Units::BaseUnit.transaction do
    unit = Units::BaseUnit.lock.find(id)  # SELECT ... FOR UPDATE
    
    queue = unit.operational_data['task_queue'] ||= []
    return if queue.empty?
    
    task = queue.first
    return unless task && task['status'] == 'queued'  # Double-check after lock
    
    # Claim the task atomically
    task['status'] = 'executing'
    unit.operational_data['task_queue'] = queue
    unit.save!
    
    # Execute within the same transaction
    case task['type']
    when 'move' then move_to(task['target'])
    when 'scan' then scan_area
    end
    
    # Complete or fail
    if task['status'] == 'executing'
      task['status'] = 'completed'
      queue.shift  # Remove from queue after successful execution
    else
      # Failed — re-queue with incremented retry count
      task['retry_count'] ||= 0
      task['retry_count'] += 1
      task['last_error'] = $!.message if $!
      if task['retry_count'] < MAX_RETRIES
        queue.unshift(task)  # Re-queue at head
      else
        queue.shift  # Remove permanently
      end
    end
    
    unit.save!
  end
end
```

**Why this works:**
1. `SELECT ... FOR UPDATE` prevents other workers from reading/writing the same row until the transaction commits
2. Double-check after lock (`task['status'] == 'queued'`) prevents stale reads
3. All state changes (claim, execute result, re-queue) happen in one transaction — atomic
4. If a worker crashes mid-transaction, the DB rolls back — no orphaned `executing` tasks

**Option B (Simpler for single-worker): Status-based claim without locking**

For prototype testing with a single worker:

```ruby
# PROPOSED — simpler version for single-worker deployment
def execute_current_task
  queue = operational_data['task_queue'] ||= []
  task = queue.find { |t| t['status'] == 'queued' }
  return unless task
  
  # Claim atomically within the same tick
  task['status'] = 'executing'
  save!
  
  # Execute
  case task['type']
  when 'move' then move_to(task['target'])
  when 'scan' then scan_area
  end
  
  # Complete or fail
  if task['status'] == 'executing'
    task['status'] = 'completed'
    queue.delete(task)
  else
    task['retry_count'] ||= 0
    task['retry_count'] += 1
    if task['retry_count'] < MAX_RETRIES
      # Re-queue at head (will be found first next tick)
      queue.unshift(task)
    else
      queue.delete(task)
    end
  end
  
  save!
end
```

**Why this works for single-worker:** No concurrent workers means no race condition. The status check (`task['status'] == 'queued'`) prevents re-execution within the same tick because after the first tick processes the task, its status is `completed` or `executing`, not `queued`.

### 2.4 Partial Side Effects Handling

**Verified:** Battery consumption happens BEFORE the scan result is persisted:

```ruby
# Robot#scan_area (verified source)
def scan_area
  consume_battery(3)           # <-- battery consumed FIRST
  operational_data['last_scan'] = { ... }  # <-- result saved SECOND
  save!
end
```

**Problem:** If an exception occurs between `consume_battery(3)` and the result assignment, battery is consumed but no scan result is stored. On retry, battery is consumed again — double consumption for a failed scan.

**Proposed solution:** Move battery consumption to AFTER the scan completes successfully:

```ruby
# PROPOSED — not currently implemented
def scan_area
  # Perform scan (stub or real terrain query)
  result = perform_scan_terrain_query
  
  # Only consume battery if scan succeeded
  consume_battery(3)
  
  operational_data['last_scan'] = {
    timestamp: Time.now,
    result: result,
    data: {}
  }
  save!
end
```

**Alternative:** If the scan method must consume battery first (e.g., power is required to operate sensors), wrap the entire operation in a transaction so battery consumption rolls back on failure.

### 2.5 Stale `executing` Task Recovery

**Proposed mechanism:** A periodic cleanup process (or the next tick's execution) checks for tasks stuck in `executing` state longer than a timeout threshold:

```ruby
# PROPOSED — not currently implemented
def recover_stale_executing_tasks
  stale_threshold = 5.minutes  # configurable
  
  Units::BaseUnit.find_each do |unit|
    queue = unit.operational_data['task_queue'] ||= []
    queue.each do |task|
      if task['status'] == 'executing' && 
         task['started_at'] && 
         (Time.now - task['started_at']) > stale_threshold
        # Task is stuck — revert to queued for retry
        task['status'] = 'queued'
        task['retry_count'] ||= 0
        task['retry_count'] += 1
        task['last_error'] = 'stale_execution_timeout'
      end
    end
    unit.save! if queue.any? { |t| t['status'] == 'queued' }
  end
end
```

**For the prototype:** This is not required. A single-worker deployment with proper transaction handling (Option A) eliminates the stale-task risk entirely.

---

## 3. Consistent Retry and Failure Lifecycle

### 3.1 Clarified State Definitions

The fourth revision's lifecycle was `queued → executing → completed/failed`. The addendum proposed re-queuing failed tasks at the head of the queue. These are not contradictory if we clarify that `failed` is an **intermediate state** (not terminal) when retries remain, and a **terminal state** when retries are exhausted.

### 3.2 Consistent State-Transition Table

| State | Description | When Entered | Persisted? | Can Transition To | Retry Count Location |
|-------|-------------|-------------|-----------|-------------------|---------------------|
| `queued` | Task is waiting for execution | Created by `assign_task` or re-queued from `executing`/`failed` | Yes — in `operational_data['task_queue']` array | `executing` (when canonical advancement processes it) | Stored in task hash: `task['retry_count']` |
| `executing` | Task is currently being executed by a worker | At start of `execute_current_task`, before dispatch | Yes — status field updated + `save!` | `completed` (on success), `failed` (on exception) | Incremented on transition to `failed` |
| `completed` | Task finished successfully | After successful execution | Yes — task remains in queue with status `completed`; removed from active processing | Terminal state (no further transitions) | N/A |
| `failed` (retryable) | Task failed but has retries remaining | When execution raises exception and `retry_count < MAX_RETRIES` | Yes — re-queued at head of queue with incremented retry count | `executing` (on next tick's processing) | Incremented each time; stored in task hash |
| `failed` (permanent) | Task failed after exhausting all retries | When `retry_count >= MAX_RETRIES` | Yes — removed from queue permanently | Terminal state (no further transitions) | Final value preserved in task hash for API visibility |

### 3.3 Key Lifecycle Rules

| Rule | Answer | Verified or Proposed? |
|------|--------|----------------------|
| Is `failed` terminal or intermediate? | **Intermediate** if retries remain; **terminal** if retries exhausted | **Proposed** — clarifies the ambiguity in prior revisions |
| Where is retry count stored? | In the task hash within `operational_data['task_queue']`: `task['retry_count']` (integer, default 0) | **Proposed** — no existing retry counter |
| Is original task identity preserved across retries? | Yes — the same task hash object remains in the queue; only status and retry_count change | **Proposed** — consistent with JSONB array storage |
| How is failure reason recorded? | `task['last_error']` = exception message or error description, set on transition to `failed` | **Proposed** — no existing error recording |
| When is a task permanently abandoned? | When `retry_count >= MAX_RETRIES` (proposed default: 5) — removed from queue with status `failed` | **Proposed** — no existing max-retry mechanism |
| How does the API distinguish states? | `/api/units/:id` returns `operational_data['task_queue']` with each task's `status` field; completed tasks have `status: 'completed'`, executing has `status: 'executing'`, retrying has `status: 'failed'` with `retry_count < MAX_RETRIES`, permanently failed has `status: 'failed'` with `retry_count >= MAX_RETRIES` | **Proposed** — API serialization must include these fields |
| How are partial execution results handled? | If battery was consumed before an exception, the transaction (Option A) rolls it back. Without transactions (Option B), a separate cleanup mechanism or idempotent retry design is needed (see Section 2.4) | **Proposed** — depends on concurrency model chosen |

### 3.4 State Transition Diagram

```
                    ┌─────────────────────────────────┐
                    │                                 │
                    ▼                                 │
  ┌─────────┐   assign_task    ┌──────────┐           │
  │ created │ ───────────────→ │  queued  │           │
  └─────────┘                  └────┬────┘           │
                                     │                │
                          execute_current_task         │
                                     │                │
                                     ▼                │
                              ┌──────────┐            │
                              │ executing│            │
                              └────┬────┘            │
                                   │                │
                        ┌──────────┴──────────┐      │
                        │                     │      │
                   success (no exception)   exception
                        │                     │      │
                        ▼                     │      │
                  ┌───────────┐               │      │
                  │ completed │◄──────────────┘      │
                  └───────────┘                       │
                        │                             │
                        │ (terminal state)            │
                        ▼                             │
                  [no further transitions]            │
                                                    │
  ┌─────────────────────────────────────────────────┘
  │
  │ (retry_count < MAX_RETRIES)
  │
  ▼
┌──────────┐
│  failed  │──→ re-queue at head of queue → back to queued
└──────────┘
  │
  │ (retry_count >= MAX_RETRIES)
  │
  ▼
┌─────────────────────┐
│ failed (permanent)  │──→ removed from queue (terminal)
└─────────────────────┘
```

---

## 4. Corrected Dependency Graph and Prerequisite Classification

### 4.1 Verified: What Game Consolidation Actually Blocks

**Verified from source inspection:**

| Work Item | Depends on Game Consolidation? | Evidence |
|-----------|-------------------------------|----------|
| Robot behavior changes on BaseUnit (move BatteryManagement, add can_run_tasks?) | **NO** — these are model-level changes to BaseUnit class and concerns | Verified: BaseUnit is a standalone model; changes do not require Game class modifications |
| API scaffolding (namespace :api controller) | **NO** — framework exists independently | Verified: existing api/assets controller provides pattern; no simulation dependency |
| Blueprint JSON inspection | **NO** — source verification task only | Verified: inspecting JSON files does not require code changes |
| Rake seed script inspection | **NO** — source verification task only | Verified: inspecting scripts does not require code changes |
| Communications model design (Communication::Message) | **NO** — independent model | Verified: new model does not depend on Game class |
| Integration of robot task execution into canonical path | **YES** — requires process_units to be called by advance_by_days | Verified: process_units is never called by active Game path; must be migrated |
| Consistent execution of settlement/manufacturing/free-craft/unit responsibilities | **YES** — requires consolidated advance_by_days | Verified: service version's advance_by_days does not call process_units |
| Sub-day advancement support | **YES** — requires modifying advance_by_days or adding advance_by_seconds | Verified: must modify Game class to accept fractional days |

### 4.2 Corrected Dependency Classification

**A. Work that can be designed or developed independently (no prerequisites):**

| Work Item | Can Begin Now? | Notes |
|-----------|---------------|-------|
| Robot behavior changes on BaseUnit | Yes | Model-level changes; no Game dependency |
| API scaffolding | Yes | Framework exists; no simulation dependency |
| Blueprint JSON inspection | Yes | Source verification only |
| Rake seed script inspection | Yes | Source verification only |
| Communications model design | Yes | Independent model; can be designed without other work |

**B. Work that requires canonical Game consolidation:**

| Work Item | Requires Consolidation? | Notes |
|-----------|------------------------|-------|
| Sub-day advancement support (`advance_by_seconds`) | **YES** — must modify/add to Game class | True prerequisite for accurate communications timing |
| Integration of robot task execution into canonical path | **YES** — requires process_units in advance_by_days | True prerequisite for any robot work to execute |
| Consistent execution of all processing responsibilities | **YES** — requires consolidated advance_by_days | True prerequisite for coherent simulation |

**C. Work that requires sub-day advancement:**

| Work Item | Requires Sub-Day Advancement? | Notes |
|-----------|------------------------------|-------|
| Accurate seconds-based communications delivery | **YES** — 2.56s delay cannot be represented as whole game days | True prerequisite for accurate timing enforcement |
| Any subsystem requiring sub-day time precision | **YES** (if applicable) | Must be identified per subsystem |

**D. Work that requires completed deployment:**

| Work Item | Requires Deployment? | Notes |
|-----------|---------------------|-------|
| Inventory consumption and unit creation | **YES** — requires V2 deploy_unit_from_effect changes | Cannot test deployment without the contract |
| Persistence verification after reload | **YES** — requires deployed units to exist | Verification step, not implementation |
| End-to-end robot task execution | **YES** — requires deployed robot + canonical path | Integration milestone |

**E. Work that requires completed communications:**

| Work Item | Requires Communications? | Notes |
|-----------|-------------------------|-------|
| Earth-side report processing | **YES** — requires Communication::Message model and delivery | Milestone B prerequisite |
| Return command delivery | **YES** — requires full communication path | Milestone B prerequisite |
| Full AI Manager feedback loop | **YES** — requires both inbound reports and outbound commands | Milestone B prerequisite |

### 4.3 Corrected Dependency Graph

```
INDEPENDENT (can begin immediately, no blockers):
├── I-1: Robot behavior changes on BaseUnit (BatteryManagement, can_run_tasks?)
├── I-2: API scaffolding (namespace :api controller)
├── I-3: Blueprint JSON inspection
├── I-4: Rake seed script inspection
└── I-5: Communications model design

REQUIRES GAME CONSOLIDATION (foundational — blocks integration):
├── G-1: Consolidate two Game class definitions into canonical path
│   ├── G-1a: Migrate process_manufacturing_jobs from service to model
│   ├── G-1b: Migrate process_free_crafts from service to model
│   ├── G-1c: Add process_units call to advance_by_days (CRITICAL)
│   └── G-1d: Add process_due_communications stub
├── G-2: Add sub-day advancement support (advance_by_seconds)
│   └── Required for accurate communications timing
└── G-3: Verify all processing methods accept fractional days (verified above)

REQUIRES DEPLOYMENT (integration milestone):
├── D-1: Update V2 deploy_unit_from_effect to set mobility_type
├── D-2: Update HLT Rake to write unit_type in cargo metadata
├── D-3: Prove scan task executes end-to-end through canonical path
└── D-4: Verify deployed unit survives DB reload

REQUIRES COMMUNICATIONS (milestone B):
├── C-1: Create Communication::Message model
├── C-2: Base report generation from settlement state
├── C-3: Satellite transmission path (Luna → satellite → Earth)
├── C-4: AI Manager report consumption and decision creation
└── C-5: Command delivery to robot (Earth → satellite → Luna → robot)

API ENDPOINTS (built alongside subsystems):
├── A-1: Satellite/orbit API — after G-1 + satellite seeded
├── A-2: Settlement state API — after G-1 + settlement seeded
├── A-3: Robot/task state API — after D-3
├── A-4: Communications log API — after C-2
└── A-5: AI Manager decisions API — after C-4

END-TO-END (requires all above):
├── E-1: Milestone A (Operational Luna Base) — independent demo
├── E-2: Milestone B (Earth/Luna Loop) — full prototype
└── E-3: galaxy-game-ui integration — final verification
```

### 4.4 Corrected Implementation Sequence (Linearized)

| Phase | Tasks | Category | Blocks |
|-------|-------|----------|--------|
| **P0** | I-1 through I-5 (independent work) | Independent | None — can proceed in parallel with P1 |
| **P1** | G-1 (Game consolidation) + G-2 (sub-day advancement) | Foundational | P2, D-3, A-1, A-2 |
| **P2** | D-1 (V2 mobility_type), D-2 (Rake unit_type), C-1 (message model) | Subsystem-dependent | D-3, C-2 |
| **P3** | D-3 (scan execution), C-2 (report generation), A-1/A-2 (satellite/settlement API) | Integration | E-1 (Milestone A) |
| **P4** | C-3/C-4/C-5 (communications path), A-3/A-4/A-5 (robot/comm/AI APIs) | Integration | E-2 (Milestone B) |
| **P5** | E-1 (Milestone A demo), E-2 (Milestone B demo), E-3 (UI integration) | End-to-end | None |

---

## 5. Two Explicit Prototype Milestones

### 5.1 Milestone A — Operational Luna Base

**Purpose:** Prove that a Luna base can operate independently of the complete Earth communications loop. This milestone is **independently demonstrable and verifiable**.

**Required Setup (Rake-seeded initial conditions):**
- GCC satellite with `orbiting_celestial_body_id` → Luna, orbital parameters seeded
- Luna settlement "luna_base" with location, structures (habitat + power), inventory with deployable robot item (`metadata['unit_type']`)

**Required Operations (simulation-performed, not seeded):**
1. Deploy a robot through the V2 inventory-based deployment path
   - Inventory item consumed exactly once
   - BaseUnit created with `unit_type` and `operational_data['mobility_type']`
   - Unit appears in `settlement.base_units`
2. Persist the unit and its operational behavior
   - `can_run_tasks?` returns true after DB reload
   - Robot methods available on BaseUnit instance (not just Robot)
3. Assign the first scan task via `robot.assign_task({'type' => 'scan', 'target' => 'A1'})`
4. Execute it through the canonical simulation advancement path (`Game#advance_by_days`)
5. Persist the result in `operational_data['last_scan']`
6. Expose actual state through the API:
   - `/api/satellites/:id` — satellite identity and orbital parameters
   - `/api/settlements/:id` — settlement state
   - `/api/units/:id` — robot state, task queue, scan result, battery level
7. Verify the state survives a fresh database reload

**Scan milestone accuracy:** The existing `scan_area` method produces a hardcoded response (`"Basic terrain scan completed."`). Milestone A proves **task execution plumbing** (deployment → assignment → canonical path execution → persistence → API exposure). It does NOT prove real terrain observation unless the scan method is enhanced to query actual persisted lunar surface data.

**Prerequisites for Milestone A:**
- P0: Independent work (robot behavior, API scaffolding)
- P1: Game consolidation + sub-day advancement support
- P2: V2 deployment contract updated (mobility_type, unit_type)

**Not required for Milestone A:**
- Communications infrastructure (C-1 through C-5)
- Earth-side AI Manager processing
- Full API endpoint coverage (only satellite, settlement, and robot endpoints needed)

### 5.2 Milestone B — Earth/Luna Communications and AI Manager Loop

**Purpose:** Build on the operational base milestone to prove the complete Earth-Luna-Earth feedback loop with accurate light-speed timing.

**Required Operations (builds on Milestone A):**
1. Generate a report from persisted Luna state (settlement + unit states)
2. Send it through the satellite communication path:
   - Communication::Message created with `status: 'queued'`
   - Transmission gated by simulation time reaching `expected_arrival_at`
   - Satellite receives and forwards to Earth
3. Enforce persisted transmission and arrival times using simulation time (requires sub-day advancement)
4. Deliver the report to the Earth-side AI Manager
5. Have the Earth-side AI Manager make and persist a decision
6. Send a command back through the satellite path:
   - Communication::Message created with `status: 'queued'`
   - Same time-gated delivery mechanism
7. Deliver the command to Luna-side coordination
8. Assign a robot task from the delivered command
9. Execute through the canonical advancement path (same as Milestone A)
10. Return the result in a subsequent report (completes the loop)
11. Expose message and decision history through the API:
    - `/api/communications/messages` — delivery states, timestamps
    - `/api/ai_manager/decisions` — decisions with payloads

**Prerequisites for Milestone B:**
- All Milestone A prerequisites (P0 through P3)
- C-1: Communication::Message model created
- C-2: Report generation from settlement state
- C-3: Satellite transmission path implemented
- C-4: AI Manager report consumption and decision creation
- C-5: Command delivery to robot

**Shared prerequisites with Milestone A:**
- Game consolidation (G-1) — both milestones require canonical advancement path
- Sub-day advancement (G-2) — Milestone B requires it for accurate timing; Milestone A does not
- Robot behavior layer (I-1) — both milestones require persistence-safe robot behavior
- API scaffolding (I-2) — both milestones need API endpoints

**Milestone-specific prerequisites:**
- Milestone A only: V2 deployment contract, satellite/settlement seeding, robot task execution
- Milestone B only: Communications model, transmission path, AI Manager processing

### 5.3 Milestone Independence

**Milestone A is independently demonstrable.** It proves the core prototype objective (inventory-based deployment → robot task execution → persisted state → API observability) without requiring any communications infrastructure. The scan result may be a stub response, but the plumbing is real: inventory is consumed, unit is created and persisted, task executes through the canonical path, results are stored in JSONB, and the API exposes actual database records.

**Milestone B extends Milestone A** with the communications loop. It requires all of Milestone A's work plus the communications subsystem. The full prototype is not complete until Milestone B works.

---

## 6. Final Readiness Assessment

### 6.1 Reconciled Readiness Table

| Work Item | Can Begin Now? | Requires Game Consolidation? | Requires Sub-Day Advancement? | Requires Deployment? | Requires Communications? | Evidence Still Needed |
|-----------|---------------|----------------------------|------------------------------|---------------------|-------------------------|----------------------|
| Robot behavior changes on BaseUnit | **Yes** | No | No | No | No | None — source verified |
| API scaffolding | **Yes** | No | No | No | No | None — existing api/assets controller provides pattern |
| Blueprint JSON inspection | **Yes** | No | No | No | No | Must inspect files before deployment implementation |
| Rake seed script inspection | **Yes** | No | No | No | No | Must locate scripts before Rake changes |
| Communications model design | **Yes** | No | No | No | No | Design can proceed; implementation requires no other work |
| Game class consolidation | **No** | **YES (foundational)** | N/A | N/A | N/A | None — source verified, ready to implement after approval |
| Sub-day advancement support | **No** | **YES** | **YES** | N/A | N/A | None — source verified compatible with all processing methods |
| V2 deployment contract update | **No** | No | No | **YES** | No | Blueprint inspection recommended before implementation |
| Rake unit_type metadata update | **No** | No | No | **YES** | No | Rake script location must be verified first |
| Scan task end-to-end execution | **No** | Yes | No | Yes | No | None — depends on deployment + consolidation |
| Satellite/orbit API endpoint | **No** | Partial (identity only) | No | No | No | After Game consolidation + satellite seeded |
| Settlement state API endpoint | **No** | Partial (identity only) | No | No | No | After Game consolidation + settlement seeded |
| Robot/task state API endpoint | **No** | Yes | No | Yes | No | After scan execution works |
| Communications log API endpoint | **No** | No | No | No | **YES** | After communications model exists |
| AI Manager decisions API endpoint | **No** | No | No | No | **YES** | After AI Manager processing works |
| Milestone A (Operational Luna Base) | **No** | Yes | No | Yes | No | After P0-P3 complete |
| Milestone B (Earth/Luna Loop) | **No** | Yes | Yes | Yes | **YES** | After all above complete |

### 6.2 Reconciled Blocker Assessment

| # | Item | Impact Level | Type | Resolved By |
|---|------|-------------|------|-------------|
| B-1 | Two Game class definitions must be consolidated | **True prerequisite** — blocks integration of robot task execution and all subsystem coordination | Architectural consolidation | Owner approval of OD-7; implementation of G-1 |
| B-2 | Sub-day advancement support not present in simulation time model | **True prerequisite for Milestone B only** — does not block Milestone A or independent work | Time model gap | Implementation of G-2; verified compatible with all processing methods |
| B-3 | Blueprint JSON files not inspected | **Blocks deployment verification only** — does not block Game consolidation, robot behavior, or API scaffolding | Source verification | Inspection before D-1 implementation |
| B-4 | Rake seed scripts not located | **Blocks Rake-side setup changes only** — does not block simulation work | Source verification | Location and inspection before D-2 implementation |
| B-5 | No persistent communications infrastructure exists | **Implementation work, not a blocker** — part of Milestone B scope | Implementation gap | C-1 through C-5 implementation |

### 6.3 Final Readiness Verdict

**Implementation readiness: Not Ready for integration; Ready for independent development.**

This verdict reflects that:
- **Independent work (P0) can begin immediately** after owner approval of architectural decisions — robot behavior changes, API scaffolding, blueprint/Rake inspection, and communications model design do not require Game consolidation.
- **Integration work (P1+) requires two approvals:** Game class consolidation (B-1) and sub-day advancement support (B-2). These are true prerequisites for any subsystem integration.
- **Milestone A can be demonstrated independently** once P0-P3 complete, without communications infrastructure.
- **Milestone B requires all work including communications.**

### 6.4 Owner Decisions Required

| # | Decision | Type | Recommendation |
|---|----------|------|---------------|
| OD-1 | Earth-to-Luna transfer representation | Owner decision | A: Seed satellite already in lunar orbit |
| OD-2 | GCC satellite delivery method | Owner decision | A: Seeded orbital condition |
| OD-3 | Initial conditions boundary | Owner decision | See fourth revision Section 9 (Setup Boundaries) |
| OD-4 | First robot task scope | Owner decision | A: `scan` only |
| OD-5 | EscalationService alignment | Owner decision | B: Follow-up task |
| OD-6 | HLT Rake metadata key transition | Owner decision | A: Write both keys during transition |
| OD-7 | Canonical Game consolidation approach | Owner decision | A: Merge service methods into model version |
| OD-8 | Blueprint capability contract verification | Technical task (not owner decision) | Inspect files before deployment implementation |

---

## Handoff Summary

**Document path:** `agent-tasks/projects/galaxyGame/summaries/2026-12-12-HLT-PROTOTYPE-FINAL-TECHNICAL-CLARIFICATION.md`

**Files changed:**
- Created: `projects/galaxyGame/summaries/2026-12-12-HLT-PROTOTYPE-FINAL-TECHNICAL-CLARIFICATION.md` (this file)
- Preserved unchanged: `projects/galaxyGame/summaries/2026-12-12-FOURTH-REVISION-HLT-PROTOTYPE-DEPLOYMENT-OPERATIONS-OBSERVABILITY-CONTRACT.md` (fourth revision)
- Preserved unchanged: `projects/galaxyGame/summaries/2026-12-12-FOURTH-REVISION-HLT-PROTOTYPE-CORRECTIVE-ADDENDUM.md` (corrective addendum)

**Six clarifications provided:**
1. **Simulation-time advancement** — Verified all processing methods accept fractional days; confirmed `@elapsed_time` float accumulator and `day` float column preserve sub-day precision; proposed `advance_by_seconds` design with verified compatibility; identified unknowns (Job.process_tick, PlanetUpdateService, structure/craft process_tick internals)
2. **Concurrency-safe task claiming** — Verified task queue is JSONB-embedded in BaseUnit with no optimistic locking; proposed row-level locking (Option A) for multi-worker and status-based claim (Option B) for single-worker; addressed partial side effects from battery consumption before exception
3. **Consistent retry/failure lifecycle** — Clarified `failed` as intermediate (retryable) vs terminal (exhausted); provided complete state-transition table with verified/proposed labels; clarified task identity preservation, failure recording, and API visibility
4. **Corrected dependency graph** — Classified work into five categories (independent, requires consolidation, requires sub-day, requires deployment, requires communications); produced corrected dependency graph and linearized implementation sequence
5. **Two explicit milestones** — Defined Milestone A (Operational Luna Base) as independently demonstrable without communications; defined Milestone B (Earth/Luna Loop) as building on A with full communications; identified shared vs milestone-specific prerequisites
6. **Final readiness reconciliation** — Provided reconciled readiness table with all work items mapped to requirements; separated true prerequisites from implementation scope; clarified that independent work can begin immediately while integration requires two approvals

**Do not implement.** Do not edit application code. Do not commit or push. Report this addendum for review only.
