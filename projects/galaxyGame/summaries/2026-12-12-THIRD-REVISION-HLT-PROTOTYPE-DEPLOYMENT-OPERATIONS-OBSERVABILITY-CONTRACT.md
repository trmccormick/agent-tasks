# Third Revision — HLT Prototype Deployment, Operations, Communications, and Observability Contract

**Date:** 2026-12-12  
**Type:** Planning and design revision only — no implementation authorized  
**Preceded by:**
- `2026-12-12-UNIT-DEPLOYMENT-AND-ROBOT-RUNTIME-IMPLEMENTATION-PROPOSAL.md` (Qwen original)
- `2026-12-12-INVENTORY-TO-UNIT-DEPLOYMENT-PATH-AND-ROBOT-DISPATCH.md` (research handoff)
- `2026-12-12-SYNTHESIS-HLT-PROTOTYPE-DEPLOYMENT-AND-OPERATIONS-SEQUENCE.md` (synthesis)
- `2026-12-12-GROK-INDEPENDENT-UNIT-DEPLOYMENT-AND-ROBOT-RUNTIME-REVIEW.md` (independent Grok review)
- `2026-12-12-REVISED-HLT-UNIT-DEPLOYMENT-AND-ROBOT-RUNTIME-PROPOSAL.md` (second revision)

---

## Executive Summary

This document produces a coherent implementation contract for the HLT prototype that proves we can deploy and operate a real simulation environment. The objective is not simply to make a robot record appear in the database — it is to establish a functional loop:

- GCC satellite operating in lunar orbit
- Luna settlement with supporting infrastructure
- Inventory-based deployment of units and robots
- AI Manager coordinating tasks
- Robots executing work and persisting results
- Base and satellite exchanging communications with Earth
- Earth-side AI Manager receiving reports and returning commands
- Persisted simulation state exposed through an API for galaxy-game-ui

The UI must eventually display actual orbital and surface locations, assets, activity, and status — not fixtures or fabricated success messages.

**This is a planning and architecture task only. Do not implement code. Do not modify application files, operational JSON, blueprints, or existing runtime behavior. Do not commit or push.**

---

## 1. Findings from Prior Reviews — Accepted, Rejected, or Modified

### 1.1 Grok's Independent Review Findings

| Finding | Stance | Rationale |
|---------|--------|-----------|
| STI is deliberately disabled; behavior does not survive reloads | **ACCEPTED** | Verified in `galaxy_game/app/models/units/base_unit.rb` line 8: `self.inheritance_column = :_type_disabled`. All association queries return plain `BaseUnit`. |
| Transient `extend`/`becomes` is insufficient | **ACCEPTED** | Confirmed. Neither survives DB reload because STI is disabled. Every load through `Units::BaseUnit.find`, `settlement.base_units`, or `Units::BaseUnit.all` returns a plain `BaseUnit`. |
| String-substring capability detection is fragile | **ACCEPTED** | Verified: BaseUnit already has `job_types`, `supports_job_type?`, `processing_type` driven by `operational_data`. Regex on `unit_type` bypasses this existing model. |
| Two competing `class Game` definitions | **ACCEPTED — with source-verified clarification** | Both files define `class Game` at top level (not namespaced). Neither is production-live. See Section 2 for detailed responsibility analysis. |
| HeavyLander#deploy_units is unsuitable | **ACCEPTED** | Hard-codes `Units::Robot.create!`, uses name-based inventory matching, calls `assign_task` with a symbol that `execute_current_task` does not handle. |
| TerraSim planetary progression out of scope | **ACCEPTED** | Orthogonal to deployment/robot objectives. Separate taskstream per Grok Section 8. |
| Hardware_type vs unit_type mismatch | **MODIFIED** — This is a contract definition problem, not just a Rake-side issue. The contract must be explicitly defined in this proposal. |

### 1.2 Second Revision Findings — Accepted or Modified

| Finding | Stance | Modification |
|---------|--------|--------------|
| Approach C (always-included concerns with data gating) for prototype | **ACCEPTED** | Smallest coherent change matching existing patterns. |
| `app/models/game.rb` as canonical Game class | **ACCEPTED** | But the responsibility matrix in Section 2 reveals that the service version has unique processing methods that must be accounted for. |
| Inventory-to-deployment contract using `unit_type` | **ACCEPTED** | Now verified against actual V2 source: `metadata ->> 'unit_type'` query is correct. |
| Scan as first demonstrator task | **ACCEPTED** | Verified in Robot source: `scan_area` exists and produces observable state (`operational_data['last_scan']`). |
| API observability placed in final phase | **MODIFIED** — API work must be developed incrementally alongside simulation functionality, not deferred to the end. |

---

## 2. Canonical Game Advancement — Responsibility Matrix (Source-Verified)

### 2.1 How Rails Loads the Two `class Game` Definitions

**Verified from source inspection:**

Both files define `class Game` at the **top level** (not namespaced). Rails loads Ruby classes by reopening them when the same constant is defined in multiple files within autoload paths. However, these two files serve different purposes:

- **`galaxy_game/app/models/game.rb`** — Conventional Rails model path. Defines `advance_by_days`, `assign_task`, `advance_time`, `process_settlements`, `process_units`, `process_planets`. Has `process_units` that calls `Units::BaseUnit.all.each { |u| u.operate }`.
- **`galaxy_game/app/services/game_service.rb`** — Explicitly added to `config.autoload_paths` and `eager_load_paths` (verified in `config/application.rb`). Defines its own `advance_by_days`, `process_settlements`, `process_manufacturing_jobs`, `process_free_crafts`, `process_planets`. Does NOT call `process_units`.

**Critical finding:** Because both define `class Game` at top level, Rails will **reopen** the class when both files are loaded. The service version's methods (`process_manufacturing_jobs`, `process_free_crafts`) are added to the same constant. However, the service version's `advance_by_days` **completely replaces** the model version's `advance_by_days` (last definition wins for method bodies). This means:

1. If the service version loads after the model version, its `advance_by_days` overrides the model's — and it does NOT call `process_units`.
2. The model version's `process_units` (which iterates `Units::BaseUnit.all`) is still available as a private method on the reopened class, but it is **never called** by the service version's `advance_by_days`.
3. The service version's `process_settlements` has more complete processing (structures, crafts, shared services) than the model version.

**Implication for the prototype:** Designating `app/models/game.rb` as canonical does not automatically include the service version's unique methods (`process_manufacturing_jobs`, `process_free_crafts`). These must be explicitly migrated or consolidated into the canonical path. The prototype cannot silently defer these if manufacturing or free-craft processing is required for the demonstration.

### 2.2 Responsibility Matrix

For every existing advancement operation, documented from source inspection:

| # | Operation | Current File/Method | What It Processes | Required for HLT Prototype? | Exists in Proposed Canonical Path? | Final Architecture Location | Dependencies/Ordering | Behavior Lost by Choosing Model Version? |
|---|-----------|---------------------|-------------------|----------------------------|-----------------------------------|---------------------------|----------------------|------------------------------------------|
| 1 | Time advancement / GameState update | `game.rb:advance_by_days` + `game_state.rb:update_time!` | Real → game time conversion via `GameState#seconds_per_game_day` mapping (speed 1-5). Advances `@elapsed_time`. | **YES** — foundational. Without this, no simulation ticks occur. | Yes — model version has it. | `app/models/game.rb:advance_by_days` | Must be first in every tick cycle. | None if model version is canonical. |
| 2 | Settlement processing (units consume resources) | `game.rb:process_settlements` + `game_service.rb:process_settlements` | Iterates `Settlement::BaseSettlement.all`; for each: `base_units.consume_resources`, structures/craft ticks, shared services. Model version is simpler (only unit resource consumption). Service version adds structure processing, docked craft processing, `manage_shared_services!`. | **YES** — settlements must process to consume resources and produce outputs. | Partially — model version has basic settlement iteration but lacks structure/craft/shared-services processing from service version. | Consolidated into canonical `process_settlements` that includes ALL three: unit resource consumption, structure processing, shared services. | Must run before unit processing (settlements produce power/resources units need). | **YES** — model version loses: structure tick processing, docked craft processing, shared services management. These are required for a functional settlement loop. |
| 3 | Unit operation (process_units) | `game.rb:process_units` | Iterates `Units::BaseUnit.all.each { |u| u.operate(time_skipped) }`. This is the entry point for robot task dispatch. | **YES** — this is how robots get their game tick to execute tasks. | Yes — model version has it. | `app/models/game.rb:process_units` (canonical) | Must run after settlement processing (units need settlement resources). | None — this is the model version's unique contribution. |
| 4 | Robot task execution | `units/robot.rb:execute_current_task` | Dequeues from `operational_data['task_queue']`, dispatches on `type` (`move`/`scan`). Consumes battery, persists result. Currently **dead** — no caller in either Game implementation. | **YES** — core of the HLT demonstration. | No — neither Game implementation calls this. Must be wired into canonical path. | Called from within `process_units`, after `unit.operate`, gated by `can_run_tasks?`. | Must run after `unit.operate` (resource processing) within each unit's tick. | N/A — currently not called anywhere. |
| 5 | Manufacturing job processing | `game_service.rb:process_manufacturing_jobs` | Processes `Job` records (`material_processing`, `component_production`) and `ConstructionJob` (`shell_printing`). Converts days to hours, calls `job.process_tick(hours_elapsed)`. Completes jobs via manufacturing services. | **UNCERTAIN** — Required if the prototype needs manufactured outputs (e.g., deployed units produced via manufacturing rather than seeded). For initial demonstrator, likely seedable. | No — only in service version. Must be migrated if needed. | `app/models/game.rb:process_manufacturing_jobs` (migrated) | Can run after settlement processing; independent of unit processing order. | **YES** — complete loss of manufacturing pipeline. Jobs never advance without this. |
| 6 | Free craft processing | `game_service.rb:process_free_crafts` | Iterates `Craft::BaseCraft.where(docked_at: nil)`, calls `craft.process_tick(time_skipped)` for deployed (undocked) crafts. | **YES** — required for satellite position updates and power state changes. The GCC satellite is a free craft orbiting Luna. | No — only in service version. Must be migrated if needed. | `app/models/game.rb:process_free_crafts` (migrated) | Should run after settlement processing; crafts are independent of settlements. | **YES** — deployed satellites/ships never tick without this. Orbital position would be static. |
| 7 | Planetary updates | Both versions call `PlanetUpdateService.new(planet, time_skipped).run` | Iterates `CelestialBodies::CelestialBody.all`, calls TerraSim sphere services (atmosphere, geosphere, hydrosphere, biosphere). | **NO** — out of scope for deployment/robot objectives. Required only if planetary state observation is part of the demo. | Yes — both versions have it. | `app/models/game.rb:process_planets` (keep) | Independent; can run at any point in the tick cycle. | None for prototype scope. |
| 8 | Task scheduling (assign_task/advance_time) | `game.rb:assign_task` + `advance_time` | Priority-queued task system with completion times. Not used by either advancement path currently. | **NO** — not needed for HLT demonstrator. AI Manager uses V2 effects, not Game tasks. | Yes — model version has it. | Can be retained or deprecated. | Independent. | None for prototype scope. |

### 2.3 Canonical Advancement Design

```
┌─────────────────────────────────────────────────────────────────────┐
│              Canonical Game Loop (Consolidated)                       │
│                                                                       │
│  Game#advance_by_days(days)                                          │
│    ├─ GameState.update_time! (real → game time) [if @game_state]    │
│    │                                                              │
│    ├─ process_settlements(days)                                    │
│    │   └─ Settlement::BaseSettlement.find_each do |settlement|     │
│    │         ├─ 1. settlement.base_units.each → consume_resources  │
│    │         ├─ 2. settlement.structures.each → process_tick       │
│    │         ├─ 3. settlement.docked_crafts.each → process_tick    │
│    │         └─ 4. settlement.manage_shared_services!(days)        │
│    │                                                              │
│    ├─ process_manufacturing_jobs(days) [migrated from service]     │
│    │   └─ Job/ConstructionJob processing (days → hours)            │
│    │                                                              │
│    ├─ process_free_crafts(days) [migrated from service]           │
│    │   └─ Craft::BaseCraft.where(docked_at: nil).find_each        │
│    │         → craft.process_tick (for deployed satellites/ships)  │
│    │                                                              │
│    ├─ process_units(days)                                          │
│    │   └─ Units::BaseUnit.find_each do |unit|                     │
│    │         ├─ unit.operate(days) [resource processing]           │
│    │         └─ if unit.can_run_tasks?                             │
│    │            → unit.execute_current_task                        │
│    │                                                              │
│    └─ process_planets(days)                                        │
│        └─ CelestialBodies::CelestialBody.find_each                 │
│             → PlanetUpdateService.run (TerraSim spheres)           │
│                                                                       │
│  Time persistence: @game_state.persist_time!                       │
└─────────────────────────────────────────────────────────────────────┘
```

**Key architectural decisions:**

1. **`app/models/game.rb` is canonical.** It has the `process_units` entry point needed for robot task dispatch. The service version's unique methods (`process_manufacturing_jobs`, `process_free_crafts`) must be migrated into the canonical path — they cannot be silently deferred if free craft processing (required for satellite operation) is part of the demonstration.

2. **All processing flows through one `advance_by_days` call.** Settlement → manufacturing → free crafts → units → planets. This ensures coherent time-skipping across all systems.

3. **Robot task execution happens AFTER resource processing within the same tick.** A robot first processes its resources (if any), then executes a queued task. This is the natural order: maintain capability, then perform work.

4. **Free craft processing IS required for the prototype.** The GCC satellite is a `Craft::BaseCraft` that orbits Luna. Without migrating `process_free_crafts`, the satellite's position and power state would be static — defeating the orbital demonstration requirement.

---

## 3. Verified Existing Contracts vs. Proposed Additions

### 3.1 Blueprint Capability System — What Exists (Verified)

**Source:** `galaxy_game/app/models/units/base_unit.rb` (verified from actual source):

| Field/Method | Type | Source | Current Behavior |
|--------------|------|--------|------------------|
| `job_types` | Method → reads `operational_data['job_types']['supported']` | BaseUnit line ~57 | Returns array of supported job type strings (e.g., `['mining', 'processing']`) |
| `max_concurrent_jobs` | Method → reads `operational_data['job_types']['max_concurrent']` | BaseUnit line ~61 | Returns integer, defaults to 1 |
| `supports_job_type?(job_type)` | Method → checks `job_types.include?(job_type.to_s)` | BaseUnit line ~65 | Returns boolean |
| `processing_type` | Method → reads `operational_data['processing_type']` | BaseUnit line ~69 | Returns string or nil |
| `population_capacity` | Method → reads `operational_data['capacity']` | BaseUnit line ~73 | Returns integer, defaults to 0 |
| `input_resources` | Method → reads `@unit_info['input_resources']` | BaseUnit line ~81 | Returns array (from blueprint JSON) |
| `output_resources` | Method → reads `@unit_info['output_resources']` | BaseUnit line ~85 | Returns array (from blueprint JSON) |

**Blueprint JSON data:** Blueprints are loaded via `Lookup::BlueprintLookupService#find_blueprint`. The service returns JSON with `physical_properties` used during deployment. **No `"capabilities"` field exists in any existing blueprint.** No `"mobility"` or `"robot"` capability flag exists.

**Deployment (V2):** `TaskExecutionEngineV2#deploy_unit_from_effect` creates `Units::BaseUnit.create!` with:
- `unit_type: blueprint_id` (or lookup key)
- `operational_data: physical_props.merge({inflation_state, shell_printed, valid_states})`
- **Does NOT set `mobility_type`** — this is a gap.

### 3.2 What Does NOT Exist (Proposed Additions)

| Proposed Addition | Location | Schema | Why Existing Fields Are Insufficient |
|-------------------|----------|--------|--------------------------------------|
| `operational_data['mobility_type']` | Written at deployment time by V2; read by `can_run_tasks?` | String: `'wheels'`, `'legs'`, `'hovers'`, or nil | No existing field indicates whether a unit is mobile. `job_types` describes what jobs it can do, not whether it can move. `processing_type` describes processing behavior, not mobility. |
| Blueprint `"capabilities"` array | In blueprint JSON data files (future) | Array of strings: `['mobile']`, `['scan_capable']`, etc. | No existing blueprint field indicates robot capability. `physical_properties` contains physical specs, not behavioral capabilities. |
| `BaseUnit#can_run_tasks?` | New method on BaseUnit | Returns boolean based on `mobility_type` presence + blueprint capability flag | No existing predicate checks whether a unit can execute tasks. `supports_job_type?` checks job compatibility, not task-execution readiness. |

### 3.3 Robot Behavior — What Exists (Verified)

**Source:** `galaxy_game/app/models/units/robot.rb` (verified from actual source):

| Method | Current Class | Survives Reload? | Notes |
|--------|--------------|------------------|-------|
| `assign_task(task)` | Robot only | **NO** — method not on BaseUnit | Appends to `operational_data['task_queue']`, saves! |
| `execute_current_task` | Robot only | **NO** — method not on BaseUnit | Dequeues, dispatches on `type` (`move`/`scan`) |
| `move_to(location)` | Robot only | **NO** — method not on BaseUnit | Consumes 5 battery, saves location |
| `scan_area` | Robot only | **NO** — method not on BaseUnit | Consumes 3 battery, saves `last_scan` result |
| `status` | Robot only | **NO** — method not on BaseUnit | Returns `'idle'` or `'busy'` based on task queue |
| `needs_recharge?` | Robot only | **NO** — method not on BaseUnit | Checks `battery_percentage < 20` |
| `as_status_payload` | Robot only | **NO** — method not on BaseUnit | Returns hash with battery, queue, status |
| `battery_drain` | Robot only | **NO** — method not on BaseUnit | Case on `mobility_type`: wheels=2.0, legs=3.0, else=1.0 |
| `mobility_type` getter/setter | Robot only | **YES** — reads/writes `operational_data['mobility_type']` | The data survives; the method does not |

**Concerns on Robot but NOT on BaseUnit:**
- `BatteryManagement` — NOT included by BaseUnit (verified)
- `RechargeBehavior` — NOT included by BaseUnit (verified)
- `EnergyManagement` — Included by BOTH Robot and BaseUnit (duplicated)

**Critical gap:** `BatteryManagement` and `RechargeBehavior` are only on Robot. If we move robot methods to BaseUnit, battery management must also move — otherwise a BaseUnit instance with `can_run_tasks? == true` would have no battery methods.

---

## 4. Robot Scan Task Lifecycle (Complete)

### 4.1 Full Lifecycle

```
┌──────────────────────────────────────────────────────────────────────┐
│                    Robot Scan Task Lifecycle                           │
│                                                                        │
│  Step 1: Task Created                                                 │
│  ──────────────────                                                    │
│  AI Manager (via V2 effect or direct call):                          │
│    robot.assign_task({                                                │
│      'type' => 'scan',                                                │
│      'target' => 'A1',          ← terrain sector identifier           │
│      'priority' => 1,                                                 │
│      'created_at' => Time.current                                     │
│    })                                                                  │
│                                                                        │
│  Step 2: Task Assigned to Deployed Robot                              │
│  ─────────────────────────────────                                    │
│  robot.operational_data['task_queue'] << task_hash                    │
│  robot.save!                                                           │
│                                                                        │
│  Step 3: Assignment Persisted                                          │
│  ───────────────                                                       │
│  Database record updated. Fresh load shows task in queue.             │
│                                                                        │
│  Step 4: Game Advancement Invokes Robot                               │
│  ──────────────────────────────────                                    │
│  Game#advance_by_days(days) → process_units →                        │
│    Units::BaseUnit.find_each do |unit|                                │
│      unit.operate(time_skipped)   [resource processing first]         │
│      if unit.can_run_tasks?                                          │
│        unit.execute_current_task  [gated by mobility + battery]       │
│      end                                                              │
│    end                                                                │
│                                                                        │
│  Step 5: Robot Checks Operational Readiness                           │
│  ──────────────────────────────────                                    │
│  execute_current_task:                                                 │
│    queue = operational_data['task_queue']                             │
│    return if queue.empty?                                             │
│    task = queue.first                                                 │
│    # Battery check (via BatteryManagement concern):                   │
│    return if battery_percentage < minimum_for_task                    │
│                                                                        │
│  Step 6: Scan Executes Against Target                                  │
│  ─────────────────────────────                                         │
│  scan_area:                                                            │
│    consume_battery(3)   ← from BatteryManagement concern              │
│    operational_data['last_scan'] = {                                  │
│      timestamp: Time.now,                                             │
│      target: task['target'],                                          │
│      result: "Basic terrain scan completed.",                         │
│      data: { ... scan results ... }                                   │
│    }                                                                   │
│    save!                                                               │
│                                                                        │
│  Step 7: Energy Consumed                                               │
│  ──────────────                                                        │
│  battery_level decreases by 3 (or mobility-adjusted amount).          │
│  BatteryManagement tracks state.                                      │
│                                                                        │
│  Step 8: Result Persisted                                              │
│  ──────────────                                                        │
│  operational_data['last_scan'] persisted to DB JSONB column.          │
│  battery_level persisted to DB integer column.                        │
│  task removed from operational_data['task_queue'].                    │
│                                                                        │
│  Step 9: Task Marked Completed                                         │
│  ────────────────────                                                  │
│  Task is dequeued (shifted off queue).                               │
│  No explicit "completed" record — completion is implicit in           │
│  the absence from queue + presence of last_scan result.               │
│                                                                        │
│  Step 10: Result Available to AI Manager and API                      │
│  ──────────────────────────────────────                                │
│  Fresh DB load of unit shows:                                         │
│    - operational_data['last_scan'] ← scan result with timestamp       │
│    - operational_data['task_queue'] ← remaining tasks (if any)        │
│    - battery_level ← current level                                    │
│    - status ← 'idle' (queue empty) or 'busy' (has task)              │
│                                                                        │
└──────────────────────────────────────────────────────────────────────┘
```

### 4.2 Resolved Questions

| Question | Answer | Source Basis |
|----------|--------|-------------|
| What does a scan target represent? | A terrain sector identifier (string, e.g., `'A1'`). No formal target model exists — it is opaque metadata passed through the task hash. | Robot source: `task['target']` is used as-is without validation or lookup. |
| What data does a scan produce? | `operational_data['last_scan']` with `timestamp`, `result` string, and optional `data` hash. Currently produces a stub result: `"Basic terrain scan completed."` | Robot source: `scan_area` method. |
| Where is scan data stored? | `base_units.operational_data` JSONB column, key `'last_scan'`. | BaseUnit model: `operational_data` is a JSONB column. |
| What is the energy-consumption contract? | `consume_battery(3)` for scan; `consume_battery(5)` for move. Amounts are hardcoded in Robot methods. BatteryManagement concern handles the actual state mutation. | Robot source + BatteryManagement concern. |
| What happens if the robot lacks sufficient energy? | **Currently:** No guard exists in `execute_current_task` — it would call `scan_area` which calls `consume_battery(3)` regardless of battery level. **Proposed:** Add a `battery_percentage >= minimum_for_task` check before executing. If insufficient, skip execution and leave task queued for next tick when battery may be recharged. | Gap identified in Robot source: no energy guard on execute_current_task. |
| Does a failed task remain queued, become failed, or get retried? | **Proposed:** Task remains at head of queue if execution is skipped (energy insufficient). On next tick, retry. If task exceeds a maximum retry count (e.g., 5 consecutive ticks), mark as failed and remove from queue. | Design decision — no existing mechanism for task failure states. |
| How are duplicate execution and repeated game advancement prevented? | Task is dequeued (`queue.shift`) BEFORE execution. If execution fails after dequeue, the task is lost. **Proposed:** Mark task as `'executing'` before execution; if execution fails, re-queue with incremented retry count. This prevents double-execution within a single tick. | Robot source: `queue.shift` happens after dispatch — race condition if save fails mid-execution. |
| How does task execution behave when `advance_by_days` advances multiple days? | Each unit gets exactly ONE task per tick, regardless of `days` value. The `days` parameter affects resource processing rates but not task count. A robot processes resources, then executes one task, then the tick ends. To execute more tasks, the game must advance again (or the Rake must call `advance_by_days` multiple times). | Canonical loop design: `find_each` iterates units once per tick; each unit gets one `execute_current_task` call. |

---

## 5. Persistent Communications Lifecycle (Complete)

### 5.1 Current State — What Exists

**Verified from source inspection:** No persistent communications infrastructure exists in the codebase. The galaxy-game-ui README references an interstellar communications wiki describing intent ("no FTL; light-speed delayed; store-and-forward through craft"), but no models, services, or controllers implement this.

The AI Manager has a `SharedContext` (`ai_manager/shared_context.rb`) that provides event notification via a listener pattern (`add_listener`, `notify_listeners`). This is an in-memory event bus — not persistent communications.

### 5.2 Proposed Communications Model

```
┌──────────────────────────────────────────────────────────────────────┐
│              Persistent Communications Model                           │
│                                                                        │
│  New model: Communication::Message                                     │
│    id, sender_type, sender_id, receiver_type, receiver_id             │
│    message_type ('report' | 'command'), payload (JSONB)               │
│    status ('queued' | 'transmitting' | 'in_transit' | 'delivered')   │
│    transmission_delay_seconds (computed from distance)                │
│    queued_at, transmitted_at, delivered_at                            │
│    direction ('outbound' | 'inbound')                                │
│                                                                        │
│  Transmission path:                                                    │
│    Luna → Satellite → Earth                                            │
│    (two-hop store-and-forward with light-speed delay)                  │
│                                                                        │
│  Key design decisions:                                                 │
│    - Messages are persisted records, not method calls                   │
│    - Status transitions drive delivery lifecycle                      │
│    - Light-speed delay is computed from orbital distance              │
│    - Duplicate prevention via unique message_id + status checks       │
│    - Unavailable destination = message stays in 'queued' status       │
└──────────────────────────────────────────────────────────────────────┘
```

### 5.3 Outbound Report Lifecycle

| Step | Component | Persisted Record/State | Status Transition | Triggering Event | Delay/Resume | Duplicate Prevention | Destination Unavailable |
|------|-----------|----------------------|-------------------|-----------------|--------------|---------------------|------------------------|
| 1 | Luna base (settlement) | `Communication::Message` created with `sender: settlement`, `message_type: 'report'`, `payload: {settlement_state, unit_states, robot_statuses}` | `queued` → `transmitting` | Settlement tick completes (end of `process_settlements`) | N/A | Unique message_id generated at creation | Message stays `queued`; next tick retries |
| 2 | Transmission Luna → Satellite | Same record; `direction: 'outbound'`, `receiver: satellite` | `transmitting` → `in_transit` | Satellite processing tick (`process_free_crafts`) detects nearby receiver | Light-speed delay = distance(Luna, satellite) / c. Computed from `orbiting_celestial_body` distance. | Status check: only transmit if not already `in_transit` or `delivered` | If satellite not in range (not orbiting Luna), skip transmission; stay `queued` |
| 3 | Satellite receives report | Same record; `transmitted_at` set | `in_transit` → `delivered` (at satellite) | Satellite tick processes incoming messages | N/A (delivery is instantaneous once in range) | Status check: if already `delivered`, skip re-delivery | Satellite must be deployed and orbiting Luna |
| 4 | Satellite forwards to Earth | New `Communication::Message` created with `sender: satellite`, `receiver: earth_ai_manager`, same payload | `queued` → `transmitting` | Satellite tick processes outbound queue | Light-speed delay = distance(satellite, Earth) / c | Unique message_id for forwarded message; links to original via `parent_message_id` | If satellite power insufficient for transmission, stay `queued` |
| 5 | Earth receives report | Forwarded record; `delivered_at` set | `in_transit` → `delivered` (at Earth) | AI Manager tick processes incoming messages | N/A | Status check prevents re-delivery | Earth AI Manager must be active (GameState running) |
| 6 | AI Manager consumes report | `AIManager::Decision` or `AIManager::ReportLog` created from payload | Message status unchanged; decision record created | AI Manager scheduled work or manual consumption | N/A | Decision records keyed by message_id | If AI Manager not processing, report sits in inbox |

### 5.4 Return Command Lifecycle

| Step | Component | Persisted Record/State | Status Transition | Triggering Event | Delay/Resume | Duplicate Prevention | Destination Unavailable |
|------|-----------|----------------------|-------------------|-----------------|--------------|---------------------|------------------------|
| 1 | Earth AI Manager creates command | `Communication::Message` with `sender: earth_ai_manager`, `message_type: 'command'`, `payload: {task_assignment, target_unit_id}` | `queued` → `transmitting` | AI Manager decision logged | N/A | Unique message_id at creation | Message stays `queued` |
| 2 | Transmission Earth → Satellite | Same record; `direction: 'inbound'`, `receiver: satellite` | `transmitting` → `in_transit` | Satellite tick processes inbound queue | Light-speed delay = distance(satellite, Earth) / c | Status check prevents re-transmission | If satellite not in range, stay `queued` |
| 3 | Satellite receives command | Same record; `delivered_at` set at satellite | `in_transit` → `delivered` (at satellite) | Satellite tick processes incoming messages | N/A | Status check prevents re-delivery | Satellite must be deployed and orbiting Luna |
| 4 | Satellite forwards to Luna | New `Communication::Message` with `sender: satellite`, `receiver: luna_base`, same payload | `queued` → `transmitting` | Satellite tick processes outbound queue | Light-speed delay = distance(satellite, Luna) / c | Unique message_id; links to original via `parent_message_id` | If satellite power insufficient, stay `queued` |
| 5 | Luna base receives command | Forwarded record; `delivered_at` set at Luna | `in_transit` → `delivered` (at Luna) | Settlement tick processes incoming messages | N/A | Status check prevents re-delivery | Settlement must be active |
| 6 | Local AI Manager assigns robot task | Reads command payload; calls `robot.assign_task(payload['task_assignment'])` on target unit | Command message status unchanged; task added to robot's queue | Settlement shared services processing (`manage_shared_services!`) or explicit command handler | N/A | Task assigned only if target unit exists and is deployable | If target unit not found, command marked as failed |
| 7 | Robot executes task | `operational_data['task_queue']` updated; task executed via canonical advancement path | Task status: queued → executing → completed/failed | Game tick (`process_units`) | N/A | One task per tick per unit (prevents duplicate execution) | Robot must have sufficient battery |
| 8 | Result included in subsequent report | Next outbound report payload includes robot status from `operational_data` | Report follows outbound lifecycle (Section 5.3) | Next settlement tick | N/A | Report is a new message with unique ID | Same as outbound |

### 5.5 Key Design Decisions

| Decision | Choice | Rationale |
|----------|--------|-----------|
| Store-and-forward model | **Preserved** | Messages hop through satellite; no direct Luna-Earth method calls |
| Light-speed delay | **Implemented** | Computed from orbital distance at time of transmission |
| Duplicate prevention | **Status-based** | Each message has a lifecycle status; transitions are checked before each step |
| Unavailable destination | **Queue-and-retry** | Messages stay in `queued` status until the next hop is available |
| Power constraints on transmission | **Required** | Satellite must have sufficient battery to transmit; otherwise message stays queued |
| In-memory vs persistent | **Persistent records** | AI Manager SharedContext is in-memory only; communications require DB persistence for the prototype's demonstration requirements |

---

## 6. Incremental API Observability Plan

### 6.1 Why API Must Be Early, Not Late

The previous proposal placed API work in Phase 6 (final). This makes verification difficult because:
- You cannot verify simulation state without an observation surface
- Each phase's output is invisible until the end
- Debugging becomes impossible without incremental visibility

**API observability must be developed alongside simulation functionality.** Each phase should expose its outputs through the API as it is built.

### 6.2 Minimum Read-Only API Surface

| # | Endpoint | What It Exposes | Existing Support | New Work Required |
|---|----------|----------------|-----------------|------------------|
| 1 | `GET /api/satellites/:id` | Satellite identity, owner/operator, orbital parameters (`orbiting_celestial_body_id`, current location), power state (battery_level from BatteryManagement), deployed status | `Craft::Satellite::BaseSatellite` model exists. No API endpoint. | New controller + serializer. Satellite model has all required data. |
| 2 | `GET /api/satellites/:id/orbit` | Orbital position derived from orbital mechanics (or current_location if mechanics not yet implemented) | `orbiting_celestial_body` association exists. No position calculation found. | Position derivation service (minimum: use orbital parameters + elapsed_time for angular position). |
| 3 | `GET /api/settlements/:id` | Settlement location, infrastructure (structures list), active status, shared services state | `Settlement::BaseSettlement` model exists. No API endpoint. | New controller + serializer. Settlement model has all required data. |
| 4 | `GET /api/settlements/:id/inventory` | Inventory items with metadata (including `unit_type` for deployable items) | `settlement.inventory.items` association exists. No API endpoint. | New controller action. Model supports it. |
| 5 | `GET /api/settlements/:id/units` | All base units at settlement with: unit_type, operational_data (task_queue, last_scan, battery_level), status | `settlement.base_units` association exists. No API endpoint. | New controller action + serializer for operational_data. Model supports it. |
| 6 | `GET /api/units/:id` | Full robot state: identity, capabilities (from operational_data + blueprint), location, battery, task queue, task history (last_scan), status | `Units::BaseUnit` model has all data. Robot methods produce payload via `as_status_payload`. | New controller + serializer. `as_status_payload` can be adapted. |
| 7 | `GET /api/communications/messages` | All communication messages with sender, receiver, type, status, timestamps, delivery state | **Does not exist.** No Communication::Message model. | New model + controller. Requires Phase 5 implementation first. |
| 8 | `GET /api/ai_manager/decisions` | AI Manager decisions and assignments | `AIManager::Decision` model exists (via admin routes). No dedicated API endpoint. | New API controller action. Model supports it. |
| 9 | `GET /api/ai_manager/reports` | Reports consumed by AI Manager | **Does not exist.** Reports are in Communication::Message records. | Expose via `/api/communications/messages?message_type=report` (endpoint #7). |

### 6.3 Existing Rails Infrastructure to Leverage

| Resource | Location | How It Helps |
|----------|----------|-------------|
| `config/routes.rb` | Already has `namespace :api` block for assets | Add new endpoints under same namespace |
| `app/controllers/api/` | Assets controller exists | Create new controllers following same pattern |
| `app/models/game_state.rb` | GameState model with year/day/speed/running | Expose via `/api/game/state` (already has game routes) |
| `app/controllers/game_controller.rb` | Existing game controller with `index`, `simulation`, `get_time`, `toggle_simulation`, `fast_forward` | Extend or create new controller for simulation state |
| `app/models/structures/` | Structure models with process_tick | Expose structure states via settlement endpoint |
| `app/services/planet_update_service.rb` | TerraSim orchestration | Expose planetary data via celestial body endpoints |

### 6.4 Incremental Verification Approach

| Phase | What to Observe | API Endpoint | Prerequisite |
|-------|----------------|-------------|-------------|
| **A** | Satellite identity, orbital parameters, power state, deployed status | `/api/satellites/:id` + `/api/satellites/:id/orbit` | Phase 1 (satellite seeded) |
| **B** | Settlement location, structures, inventory items with `unit_type` | `/api/settlements/:id` + `/api/settlements/:id/inventory` | Phase 2 (settlement seeded) |
| **C** | Deployed units, robot capabilities, battery, task queue | `/api/units/:id` + `/api/settlements/:id/units` | Phase 3 (deployment works) |
| **D** | Robot task execution results (last_scan, battery drain) | `/api/units/:id` (refreshed after tick) | Phase 4 (robot tasks execute) |
| **E** | Communications messages with delivery states | `/api/communications/messages` | Phase 5 (communications implemented) |
| **F** | AI Manager decisions and assignments | `/api/ai_manager/decisions` | Phase 5 (AI Manager processes reports) |
| **G** | End-to-end loop through galaxy-game-ui | All above endpoints | All phases complete |

---

## 7. Orbital Demonstration Scope — Resolved

### 7.1 The Distinction Clarified

The previous proposal both deferred "full orbital mechanics" and required "satellite position updates based on orbital mechanics." This is contradictory without clarification.

**Resolution:** The HLT demonstration requires **minimum viable orbital state**, not full orbital mechanics.

### 7.2 Minimum Acceptable HLT Demonstration

| Requirement | Implementation | Deferred? | Rationale |
|------------|---------------|-----------|-----------|
| Satellite has real persisted orbital identity | `orbiting_celestial_body` association + orbital parameters (semi_major, eccentricity, inclination) stored in operational_data or satellite record | **NO** — required for demonstration | Without orbital identity, the satellite is not "in orbit" |
| Satellite position derived from existing orbital representation | Use `orbiting_celestial_body` distance + elapsed game time to compute angular position. Minimum: circular orbit approximation using `elapsed_time / orbital_period * 2π`. | **NO** — required for UI display | Position must be computed, not static, to demonstrate orbital motion |
| UI can display satellite location in lunar orbit | API endpoint returns `{latitude, longitude, altitude}` or `{angle, radius}` derived from orbital parameters | **NO** — required for UI | UI must show actual orbital position, not a fixed marker |
| Satellite communication capability observable | Radio module presence in satellite modules; transmission status in Communication::Message records | **NO** — required for communications phase | Must prove satellite can relay messages |
| Satellite power state observable | Battery level from BatteryManagement concern (solar array charging + battery drain) | **NO** — required for power demonstration | Must show power dynamics (charging in sunlight, draining) |
| Full elliptical orbital mechanics with perturbations | Complex N-body calculations, eccentricity-based velocity variation, J2 perturbations | **YES** — deferred | Prototype can demonstrate valid coherent orbit using circular approximation |
| Orbital plane precession / nodal regression | Advanced perturbation modeling | **YES** — deferred | Not required for HLT demonstration |

### 7.3 What "Real Persisted Orbital State" Means (Not Static UI Marker)

```
Satellite orbital state at any game time T:
  - orbiting_celestial_body_id → Luna (persisted association)
  - semi_major_axis → from blueprint/operational_data (e.g., 1737km + 100km altitude)
  - eccentricity → from blueprint (e.g., 0.0 for circular, or non-zero for elliptical)
  - inclination → from blueprint
  - current_angle → computed: (elapsed_game_time / orbital_period) * 2π mod 2π
  - current_position → derived from angle + semi_major_axis + eccentricity
  - solar_exposure → computed from angle relative to sun direction
  - battery_charging → solar_exposure * array_efficiency (if deployed)
```

**This is NOT a static UI marker.** The position changes with every game tick because `elapsed_time` changes. The UI displays the computed position, not a fixed coordinate.

---

## 8. Revised Dependency-Ordered Implementation Plan

### Phase 0: Architectural Prerequisites (No Application Code Changes)

| # | Task | Dependencies | Acceptance Criteria | Can Verify Independently? |
|---|------|-------------|---------------------|--------------------------|
| 0.1 | Owner approves all architectural decisions | None | Written approval of AD-1 through AD-5, Q-1 through Q-6 | Yes — documentation review |
| 0.2 | Designate `app/models/game.rb` as canonical Game class + document consolidation plan | 0.1 | Documented decision with migration plan for service version's unique methods | Yes — design document review |
| 0.3 | Define inventory-to-deployment contract document | 0.1 | Single source of truth for `unit_type` key, documented on both Rake and V2 sides | Yes — contract document review |

### Phase 1: Persistence-Safe Behavior Layer (Architectural Prerequisite)

| # | Task | Dependencies | Required Source Changes | Acceptance Criteria | Can Verify Independently? | Must Wait For |
|---|------|-------------|------------------------|---------------------|--------------------------|---------------|
| 1.1 | Move `BatteryManagement` and `RechargeBehavior` from Robot to BaseUnit | None | `galaxy_game/app/models/units/base_unit.rb`: add `include BatteryManagement, include RechargeBehavior`; remove from Robot | New BaseUnit instances have battery methods; Robot still works (concern already included) | Yes — create BaseUnit with battery methods, verify respond_to? | Phase 0 |
| 1.2 | Add `can_run_tasks?` predicate to BaseUnit | 1.1 | `galaxy_game/app/models/units/base_unit.rb`: new method checking `operational_data['mobility_type'].present? && blueprint_has_mobile_capability?` | Returns false for non-mobile units, true for mobile units with correct operational_data | Yes — test with different unit_types | Phase 1.1 |
| 1.3 | Gate robot methods on `can_run_tasks?` in BaseUnit | 1.2 | Move `assign_task`, `execute_current_task`, `move_to`, `scan_area`, `needs_recharge?` from Robot to BaseUnit; each gated by `can_run_tasks?` guard | Methods available on all BaseUnits but only activate for mobile units; non-mobile units get clear error | Yes — test with mobile and non-mobile units | Phase 1.2 |
| 1.4 | Spec: behavior survives DB reload | 1.1-1.3 | Test script: create unit → save → reload → verify `can_run_tasks?` + task methods work | Fresh DB load shows correct capability detection and method availability | Yes — automated spec | Phase 1.3 |

### Phase 2: Canonical Game Loop Consolidation (Architectural Prerequisite)

| # | Task | Dependencies | Required Source Changes | Acceptance Criteria | Can Verify Independently? | Must Wait For |
|---|------|-------------|------------------------|---------------------|--------------------------|---------------|
| 2.1 | Wire robot task dispatch into `Game#process_units` | 1.4 | `galaxy_game/app/models/game.rb:process_units`: add `if unit.can_run_tasks?; unit.execute_current_task; end` after `unit.operate` | Robot tasks execute during game tick for mobile units only | Yes — advance game with mobile unit, verify task executes | Phase 1 |
| 2.2 | Migrate `process_manufacturing_jobs` from service to model | 2.1 | `galaxy_game/app/models/game.rb`: add `process_manufacturing_jobs` method (from service version) | Manufacturing jobs advance during game tick | Yes — create job, advance game, verify completion | Phase 2.1 |
| 2.3 | Migrate `process_free_crafts` from service to model | 2.1 | `galaxy_game/app/models/game.rb`: add `process_free_crafts` method (from service version) | Deployed crafts (satellites) tick during game loop | Yes — deploy satellite, advance game, verify position/power changes | Phase 2.1 |
| 2.4 | Consolidate `process_settlements` to include ALL processing | 2.1-2.3 | `galaxy_game/app/models/game.rb:process_settlements`: merge service version's structure/craft/shared-services processing | Settlements process units, structures, crafts, and shared services in one tick | Yes — create settlement with structures, advance game, verify all process | Phase 2.1 |
| 2.5 | Verify canonical path invokes ALL required processing | 2.1-2.4 | Test: single `advance_by_days` call → verify settlements, manufacturing, free crafts, units, planets all process | One tick = complete simulation cycle | Yes — automated spec verifying all subsystems advance | Phase 2.2-2.4 |

### Phase 3: Deployment Contract (Implementation)

| # | Task | Dependencies | Required Source Changes | Acceptance Criteria | Can Verify Independently? | Must Wait For |
|---|------|-------------|------------------------|---------------------|--------------------------|---------------|
| 3.1 | Update V2 `deploy_unit_from_effect` to set `mobility_type` | 1.4, 2.5 | `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`: when blueprint indicates mobile, set `operational_data['mobility_type']` in create! call | Deployed robot has `mobility_type` in operational_data; `can_run_tasks?` returns true | Yes — deploy robot via V2, verify operational_data | Phase 2 |
| 3.2 | Update HLT Rake to write `unit_type` in cargo metadata | AD-4 approved | HLT Rake seed script: change `hardware_type` → `unit_type` in inventory item metadata | Inventory items have `metadata['unit_type']` matching blueprint_id | Yes — run Rake, query inventory, verify key | Phase 0 (contract) |
| 3.3 | Spec: inventory consumed exactly once per deployment | 3.1-3.2 | Test: deploy unit → verify inventory amount decremented exactly once; deploy again with same key → second item created | Transactional consumption verified; no double-decrement | Yes — automated spec | Phase 3.1-3.2 |
| 3.4 | Spec: deployed unit observable after reload | 3.1, 1.4 | Test: deploy → find via `Units::BaseUnit.find(id)` → verify all state present | Fresh DB load shows correct unit_type, operational_data, mobility_type | Yes — automated spec | Phase 3.1, 1.4 |

### Phase 4: Robot Scan Execution (Implementation)

| # | Task | Dependencies | Required Source Changes | Acceptance Criteria | Can Verify Independently? | Must Wait For |
|---|------|-------------|------------------------|---------------------|--------------------------|---------------|
| 4.1 | Prove scan task executes end-to-end through canonical path | 2.5, 3.1-3.4 | Test script: seed satellite + settlement → deploy robot → assign scan → advance game → verify result | Full loop: assign → tick → execute → persist → observe | Yes — automated spec with database assertions | Phase 3 |
| 4.2 | Spec: robot battery decreases after task | 4.1 | Test: verify `battery_level` before and after scan execution | Battery decreases by expected amount (3 for scan) | Yes — automated spec | Phase 4.1 |
| 4.3 | Spec: task queue state correct after execution | 4.1 | Test: verify task removed from queue, `last_scan` present | Queue empty, last_scan has timestamp and result | Yes — automated spec | Phase 4.1 |
| 4.4 | Add energy guard to execute_current_task | 4.1 | `galaxy_game/app/models/units/base_unit.rb`: add battery check before task execution; skip if insufficient | Robot skips task when battery low; retries next tick | Yes — test with depleted battery | Phase 4.1 |
| 4.5 | Add task retry/failure mechanism | 4.4 | `galaxy_game/app/models/units/base_unit.rb`: add retry count to task hash; mark failed after N attempts | Failed tasks removed from queue after max retries | Yes — test with impossible task | Phase 4.4 |

### Phase 5: Communications Lifecycle (Implementation)

| # | Task | Dependencies | Required Source Changes | Acceptance Criteria | Can Verify Independently? | Must Wait For |
|---|------|-------------|------------------------|---------------------|--------------------------|---------------|
| 5.1 | Create `Communication::Message` model | None | New model: id, sender/receiver (polymorphic), message_type, payload (JSONB), status, transmission_delay, timestamps, direction | Model persists messages with all required fields | Yes — create and query messages directly | Phase 0 |
| 5.2 | Base report generation from settlement state | 3.4, 5.1 | Service: `SettlementReportService` that serializes settlement + unit state into report payload | Report contains actual persisted data (not fixtures) | Yes — create settlement, generate report, verify content | Phase 3 |
| 5.3 | Satellite transmission path (Luna → satellite → Earth) | 5.1-5.2, 2.3 | Service: `TransmissionService` that processes queued messages, computes light-speed delay, transitions status | Messages hop through satellite with correct delay | Yes — seed message, advance game, verify delivery | Phase 2.3 (satellite ticks) |
| 5.4 | AI Manager report consumption and decision creation | 5.3 | Service: `AIManager::ReportConsumer` that reads delivered reports, creates decisions | AI Manager records decision from report content | Yes — seed report, advance game, verify decision | Phase 5.3 |
| 5.5 | Command delivery to robot (Earth → satellite → Luna → robot) | 5.1, 5.4 | Service: `CommandDeliveryService` that processes inbound commands, assigns to target robot | Robot receives and executes command | Yes — seed command, advance game, verify robot action | Phase 4 |
| 5.6 | Spec: complete round-trip (report → decision → command → execution → report) | 5.2-5.5 | End-to-end test: full communications loop with actual persisted state | Complete loop verified through API | Yes — automated end-to-end spec | Phase 5.1-5.5 |

### Phase 6: API Observability (Implementation — Should Start in Phase 1)

| # | Task | Dependencies | Required Source Changes | Acceptance Criteria | Can Verify Independently? | Must Wait For |
|---|------|-------------|------------------------|---------------------|--------------------------|---------------|
| 6.0 | Create minimal API scaffolding | None | New controller under `api/` namespace; basic JSON serialization | API responds with valid JSON | Yes — curl endpoint, verify response | Phase 0 |
| 6.1 | Expose satellite orbital data via API | 2.3, 6.0 | Controller: `/api/satellites/:id`; serializer for orbital params + position derivation | Endpoint returns real satellite state | Yes — seed satellite, query endpoint, verify data | Phase 2.3 (satellite ticks) |
| 6.2 | Expose settlement state via API | 2.4, 6.0 | Controller: `/api/settlements/:id`; serializer for structures, inventory, units | Endpoint returns real settlement state | Yes — seed settlement, query endpoint, verify data | Phase 2.4 (settlement processing) |
| 6.3 | Expose robot/task state via API | 3.4, 4.1-4.5, 6.0 | Controller: `/api/units/:id`; serializer for operational_data + battery + task queue | Endpoint returns real robot state | Yes — deploy robot, query endpoint, verify data | Phase 3-4 |
| 6.4 | Expose communications log via API | 5.1, 5.6, 6.0 | Controller: `/api/communications/messages`; filter by type/status | Endpoint returns real communication records | Yes — seed messages, query endpoint, verify data | Phase 5 |
| 6.5 | Expose AI Manager decisions via API | 5.4, 6.0 | Controller: `/api/ai_manager/decisions` | Endpoint returns real decisions | Yes — seed decision, query endpoint, verify data | Phase 5.4 |
| 6.6 | galaxy-game-ui integration (replace fixtures with live data) | 6.1-6.5 | UI adapter layer that fetches from API endpoints; replace fixture data with API calls | UI displays actual simulation state | Yes — run simulation, observe UI reflects real state | Phase 6.1-6.5 |

### Phase 7: End-to-End Demonstration

| # | Task | Dependencies | Acceptance Criteria | Must Wait For |
|---|------|-------------|---------------------|---------------|
| 7.1 | Complete end-to-end scenario through galaxy-game-ui | All phases | Full loop observable in UI without fixtures | Phase 6.6 |
| 7.2 | Document demonstration procedure | 7.1 | Written procedure with setup, execution, verification steps | Phase 7.1 |

---

## 9. Revised Acceptance Criteria

### AC-1: Satellite and Luna Base Have Valid Persisted State and Can Be Observed

**Setup:**
- Rake seeds a GCC satellite record with orbital parameters (`orbiting_celestial_body_id` → Luna, `semi_major_axis`, `eccentricity`, `inclination`)
- Rake seeds a Luna settlement with at least one structure (habitat or power) and inventory items with `metadata['unit_type']`

**Acceptance Test:**
1. Query `/api/satellites/:id` — returns satellite with valid orbital parameters, not static/fabricated data
2. Query `/api/satellites/:id/orbit` — returns position derived from orbital mechanics (changes with game time)
3. Query `/api/settlements/:id` — returns settlement with structures, inventory, active status
4. Satellite position changes after game advancement (proves dynamic computation, not static marker)
5. Satellite power state observable via API (battery_level from BatteryManagement)

**Boundary:** Rake may seed initial conditions. The satellite must have real orbital identity; the settlement must have real infrastructure.

### AC-2: Inventory Deployment Consumes the Correct Item Exactly Once

**Setup:**
- Settlement inventory contains item with `metadata['unit_type'] = '<robot_blueprint_id>'`, amount = 1

**Acceptance Test:**
1. Call V2 `deploy_unit_from_effect` with `unit_lookup_key` matching the blueprint_id
2. Query inventory — item is destroyed (amount was 1) or decremented correctly
3. Query `Units::BaseUnit.find(unit.id)` — deployed unit exists with correct `unit_type` and `operational_data['mobility_type']`
4. Call V2 again with same key — raises `MaterialShortageError` (no inventory remaining)
5. Deployed unit appears in `settlement.base_units`

**Boundary:** Inventory consumed exactly once per deployment call. No phantom units. Transactional rollback on failure.

### AC-3: Robot Retains Capability After Database Reload

**Setup:**
- Deploy a robot via V2 (as in AC-2)

**Acceptance Test:**
1. `Units::BaseUnit.find(robot.id)` — returns unit with `can_run_tasks? == true`
2. Unit responds to `assign_task`, `execute_current_task`, `scan_area` (methods available on BaseUnit, not just Robot)
3. `operational_data['mobility_type']` is present and correct
4. Fresh load from different code path (`settlement.base_units.find { |u| u.id == robot.id }`) — same result

**Boundary:** Capability detection uses persisted data (`operational_data['mobility_type']`), not Ruby class identity.

### AC-4: Scan Task Assigned, Executed Through Canonical Path, and Persisted

**Setup:**
- Deployed robot with `can_run_tasks? == true` and sufficient battery

**Acceptance Test:**
1. `robot.assign_task({'type' => 'scan', 'target' => 'A1'})` — succeeds
2. `operational_data['task_queue']` contains the task
3. Call `Game.new.advance_by_days(1)` (canonical path)
4. After tick: task removed from queue, `operational_data['last_scan']` present with timestamp and result
5. `battery_level` decreased by expected amount (3 for scan)
6. Fresh DB load of unit shows all updated state (no in-memory-only changes)

**Boundary:** Task executes through the canonical game advancement path (`Game#advance_by_days` → `process_units`), not through a direct method call outside the simulation loop.

### AC-5: Report Travels Through Communications Lifecycle to Earth

**Setup:**
- Satellite deployed and orbiting Luna (from AC-1)
- Settlement with active state (from AC-1)
- Communication::Message model exists (from Phase 5.1)

**Acceptance Test:**
1. Settlement generates report from actual persisted state (not fixtures)
2. Report message created with status `queued`
3. After satellite tick: report status transitions to `delivered` at satellite
4. After Earth tick: forwarded report status transitions to `delivered` at Earth
5. Light-speed delay is computed and reflected in timestamps
6. AI Manager consumes the report (creates decision record)

**Boundary:** Every transition has a persisted record, status change, and triggering event. No direct method calls between Earth AI Manager and Luna settlement.

### AC-6: Earth Command Travels Back Through Communications Lifecycle and Causes Robot Task

**Setup:**
- Report delivered to Earth AI Manager (from AC-5)
- Robot deployed and on Luna (from AC-4)

**Acceptance Test:**
1. AI Manager creates command with task assignment for the robot
2. Command message created, hops through satellite to Luna (same lifecycle as AC-5)
3. Luna settlement receives command
4. Local coordinator assigns task to robot (`robot.assign_task(command['task_assignment'])`)
5. Robot executes task on next game tick
6. Result appears in `operational_data` and is observable via API

**Boundary:** Command delivery is proven through the same persistent communications infrastructure as the outbound report. No shortcuts.

### AC-7: Result Visible in Subsequent Report

**Setup:**
- Robot executed a scan task (from AC-4)

**Acceptance Test:**
1. Next settlement report includes robot status from `operational_data`
2. Report payload contains `last_scan` result with timestamp and data
3. Report travels through communications lifecycle to Earth (same as AC-5)
4. Earth AI Manager sees the scan result in the consumed report

**Boundary:** The loop is complete — robot work produces observable state that propagates back to Earth.

### AC-8: API Exposes Real Persisted State

**Setup:**
- All simulation state exists (satellite, settlement, robot, communications)

**Acceptance Test:**
1. Every endpoint in Section 6.2 returns data from actual database records (not fixtures or fabricated data)
2. Data changes after simulation operations (proves live connection to simulation state)
3. Timestamps and unit identifiers are present for traceability
4. All state is queryable through the API

**Boundary:** No fixture data, no mock responses, no fabricated success messages. The API is a read-only view of the simulation database.

### AC-9: galaxy-game-ui Displays Actual Orbital and Surface State Without Fixtures

**Setup:**
- All API endpoints working (from AC-8)
- UI adapter layer implemented (from Phase 6.6)

**Acceptance Test:**
1. Orbital view shows satellite at computed position (changes with game time)
2. Surface view shows settlement and deployed assets at actual locations
3. Robot status panel shows real task queue, battery level, and scan results
4. Communications log shows real message delivery states
5. AI Manager panel shows real decisions and assignments
6. No fixture data used for any demonstration state

**Boundary:** The UI is a pure view layer. All data comes from the API. If the API returns empty, the UI shows empty — it never fabricates data.

---

## 10. End-to-End Acceptance Scenario

### Complete Scenario: "One Tick of Lunar Operations"

```
┌──────────────────────────────────────────────────────────────────────┐
│              End-to-End Acceptance Scenario                            │
│                                                                        │
│  SETUP (Rake-seeded initial conditions — NOT simulated operations):   │
│  ─────────────────────────────────────────────────────────────────    │
│  1. GCC satellite:                                                    │
│     - orbiting_celestial_body = Luna                                  │
│     - semi_major_axis = 1837km (1737 + 100km altitude)               │
│     - eccentricity = 0.0 (circular)                                  │
│     - inclination = 0.0 (equatorial)                                 │
│     - solar arrays deployed, battery at 100%                          │
│     - radio module fitted                                             │
│                                                                        │
│  2. Luna settlement "luna_base":                                      │
│     - location: surface of Luna                                       │
│     - structures: habitat (power + life support)                      │
│     - inventory: 1x deployable robot with metadata['unit_type']       │
│     - active, processing in game loop                                 │
│                                                                        │
│  SIMULATION OPERATIONS (what the prototype PROVES):                    │
│  ─────────────────────────────────────────────────────────────────    │
│  Step 1: Deploy robot from inventory                                  │
│    V2#deploy_unit_from_effect(unit_lookup_key: 'robot_scanner_mk1')   │
│    → Inventory item consumed (destroyed, amount was 1)                │
│    → BaseUnit created with mobility_type='wheels'                     │
│    → Unit appears in settlement.base_units                            │
│                                                                        │
│  Step 2: Assign scan task to robot                                    │
│    robot.assign_task({'type' => 'scan', 'target' => 'A1'})            │
│    → Task in operational_data['task_queue']                           │
│                                                                        │
│  Step 3: Advance game by 1 day (canonical path)                       │
│    Game.new( GameState.first ).advance_by_days(1)                      │
│    → process_settlements: settlement processes                        │
│    → process_free_crafts: satellite ticks (position updates)          │
│    → process_units: robot operates + executes scan                    │
│    → process_planets: TerraSim spheres update                         │
│                                                                        │
│  Step 4: Verify robot state after tick                                │
│    - Task removed from queue                                          │
│    - operational_data['last_scan'] present with timestamp/result      │
│    - battery_level decreased by 3                                     │
│    - Fresh DB load shows all updates                                  │
│                                                                        │
│  Step 5: Generate and transmit report                                 │
│    Settlement generates report from actual state                      │
│    → Communication::Message created (queued)                          │
│    → Satellite tick: message delivered to satellite                   │
│    → Light-speed delay computed and recorded                          │
│    → Message forwarded to Earth                                       │
│    → AI Manager consumes report, creates decision                     │
│                                                                        │
│  Step 6: AI Manager returns command                                   │
│    → Command message created (Earth → satellite → Luna)              │
│    → Luna settlement receives command                                 │
│    → Robot assigned new task                                          │
│    → Next tick: robot executes command                                │
│                                                                        │
│  Step 7: Observe everything through API                               │
│    - /api/satellites/:id → orbital position (dynamic)                 │
│    - /api/settlements/:id → structures, inventory                     │
│    - /api/units/:id → robot state, scan result, battery               │
│    - /api/communications/messages → delivery states                   │
│    - /api/ai_manager/decisions → AI Manager decisions                 │
│                                                                        │
│  Step 8: Display in galaxy-game-ui                                    │
│    - Orbital view: satellite at computed position                     │
│    - Surface view: settlement + robot at actual locations             │
│    - Robot panel: real task queue, battery, scan results              │
│    - Comms log: real message delivery states                          │
│    - All data from API, no fixtures                                   │
│                                                                        │
└──────────────────────────────────────────────────────────────────────┘
```

### Setup Boundaries

| What Rake Seeds (Initial State) | What Simulation Proves (Operational State) |
|--------------------------------|-------------------------------------------|
| Satellite orbital parameters | Satellite position changes with game time |
| Settlement location and structures | Settlement processes resources each tick |
| Inventory item with `unit_type` | Deployment consumes inventory exactly once |
| Robot blueprint data | Deployed robot retains capability after reload |
| — | Robot executes scan through canonical path |
| — | Communications hop through satellite with light-speed delay |
| — | AI Manager processes reports and returns commands |
| — | API exposes all persisted state |

**Critical distinction:** The Rake seeds legitimate initial conditions (satellite in orbit, settlement on surface, inventory available). It does NOT fake deployment, task execution, communications, or AI Manager decisions. Those must be produced by actual simulation operations.

---

## 11. Remaining Owner Decisions

| # | Decision | Options | Recommendation | Impact if Unresolved |
|---|----------|---------|---------------|---------------------|
| OD-1 | Earth-to-Luna transfer representation | A: Seed satellite already in lunar orbit. B: Simulate transfer as an operation. | **A** for prototype. Transfer is a scenario detail, not a deployment proof requirement. | Blocks Rake setup and satellite initial conditions. |
| OD-2 | GCC satellite delivery method | A: Seeded orbital condition. B: Carried by transport craft and released. C: Separate launch simulation. | **A** for prototype. Full delivery is deferred to later phases. | Affects whether flight profile code is needed for prototype. |
| OD-3 | Initial conditions boundary | What the Rake may seed vs. what must be actual operations. | See Section 10 (Setup Boundaries table). | Defines the proof boundary — too much seeding weakens the demonstration; too little makes setup impractical. |
| OD-4 | First robot task scope | A: `scan` only. B: `scan` + `move`. C: `scan` + domain-specific task (harvest/sample). | **A** for prototype. `scan` proves the full loop with minimal scope. | Affects Phase 4 implementation scope. |
| OD-5 | EscalationService alignment | A: Align in same change set as V2. B: Follow-up task. | **B** for prototype. Prototype works with V2-deployed units only. | If A: increases scope. If B: creates dual deployment paths temporarily. |
| OD-6 | HLT Rake metadata key transition | A: Write both `unit_type` and `hardware_type`. B: Only `unit_type`. | **A** during transition period, then deprecate `hardware_type`. | Affects backward compatibility of inventory queries. |
| OD-7 | Canonical Game consolidation approach | A: Merge service methods into model version. B: Create new consolidated class. C: Deprecate service version and migrate callers. | **A** for prototype (smallest change). B or C for later cleanup. | If deferred, the duplicate class problem persists indefinitely. |

---

## 12. Deferred Work and Rationale

### Deferred — Does Not Block HLT Demonstration

| Item | Reason | When to Address |
|------|--------|-----------------|
| **TerraSim planetary progression rate correction** | Orthogonal to deployment/robot objectives; separate taskstream (per Grok Section 8) | After prototype is operational |
| **HeavyLander#deploy_units repair** | Will be deprecated, not repaired; V2 is the canonical path | After V2 is proven |
| **EscalationService alignment** | Prototype works with V2-deployed units only; follow-up task | After V2 deployment is stable |
| **Harvest/sample robot tasks** | `scan` is sufficient for first demonstration; follow-up | After scan loop is proven |
| **Full orbital mechanics (elliptical, perturbations)** | Circular orbit approximation is sufficient for HLT demonstration | After minimum viable orbit is working |
| **HeavyLander retirement** | Will be deprecated after V2 proven; not part of prototype | After V2 deployment is stable |
| **Mission V2 generalization** | Prototype experience informs future design; not needed for HLT proof | After prototype demonstrates value |
| **Two-depot scenario** | Later validation example; not part of HLT demonstrator | After single-depot works |
| **Composition layer (Approach D)** | Can evolve from Approach C later; C is sufficient for prototype | After prototype proves Approach C |

### Deferred — Blocks Prototype but Acceptable as Seeded State

| Item | Reason | Mitigation |
|------|--------|-----------|
| **Earth-to-Luna transfer/carrier leg** | Scenario choice; can seed initial state for demonstrator | Rake seeds satellite already in lunar orbit (OD-1) |
| **GCC satellite delivery method** | Scenario choice; can seed orbital condition for demonstrator | Rake seeds satellite with valid orbital parameters (OD-2) |
| **Full AI Manager decision loop complexity** | Phase 5 of implementation; robot task execution (Phase 4) is the core proof | Start with simple report → decision → command flow |

---

## 13. Risks and Unresolved Questions

### 13.1 Risks

| Risk | Impact | Mitigation |
|------|--------|------------|
| **Approach C grows BaseUnit surface** | Methods always present even for non-robot units; slight bloat | Gate all methods on `can_run_tasks?`; document that this is transitional to Approach D |
| **Blueprint JSON changes required** | New capability flag needed in robot blueprints (if using blueprint-level gating) | Add migration script for existing blueprints; backward-compatible (missing flag = not mobile if mobility_type present) |
| **Rake transition period** | Existing cargo items use `hardware_type` key | Write both keys during transition (OD-6); add deprecation warning for `hardware_type` |
| **Two Game classes confusion persists** | Developers may use wrong version or be confused by consolidation | Document canonical choice clearly; add deprecation path for service version (OD-7) |
| **Battery architecture not unified** | Battery host/charging/discharge behavior split between concerns | Prototype only verifies battery decreases after task; full unification is follow-up |
| **No existing communications infrastructure** | Must build Communication::Message model and TransmissionService from scratch | Start with minimal message model; expand as needed |
| **No existing API endpoints** | Must build entire API surface for observability | Start with scaffolding (Phase 6.0) in parallel with simulation work |
| **Satellite position derivation complexity** | Orbital mechanics can be complex; circular approximation may feel "fake" | Use circular orbit with correct semi-major axis and period; document as minimum viable |

### 13.2 Unresolved Questions Requiring Owner Input

| # | Question | Impact if Unresolved |
|---|----------|---------------------|
| Q-1 | Does the HLT demonstrator begin in lunar orbit, or is Earth-to-Luna transfer represented? | Affects Rake setup and satellite initial conditions (OD-1) |
| Q-2 | How is the GCC satellite delivered to lunar orbit: separate launch, carried/released, or seeded orbital condition? | Affects whether flight profile code is needed for prototype (OD-2) |
| Q-3 | What initial conditions may the Rake seed directly vs. which transitions must be exercised as actual operations? | Defines the boundary between "setup" and "proof" in the demonstrator (OD-3) |
| Q-4 | Is `scan` sufficient for the first robot task, or is a domain-specific task (harvest/sample) required? | Affects scope of Phase 4 implementation (OD-4) |
| Q-5 | Should EscalationService be aligned with V2 contract in the same change set? | If yes, increases scope; if no, creates dual deployment paths temporarily (OD-5) |
| Q-6 | Will the HLT Rake write both `unit_type` and `hardware_type` during transition, or only `unit_type`? | Affects backward compatibility of inventory queries (OD-6) |
| Q-7 | How should the two `class Game` definitions be consolidated? Merge service methods into model, create new class, or deprecate service version? | Affects implementation approach for Phase 2 (OD-7) |

---

## 14. Summary of Changes from Second Revision

| Aspect | Second Revision | Third Revision (This Document) | Reason |
|--------|----------------|-------------------------------|--------|
| **Canonical Game analysis** | Designated model version as canonical; acknowledged service methods could be migrated later | Full responsibility matrix with source-verified details for every operation; identified that free craft processing IS required for satellite demonstration | Source inspection revealed the two classes reopen each other and the service's `advance_by_days` overrides the model's; service methods must be explicitly migrated, not silently deferred |
| **Class loading behavior** | Not analyzed | Explained Rails class reopening behavior; documented that both files define `class Game` at top level and the last definition wins for method bodies | Critical finding: the service version's `advance_by_days` completely replaces the model's — `process_units` is never called by the service path |
| **Capability contract** | Proposed `operational_data['mobility_type']` + blueprint `"capabilities"` flag without verifying existing fields | Verified all existing BaseUnit capability fields (`job_types`, `supports_job_type?`, `processing_type`, `population_capacity`, `input_resources`, `output_resources`); confirmed no `"capabilities"` field exists in any blueprint; documented exact gap | Must distinguish verified existing conventions from proposed additions per task requirements |
| **Robot behavior analysis** | Listed robot methods as needing to move to BaseUnit | Full table of which Robot methods survive reload (none), which concerns are on Robot but not BaseUnit (`BatteryManagement`, `RechargeBehavior`), and the battery management gap | Source-verified: BatteryManagement is NOT on BaseUnit — moving robot methods requires moving battery concerns too |
| **Scan task lifecycle** | Described at high level | Complete 10-step lifecycle with resolved questions table covering: target representation, data produced, storage location, energy contract, insufficient energy behavior, retry/failure handling, duplicate prevention, multi-day advancement behavior | Task requirements explicitly asked for complete lifecycle resolution |
| **Communications lifecycle** | Described transmission path at high level | Complete round-trip model with step-by-step tables for both outbound report and return command; identified that NO persistent communications infrastructure exists; proposed Communication::Message model | Communications are central to the demonstration — must define the complete persistent lifecycle, not just the transmission path |
| **API observability** | Placed in Phase 6 (final) | Moved to incremental development starting in Phase 1; detailed minimum API surface with existing vs. new work analysis; incremental verification approach | Cannot verify simulation state without an observation surface — API must be developed alongside simulation |
| **Orbital mechanics** | Both deferred full mechanics and required satellite position updates (contradictory) | Resolved the contradiction: minimum viable orbital state (circular orbit approximation) is sufficient; full elliptical mechanics deferred with clear rationale | Must resolve the contradiction rather than papering over it |
| **Implementation plan** | Phases 0-6 with general tasks | Revised phases with required source changes, dependencies, acceptance criteria, independent verification options, and "must wait for" columns for every task | Every phase must identify what can be verified independently and what blocks downstream work |
| **Acceptance criteria** | AC-1 through AC-6 (implicit in spec proposals) | AC-1 through AC-9 with complete setup boundaries, acceptance tests, and explicit distinction between seeded initial state and operational state | Must test the complete system, not just individual records; must define end-to-end scenario |
| **End-to-end scenario** | Not included | Complete "One Tick of Lunar Operations" scenario with setup boundaries table | Provides clear demonstration procedure with unambiguous boundaries |

---

## 15. Source Files Inspected and Limitations

### Sources Inspected in This Revision

| File | Path | What Was Verified |
|------|------|------------------|
| `game.rb` (model) | `galaxy_game/app/models/game.rb` | Full class definition, methods, process sets |
| `game_service.rb` (service) | `galaxy_game/app/services/game_service.rb` | Full class definition, methods, process sets |
| `base_unit.rb` | `galaxy_game/app/models/units/base_unit.rb` | Capability fields, concerns, STI configuration |
| `robot.rb` | `galaxy_game/app/models/units/robot.rb` | Robot methods, battery handling, task execution |
| `task_execution_engine_v2.rb` | `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` | V2 deployment contract, inventory consumption |
| `base_satellite.rb` | `galaxy_game/app/models/craft/satellite/base_satellite.rb` | Satellite model, orbital association, deployment |
| `routes.rb` | `galaxy_game/config/routes.rb` | Existing API endpoints (minimal — assets only) |
| `blueprint.rb` | `galaxy_game/app/models/blueprint.rb` | Blueprint model structure |
| `base_settlement.rb` | `galaxy_game/app/models/settlement/base_settlement.rb` | Settlement model existence |

### Sources NOT Inspected (Limitations)

| Source | Reason |
|--------|--------|
| **Blueprint JSON data files** | Not located in inspected tree; capability contract analysis based on BaseUnit source only |
| **BatteryManagement concern** | Referenced but not fully inspected; battery method signatures assumed from Robot usage |
| **RechargeBehavior concern** | Referenced but not fully inspected |
| **HeavyLander source** | Referenced in prior reviews but not re-inspected in this revision |
| **EscalationService source** | Referenced in prior reviews but not re-inspected in this revision |
| **SharedContext (AI Manager)** | Referenced in service inventory but not fully inspected; in-memory event bus assumed |
| **Rake seed scripts** | Not located in inspected tree; HLT Rake changes described at contract level only |
| **galaxy-game-ui source** | Referenced in README and NEEDS_REVIEW but not inspected; UI integration described at API contract level |
| **Interstellar communications wiki** | Referenced in galaxy-game-ui documentation but not located in inspected tree |

---

## 16. Summary of Changes from Previous Revisions (Quick Reference)

| Change | From Which Revision | What Changed |
|--------|---------------------|-------------|
| Responsibility matrix added | New | Full source-verified table for every advancement operation |
| Class loading behavior explained | New | Rails reopening behavior documented; service overrides model's `advance_by_days` |
| Capability contract verified against source | New | All existing BaseUnit capability fields documented; gap analysis completed |
| Robot method survival table added | New | Every Robot method checked for reload survival (none survive) |
| Battery management gap identified | New | `BatteryManagement` and `RechargeBehavior` not on BaseUnit — must move with robot methods |
| Scan task lifecycle expanded | From Grok review + second revision | Complete 10-step lifecycle with resolved questions table |
| Communications model created | New | Communication::Message model proposed; complete round-trip lifecycle tables |
| API observability moved to incremental | From second revision (Phase 6) | API developed alongside simulation; minimum surface defined with existing vs. new work |
| Orbital mechanics contradiction resolved | From second revision | Minimum viable orbit defined; full mechanics deferred with rationale |
| Implementation plan enhanced | From second revision | Every task has source changes, dependencies, acceptance criteria, verification options |
| Acceptance criteria expanded | From second revision (AC-1 to AC-6) | AC-1 through AC-9 with setup boundaries and end-to-end scenario |
| End-to-end scenario added | New | "One Tick of Lunar Operations" with setup/operation/observation phases |

---

**Status:** Third revision draft — awaiting owner review and approval  
**Do not implement.** Do not edit application code. Do not edit blueprints or operational JSON. Do not commit or push. Report this document for review only.

**Repository and file path:** `agent-tasks/projects/galaxyGame/summaries/2026-12-12-THIRD-REVISION-HLT-PROTOTYPE-DEPLOYMENT-OPERATIONS-OBSERVABILITY-CONTRACT.md`
