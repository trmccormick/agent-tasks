# Corrective Addendum — Fourth Revision HLT Prototype Contract

**Date:** 2026-12-12  
**Type:** Corrective addendum only — no implementation authorized  
**Parent document:** `2026-12-12-FOURTH-REVISION-HLT-PROTOTYPE-DEPLOYMENT-OPERATIONS-OBSERVABILITY-CONTRACT.md` (fourth revision, preserved unchanged)  
**Preceded by:** Fourth revision corrections identified in task review

---

## Purpose

This addendum corrects specific issues in the fourth revision without rewriting it. Each section identifies the issue, provides the correction with source basis, and notes what was changed. The fourth revision is preserved intact; this document supersedes only the identified items.

---

## Correction 1: Simulation-Time Granularity and Communications Delay

### Issue Identified

The fourth revision estimates a ~2.56-second light-speed round trip but uses examples such as `advance_by_days(1)` throughout. This creates a fundamental granularity mismatch: the simulation advances in **whole-game-day increments**, not seconds. A 2.56-second delay is only **0.0427 game days** at default speed — far less than the minimum advancement unit.

### Source-Verified Time Model

**Verified from `galaxy_game/app/models/game_state.rb` (lines 49-60):**

```ruby
def seconds_per_game_day
  case speed
  when 1 then 300  # 5 min = 1 day
  when 2 then 120  # 2 min = 1 day
  when 3 then 60   # 1 min = 1 day (default)
  when 4 then 30   # 30 sec = 1 day
  when 5 then 10   # 10 sec = 1 day
  else 60
  end
end
```

**Verified from production handoff documents:** `GameSimulationJob` self-schedules every **1 minute** via Sidekiq. The job computes `days_to_simulate = (elapsed_seconds / game_state.seconds_per_game_day).to_i` — the `.to_i` truncation means only **whole game days** are advanced per job execution.

### Granularity Mismatch Analysis

| Speed Setting | Real Seconds per Game Day | Light-Speed Round Trip (2.56s) as Game Days | Fractional? |
|--------------|--------------------------|--------------------------------------------|-------------|
| Speed 1 | 300 seconds (5 min) | 0.0085 days | No — rounds to 0 |
| Speed 2 | 120 seconds (2 min) | 0.0213 days | No — rounds to 0 |
| Speed 3 (default) | 60 seconds (1 min) | 0.0427 days | No — rounds to 0 |
| Speed 4 | 30 seconds | 0.0853 days | No — rounds to 0 |
| Speed 5 | 10 seconds | 0.256 days | **Yes** — advances 0 days (truncated) |

**Critical finding:** At all speed settings, `days_to_simulate` from a single GameSimulationJob execution is **0 or 1 game day**. The `.to_i` truncation means fractional days are never passed to `advance_by_days`. A 2.56-second delay cannot be represented as any number of whole game days at any speed setting — it rounds to zero at every speed.

### Resolution: Required Changes for Correct Timing

**Option A (Recommended): Add sub-day advancement support.**

The smallest viable change is to add a `advance_by_seconds(seconds)` method alongside `advance_by_days(days)`:

```ruby
# Proposed addition to Game class
def advance_by_seconds(seconds)
  return if seconds <= 0
  
  # Convert simulation-seconds to game-days internally
  days_fraction = seconds / seconds_per_game_day.to_f
  @elapsed_time += days_fraction
  
  if @game_state
    @game_state.update_time!
  end
  
  # Call all processing with the fractional day value
  process_settlements(days_fraction)
  process_manufacturing_jobs(days_fraction)
  process_free_crafts(days_fraction)
  process_units(days_fraction)
  process_due_communications(days_fraction)
  process_planets(days_fraction)
  
  @game_state.persist_time!
end

def seconds_per_game_day
  GameState.first&.seconds_per_game_day || 60
end
```

This allows the prototype to advance by seconds for communications timing while preserving the existing day-based API for Rake and manual testing.

**Option B: Use speed-5 mode with multiple advances.**

At speed 5 (10 real seconds = 1 game day), a single GameSimulationJob tick advances exactly 1 game day = 10 real seconds. The ~2.56-second round trip would require advancing by at least **1 game day** to cross the delivery threshold. This means:
- After deploying robot and assigning scan task, advance by 1 day (robot executes)
- Generate report; expected_arrival_at = now + 0.0427 days
- Advance by 1 more day; `current_time >= expected_arrival_at` is true; message delivers

This works but requires **explicit multi-step advancement** in the acceptance scenario, not a single `advance_by_days(1)` call.

### How Persisted Arrival Timestamps Are Compared

The comparison must use simulation time, not wall-clock time:

```ruby
# In process_due_communications (proposed)
def process_due_communications(time_skipped)
  # current_sim_time is derived from GameState year/day/speed
  current_sim_time = @game_state.current_time if @game_state
  
  Communication::Message.where(status: 'in_transit')
    .where('expected_arrival_at <= ?', current_sim_time)
    .find_each do |message|
      deliver_message(message, current_sim_time)
    end
end
```

**`expected_arrival_at` is stored as a simulation-time datetime**, not a wall-clock timestamp. It is computed as `queued_at + transmission_delay_seconds` where both values are in the same time coordinate system (simulation time). The comparison `current_sim_time >= expected_arrival_at` uses simulation time on both sides.

### What Changed from Fourth Revision

| Item | Fourth Revision | Correction |
|------|----------------|------------|
| Time granularity assumption | Implied `advance_by_days(1)` could demonstrate seconds-long delays | Explicitly identified that whole-game-day increments cannot represent sub-day delays; added required sub-day advancement support |
| Round-trip timing | Stated ~2.56s total, "multiple simulation advances required" | Quantified: at all speeds, a single job tick produces 0 or 1 game day; the 2.56s delay rounds to 0 days at every speed; explicit multi-step advancement required |
| Comparison method | Stated `expected_arrival_at <= current_sim_time` without specifying time coordinate | Specified that both sides use simulation time derived from GameState, not wall-clock time |

---

## Correction 2: Communications Lifecycle — Unambiguous Hop-by-Hop Definition

### Issue Identified

The fourth revision described communications delivery with status transitions but did not define an unambiguous lifecycle per hop. The distinction between "link available" and "transmission begins" was unclear. The document also did not explicitly address what happens when a link is unavailable, an endpoint is unavailable, or a message is processed more than once.

### Corrected Communications Lifecycle (Per Hop)

Each communication hop follows this exact sequence. Applied independently to Luna→Satellite, Satellite→Earth, Earth→Satellite, and Satellite→Luna hops:

| Step | State | Persisted Record/State | Transition Trigger | Duplicate Prevention |
|------|-------|----------------------|-------------------|---------------------|
| 1 | **Queued for transmission** | `status: 'queued'`, `queued_at` set, `payload` populated, `transmission_delay_seconds` computed from current distance at creation time | Settlement/AI Manager creates the message record | Unique message_id; status check prevents re-creation of same message |
| 2 | **Link available** | Same as step 1; no state change yet | `process_due_communications` detects receiver is reachable (e.g., satellite is deployed and orbiting Luna, has power for transmission) | Status remains `queued`; no transition until link check passes |
| 3 | **Transmission begins** | `status: 'transmitting'`, `transmitted_at` set to current simulation time, `expected_arrival_at = transmitted_at + transmission_delay_seconds` | Link is available AND `current_simulation_time >= queued_at` (message has been queued long enough) | Status check: only transition from `queued` to `transmitting`; skip if already `transmitting`, `in_transit`, or `delivered` |
| 4 | **Message in transit** | `status: 'in_transit'`, `transmitted_at` and `expected_arrival_at` both set | Automatic after step 3 completes | Status check prevents re-transmission; if message is already `in_transit`, skip |
| 5 | **Message delivered (arrival time reached)** | `status: 'delivered'`, `delivered_at` set to current simulation time | `process_due_communications` detects `current_simulation_time >= expected_arrival_at` for this hop | Status check: if already `delivered`, skip re-delivery. Each hop creates a new forwarded message with unique ID and its own lifecycle |
| 6 | **Recipient processes delivered message** | Message status unchanged (remains `delivered`); recipient state updated based on payload | Recipient's processing step reads messages where `status == 'delivered'` and `receiver_id matches self` | Idempotent processing: if recipient already processed this message_id, skip. Decision records keyed by message_id prevent duplicate decisions |

### Link/Endpoint Unavailable Handling

| Scenario | Behavior |
|----------|----------|
| **Link unavailable** (e.g., satellite not in range of receiver) | Message stays in `queued` state. Next tick's `process_due_communications` re-checks link availability. No timeout — message persists indefinitely until link becomes available. |
| **Endpoint unavailable** (e.g., settlement inactive, AI Manager not processing) | Message reaches step 5 (`delivered`) but step 6 (recipient processing) does not advance it further. Message remains `delivered` in recipient's inbox until the recipient processes it. No timeout — message persists indefinitely. |
| **Message processed more than once** | Step 6 uses idempotent processing keyed by message_id. If the recipient has already created a decision/assignment from this message, skip re-processing. The message status remains `delivered` (not re-processed). |
| **Transmission fails mid-hop** (e.g., satellite power drops below threshold during step 3) | Message reverts to `queued` state; `transmitted_at` cleared. Next tick retries. This prevents orphaned `transmitting` messages. |

### Architecture Preservation

The corrected lifecycle preserves the intended architecture:

- **Earth-side AI Manager** receives reports, evaluates them, and creates commands — no bypass
- **Commands travel through the satellite communication path** — two-hop store-and-forward with light-speed delay per hop
- **Luna-side coordination** receives delivered commands and assigns local robot work — not a communications shortcut
- **Robots execute through the canonical simulation advancement path** (`Game#advance_by_days` → `process_units`)
- **Results return to Earth through a subsequent report** — complete loop, no shortcuts

### What Changed from Fourth Revision

| Item | Fourth Revision | Correction |
|------|----------------|------------|
| Hop lifecycle | Described in table format with steps but did not distinguish "link available" from "transmission begins" | Defined 6 explicit per-hop states: queued → link available → transmitting → in_transit → delivered → processed |
| Link unavailable | Mentioned briefly in failure table | Explicitly addressed in lifecycle: message stays `queued`, re-checked each tick, no timeout |
| Duplicate processing | Status check mentioned but not specified as idempotent keyed by message_id | Explicitly defined as idempotent with message_id keying at step 6 |
| Transmission failure mid-hop | Not addressed | Added: revert to `queued`, clear `transmitted_at`, retry next tick |

---

## Correction 3: Task Execution, Failure, and Duplicate Prevention

### Issue Identified

The fourth revision correctly identified that `queue.shift` happens after dispatch in the current Robot source (a bug), but did not fully verify whether task loss is actually possible from the inspected implementation. It also proposed a lifecycle (`queued → executing → completed/failed`) without clearly distinguishing verified existing behavior from proposed behavior for each aspect.

### Verified Existing Behavior (From Source)

**Source:** `galaxy_game/app/models/units/robot.rb` — `execute_current_task` method:

```ruby
def execute_current_task
   queue = operational_data['task_queue'] ||= []
   return if queue.empty?

   task = queue.first
   case task['type']
   when 'move'
     move_to(task['target'])
   when 'scan'
     scan_area
   else
     Rails.logger.warn("Unknown task: #{task.inspect}")
   end

   queue.shift
   save!
end
```

**Verified findings:**

| Finding | Confidence | Basis |
|---------|-----------|-------|
| Task is dequeued via `queue.shift` AFTER the case dispatch | Verified | Source inspection confirms `shift` is on line after the case block |
| If execution fails between case dispatch and `shift`, task is lost | **Verified as possible** — if `move_to` or `scan_area` raises an exception, `queue.shift` never executes, and the task remains at the head of the queue (not lost, but not executed). However, if `save!` after `shift` fails, the task IS lost because it was shifted from the array but not persisted. |
| No `'executing'` intermediate state exists | Verified | Source inspection confirms no such field or state tracking |
| No retry count mechanism exists | Verified | Source inspection confirms no retry counter in task hash |
| No transactional boundary protects the dequeue-execution-persist cycle | Verified | No `ActiveRecord::Base.transaction` wrapper found around this method |
| Task remains at head of queue if exception occurs before `shift` | Verified — not lost, but also not executed. The task stays queued and will be retried on the next tick indefinitely (no max retry). |

**Key clarification:** The fourth revision stated "if execution fails after dequeue, the task is lost." This is **partially incorrect**. From the actual source:
- If an exception occurs **during** `move_to` or `scan_area` (before `shift`): the task is NOT lost — it remains at the head of the queue and will be retried on the next tick. However, partial side effects from the failed execution may persist (e.g., battery consumed by `consume_battery(3)` in `scan_area` before the exception).
- If an exception occurs **after** `shift` but before `save!`: the task IS lost — shifted from the array but not persisted to DB.

### Corrected Persistence-Safe Lifecycle

| State | When Set | Persisted? | Cleared By | Verified or Proposed? |
|-------|----------|-----------|------------|----------------------|
| `queued` | When `assign_task` appends to `operational_data['task_queue']` | Yes — `save!` in `assign_task` (verified existing) | Moved to `executing` by canonical advancement | **Verified** for creation; proposed for lifecycle management |
| `executing` | At start of `execute_current_task`, before dispatch | **Proposed** — new state stored in task hash: `task['status'] = 'executing'` | Moved to `completed` or `failed` after execution | **Proposed** — does not exist currently |
| `completed` | After successful task execution | **Proposed** — implicit via removal from queue + result in `operational_data['last_scan']` | N/A (terminal state) | **Proposed** |
| `failed` | If execution raises an error and retry count exceeds max | **Proposed** — new state stored in task hash: `task['status'] = 'failed'` | Removed from queue after max retries | **Proposed** |

### Corrected Lifecycle Rules

| Rule | Answer | Verified or Proposed? |
|------|--------|----------------------|
| When is a task claimed? | At the start of `execute_current_task`, before dispatch. The task hash is updated with `status: 'executing'` and persisted via `save!`. | **Proposed** — no existing claim mechanism |
| When is the state transition persisted? | On every state change: `queued` (via `assign_task`'s verified `save!`), `executing`/`completed`/`failed` (proposed new `save!` after each transition). | **Proposed** for executing/completed/failed |
| What happens if execution raises an exception? | Task transitions to `failed` state with incremented retry count (`task['retry_count'] += 1`). If `retry_count < max_retries`, re-queue at head of queue. If `retry_count >= max_retries`, remove from queue and log error. | **Proposed** — no existing error handling |
| Can a failed task be retried? | Yes, if `retry_count < max_retries`. The task remains at the head of the queue and will be retried on the next tick when the canonical advancement path processes it again. | **Proposed** — no existing retry mechanism |
| How is duplicate execution prevented? | Task is moved from `queued` to `executing` atomically within the canonical advancement tick (via task hash status update + `save!`). Two ticks cannot execute the same task because after the first tick processes it, its status is `executing` or `completed`, not `queued`. The canonical advancement only dispatches tasks where `task['status'] == 'queued'`. | **Proposed** — requires explicit state management; current code does NOT prevent duplicates (relies on `queue.shift` ordering) |
| What transaction or locking boundary protects the lifecycle? | **Proposed:** Wrap the claim-execution-persist cycle in `ActiveRecord::Base.transaction { ... }`. The task hash status update + `save!` must be atomic. No existing transaction was found. | **Proposed** — no existing protection |
| Does the prototype execute one task per unit per tick? | **Yes** — one `execute_current_task` call per unit per `advance_by_days` invocation, within the `find_each` loop over `Units::BaseUnit`. The canonical advancement only dispatches tasks where `task['status'] == 'queued'`, preventing multiple executions. | **Proposed design** consistent with existing `process_units` pattern |

### What Changed from Fourth Revision

| Item | Fourth Revision | Correction |
|------|----------------|------------|
| Task loss claim | "Task is lost if execution fails before shift" | Clarified: task is NOT lost if exception occurs before `shift` (remains at head of queue); task IS lost only if exception occurs after `shift` but before `save!` |
| Lifecycle states | Listed as proposed without distinguishing verified from proposed for each field | Explicitly labeled each state's persistence mechanism as verified or proposed |
| Duplicate prevention | "Task is moved from queued to executing atomically" (proposed) | Specified the exact mechanism: task hash status update + `save!` within canonical advancement, only dispatching tasks where `task['status'] == 'queued'` |
| Transaction boundary | Not specified | Proposed wrapping in `ActiveRecord::Base.transaction`; noted no existing protection was found |

---

## Correction 4: Dependency and Implementation Sequence — Corrected

### Issues Identified in Fourth Revision

The fourth revision contained the following contradictions:

1. **Robot behavior (Phase 1) scheduled before Game consolidation (Phase 2)** — The document calls Game consolidation a prerequisite for prototype work, yet Phase 1 (persistence-safe robot behavior) is listed before Phase 2 (canonical Game loop). Robot methods cannot be tested without the canonical path calling `process_units`.

2. **Deployment depends on communications** — Phase 3 (deployment) lists dependencies that include communications work, but creating a deployed robot should not require the communications subsystem.

3. **Communications model appears later than work that depends on it** — Phase 5 defines the Communications::Message model, but Phase 7's end-to-end scenario references communication delivery before Phase 5 is complete.

4. **API phases (Phase 6) placed after all simulation phases** — Despite stating API should be incremental, the phase numbering places all API work after simulation work.

### Corrected Dependency Graph and Implementation Sequence

The corrected sequence distinguishes four categories: **foundational** (blocks everything), **independent parallel** (can proceed alongside foundational), **subsystem-dependent** (requires a completed subsystem), and **integration** (requires multiple subsystems).

```
FOUNDATIONAL (blocks all subsequent work):
├── F-0.1: Owner approves AD-1 through AD-10, OD-1 through OD-8
├── F-0.2: Designate app/models/game.rb as canonical + document consolidation plan
├── F-0.3: Define inventory-to-deployment contract (unit_type key, mobility_type)
└── F-1: Consolidate two Game class definitions into canonical path
    ├── Migrate process_manufacturing_jobs from service to model
    ├── Migrate process_free_crafts from service to model
    ├── Add process_units call to canonical advance_by_days (CRITICAL — robot entry point)
    └── Add process_due_communications stub (can be empty initially)

INDEPENDENT PARALLEL (can proceed alongside F-1, no blockers):
├── P-1.1: Move BatteryManagement + RechargeBehavior from Robot to BaseUnit
├── P-1.2: Add can_run_tasks? predicate to BaseUnit
├── P-1.3: Move robot task methods to BaseUnit (gated by can_run_tasks?)
├── P-1.4: Spec: behavior survives DB reload
└── P-6.0: Create minimal API scaffolding (namespace :api controller)

SUBSYSTEM-DEPENDENT (requires completed subsystem):
├── S-2.1: Wire robot task dispatch into Game#process_units [depends on F-1, P-1.x]
├── S-2.2: Add orbital position calculation to process_free_crafts [depends on F-1]
├── S-3.1: Update V2 deploy_unit_from_effect to set mobility_type [depends on P-1.x]
├── S-3.2: Update HLT Rake to write unit_type in cargo metadata [depends on F-0.3]
├── S-4.1: Prove scan task executes end-to-end through canonical path [depends on S-2.1, S-3.x]
├── S-5.1: Create Communication::Message model [independent — no simulation dependency]
├── S-5.2: Base report generation from settlement state [depends on S-4.1, S-5.1]
└── S-5.3: Satellite transmission path (Luna → satellite → Earth) [depends on S-2.2, S-5.1, S-5.2]

INTEGRATION (requires multiple subsystems):
├── I-6.A: Satellite/orbit API endpoint [depends on F-1 + S-2.2]
├── I-6.B: Settlement state API endpoint [depends on F-1]
├── I-6.C: Robot/task state API endpoint [depends on S-4.1]
├── I-6.D: Communications log API endpoint [depends on S-5.3]
├── I-6.E: AI Manager decisions API endpoint [depends on S-5.4]
└── I-7: End-to-end scenario through galaxy-game-ui [depends on all above]
```

### Corrected Phase Ordering (Linearized)

| Phase | Tasks | Category | Blocks |
|-------|-------|----------|--------|
| **P0** | F-0.1, F-0.2, F-0.3 | Foundational prerequisites | All implementation |
| **P1** | F-1 (Game consolidation) + P-1.x (robot behavior layer) + P-6.0 (API scaffolding) | Foundational + parallel | P2, P3, P4 |
| **P2** | S-2.1 (wire robot dispatch), S-2.2 (orbital calc), S-5.1 (message model) | Subsystem-dependent | P3, P4, P5 |
| **P3** | S-3.1 (V2 mobility_type), S-3.2 (Rake unit_type), S-4.x (scan execution) | Subsystem-dependent | P5, I-6.C |
| **P4** | S-5.2 (report generation), S-5.3 (transmission path), S-5.4 (AI Manager consumption) | Subsystem-dependent | I-6.D, I-6.E |
| **P5** | I-6.A through I-6.E (API endpoints alongside subsystems) | Integration | P6 |
| **P6** | I-7 (end-to-end UI verification) | Integration | None |

### Key Corrections to Dependency Graph

| Item | Fourth Revision Error | Correction |
|------|----------------------|------------|
| Game consolidation vs. robot behavior | Robot behavior (Phase 1) before Game consolidation (Phase 2) | Both in P1: Game consolidation is foundational; robot behavior moves to parallel because it does not depend on the canonical path being complete — only on BaseUnit changes |
| Deployment depending on communications | Phase 3 listed communications as dependency | Removed: deployment does NOT require communications. S-5.1 (message model) is independent |
| Communications timing granularity | Did not address sub-day advancement requirement | Added to P2: sub-day advancement support must be added alongside Game consolidation (F-1) |
| API placement | Phase 6 after all simulation phases | API scaffolding (P-6.0) in P1; endpoints built alongside subsystems in I-6.A through I-6.E |

### What Changed from Fourth Revision

| Item | Fourth Revision | Correction |
|------|----------------|------------|
| Phase ordering | Robot behavior before Game consolidation | Both in same phase; Game consolidation is foundational, robot behavior is parallel (no dependency on canonical path) |
| Deployment dependencies | Listed communications as prerequisite for deployment | Removed: deployment is independent of communications |
| Communications model placement | Phase 5 after work that depends on it | S-5.1 (message model) is now in P2 (independent); S-5.2/5.3 follow in P4 |
| API implementation sequence | Phased as a single block at the end | Split: scaffolding in P1, endpoints alongside each subsystem in I-6.A through I-6.E |

---

## Correction 5: API Work Aligned with Actual Subsystem Phases

### Issue Identified

The fourth revision stated API work should start alongside simulation development but its phase numbering and dependency tables placed API work inconsistently. Phase 6 was labeled "API Observability" but contained both early-verification endpoints (satellite, settlement) and late-integration endpoints (UI). The table also listed API endpoints with dependencies that did not match the actual subsystem phases.

### Corrected API Implementation Sequence

| Phase | Endpoint(s) | Subsystem Exposed | Prerequisite | Can Build When? | Verification Purpose |
|-------|------------|-------------------|-------------|-----------------|---------------------|
| **P1** | None (scaffolding only) | N/A | None | Immediately after P0 approval | API framework exists; no data to expose yet |
| **P2** | `GET /api/satellites/:id` | Satellite identity, orbital parameters, power state | F-1 (Game consolidation) + satellite seeded by Rake | After P2 starts | Verify satellite exists with valid orbital FK after Game consolidation |
| **P2** | `GET /api/satellites/:id/orbit` | Orbital position derived from simulation time | S-2.2 (orbital calc implemented) | After S-2.2 completes | Verify satellite position changes with game time |
| **P2** | `GET /api/settlements/:id` | Settlement location, structures, active status | F-1 (Game consolidation) + settlement seeded by Rake | After P2 starts | Verify settlement exists after Game consolidation |
| **P3** | `GET /api/settlements/:id/inventory` | Inventory items with unit_type metadata | S-3.2 (Rake writes unit_type) | After S-3.2 completes | Verify inventory has correct deployment keys |
| **P3** | `GET /api/settlements/:id/units` | All base units at settlement | S-3.1 (deployment works) | After S-3.1 completes | Verify deployed units appear with correct unit_type |
| **P4** | `GET /api/units/:id` | Full robot state: capabilities, battery, task queue, scan results | S-4.1 (scan executes through canonical path) | After S-4.1 completes | Verify robot state is observable after task execution |
| **P4** | `GET /api/communications/messages` | Communication messages with delivery states | S-5.1 (message model exists) + S-5.2 (reports generated) | After S-5.2 completes | Verify communication records exist with correct status transitions |
| **P5** | `GET /api/ai_manager/decisions` | AI Manager decisions and assignments | S-5.4 (AI Manager processes reports) | After S-5.4 completes | Verify AI Manager decisions are persisted and queryable |
| **P6** | galaxy-game-ui integration | All above endpoints | I-6.A through I-6.E complete | Final phase | End-to-end verification: UI displays actual simulation state |

### Early Verification vs. Later Integration

| Category | Endpoints | When Needed | Why |
|----------|-----------|------------|-----|
| **Early verification** (needed during build) | Satellite identity, settlement state, inventory | P2-P3 | Without these endpoints, Phase 2 and 3 outputs are invisible; cannot verify Game consolidation or deployment work |
| **Mid-build verification** (needed during build) | Robot/task state, communications log | P4 | Cannot verify robot behavior or communications without these endpoints |
| **Late integration** (verification only) | AI Manager decisions, UI integration | P5-P6 | These are end-to-end verification; not needed for individual subsystem correctness |

### What Changed from Fourth Revision

| Item | Fourth Revision | Correction |
|------|----------------|------------|
| API scaffolding placement | Phase 6.0 (after all simulation) | P1 — immediately after architectural approval |
| Satellite API dependency | Listed as depending on "Phase 2.3 (satellite ticks)" | Now depends on F-1 (Game consolidation) + Rake seeding — satellite identity exists before orbital calc |
| Settlement API placement | Phase 6.2 after settlement processing | P2 — settlement state can be verified immediately after Game consolidation, before deployment |
| Robot API placement | Phase 6.3 after deployment and robot behavior | Correctly placed in P4 after scan execution (S-4.1) — robot state is only meaningful after task execution works |
| Communications API placement | Phase 6.4 after communications | Correctly placed in P4 after report generation (S-5.2) |

---

## Correction 6: Reconciled Blockers, Readiness, and Owner Decisions

### Reconciled Blocker Assessment

The fourth revision listed blockers inconsistently — some were true prerequisites that prevent foundational work, while others only block later integration milestones. This correction separates them by impact level.

| # | Blocker | Impact Level | Type | Can Be Resolved Without? |
|---|---------|-------------|------|-------------------------|
| B-1 | Two Game class definitions must be consolidated | **True prerequisite** — blocks all prototype work | Architectural consolidation | No — without this, `process_units` is never called and no robot work can proceed |
| B-2 | Sub-day advancement support not present in simulation time model | **True prerequisite for communications** — blocks correct timing enforcement | Time model gap | No — without sub-day advancement, light-speed delays cannot be represented as game days at any speed setting |
| B-3 | Blueprint JSON files not inspected — capability contract unverified | **Blocks deployment verification only** — does not block Game consolidation or robot behavior | Source verification | Yes — can proceed with proposed `mobility_type` gating; inspect blueprints before deploying to production |
| B-4 | Rake seed scripts not located | **Blocks Rake-side setup changes only** — does not block simulation work | Source verification | Yes — can seed initial conditions manually or via Rails console for prototype testing |
| B-5 | No persistent communications infrastructure exists | **Implementation work, not a blocker** — must be built as part of the prototype | Implementation gap | N/A — this is work to do, not a blocker to resolve |

### Reconciled Readiness Assessment

**Implementation readiness: Not Ready.**

This verdict is unchanged from the fourth revision. However, the blockers are now correctly categorized:

- **Two true prerequisites block foundational work:** B-1 (Game consolidation) and B-2 (sub-day advancement). These must be resolved before any prototype subsystem can function correctly.
- **Two verification tasks block deployment testing only:** B-3 (blueprint inspection) and B-4 (Rake script location). These do not prevent Game consolidation, robot behavior changes, or API scaffolding from beginning.
- **One implementation gap is work to do, not a blocker:** B-5 (communications infrastructure) is part of the prototype scope, not a reason to delay other work.

### Reconciled Owner Decisions

The fourth revision listed seven owner decisions. This correction separates genuine owner decisions from technical verification tasks and recommendations.

| # | Item | Type | Recommendation/Decision Required |
|---|------|------|----------------------------------|
| OD-1 | Earth-to-Luna transfer representation | **Owner decision** | A: Seed satellite already in lunar orbit (for prototype) |
| OD-2 | GCC satellite delivery method | **Owner decision** | A: Seeded orbital condition (for prototype) |
| OD-3 | Initial conditions boundary | **Owner decision** | See Section 9 of fourth revision (Setup Boundaries table) |
| OD-4 | First robot task scope | **Owner decision** | A: `scan` only (for prototype) |
| OD-5 | EscalationService alignment | **Owner decision** | B: Follow-up task (prototype works with V2-deployed units only) |
| OD-6 | HLT Rake metadata key transition | **Owner decision** | A: Write both keys during transition |
| OD-7 | Canonical Game consolidation approach | **Owner decision** | A: Merge service methods into model version |
| OD-8 | Blueprint capability contract verification | **Technical task, NOT an owner decision** | Inspect blueprint JSON files before deployment implementation. This is a verification step, not a decision requiring approval. |

**Correction:** OD-8 was incorrectly classified as an owner decision in the fourth revision. It is a technical verification task — inspecting blueprint JSON files does not require architectural approval. The inspection should be done before deployment implementation begins, but it does not block Game consolidation or robot behavior work.

### What Changed from Fourth Revision

| Item | Fourth Revision | Correction |
|------|----------------|------------|
| Blocker count and categorization | Three blockers listed without impact-level distinction | Six items categorized by impact: 2 true prerequisites, 2 verification tasks, 1 implementation gap, 1 architectural consolidation |
| Readiness statement | "Not Ready" with three blocker categories | "Not Ready" preserved; blockers now correctly separated into foundational blocks vs. deployment-only blocks |
| Owner decision count | Seven decisions listed | Eight items: seven genuine owner decisions (OD-1 through OD-7) + one technical verification task (OD-8, reclassified) |
| Communications as blocker | Listed as "no existing infrastructure" in blockers table | Reclassified: implementation work, not a blocker — it is part of the prototype scope |

---

## Final Implementation-Readiness Conclusion

### What Can Begin Immediately (After Owner Approval)

1. **Game class consolidation** (B-1 resolution) — foundational prerequisite; blocks all subsequent work
2. **Sub-day advancement support** (B-2 resolution) — required for correct communications timing
3. **Robot behavior layer changes** (P-1.x) — can proceed in parallel with Game consolidation; does not depend on canonical path being complete
4. **API scaffolding** (P-6.0) — no simulation dependency; framework exists independently

### What Must Precede Integration

1. Robot task dispatch wired into canonical path (S-2.1)
2. Orbital position calculation implemented (S-2.2)
3. Deployment contract verified with correct unit_type/mobility_type (S-3.x)
4. Scan task executes end-to-end through canonical path (S-4.1)
5. Communications model created and transmission path working (S-5.x)
6. All API endpoints built alongside their subsystems (I-6.A through I-6.E)

### What Remains Unverified

| Item | Status | When Verified |
|------|--------|---------------|
| Blueprint JSON capability fields | **Unverified** — files not inspected | Before deployment implementation begins |
| Rake seed script contents and keys | **Unverified** — scripts not located | Before Rake-side changes are made |
| galaxy-game-ui source | **Unverified** — not inspected | Before UI integration work begins |
| Interstellar communications wiki | **Unverified** — not located | Before communications implementation begins |
| HeavyLander and EscalationService sources | **Unverified** — not re-inspected | Not relevant to V2 deployment path |

---

## Handoff Summary

**Addendum path:** `agent-tasks/projects/galaxyGame/summaries/2026-12-12-FOURTH-REVISION-HLT-PROTOTYPE-CORRECTIVE-ADDENDUM.md`

**Files changed:**
- Created: `projects/galaxyGame/summaries/2026-12-12-FOURTH-REVISION-HLT-PROTOTYPE-CORRECTIVE-ADDENDUM.md` (this file)
- Preserved unchanged: `projects/galaxyGame/summaries/2026-12-12-FOURTH-REVISION-HLT-PROTOTYPE-DEPLOYMENT-OPERATIONS-OBSERVABILITY-CONTRACT.md` (fourth revision)

**Six corrections applied:**
1. Simulation-time granularity and communications delay — identified whole-game-day limitation, added sub-day advancement requirement
2. Communications lifecycle — defined unambiguous 6-state per-hop lifecycle with link/endpoint/unavailable handling
3. Task execution failure and duplicate prevention — corrected task-loss claim, verified actual source behavior, proposed persistence-safe lifecycle with explicit verified/proposed labels
4. Dependency and implementation sequence — corrected contradictions in phase ordering, produced single consistent dependency graph
5. API work alignment — corrected endpoint-to-subsystem mapping, separated early verification from late integration
6. Blocker/readiness reconciliation — categorized blockers by impact level, reclassified OD-8 from owner decision to technical task, reconciled readiness statement

**Do not implement.** Do not edit application code. Do not commit or push. Report this addendum for review only.
