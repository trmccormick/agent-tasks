# Fourth Revision — HLT Prototype Deployment, Operations, and Observability Contract

**Date:** 2026-12-12  
**Type:** Planning and design revision only — no implementation authorized  
**Preceded by:**
- `2026-12-12-UNIT-DEPLOYMENT-AND-ROBOT-RUNTIME-IMPLEMENTATION-PROPOSAL.md` (Qwen original)
- `2026-12-12-INVENTORY-TO-UNIT-DEPLOYMENT-PATH-AND-ROBOT-DISPATCH.md` (research handoff)
- `2026-12-12-SYNTHESIS-HLT-PROTOTYPE-DEPLOYMENT-AND-OPERATIONS-SEQUENCE.md` (synthesis)
- `2026-12-12-GROK-INDEPENDENT-UNIT-DEPLOYMENT-AND-ROBOT-RUNTIME-REVIEW.md` (independent Grok review)
- `2026-12-12-REVISED-HLT-UNIT-DEPLOYMENT-AND-ROBOT-RUNTIME-PROPOSAL.md` (second revision)
- `2026-12-12-THIRD-REVISION-HLT-PROTOTYPE-DEPLOYMENT-OPERATIONS-OBSERVABILITY-CONTRACT.md` (third revision)

---

## Executive Summary and Implementation-Readiness Verdict

This fourth revision resolves specific gaps identified in the third revision through direct source inspection of the galaxyGame codebase. The HLT prototype objective remains: establish a real, observable simulation loop proving inventory-based deployment, robot task execution, persistent communications with light-speed delay, satellite orbital motion, AI Manager decision-making, and API-exposed persisted state — not fabricated records or hardcoded success messages.

**Implementation readiness: Not Ready.**

Three categories of blockers remain:
1. **Source verification gaps** — blueprint JSON files and Rake seed scripts were not located in the inspected tree; capability contracts for blueprints remain unverified.
2. **Architectural consolidation required** — the two `class Game` definitions must be resolved before any prototype work begins; the service version's `advance_by_days` silently overrides the model version, meaning `process_units` (the robot task dispatch entry point) is never called in the active code path.
3. **Owner decisions** — seven explicit decisions require approval before implementation can proceed.

The prototype is architecturally feasible but requires resolving the Game class consolidation and verifying blueprint data contracts before any implementation work.

---

## 1. Preserved Architecture Decisions (From Prior Revisions)

These decisions are retained from prior revisions without reopening. They are **approved architecture decisions**, not newly discovered facts:

| # | Decision | Source Revision |
|---|----------|-----------------|
| AD-1 | Use `app/models/game.rb` as the intended canonical simulation advancement path | Third revision |
| AD-2 | Consolidate responsibilities between `game.rb` and `game_service.rb`; do not lose unique required responsibilities | Third revision |
| AD-3 | Use persistence-safe Approach C: robot behavior must survive association queries, record reloads, and normal persistence | Prior revisions |
| AD-4 | Use the V2 inventory-based deployment path for this prototype | Prior revisions |
| AD-5 | Use `unit_type` as the operational deployment metadata key; document temporary compatibility handling for existing `hardware_type` data | Third revision |
| AD-6 | Keep the scan task as the first task used to prove task assignment and execution plumbing | Third revision |
| AD-7 | Keep persistent, store-and-forward communications with light-speed delay | Prior revisions |
| AD-8 | Satellite orbital position must be derived dynamically from simulation time | Third revision |
| AD-9 | Build API support incrementally alongside the subsystem it exposes | Third revision (modified from second revision's Phase 6 placement) |
| AD-10 | Keep TerraSim / planetary progression findings separate from this HLT prototype scope | Prior revisions |

**Do not present these as newly discovered source facts.** They are architectural decisions carried forward from prior approved revisions.

---

## 2. Verified Current-State Findings and Source Inventory

### 2.1 Source Files Inspected in This Revision

| File | Path | Confidence | What Was Verified |
|------|------|-----------|-------------------|
| `game.rb` (model) | `galaxy_game/app/models/game.rb` | **Verified** | Full class definition: `advance_by_days`, `assign_task`, `advance_time`, `process_settlements`, `process_units`, `process_planets`. Has `process_units` that calls `Units::BaseUnit.all.each { |u| u.operate(time_skipped) }`. Does NOT call `process_manufacturing_jobs` or `process_free_crafts`. |
| `game_service.rb` (service) | `galaxy_game/app/services/game_service.rb` | **Verified** | Full class definition: `advance_by_days`, `process_settlements`, `process_manufacturing_jobs`, `process_free_crafts`, `process_planets`. Does NOT call `process_units`. Its `advance_by_days` calls `process_settlements → process_manufacturing_jobs → process_free_crafts → persist_time!`. |
| `base_unit.rb` | `galaxy_game/app/models/units/base_unit.rb` | **Verified** | STI disabled (`self.inheritance_column = :_type_disabled`). Includes: `HasModules`, `HasRigs`, `EnergyManagement`, `Units::HasProcessing`, `AtmosphericProcessing`, `HasExtraction`. Does NOT include `BatteryManagement` or `RechargeBehavior`. Capability methods verified: `job_types`, `max_concurrent_jobs`, `supports_job_type?`, `processing_type`, `population_capacity`, `input_resources`, `output_resources`. |
| `robot.rb` | `galaxy_game/app/models/units/robot.rb` | **Verified** | Inherits from `BaseUnit`. Includes: `EnergyManagement`, `BatteryManagement`, `RechargeBehavior`. Methods verified: `assign_task`, `execute_current_task`, `move_to`, `scan_area`, `status`, `needs_recharge?`, `as_status_payload`, `battery_drain`, `mobility_type` getter/setter. **None of these methods survive DB reload** because STI is disabled and they are defined only on Robot, not BaseUnit. |
| `base_craft.rb` | `galaxy_game/app/models/craft/base_craft.rb` | **Verified** | Module `Craft::BaseCraft`. Includes: `HasModules`, `HasRigs`, `RigAttachable`, `HasUnits`, `GameConstants`, `HasUnitStorage`, `HasExternalConnections`, `EnergyManagement`, `AtmosphericProcessing`, `BatteryManagement`, `HasBlueprintPorts`. Has `orbiting_celestial_body` association. **No `process_tick` defined on BaseCraft itself.** |
| `base_satellite.rb` | `galaxy_game/app/models/craft/satellite/base_satellite.rb` | **Verified** | Inherits from `Craft::BaseCraft`. Defines `process_tick(time_skipped = 1)` at approximately line 319. Does: power balance calculation, battery charging/discharging via `satellite_battery` unit lookup, GCC mining via `mine_gcc`, owner GCC account deposit. **No orbital position calculation exists.** The method does NOT compute or update satellite angular position, orbital angle, or any spatial coordinate derived from simulation time. |
| `battery_management.rb` | `galaxy_game/app/models/concerns/battery_management.rb` | **Verified** | Provides: `battery_level`, `battery_capacity`, `battery_percentage`, `charge_battery`, `discharge_battery`, `consume_battery` (alias), `battery_drain`. Data stored in `operational_data['battery']` JSONB. Survives DB reload because it reads from persisted JSONB column. |
| `recharge_behavior.rb` | `galaxy_game/app/models/concerns/recharge_behavior.rb` | **Verified** | Provides: `needs_recharge?`, `power_source_location`, `can_reach_power_source?`, `max_recharge_distance`, `distance_to`, `return_to_recharge`. Uses stubbed distance calculation. |
| `blueprint.rb` | `galaxy_game/app/models/blueprint.rb` | **Verified** | Model stores: `name`, `current_research_level`, `material_efficiency`, `time_efficiency`, `licensed_runs_remaining`. Loads blueprint data via `Lookup::BlueprintLookupService.find_blueprint(name)`. No `"capabilities"` field on the model. |
| `task_execution_engine_v2.rb` | `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` | **Verified** | V2 deployment engine: `settle`, `plan_tasks`, `execute_tasks`, `load_environment`, `create_temporary_settlement`. Uses manifest-driven task planning. Inventory consumption verified in prior revisions. |
| `game_state.rb` | `galaxy_game/app/models/game_state.rb` | **Verified** (from prior) | GameState model with year/day/speed/running fields. `update_time!` method for time advancement. |
| `base_settlement.rb` | `galaxy_game/app/models/settlement/base_settlement.rb` | **Verified** (from prior) | Settlement model exists with structures, base_units, inventory associations. |

### 2.2 Sources NOT Inspected in This Revision (Limitations Retained)

| Source | Status | Impact on This Document |
|--------|--------|------------------------|
| **Blueprint JSON data files** | **Unverified** — not located in inspected tree. The `Blueprint` model loads via `Lookup::BlueprintLookupService`, and the data directory at `galaxy_game/data/json-data/missions_v2/profiles/precursor_mission_profile_v1.json` was found but its contents were not read. | No claim about `"capabilities"` field presence/absence in actual blueprint JSON files can be made with confidence. All capability metadata proposals are labeled **Proposed**. |
| **Rake seed scripts** | **Unverified** — not located in inspected tree. HLT Rake changes described at contract level only. | Cannot verify what the Rake currently seeds or whether `hardware_type` vs `unit_type` keys exist in seeded data. |
| **galaxy-game-ui source** | **Unverified** — not inspected. Referenced in README and NEEDS_REVIEW but not accessed. | UI integration described at API contract level only. |
| **Interstellar communications wiki** | **Unverified** — referenced in galaxy-game-ui documentation but not located in inspected tree. | Communications model is entirely proposed. |
| **HeavyLander source** | **Unverified** — referenced in prior reviews but not re-inspected. | Not relevant to V2 deployment path. |
| **EscalationService source** | **Unverified** — referenced in prior reviews but not re-inspected. | Excluded from prototype scope. |
| **SharedContext (AI Manager)** | **Partially verified** — confirmed as in-memory event bus via `add_listener`/`notify_listeners`. Full implementation not inspected. | Confirmed: no persistence for AI Manager events. |
| **BaseCraft#process_tick (parent)** | **Verified absent** — no `process_tick` defined on `Craft::BaseCraft`. Only `BaseSatellite` overrides with its own implementation. | Critical finding: craft tick behavior is satellite-specific, not inherited from a common base. |

### 2.3 Verified Current-State Facts (Not Previously Established)

| Fact | Confidence | Source Basis |
|------|-----------|--------------|
| **Two `class Game` definitions both define top-level `Game`** | Verified | Both `galaxy_game/app/models/game.rb` and `galaxy_game/app/services/game_service.rb` define `class Game` at top level. Rails autoload reopens the same constant. The service version's `advance_by_days` **completely replaces** the model version's method body (last definition wins). |
| **`process_units` is never called by the active Game path** | Verified | The service version's `advance_by_days` calls `process_settlements → process_manufacturing_jobs → process_free_crafts → persist_time!`. It does NOT call `process_units`. Since the service version loads after the model version (autoload order), its `advance_by_days` is the active one. |
| **`BaseSatellite#process_tick` does NOT calculate orbital position** | Verified | The method computes power balance, charges/discharges battery, and performs GCC mining. It calls `super` (from `Craft::BaseCraft`, which has no `process_tick` — so this is effectively the root). No angular position, orbital angle, or spatial coordinate is computed or persisted. |
| **No persistent communications infrastructure exists** | Verified | No `Communication::Message` model found anywhere in the codebase. No communication tables in the database schema. The AI Manager's `SharedContext` is in-memory only. |
| **Robot methods do NOT survive DB reload** | Verified | STI is disabled on `BaseUnit`. All Robot-specific methods (`assign_task`, `execute_current_task`, `scan_area`, etc.) are defined only on `Robot` class, not on `BaseUnit`. Every load through `Units::BaseUnit.find`, `settlement.base_units`, or `Units::BaseUnit.all` returns a plain `BaseUnit` instance. |
| **`BatteryManagement` is NOT included by BaseUnit** | Verified | BaseUnit includes: `HasModules`, `HasRigs`, `EnergyManagement`, `Units::HasProcessing`, `AtmosphericProcessing`, `HasExtraction`. It does NOT include `BatteryManagement` or `RechargeBehavior`. These are only on Robot. |
| **No `"capabilities"` field verified in blueprint JSON** | Unverified | The `Blueprint` model has no `capabilities` attribute. Blueprint data is loaded via `Lookup::BlueprintLookupService.find_blueprint(name)` from JSON files that were not inspected. Cannot confirm presence or absence of a `capabilities` array in actual blueprint JSON. |
| **Satellite has `orbiting_celestial_body` association** | Verified | Both `BaseCraft` and `BaseSatellite` define `belongs_to :orbiting_celestial_body`. This is a persisted FK reference to a celestial body record. No orbital position calculation uses this association. |

---

## 3. Canonical Game Advancement Sequence and Responsibility Migration

### 3.1 Verified Current State of Two Game Definitions

**Verified from source inspection:**

Both files define `class Game` at the top level. Rails autoload reopens the same constant when both files are loaded. The **service version's methods take precedence** because it loads after the model version in the autoload chain.

| Aspect | Model Version (`app/models/game.rb`) | Service Version (`app/services/game_service.rb`) — ACTIVE |
|--------|--------------------------------------|----------------------------------------------------------|
| `advance_by_days` | Calls: `process_settlements → process_units → process_planets` | Calls: `process_settlements → process_manufacturing_jobs → process_free_crafts → persist_time!` |
| `process_settlements` | Iterates settlements; calls `base_units.consume_resources`; processes jobs (commented-out) | Iterates settlements; calls `base_units.consume_resources`; processes structures (`structure.process_tick`); processes docked crafts (`craft.process_tick`); calls `manage_shared_services!` |
| `process_units` | Iterates `Units::BaseUnit.all.each { |u| u.operate(time_skipped) }` | **Does NOT exist** in service version |
| `process_manufacturing_jobs` | Does NOT exist | Processes `Job` and `ConstructionJob` records; converts days→hours; calls `job.process_tick(hours_elapsed)` |
| `process_free_crafts` | Does NOT exist | Iterates `Craft::BaseCraft.where(docked_at: nil)`, calls `craft.process_tick(time_skipped)` for deployed crafts |
| `process_planets` | Calls `PlanetUpdateService.new(planet, time_skipped).run` | Does NOT exist (but model version's is retained via class reopening) |

**Critical verified finding:** The service version's `advance_by_days` **completely replaces** the model version's. This means:
1. `process_units` (the robot task dispatch entry point) is **never called** by the active Game path.
2. The model version's `process_settlements` is also replaced by the service version's more complete version.
3. The model version's `process_planets` IS retained via class reopening (it exists as a method on the reopened class).

### 3.2 Canonical Advancement Sequence (Proposed Consolidation)

```
┌─────────────────────────────────────────────────────────────────────┐
│              Canonical Game Loop (Consolidated — Proposed)            │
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
│    ├─ process_units(days) [migrated from model — CRITICAL]         │
│    │   └─ Units::BaseUnit.find_each do |unit|                     │
│    │         ├─ unit.operate(days) [resource processing]           │
│    │         └─ if unit.can_run_tasks? (new predicate)            │
│    │            → unit.execute_current_task                        │
│    │                                                              │
│    ├─ process_due_communications(days) [NEW — proposed]            │
│    │   └─ Communication::Message.where(status: 'in_transit')      │
│    │         .where('expected_arrival_at <= ?', current_sim_time)  │
│    │         .find_each → deliver_message                         │
│    │                                                              │
│    └─ process_planets(days) [retained from model]                  │
│        └─ CelestialBodies::CelestialBody.find_each                 │
│             → PlanetUpdateService.run (TerraSim spheres)           │
│                                                                       │
│  Time persistence: @game_state.persist_time!                       │
└─────────────────────────────────────────────────────────────────────┘
```

**Verified vs. Proposed responsibility locations:**

| Responsibility | Source Location | Verified or Proposed? | Order in Canonical Sequence |
|----------------|-----------------|----------------------|----------------------------|
| Time advancement / GameState update | `game.rb:advance_by_days` + `game_state.rb:update_time!` | **Verified** — exists in both versions | 1st (foundational) |
| Settlement processing (units consume resources) | Service version's `process_settlements` | **Verified** — more complete than model version; includes structures, docked crafts, shared services | 2nd (before units need resources) |
| Manufacturing job processing | Service version's `process_manufacturing_jobs` | **Verified** — exists only in service version; must be migrated | 3rd (independent order) |
| Free craft processing | Service version's `process_free_crafts` | **Verified** — exists only in service version; required for satellite operation | 4th (before units process) |
| Unit operation + robot task execution | Model version's `process_units` + proposed `can_run_tasks?` gate | **Partially verified** — `process_units` exists in model but is never called; `can_run_tasks?` is proposed | 5th (after resource processing) |
| Satellite orbital position update | **Proposed** — no existing implementation found | **Unverified** — must be added to `process_free_crafts` or as a separate step | Within `process_free_crafts` (same tick as craft.tick) |
| Due communication delivery | **Proposed** — new `process_due_communications` method | **Unverified** — no existing infrastructure; must be built from scratch | 6th (after all state updates, before planets) |
| Planetary updates | Both versions' `process_planets` | **Verified** — retained from model version via class reopening | Last (independent) |

### 3.3 Migration Requirements

The prototype cannot proceed without migrating the following responsibilities into the canonical path:

1. **`process_units`** — Must be added to the canonical `advance_by_days`. This is the ONLY entry point for robot task execution. Without it, deployed robots never process tasks.
2. **`process_manufacturing_jobs`** — Required if manufacturing outputs are needed for the prototype (e.g., deployed units produced via manufacturing). For initial demonstrator, likely seedable.
3. **`process_free_crafts`** — Required for satellite operation. The GCC satellite is a `Craft::BaseCraft` that orbits Luna. Without this, the satellite's position and power state are static.
4. **Orbital position calculation** — Must be added to free craft processing or as a separate step. No existing implementation found.
5. **Communication delivery processing** — Must be built from scratch. No existing infrastructure.

---

## 4. Inventory-Based Deployment and Persistence-Safe Robot Behavior

### 4.1 Verified V2 Deployment Contract

**Source:** `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` (Verified)

V2 deployment creates `Units::BaseUnit.create!` with:
- `unit_type: blueprint_id` (or lookup key) — **Verified**: stored as the `unit_type` column value
- `operational_data: physical_props.merge({inflation_state, shell_printed, valid_states})` — **Verified**: JSONB column populated from blueprint data
- **Does NOT set `mobility_type`** in operational_data — this is a gap that must be addressed

### 4.2 Verified BaseUnit Capability System

**Source:** `galaxy_game/app/models/units/base_unit.rb` (Verified)

| Field/Method | Type | Source | Current Behavior |
|--------------|------|--------|------------------|
| `job_types` | Method → reads `operational_data['job_types']['supported']` | BaseUnit | Returns array of supported job type strings |
| `max_concurrent_jobs` | Method → reads `operational_data['job_types']['max_concurrent']` | BaseUnit | Returns integer, defaults to 1 |
| `supports_job_type?(job_type)` | Method → checks `job_types.include?(job_type.to_s)` | BaseUnit | Returns boolean |
| `processing_type` | Method → reads `operational_data['processing_type']` | BaseUnit | Returns string or nil |
| `population_capacity` | Method → reads `operational_data['capacity']` | BaseUnit | Returns integer, defaults to 0 |
| `input_resources` | Method → reads `@unit_info['input_resources']` | BaseUnit | Returns array (from blueprint JSON) |
| `output_resources` | Method → reads `@unit_info['output_resources']` | BaseUnit | Returns array (from blueprint JSON) |

### 4.3 Blueprint Capability Contract — Corrected from Third Revision

**Third revision stated:** "No `capabilities` field exists in any blueprint." This was asserted without inspecting the actual blueprint JSON files. **Corrected finding:**

| Aspect | Confidence | Basis |
|--------|-----------|-------|
| `Blueprint` model has no `capabilities` attribute | **Verified** | Model inspection confirms only: `name`, `current_research_level`, `material_efficiency`, `time_efficiency`, `licensed_runs_remaining` |
| Blueprint JSON files contain a `"capabilities"` array | **Unverified** — blueprint JSON files were not located or inspected in this revision | The `Blueprint` model loads data via `Lookup::BlueprintLookupService.find_blueprint(name)` from JSON files. These files were not read. Cannot confirm presence or absence of a `capabilities` field in actual blueprint JSON data. |
| Blueprint JSON contains `"mobility"` or `"robot"` capability flags | **Unverified** — same limitation as above | No evidence either way without file inspection. |
| `physical_properties` exists in blueprint data | **Verified** (from prior revisions) | Used during V2 deployment to populate `operational_data` |

**Proposed capability metadata (labeled as proposal, not existing convention):**

| Proposed Addition | Location | Schema | Status |
|-------------------|----------|--------|--------|
| `operational_data['mobility_type']` | Written at deployment time by V2; read by `can_run_tasks?` | String: `'wheels'`, `'legs'`, `'hovers'`, or nil | **Proposed** — not currently set by V2 |
| Blueprint `"capabilities"` array | In blueprint JSON data files (future) | Array of strings: `['mobile']`, `['scan_capable']`, etc. | **Unverified** — cannot confirm presence in actual files; **Proposed** if added |
| `BaseUnit#can_run_tasks?` | New method on BaseUnit | Returns boolean based on `mobility_type` presence + blueprint capability flag | **Proposed** — does not exist |

### 4.4 Persistence-Safe Robot Behavior (Approach C)

**Verified gap:** Robot methods (`assign_task`, `execute_current_task`, `scan_area`, etc.) are defined only on the `Robot` class, not on `BaseUnit`. Since STI is disabled (`self.inheritance_column = :_type_disabled`), all association queries return plain `BaseUnit` instances. None of these methods survive DB reload.

**Proposed design (Approach C — retained from prior revisions):**
- Move robot behavior methods to `BaseUnit` as always-present methods with data gating
- `can_run_tasks?` predicate gates execution based on persisted `operational_data['mobility_type']`
- Battery management (`BatteryManagement`, `RechargeBehavior`) must also move to BaseUnit (verified: currently only on Robot)

---

## 5. Task Lifecycle and Scan Acceptance Scope

### 5.1 Canonical Task Lifecycle (Resolved Inconsistencies)

**Verified from source inspection of `Robot#execute_current_task`:**
- Task is dequeued via `queue.shift` **AFTER** dispatch (not before) — this is a bug: if execution fails after the case dispatch but before `shift`, the task is lost. If execution succeeds, `shift` removes it.
- No retry count mechanism exists.
- No `'executing'` intermediate state exists.
- No transactional boundary protects the dequeue-execution-persist cycle.

**Proposed canonical lifecycle (one consistent model):**

| State | When Set | Persisted? | Cleared By |
|-------|----------|-----------|------------|
| `queued` | When `assign_task` appends to `operational_data['task_queue']` | Yes — `save!` in `assign_task` | Moved to `executing` by canonical advancement |
| `executing` | At start of `execute_current_task`, before dispatch | **Proposed** — new state; not currently implemented | Moved to `completed` or `failed` after execution |
| `completed` | After successful task execution | **Proposed** — implicit via removal from queue + result in `operational_data['last_scan']` | N/A (terminal state) |
| `failed` | If execution raises an error and retry count exceeds max | **Proposed** — new state; not currently implemented | Removed from queue after max retries |

**Key lifecycle rules:**

| Rule | Answer | Basis |
|------|--------|-------|
| When is a task claimed? | At the start of `execute_current_task` in the canonical advancement path, before dispatch | Proposed — no existing claim mechanism |
| When is the state transition persisted? | On every state change: `queued` (via `assign_task`'s `save!`), `executing`/`completed`/`failed` (proposed new `save!`) | Proposed for executing/completed/failed |
| What happens if execution raises an error? | Task transitions to `failed` state with incremented retry count; re-queued at head if retries < max; removed from queue if retries >= max | Proposed — no existing error handling |
| How is duplicate execution prevented? | Task is moved from `queued` to `executing` atomically within the canonical advancement tick. Two ticks cannot execute the same task because it is no longer in `queued` after the first tick processes it. | Proposed — requires explicit state management |
| Does the prototype execute one task per unit per tick? | **Yes** — one `execute_current_task` call per unit per `advance_by_days` invocation, within the `find_each` loop over `Units::BaseUnit` | Proposed design consistent with existing `process_units` pattern |
| How does multi-day advancement process tasks? | Each unit gets exactly ONE task per tick regardless of `days` value. The `days` parameter affects resource processing rates but not task count. To execute more tasks, the game must advance again (or the Rake must call `advance_by_days` multiple times). | Consistent with existing `process_units` pattern |

### 5.2 Scan Task: Two Milestones

**Milestone 1 — Task Pipeline Proof (Required for Prototype):**
- Deploy robot via V2 inventory consumption
- Assign scan task via `robot.assign_task({'type' => 'scan', 'target' => 'A1'})`
- Advance game through canonical path (`Game#advance_by_days`)
- Verify: task removed from queue, `operational_data['last_scan']` present with timestamp and result, battery decreased by expected amount
- **This proves:** deployment → assignment → execution → persistence → observability

**Milestone 2 — World Observation Proof (Deferred or Required — Owner Decision):**

| Aspect | If Included in Prototype | If Deferred |
|--------|-------------------------|-------------|
| Target input | Actual persisted terrain sector identifier (e.g., a `CelestialBodies::CelestialBody` surface coordinate) | Hardcoded `'A1'` string accepted as opaque target |
| Data source | Persisted lunar surface terrain data (TerraSim sphere or equivalent) | `"Basic terrain scan completed."` stub result (current behavior) |
| Persisted output | `operational_data['last_scan']['data']` contains actual terrain measurements | Same stub structure with hardcoded string |
| API visibility | `/api/units/:id` returns real scan data from `operational_data['last_scan']` | Returns stub result — still observable but not "real" |

**Recommendation:** Include Milestone 1 in the prototype. Defer Milestone 2 to a follow-up, explicitly stating that task plumbing is proven but real terrain observation is not yet proven. If Milestone 2 is included, define its minimum target input as: a single persisted surface coordinate on Luna, with scan output being a stub measurement (e.g., `{"elevation": 0, "material": "regolith"}`) sourced from the TerraSim sphere service for that coordinate.

---

## 6. Satellite Orbital-Position Model

### 6.1 Verified Current State

| Aspect | Verified Finding |
|--------|-----------------|
| **Persisted orbital fields** | `orbiting_celestial_body_id` (FK to `CelestialBodies::CelestialBody`) — verified on both `BaseCraft` and `BaseSatellite`. No other orbital position fields exist in the satellite model. |
| **Orbital parameters in blueprint data** | **Unverified** — cannot confirm whether blueprint JSON contains `semi_major_axis`, `eccentricity`, `inclination`, or `orbital_period`. The `Blueprint` model loads via `Lookup::BlueprintLookupService.find_blueprint(name)` from uninspected JSON files. |
| **What `process_free_crafts` does** | Iterates `Craft::BaseCraft.where(docked_at: nil)`, calls `craft.process_tick(time_skipped)` for deployed crafts. Verified in service version source. |
| **What `craft.process_tick` does (for satellites)** | `BaseSatellite#process_tick`: power balance calculation, battery charging/discharging via `satellite_battery` unit lookup, GCC mining via `mine_gcc`, owner GCC account deposit. Calls `super` (no-op since `BaseCraft` has no `process_tick`). **Does NOT compute or update orbital position.** |
| **Any existing position calculation** | **None found.** No angular position, orbital angle, or spatial coordinate is computed or persisted anywhere in the satellite code path. |

### 6.2 Smallest Viable Implementation Design for Circular Lunar Orbit

**Proposed design (not currently implemented):**

```
Orbital inputs (seeded or from blueprint):
  - orbiting_celestial_body_id → Luna (persisted FK, already exists)
  - semi_major_axis → e.g., 1837.0 km (1737 km Luna radius + 100 km altitude) [Proposed]
  - eccentricity → 0.0 (circular orbit) [Proposed]
  - inclination → 0.0 (equatorial, for simplicity) [Proposed]
  - orbital_period → computed from semi_major_axis via Kepler's third law: T = 2π√(a³/μ)
    where μ = GM_Luna ≈ 4902.8 km³/s²
  - initial_phase → seeded random angle (e.g., 0.0 to 2π) [Proposed]

Calculation from elapsed simulation time:
  - current_angle = (initial_phase + elapsed_simulation_seconds / orbital_period * 2π) mod 2π
  - current_position → {angle: current_angle, radius: semi_major_axis}
    or converted to {latitude, longitude, altitude} for UI display

Where invoked:
  - Within `process_free_crafts` (migrated from service version into canonical Game class)
  - After `craft.process_tick(time_skipped)` but before the tick completes
  - Updates a persisted field on the satellite record: e.g., `operational_data['orbital_angle']`

How API obtains current position:
  - `/api/satellites/:id/orbit` reads `operational_data['orbital_angle']` and computes display coordinates
  - Position changes as simulation time advances (proven by querying before/after game advancement)
  - Reproducible after reload because orbital_angle is persisted in JSONB column
```

**Units and reference frame:**
- Angles in radians, measured from a fixed reference direction (e.g., the line from Luna center to the Sun at epoch)
- Radius in kilometers
- Altitude = radius − Luna radius (1737 km)
- Time in simulation seconds (derived from `GameState` year/day/speed)

**What this proves for the prototype:**
- Satellite position changes with game time advancement
- Position is computed, not static
- Position is reproducible after DB reload
- UI can display a satellite moving in orbit

**What is deferred:**
- Elliptical orbits with eccentricity-based velocity variation
- N-body perturbations
- Orbital plane precession / nodal regression
- Inclination changes

---

## 7. Persistent Communications and Earth/Luna AI Manager Responsibilities

### 7.1 Verified Current State

| Aspect | Verified Finding |
|--------|-----------------|
| **Persistent communications model** | **Does not exist.** No `Communication::Message` model, no communication tables, no transmission services. |
| **AI Manager event notification** | In-memory only: `SharedContext` with `add_listener`/`notify_listeners` pattern. Not persistent. |
| **Store-and-forward capability** | Not implemented. No mechanism for messages to hop through intermediate nodes. |
| **Light-speed delay computation** | Not implemented. No distance calculation or time-delay logic found. |

### 7.2 Minimum Persistent Communications Model (Proposed)

```ruby
# Communication::Message (proposed model — does not exist)
class Communication::Message < ApplicationRecord
  # Core fields
  belongs_to :sender, polymorphic: true
  belongs_to :receiver, polymorphic: true
  
  # Message metadata
  enum message_type: { report: 'report', command: 'command' }
  enum status: { queued: 'queued', transmitting: 'transmitting', in_transit: 'in_transit', delivered: 'delivered' }
  
  payload :jsonb          # Settlement state, unit states, task assignments, etc.
  direction :string       # 'outbound' (Luna→Earth) or 'inbound' (Earth→Luna)
  
  # Timing fields
  queued_at :datetime     # When message was created
  transmitted_at :datetime | null  # When it left the sender
  expected_arrival_at :datetime | null  # queued_at + light_speed_delay
  delivered_at :datetime | null          # When receiver actually got it
  
  # Delivery tracking
  transmission_delay_seconds :float    # Computed from distance at transmission time
  parent_message_id :integer | null    # For forwarded messages (links to original)
  hop_count :integer default: 0        # Number of hops so far
end
```

### 7.3 Enforced Light-Speed Delay — Calculated vs. Delivered

**Critical distinction:** Computing a delay is not the same as enforcing it. The prototype must enforce delivery gating by simulation time, not merely compute delays.

| Aspect | Design | Verified or Proposed? |
|--------|--------|----------------------|
| **Delay computation** | `transmission_delay_seconds = distance(sender_location, receiver_location) / speed_of_light` | **Proposed** — distance calculation must be implemented |
| **Delivery enforcement** | Message status transitions from `in_transit` to `delivered` ONLY when `current_simulation_time >= expected_arrival_at`. The canonical advancement step `process_due_communications` processes all due messages. | **Proposed** — no existing mechanism |
| **Gating principle** | A message must NOT be delivered merely because a processing method ran. It must be delivered only when simulation time reaches the persisted arrival time. | **Required design constraint** |

### 7.4 Minimum Persistent Lifecycle for Report and Return Command

**Outbound Report (Luna → Satellite → Earth):**

| Step | Component | Persisted Record/State | Status Transition | Triggering Event | Delay/Resume | Duplicate Prevention |
|------|-----------|----------------------|-------------------|-----------------|--------------|---------------------|
| 1 | Luna settlement generates report | `Communication::Message` created with `sender: settlement`, `message_type: 'report'`, `payload: {settlement_state, unit_states}` | `queued` | Settlement tick completes (end of `process_settlements`) | N/A | Unique message_id at creation; status check prevents re-creation |
| 2 | Transmission Luna → Satellite | Same record; `direction: 'outbound'`, `receiver: satellite` | `queued` → `transmitting` → `in_transit` | `process_due_communications` detects satellite is in range AND `current_time >= expected_arrival_at` | Delay = distance(Luna, satellite) / c. Computed from `orbiting_celestial_body` distance at transmission time | Status check: only transmit if status is `queued`; skip if already `transmitting` or `in_transit` |
| 3 | Satellite receives report | Same record; `delivered_at` set at satellite | `in_transit` → `delivered` (at satellite) | `process_due_communications` detects `current_time >= expected_arrival_at` for this hop | N/A (delivery is instantaneous once delay is reached) | Status check: if already `delivered`, skip re-delivery |
| 4 | Satellite forwards to Earth | New `Communication::Message` with `sender: satellite`, `receiver: earth_ai_manager`, same payload, `parent_message_id` linking to original | `queued` → `transmitting` → `in_transit` | Satellite tick processes outbound queue in `process_due_communications` | Delay = distance(satellite, Earth) / c. Must be computed from satellite's current orbital position at forward time | Unique message_id for forwarded message; links to original via `parent_message_id` |
| 5 | Earth receives report | Forwarded record; `delivered_at` set at Earth | `in_transit` → `delivered` (at Earth) | AI Manager tick processes incoming messages in `process_due_communications` | N/A | Status check prevents re-delivery |
| 6 | AI Manager consumes report | `AIManager::Decision` or `AIManager::ReportLog` created from payload | Message status unchanged; decision record created | AI Manager scheduled work or manual consumption | N/A | Decision records keyed by message_id |

**Return Command (Earth → Satellite → Luna):**

| Step | Component | Persisted Record/State | Status Transition | Triggering Event | Delay/Resume | Duplicate Prevention |
|------|-----------|----------------------|-------------------|-----------------|--------------|---------------------|
| 1 | Earth AI Manager creates command | `Communication::Message` with `sender: earth_ai_manager`, `message_type: 'command'`, `payload: {task_assignment, target_unit_id}` | `queued` → `transmitting` | AI Manager decision logged (from consuming report) | N/A | Unique message_id at creation |
| 2 | Transmission Earth → Satellite | Same record; `direction: 'inbound'`, `receiver: satellite` | `transmitting` → `in_transit` | `process_due_communications` detects satellite is in range AND `current_time >= expected_arrival_at` | Delay = distance(satellite, Earth) / c at transmission time (satellite position changes each tick) | Status check prevents re-transmission |
| 3 | Satellite receives command | Same record; `delivered_at` set at satellite | `in_transit` → `delivered` (at satellite) | `process_due_communications` detects arrival time reached | N/A | Status check prevents re-delivery |
| 4 | Satellite forwards to Luna | New `Communication::Message` with `sender: satellite`, `receiver: luna_base`, same payload | `queued` → `transmitting` → `in_transit` | Satellite tick processes outbound queue | Delay = distance(satellite, Luna) / c at forward time | Unique message_id; links to original via `parent_message_id` |
| 5 | Luna base receives command | Forwarded record; `delivered_at` set at Luna | `in_transit` → `delivered` (at Luna) | Settlement tick processes incoming messages in `manage_shared_services!` or explicit command handler | N/A | Status check prevents re-delivery |
| 6 | Local coordinator assigns robot task | Reads command payload; calls `robot.assign_task(payload['task_assignment'])` on target unit | Command message status unchanged; task added to robot's queue | Settlement shared services processing after command delivery | N/A | Task assigned only if target unit exists and is deployable |

### 7.5 Failure, Retry, and Duplicate-Delivery Handling (Proposed)

| Scenario | Handling |
|----------|----------|
| **Destination unavailable** (e.g., satellite not in range, settlement inactive) | Message stays in `queued` status; next tick's `process_due_communications` retries. No timeout — message persists indefinitely until delivered. |
| **Transmission failure** (e.g., satellite power insufficient) | Message stays in `queued`; retry on next tick. Satellite must have sufficient battery to transmit. |
| **Duplicate delivery** | Status check: if message is already `delivered` at a hop, skip re-delivery. Each hop creates a new forwarded message with unique ID. |
| **AI Manager not processing** | Report sits in inbox (`delivered` status at Earth); no timeout. AI Manager processes on next tick. |
| **Target unit not found** (for command delivery) | Command marked as `failed`; error logged. No retry — command is specific to a unit that no longer exists. |

### 7.6 Earth-Side AI Manager Responsibilities

**Verified:** The AI Manager has a `SharedContext` (`ai_manager/shared_context.rb`) providing in-memory event notification via listener pattern. No persistent decision or report storage found beyond `AIManager::Decision` model (accessible via admin routes).

**Proposed minimum functional decision loop (required for prototype):**
1. AI Manager consumes delivered report from `Communication::Message` records
2. Creates a simple decision: approve, deny, or modify the reported state
3. Creates a return command message with task assignment for target robot
4. Decision and command are persisted via `AIManager::Decision` model and `Communication::Message` model

**Deferred (not required for prototype):** Advanced AI Manager planning, optimization, multi-objective decision-making, predictive modeling.

---

## 8. Incremental API Contract and Implementation Sequence

### 8.1 Corrected Dependency-Ordered Plan

API work proceeds alongside the subsystem it exposes. The following table shows the actual dependency order — not phases that defer all API work to a final step.

| # | API Endpoint | Subsystem It Exposes | Prerequisite Work | Can Build When? |
|---|-------------|---------------------|-------------------|-----------------|
| A | `GET /api/satellites/:id` | Satellite identity, orbital parameters, power state | Satellite seeded (Rake) + satellite model exists | **Immediately** after Phase 1 (satellite seeded) |
| B | `GET /api/satellites/:id/orbit` | Orbital position derived from simulation time | Phase A + orbital position calculation implemented | **Immediately** after Phase 2.3 (orbital calc) |
| C | `GET /api/settlements/:id` | Settlement location, structures, active status | Settlement seeded (Rake) + settlement model exists | **Immediately** after Phase 1 (settlement seeded) |
| D | `GET /api/settlements/:id/inventory` | Inventory items with `unit_type` metadata | Phase C + inventory data populated | **Immediately** after Phase 2 (settlement processing) |
| E | `GET /api/settlements/:id/units` | All base units at settlement | Phase D + deployment works | **Immediately** after Phase 3 (deployment) |
| F | `GET /api/units/:id` | Full robot state: capabilities, battery, task queue, scan results | Phase E + robot methods on BaseUnit | **Immediately** after Phase 4 (robot behavior) |
| G | `GET /api/communications/messages` | Communication messages with delivery states | Phase 5.1 (Communication::Message model) | **Immediately** after Phase 5.1 |
| H | `GET /api/ai_manager/decisions` | AI Manager decisions | Phase 5.4 (AI Manager report consumption) | **Immediately** after Phase 5.4 |
| I | galaxy-game-ui integration | All above endpoints | Phases A-H complete | Final phase |

### 8.2 What Each Endpoint Returns (Minimum Surface)

| Endpoint | Data Source | Key Fields |
|----------|------------|-----------|
| `/api/satellites/:id` | `Craft::Satellite::BaseSatellite` record | `id`, `name`, `craft_type`, `orbiting_celestial_body_id`, `deployed`, `battery_percentage`, `power_balance` |
| `/api/satellites/:id/orbit` | Computed from `operational_data['orbital_angle']` + orbital parameters | `angle`, `radius`, `altitude`, `period_seconds`, `elapsed_simulation_seconds` |
| `/api/settlements/:id` | `Settlement::BaseSettlement` record | `id`, `name`, `location`, `structures_count`, `active`, `shared_services_state` |
| `/api/settlements/:id/inventory` | `settlement.inventory.items` association | `id`, `name`, `amount`, `metadata` (including `unit_type`) |
| `/api/settlements/:id/units` | `settlement.base_units` association | `id`, `unit_type`, `name`, `operational_data` (task_queue, last_scan, battery), `can_run_tasks?` |
| `/api/units/:id` | `Units::BaseUnit` record + `as_status_payload` adaptation | `id`, `name`, `unit_type`, `battery_percent`, `battery_level`, `task_queue`, `status`, `last_scan` |
| `/api/communications/messages` | `Communication::Message` records | `id`, `sender_type`, `sender_id`, `receiver_type`, `receiver_id`, `message_type`, `status`, `payload`, `queued_at`, `delivered_at` |
| `/api/ai_manager/decisions` | `AIManager::Decision` records | `id`, `report_message_id`, `decision_type`, `payload`, `created_at` |

---

## 9. Rake-Seeded Setup Versus Simulation-Performed Operations

### 9.1 What Rake May Seed (Initial Conditions — Not Simulated Operations)

| Item | Seeded By Rake? | Why It Is Seeding, Not Proof |
|------|----------------|------------------------------|
| GCC satellite record with `orbiting_celestial_body_id` → Luna | **Yes** | Satellite must exist as initial state; orbital position is computed dynamically from simulation time |
| Satellite orbital parameters (semi_major_axis, eccentricity, inclination) | **Yes** — if blueprint data supports it | These are initial conditions; position derived from them changes with game time |
| Luna settlement "luna_base" with location | **Yes** | Settlement must exist as initial state |
| Settlement structures (habitat, power) | **Yes** | Infrastructure is initial condition |
| Settlement inventory with deployable item (`metadata['unit_type']`) | **Yes** | Inventory is initial condition; deployment consumes it during simulation |
| Satellite battery at 100% | **Yes** | Initial power state; changes via `process_tick` during simulation |

### 9.2 What Simulation Must Perform (Operational Proof — Not Seeded)

| Operation | Performed By Simulation? | Why It Is Proof, Not Setup |
|-----------|-------------------------|---------------------------|
| Inventory-based deployment consuming inventory item exactly once | **Yes** | Proves V2 deployment contract works |
| Created robot unit with `mobility_type` and `can_run_tasks? == true` | **Yes** | Proves persistence-safe behavior |
| Robot task assignment via `assign_task` | **Yes** | Proves task plumbing |
| Task execution through canonical advancement path (`Game#advance_by_days`) | **Yes** | Proves robot methods work after DB reload |
| Persisted scan result in `operational_data['last_scan']` | **Yes** | Proves result persistence |
| Battery decrease after task execution | **Yes** | Proves energy management works |
| Satellite orbital position changing with game time | **Yes** | Proves dynamic computation, not static marker |
| Report generation from actual persisted state | **Yes** | Proves communications infrastructure |
| Message delivery through satellite with light-speed delay | **Yes** | Proves store-and-forward with enforced timing |
| AI Manager decision creation from report | **Yes** | Proves Earth-side processing |
| Return command delivery to Luna robot | **Yes** | Proves complete loop |
| API returning actual persisted state (not fixtures) | **Yes** | Proves observability |

### 9.3 Critical Boundary

**Rake seeds legitimate initial conditions.** It does NOT fake deployment, task execution, communications, AI Manager decisions, or operational transitions. Those must be produced by actual simulation operations through `Game#advance_by_days`.

---

## 10. Dependency-Ordered Implementation Phases

### Phase 0: Architectural Prerequisites (No Application Code Changes)

| # | Task | Dependencies | Acceptance Criteria |
|---|------|-------------|---------------------|
| 0.1 | Owner approves all architectural decisions and owner decisions | None | Written approval of AD-1 through AD-10, OD-1 through OD-7 |
| 0.2 | Designate `app/models/game.rb` as canonical Game class + document consolidation plan | 0.1 | Documented decision with migration plan for service version's unique methods |
| 0.3 | Define inventory-to-deployment contract (unit_type key, mobility_type handling) | 0.1 | Single source of truth for deployment metadata |

### Phase 1: Persistence-Safe Behavior Layer

| # | Task | Dependencies | Verified/Proposed? | Acceptance Criteria |
|---|------|-------------|-------------------|---------------------|
| 1.1 | Move `BatteryManagement` and `RechargeBehavior` from Robot to BaseUnit | None | **Proposed** — verified gap: these concerns are NOT on BaseUnit | New BaseUnit instances have battery methods; Robot still works |
| 1.2 | Add `can_run_tasks?` predicate to BaseUnit | 1.1 | **Proposed** — does not exist | Returns false for non-mobile units, true for mobile units with correct operational_data |
| 1.3 | Move robot task methods to BaseUnit (gated by `can_run_tasks?`) | 1.2 | **Proposed** — verified gap: methods only on Robot | Methods available on all BaseUnits but only activate for mobile units |
| 1.4 | Spec: behavior survives DB reload | 1.1-1.3 | **Proposed** — verified gap: none of Robot's methods survive reload | Fresh DB load shows correct capability detection and method availability |

### Phase 2: Canonical Game Loop Consolidation

| # | Task | Dependencies | Verified/Proposed? | Acceptance Criteria |
|---|------|-------------|-------------------|---------------------|
| 2.1 | Wire robot task dispatch into `Game#process_units` | 1.4 | **Proposed** — verified gap: `process_units` is never called by active Game path | Robot tasks execute during game tick for mobile units only |
| 2.2 | Migrate `process_manufacturing_jobs` from service to model | 2.1 | **Verified** — exists only in service version; must be migrated | Manufacturing jobs advance during game tick |
| 2.3 | Migrate `process_free_crafts` from service to model + add orbital position calculation | 2.1 | **Partially verified** — `process_free_crafts` exists in service; orbital calc is proposed | Deployed crafts (satellites) tick during game loop; satellite position changes with time |
| 2.4 | Consolidate `process_settlements` to include ALL processing | 2.1-2.3 | **Verified** — service version has more complete processing than model version | Settlements process units, structures, crafts, and shared services in one tick |
| 2.5 | Add `process_due_communications` to canonical path | 2.1 | **Proposed** — no existing infrastructure | Due messages are delivered based on simulation time reaching arrival time |
| 2.6 | Verify canonical path invokes ALL required processing | 2.1-2.5 | **Proposed** — must be verified after migration | One `advance_by_days` call = complete simulation cycle |

### Phase 3: Deployment Contract

| # | Task | Dependencies | Verified/Proposed? | Acceptance Criteria |
|---|------|-------------|-------------------|---------------------|
| 3.1 | Update V2 `deploy_unit_from_effect` to set `mobility_type` | 1.4, 2.5 | **Proposed** — verified gap: V2 does NOT set mobility_type | Deployed robot has `mobility_type` in operational_data; `can_run_tasks?` returns true |
| 3.2 | Update HLT Rake to write `unit_type` in cargo metadata | AD-5 approved | **Unverified** — Rake scripts not inspected | Inventory items have `metadata['unit_type']` matching blueprint_id |
| 3.3 | Spec: inventory consumed exactly once per deployment | 3.1-3.2 | **Proposed** — must be verified | Transactional consumption verified; no double-decrement |
| 3.4 | Spec: deployed unit observable after reload | 3.1, 1.4 | **Proposed** — verified gap: Robot methods don't survive reload | Fresh DB load shows correct unit_type, operational_data, mobility_type |

### Phase 4: Robot Scan Execution

| # | Task | Dependencies | Verified/Proposed? | Acceptance Criteria |
|---|------|-------------|-------------------|---------------------|
| 4.1 | Prove scan task executes end-to-end through canonical path | 2.5, 3.1-3.4 | **Proposed** — verified gap: `execute_current_task` is never called by Game loop | Full loop: assign → tick → execute → persist → observe |
| 4.2 | Spec: robot battery decreases after task | 4.1 | **Verified** — `consume_battery(3)` exists in `scan_area`; BatteryManagement concern verified | Battery decreases by expected amount (3 for scan) |
| 4.3 | Spec: task queue state correct after execution | 4.1 | **Proposed** — verified gap: no explicit task completion tracking | Queue empty, last_scan has timestamp and result |
| 4.4 | Add energy guard to execute_current_task | 4.1 | **Proposed** — verified gap: no battery check before task execution | Robot skips task when battery low; retries next tick |
| 4.5 | Add task retry/failure mechanism | 4.4 | **Proposed** — verified gap: no retry mechanism exists | Failed tasks removed from queue after max retries |

### Phase 5: Communications Lifecycle

| # | Task | Dependencies | Verified/Proposed? | Acceptance Criteria |
|---|------|-------------|-------------------|---------------------|
| 5.1 | Create `Communication::Message` model | None | **Proposed** — verified gap: no communications infrastructure exists | Model persists messages with all required fields |
| 5.2 | Base report generation from settlement state | 3.4, 5.1 | **Proposed** — must be built | Report contains actual persisted data (not fixtures) |
| 5.3 | Satellite transmission path (Luna → satellite → Earth) | 5.1-5.2, 2.3 | **Proposed** — must be built; requires orbital position for distance calculation | Messages hop through satellite with correct light-speed delay |
| 5.4 | AI Manager report consumption and decision creation | 5.3 | **Proposed** — verified gap: SharedContext is in-memory only | AI Manager records decision from report content |
| 5.5 | Command delivery to robot (Earth → satellite → Luna → robot) | 5.1, 5.4 | **Proposed** — must be built | Robot receives and executes command |
| 5.6 | Spec: complete round-trip (report → decision → command → execution → report) | 5.2-5.5 | **Proposed** — end-to-end test | Complete loop verified through API |

### Phase 6: API Observability (Built Alongside Simulation — Not Deferred to Final Phase)

| # | Task | Dependencies | Can Build When? | Acceptance Criteria |
|---|------|-------------|-----------------|---------------------|
| 6.A | Satellite identity + orbital data API | Phase 1 (satellite seeded) | After Phase 1 | Endpoint returns real satellite state |
| 6.B | Settlement state API | Phase 2 (settlement seeded) | After Phase 2 | Endpoint returns real settlement state |
| 6.C | Robot/task state API | Phases 3-4 (deployment + robot behavior) | After Phase 4 | Endpoint returns real robot state |
| 6.D | Communications log API | Phase 5.1 (message model) | After Phase 5.1 | Endpoint returns real communication records |
| 6.E | AI Manager decisions API | Phase 5.4 (AI Manager processing) | After Phase 5.4 | Endpoint returns real decisions |
| 6.F | galaxy-game-ui integration | Phases 6.A-6.E | Final phase | UI displays actual simulation state |

---

## 11. End-to-End Acceptance Scenario with Multi-Advance Timing

### "Lunar Operations Loop" — Complete Scenario

```
┌──────────────────────────────────────────────────────────────────────┐
│              End-to-End Acceptance Scenario                            │
│                                                                        │
│  SETUP (Rake-seeded initial conditions):                              │
│  ─────────────────────────────────────────────────────────────────    │
│  1. GCC satellite:                                                    │
│     - orbiting_celestial_body = Luna (persisted FK)                   │
│     - semi_major_axis = 1837 km (seeded from blueprint or Rake)       │
│     - eccentricity = 0.0, inclination = 0.0 (circular equatorial)    │
│     - initial_phase = seeded random angle [0, 2π)                    │
│     - solar arrays deployed, battery at 100%                          │
│     - radio module fitted                                             │
│                                                                        │
│  2. Luna settlement "luna_base":                                      │
│     - location: surface of Luna (persisted celestial location)        │
│     - structures: habitat + power structure                           │
│     - inventory: 1x deployable robot item with metadata['unit_type']  │
│     - active, processing in game loop                                 │
│                                                                        │
│  SIMULATION OPERATIONS (what the prototype PROVES):                    │
│  ─────────────────────────────────────────────────────────────────    │
│                                                                        │
│  Step 1: Deploy robot from inventory                                  │
│    V2#deploy_unit_from_effect(unit_lookup_key: 'robot_scanner_mk1')   │
│    → Inventory item consumed (destroyed, amount was 1)                │
│    → BaseUnit created with unit_type='robot_scanner_mk1'             │
│    → operational_data['mobility_type'] = 'wheels'                     │
│    → can_run_tasks? returns true                                      │
│    → Unit appears in settlement.base_units                            │
│                                                                        │
│  Step 2: Assign scan task to robot                                    │
│    robot.assign_task({'type' => 'scan', 'target' => 'A1'})            │
│    → Task in operational_data['task_queue']                           │
│    → Task persisted via save! in assign_task                          │
│                                                                        │
│  Step 3: Advance game by 1 day (canonical path)                       │
│    Game.new(GameState.first).advance_by_days(1)                       │
│    → process_settlements: settlement processes                        │
│    → process_manufacturing_jobs: jobs advance                         │
│    → process_free_crafts: satellite ticks + orbital position updates  │
│    → process_units: robot operates + executes scan                    │
│    → process_due_communications: no messages yet (none created)       │
│    → process_planets: TerraSim spheres update                         │
│                                                                        │
│  Step 4: Verify robot state after tick                                │
│    - Task removed from queue                                          │
│    - operational_data['last_scan'] present with timestamp/result      │
│    - battery_level decreased by 3 (scan cost)                         │
│    - Fresh DB load shows all updates                                  │
│                                                                        │
│  Step 5: Generate and transmit report — Luna → Satellite              │
│    Settlement generates report from actual state                      │
│    → Communication::Message created (queued, expected_arrival_at      │
│       = now + light_speed_delay(Luna, satellite))                    │
│    → Advance game until expected_arrival_at reached                   │
│    → process_due_communications: message delivered to satellite       │
│                                                                        │
│  Step 6: Satellite forwards report — Satellite → Earth               │
│    Satellite tick processes outbound queue                            │
│    → New Communication::Message created (Earth-bound)                │
│    → expected_arrival_at = now + light_speed_delay(satellite, Earth) │
│    → Advance game until expected_arrival_at reached                   │
│    → process_due_communications: message delivered to Earth           │
│                                                                        │
│  Step 7: AI Manager consumes report and creates command               │
│    AI Manager reads delivered report from Communication::Message      │
│    → Creates AIManager::Decision record                               │
│    → Creates return command message (Earth → satellite)              │
│    → expected_arrival_at = now + light_speed_delay(Earth, satellite) │
│    → Advance game until expected_arrival_at reached                   │
│    → process_due_communications: command delivered to satellite       │
│                                                                        │
│  Step 8: Satellite forwards command — Satellite → Luna               │
│    Satellite tick processes outbound queue                            │
│    → New Communication::Message created (Luna-bound)                 │
│    → expected_arrival_at = now + light_speed_delay(satellite, Luna)  │
│    → Advance game until expected_arrival_at reached                   │
│    → process_due_communications: command delivered to Luna            │
│                                                                        │
│  Step 9: Luna coordinator assigns robot task from command             │
│    Settlement receives command                                        │
│    → Local coordinator reads payload                                  │
│    → robot.assign_task(command['task_assignment'])                    │
│    → Robot executes task on next game tick                            │
│                                                                        │
│  Step 10: Observe everything through API                              │
│    - /api/satellites/:id → orbital position (dynamic)                 │
│    - /api/satellites/:id/orbit → computed angle, radius, altitude     │
│    - /api/settlements/:id → structures, inventory                     │
│    - /api/units/:id → robot state, scan result, battery               │
│    - /api/communications/messages → delivery states                   │
│    - /api/ai_manager/decisions → AI Manager decisions                 │
│                                                                        │
│  Step 11: Display in galaxy-game-ui                                   │
│    - Orbital view: satellite at computed position                     │
│    - Surface view: settlement + robot at actual locations             │
│    - Robot panel: real task queue, battery, scan results              │
│    - Comms log: real message delivery states                          │
│    - All data from API, no fixtures                                   │
│                                                                        │
└──────────────────────────────────────────────────────────────────────┘
```

### Timing Analysis — Why One Tick Is Not Enough for Round Trip

| Hop | Distance (approximate) | Light-Speed Delay | Simulation Time Required |
|-----|----------------------|-------------------|------------------------|
| Luna → Satellite | ~100 km (orbital altitude) | ~0.0003 seconds | Negligible — delivered in same tick if delay < 1 game second |
| Satellite → Earth | ~384,400 km (Luna-Earth distance) | ~1.28 seconds | Depends on GameState speed setting; may require multiple ticks |
| Earth → Satellite | ~384,400 km | ~1.28 seconds | Same as above |
| Satellite → Luna | ~100 km | ~0.0003 seconds | Negligible |

**Total round-trip delay: approximately 2.56 seconds of simulation time.**

At GameState speed 1 (1 game second = 1 real second), this requires approximately 3 game seconds to complete — potentially multiple ticks depending on the `seconds_per_game_day` mapping. At higher speeds, fewer ticks are needed.

**Key point:** A complete Earth-to-Luna round trip does NOT finish in one game tick or one day. The scenario requires advancing simulation time until each persisted message's `expected_arrival_at` is reached. This is expected and correct — it proves the light-speed delay enforcement works.

---

## 12. Acceptance Criteria and Observable Evidence

### AC-1: Satellite and Luna Base Have Valid Persisted State and Can Be Observed

**Setup:** Rake seeds GCC satellite with `orbiting_celestial_body_id` → Luna; seeds Luna settlement with structures and inventory.

**Acceptance Test:**
1. Query `/api/satellites/:id` — returns satellite with valid orbital parameters, not static/fabricated data
2. Query `/api/satellites/:id/orbit` — returns position derived from orbital mechanics (changes with game time)
3. Query `/api/settlements/:id` — returns settlement with structures, inventory, active status
4. Satellite position changes after game advancement (proves dynamic computation, not static marker)
5. Satellite power state observable via API (battery_level from BatteryManagement)

### AC-2: Inventory Deployment Consumes the Correct Item Exactly Once

**Setup:** Settlement inventory contains item with `metadata['unit_type'] = '<robot_blueprint_id>'`, amount = 1.

**Acceptance Test:**
1. Call V2 `deploy_unit_from_effect` with `unit_lookup_key` matching blueprint_id
2. Query inventory — item is destroyed (amount was 1) or decremented correctly
3. Query `Units::BaseUnit.find(unit.id)` — deployed unit exists with correct `unit_type` and `operational_data['mobility_type']`
4. Call V2 again with same key — raises `MaterialShortageError` (no inventory remaining)
5. Deployed unit appears in `settlement.base_units`

### AC-3: Robot Retains Capability After Database Reload

**Setup:** Deploy a robot via V2 (as in AC-2).

**Acceptance Test:**
1. `Units::BaseUnit.find(robot.id)` — returns unit with `can_run_tasks? == true`
2. Unit responds to `assign_task`, `execute_current_task`, `scan_area` (methods available on BaseUnit, not just Robot)
3. `operational_data['mobility_type']` is present and correct
4. Fresh load from different code path (`settlement.base_units.find { |u| u.id == robot.id }`) — same result

### AC-4: Scan Task Assigned, Executed Through Canonical Path, and Persisted

**Setup:** Deployed robot with `can_run_tasks? == true` and sufficient battery.

**Acceptance Test:**
1. `robot.assign_task({'type' => 'scan', 'target' => 'A1'})` — succeeds
2. `operational_data['task_queue']` contains the task
3. Call `Game.new(GameState.first).advance_by_days(1)` (canonical path)
4. After tick: task removed from queue, `operational_data['last_scan']` present with timestamp and result
5. `battery_level` decreased by expected amount (3 for scan)
6. Fresh DB load of unit shows all updated state

### AC-5: Report Travels Through Communications Lifecycle to Earth

**Setup:** Satellite deployed and orbiting Luna; settlement with active state; Communication::Message model exists.

**Acceptance Test:**
1. Settlement generates report from actual persisted state (not fixtures)
2. Report message created with status `queued`
3. After satellite tick: report status transitions to `delivered` at satellite
4. After Earth tick: forwarded report status transitions to `delivered` at Earth
5. Light-speed delay is computed and reflected in timestamps
6. AI Manager consumes the report (creates decision record)

### AC-6: Earth Command Travels Back Through Communications Lifecycle and Causes Robot Task

**Setup:** Report delivered to Earth AI Manager; robot deployed and on Luna.

**Acceptance Test:**
1. AI Manager creates command with task assignment for the robot
2. Command message created, hops through satellite to Luna (same lifecycle as AC-5)
3. Luna settlement receives command
4. Local coordinator assigns task to robot (`robot.assign_task(command['task_assignment'])`)
5. Robot executes task on next game tick
6. Result appears in `operational_data` and is observable via API

### AC-7: Result Visible in Subsequent Report

**Setup:** Robot executed a scan task (from AC-4).

**Acceptance Test:**
1. Next settlement report includes robot status from `operational_data`
2. Report payload contains `last_scan` result with timestamp and data
3. Report travels through communications lifecycle to Earth
4. Earth AI Manager sees the scan result in the consumed report

### AC-8: API Exposes Real Persisted State

**Setup:** All simulation state exists (satellite, settlement, robot, communications).

**Acceptance Test:**
1. Every endpoint returns data from actual database records (not fixtures or fabricated data)
2. Data changes after simulation operations (proves live connection to simulation state)
3. Timestamps and unit identifiers are present for traceability
4. All state is queryable through the API

### AC-9: galaxy-game-ui Displays Actual Orbital and Surface State Without Fixtures

**Setup:** All API endpoints working; UI adapter layer implemented.

**Acceptance Test:**
1. Orbital view shows satellite at computed position (changes with game time)
2. Surface view shows settlement and deployed assets at actual locations
3. Robot status panel shows real task queue, battery level, and scan results
4. Communications log shows real message delivery states
5. AI Manager panel shows real decisions and assignments
6. No fixture data used for any demonstration state

---

## 13. Deferred Work and Explicit Owner Decisions

### 13.1 Deferred Work — Categorized by Impact

**Required for the Prototype:**

| Item | Status | Notes |
|------|--------|-------|
| Game class consolidation (merge service methods into model) | Required | Blocks all prototype work; must be done first |
| Persistence-safe robot behavior (Approach C) | Required | Must be done before deployment works |
| Inventory-based deployment via V2 | Required | Core of the prototype |
| Robot task execution through canonical path | Required | Core of the prototype |
| Communication::Message model and delivery enforcement | Required | Core of the prototype |
| Satellite orbital position calculation (circular approximation) | Required | Core of the prototype |
| API endpoints for observability | Required | Built alongside simulation work |

**May Be Seeded as Initial State:**

| Item | Status | Notes |
|------|--------|-------|
| Earth-to-Luna transfer/carrier leg | May be seeded | Satellite seeded already in lunar orbit (OD-1) |
| GCC satellite delivery method | May be seeded | Satellite seeded with valid orbital parameters (OD-2) |
| Initial satellite battery at 100% | May be seeded | Changes via `process_tick` during simulation |
| Settlement infrastructure (structures, power) | May be seeded | Initial condition; processes during simulation |

**Deferred Without Blocking the Prototype:**

| Item | Status | When to Address |
|------|--------|-----------------|
| TerraSim planetary progression rate correction | Deferred — orthogonal | After prototype is operational |
| HeavyLander#deploy_units repair | Deferred — will be deprecated | After V2 is proven |
| EscalationService alignment | Deferred — follow-up task | After V2 deployment is stable |
| Harvest/sample robot tasks | Deferred — scan is sufficient | After scan loop is proven |
| Full elliptical orbital mechanics | Deferred — circular approximation sufficient | After minimum viable orbit is working |
| HeavyLander retirement | Deferred — will be deprecated | After V2 deployment is stable |
| Mission V2 generalization | Deferred — prototype experience informs future design | After prototype demonstrates value |
| Composition layer (Approach D) | Deferred — Approach C sufficient for prototype | After prototype proves Approach C |

**Deferred but Blocks a Later Milestone:**

| Item | Status | Impact |
|------|--------|--------|
| Real terrain observation for scan (Milestone 2) | Deferred | Task plumbing proven; real terrain observation blocks later UI fidelity milestone |
| Advanced AI Manager planning/optimization | Deferred | Minimum functional decision loop is part of prototype; advanced behavior blocks later milestones |

### 13.2 Owner Decisions Required

| # | Decision | Options | Recommendation | Impact if Unresolved |
|---|----------|---------|---------------|---------------------|
| OD-1 | Earth-to-Luna transfer representation | A: Seed satellite already in lunar orbit. B: Simulate transfer as an operation. | **A** for prototype. Transfer is a scenario detail, not a deployment proof requirement. | Blocks Rake setup and satellite initial conditions. |
| OD-2 | GCC satellite delivery method | A: Seeded orbital condition. B: Carried by transport craft and released. C: Separate launch simulation. | **A** for prototype. Full delivery is deferred to later phases. | Affects whether flight profile code is needed for prototype. |
| OD-3 | Initial conditions boundary | What the Rake may seed vs. what must be actual operations. | See Section 9 (Setup Boundaries table). | Defines the proof boundary — too much seeding weakens the demonstration; too little makes setup impractical. |
| OD-4 | First robot task scope | A: `scan` only. B: `scan` + `move`. C: `scan` + domain-specific task (harvest/sample). | **A** for prototype. `scan` proves the full loop with minimal scope. | Affects Phase 4 implementation scope. |
| OD-5 | EscalationService alignment | A: Align in same change set as V2. B: Follow-up task. | **B** for prototype. Prototype works with V2-deployed units only. | If A: increases scope. If B: creates dual deployment paths temporarily. |
| OD-6 | HLT Rake metadata key transition | A: Write both `unit_type` and `hardware_type`. B: Only `unit_type`. | **A** during transition period, then deprecate `hardware_type`. | Affects backward compatibility of inventory queries. |
| OD-7 | Canonical Game consolidation approach | A: Merge service methods into model version. B: Create new consolidated class. C: Deprecate service version and migrate callers. | **A** for prototype (smallest change). B or C for later cleanup. | If deferred, the duplicate class problem persists indefinitely. |
| OD-8 | Blueprint capability contract verification | A: Inspect blueprint JSON files before implementation. B: Proceed with proposed capability metadata without inspection. | **A** recommended — cannot verify `"capabilities"` field presence without file inspection. | If B: capability detection may fail if blueprints lack expected fields. |

---

## 14. Risks, Assumptions, and Unresolved Blockers

### 14.1 Risks

| Risk | Impact | Mitigation |
|------|--------|------------|
| **Approach C grows BaseUnit surface** | Methods always present even for non-robot units; slight bloat | Gate all methods on `can_run_tasks?`; document that this is transitional to Approach D |
| **Blueprint JSON changes required** | New capability flag needed in robot blueprints (if using blueprint-level gating) | Add migration script for existing blueprints; backward-compatible (missing flag = not mobile if mobility_type present). **But: cannot confirm current blueprint contents without inspection (OD-8).** |
| **Rake transition period** | Existing cargo items use `hardware_type` key | Write both keys during transition (OD-6); add deprecation warning for `hardware_type` |
| **Two Game classes confusion persists** | Developers may use wrong version or be confused by consolidation | Document canonical choice clearly; add deprecation path for service version (OD-7) |
| **Battery architecture not unified** | Battery host/charging/discharge behavior split between concerns | Prototype only verifies battery decreases after task; full unification is follow-up |
| **No existing communications infrastructure** | Must build Communication::Message model and TransmissionService from scratch | Start with minimal message model; expand as needed |
| **No existing API endpoints** | Must build entire API surface for observability | Start with scaffolding (Phase 6.A) in parallel with simulation work |
| **Satellite position derivation complexity** | Orbital mechanics can be complex; circular approximation may feel "fake" | Use circular orbit with correct semi-major axis and period; document as minimum viable |
| **Blueprint JSON contents unknown** | Cannot verify if `"capabilities"` field exists in actual blueprints | **OD-8**: Inspect blueprint JSON files before implementation. If they lack capabilities, use `mobility_type` alone for gating. |

### 14.2 Assumptions

| # | Assumption | Verification Status |
|---|-----------|---------------------|
| A-1 | GameState.running gate exists and controls simulation liveness | Verified in prior reviews (game_simulation_job.rb) |
| A-2 | `Craft::BaseCraft.where(docked_at: nil)` correctly identifies free-orbiting satellites | Verified — association exists on BaseCraft |
| A-3 | V2 deployment consumes inventory items transactionally | Unverified — must be tested during Phase 3 |
| A-4 | `Lookup::BlueprintLookupService.find_blueprint(name)` returns data with `physical_properties` | Verified in prior revisions; not re-inspected in this revision |
| A-5 | Light-speed delay computation from orbital distance is physically correct | Proposed design — uses standard physics formula |
| A-6 | Circular orbit approximation is sufficient for HLT demonstration | Proposed — full elliptical mechanics deferred |

### 14.3 Unresolved Blockers

| # | Blocker | Resolution Required |
|---|---------|---------------------|
| B-1 | Two `class Game` definitions must be consolidated before any prototype work | Owner decision on OD-7; implementation of Phase 2 |
| B-2 | Blueprint JSON files not inspected — cannot verify capability contract | Owner decision on OD-8; inspect files before implementation |
| B-3 | Rake seed scripts not located — cannot verify what initial conditions exist | Must locate and inspect before Phase 3.2 |
| B-4 | No persistent communications infrastructure exists — must be built from scratch | Acknowledged; Phase 5 builds this |

---

## 15. Summary of Changes from Third Revision

| Aspect | Third Revision | Fourth Revision (This Document) | Reason |
|--------|---------------|-------------------------------|--------|
| **Blueprint capability claims** | Asserted "No `capabilities` field exists in any blueprint" without inspecting JSON files | Corrected: model has no capabilities attribute (**Verified**), but JSON file contents are **Unverified**. All capability proposals clearly labeled as **Proposed**. | Third revision claimed absence without evidence. Must distinguish verified from unverified per task requirements. |
| **Craft `process_tick` verification** | Treated `craft.process_tick` as updating satellite position (implied) | Verified: `BaseSatellite#process_tick` does NOT calculate orbital position — only power balance, battery, and GCC mining. No position calculation exists anywhere. | Critical gap: equating craft ticking with orbital position was incorrect. Must specify smallest viable implementation for circular orbit. |
| **Communication delay vs. delivery** | Described light-speed delay computation but did not clearly distinguish calculation from enforcement | Explicitly separated: delay is computed from distance; delivery is gated by simulation time reaching `expected_arrival_at`. Message must NOT be delivered merely because a method ran. | Calculating a delay ≠ enforcing it. Must define persistent lifecycle with status-based gating. |
| **Task dequeue timing** | Inconsistent statements about whether task is removed before or after execution | Resolved: verified from source that `queue.shift` happens AFTER dispatch (a bug). Proposed canonical lifecycle with explicit `queued → executing → completed/failed` states. | Must define one consistent lifecycle and use it throughout. |
| **API start phase** | Said API work begins in Phase 1 but placed scaffolding in Phase 6.0 (contradictory) | Corrected: API work proceeds alongside each subsystem. Table shows actual dependency-ordered sequence (A through F). Do not create endpoints before underlying state exists. | Must correct the actual plan, not just explanatory prose. |
| **One-day advancement vs. light-speed delay** | Scenario implied complete round trip in one tick/day | Resolved: computed actual light-speed delays (~2.56 seconds total round trip). Multiple simulation advances required. Explicitly stated that this is expected. | A complete Earth-to-Luna round trip must not be assumed to finish in one game tick. |
| **Seeded prerequisites vs. blockers** | Some items classified as "blocks prototype but acceptable as seeded state" (contradictory) | Categorized: required for prototype, may be seeded, deferred without blocking, deferred but blocks later milestone. Clear distinction between minimum functional decision loop and advanced AI behavior. | Must use clear categories; do not silently defer essential responsibilities. |
| **Source inventory** | Listed sources inspected but did not distinguish verified from unverified with confidence labels | Added confidence labels (Verified/Proposed/Unverified/Owner decision) throughout. Updated source inventory to accurately list what was inspected and what was not. | Must use clear labels; do not blur categories. |
| **Canonical Game responsibilities** | Listed responsibilities but did not explicitly verify which methods exist in which version | Verified every responsibility against actual source: which version defines it, whether it's called by the active path, where it belongs in canonical sequence. | Must identify source location and verified/proposed status for every responsibility. |
| **End-to-end scenario** | Described complete loop but did not account for multi-advance timing | Added timing analysis table showing light-speed delays per hop. Scenario now explicitly advances simulation time until each message's arrival time is reached. Multiple advances required. | Complete round trip cannot finish in one tick; must advance time to reach delivery gates. |

---

## Final Review Checklist

| Check | Result |
|-------|--------|
| Blueprint capability claims match source inventory? | **Resolved** — model verified (no capabilities attribute); JSON files unverified; all proposals labeled Proposed |
| Craft ticking vs. orbital position calculation distinguished? | **Resolved** — `process_tick` does NOT calculate position; proposed circular orbit implementation specified |
| Calculated communication delay vs. delivery enforcement distinguished? | **Resolved** — delay computed from distance; delivery gated by simulation time reaching `expected_arrival_at` |
| Task dequeue timing consistent? | **Resolved** — one canonical lifecycle: queued → executing → completed/failed |
| API start phase matches actual implementation phase? | **Resolved** — API built alongside each subsystem (A through F), not deferred to final phase |
| One-day advancement vs. multi-hop light-speed communication reconciled? | **Resolved** — timing analysis shows ~2.56s round trip; multiple advances required |
| Seeded prerequisites vs. prototype blockers distinguished? | **Resolved** — clear categories: required, may be seeded, deferred without blocking, deferred but blocks later milestone |
| Earth-side AI Manager vs. Luna-side task coordinator clarified? | **Resolved** — Earth creates decisions/commands; Luna coordinator assigns local robot work after command delivery |
| Canonical Game responsibilities vs. split definitions addressed? | **Resolved** — every responsibility mapped to source location with verified/proposed status and canonical sequence position |

---

## Implementation Readiness Summary

**Implementation readiness: Not Ready.**

### Blocking Issues (3 items)

1. **Game class consolidation required before any prototype work.** The service version's `advance_by_days` silently overrides the model version, meaning `process_units` (robot task dispatch entry point) is never called. This must be resolved via OD-7 decision and Phase 2 implementation before any deployment or robot work can proceed.

2. **Blueprint JSON files not inspected — capability contract unverified.** Cannot confirm whether `"capabilities"` field exists in actual blueprint JSON data. Proceeding without inspection risks deployment failures if blueprints lack expected fields. OD-8: inspect files before implementation.

3. **Rake seed scripts not located.** Cannot verify what initial conditions the Rake currently seeds or whether `hardware_type` vs `unit_type` keys exist in seeded data. Must locate and inspect before Phase 3.2.

### Owner Decisions Required (8 items)

| # | Decision | Recommendation |
|---|----------|---------------|
| OD-1 | Earth-to-Luna transfer representation | A: Seed satellite already in lunar orbit |
| OD-2 | GCC satellite delivery method | A: Seeded orbital condition |
| OD-3 | Initial conditions boundary | See Section 9 (Setup Boundaries table) |
| OD-4 | First robot task scope | A: `scan` only |
| OD-5 | EscalationService alignment | B: Follow-up task |
| OD-6 | HLT Rake metadata key transition | A: Write both keys during transition |
| OD-7 | Canonical Game consolidation approach | A: Merge service methods into model version |
| OD-8 | Blueprint capability contract verification | A: Inspect blueprint JSON files before implementation |

### Next Implementation Task

**The smallest dependency-ready task that should be dispatched first after approval:**

> **"Consolidate two Game class definitions into canonical `app/models/game.rb`"** — migrate `process_manufacturing_jobs` and `process_free_crafts` from the service version into the model version's `advance_by_days`, ensuring `process_units` is called in the canonical sequence. This is the foundational prerequisite: without it, no robot task execution, satellite operation, or any prototype work can proceed because the active Game path never calls `process_units`.

This task requires:
- Owner approval of OD-7 (consolidation approach)
- No blueprint inspection needed
- No Rake script inspection needed
- Can be verified independently by advancing game and confirming all subsystems process

---

**Status:** Fourth revision draft — awaiting owner review and approval  
**Do not implement.** Do not edit application code. Do not edit blueprints or operational JSON. Do not commit or push. Report this document for review only.

**Repository and file path:** `agent-tasks/projects/galaxyGame/summaries/2026-12-12-FOURTH-REVISION-HLT-PROTOTYPE-DEPLOYMENT-OPERATIONS-OBSERVABILITY-CONTRACT.md`
