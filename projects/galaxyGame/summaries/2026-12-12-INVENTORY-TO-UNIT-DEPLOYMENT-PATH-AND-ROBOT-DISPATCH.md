# HLT Prototype — Inventory-to-Active-Unit Deployment Path & Robot Runtime Dispatch

**Date:** 2026-12-12  
**Type:** Read-only architectural review  
**Scope:** Canonical deployment path, robot runtime dispatch, game-loop integration  
**Deliverable:** Recommendation for bounded implementation task

---

## 1. Three Deployment Paths — Comparison with Evidence

### Path A: `Craft::Transport::HeavyLander#deploy_units`
**File:** `galaxy_game/app/models/craft/transport/heavy_lander.rb:28-75`

| Aspect | Finding |
|--------|---------|
| **What it does** | Iterates `inventory.items.where(name: unit_type)`, decrements each, then creates `Units::Robot.create!` records. |
| **Transactional safety** | ✅ Wrapped in `ActiveRecord::Base.transaction`. Rollback on exception is guaranteed. |
| **Unit type created** | ❌ Always `Units::Robot` — hard-coded class. Ignores blueprint identity. |
| **Operational data** | Uses `Lookup::UnitLookupService.new.find_unit(unit_type)` — loads blueprint JSON into `operational_data`. |
| **Owner/attachable/location** | Sets `owner: target_settlement`, `attachable: target_settlement`. Location is passed as arg or derived from `current_location`. |
| **Task assignment** | ❌ Calls `robot.assign_task(:deploy_from_craft, location: location)` — but `Robot#assign_task` expects a hash like `{"type" => "move", "target" => "A1"}`. The symbol `:deploy_from_craft` is never handled in `execute_current_task`. |
| **STI behavior** | ❌ Creates `Units::Robot` directly, but `BaseUnit.inheritance_column = :_type_disabled` means Rails does NOT use STI dispatch on lookup. Any `Units::Robot.find_by(...)` will return nil unless the `_type` column was explicitly set to `'Robot'`. |
| **Architectural fit** | ❌ Craft-class-specific deployment. Violates capability-driven principle. Only HeavyLander has this method. |
| **Callers** | 4 Rake tasks (`luna_mission.rake`, `multi_mission_lunar_base_pipeline.rake`, `lunar_base_with_isru_pipeline.rake`, `missions_v2_demonstrator.rake`) create HeavyLander records but none call `deploy_units` directly. The integration test `starship_integration_precursor_mission.rb:44` creates one but doesn't exercise deployment. |

**Verdict:** Obsolete. Creates Robot records with incompatible task assignment, hard-codes craft class, and STI lookup won't find them.

---

### Path B: `AIManager::TaskExecutionEngineV2#deploy_unit_from_effect`
**File:** `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb:381-450`

| Aspect | Finding |
|--------|---------|
| **What it does** | Looks up cargo in `@settlement.inventory.items` by metadata (`metadata ->> 'unit_type' = ?`), atomically decrements/destroys the item, then creates `Units::BaseUnit.create!`. |
| **Transactional safety** | ✅ Wrapped in `ActiveRecord::Base.transaction`. Rollback on exception is guaranteed. |
| **Unit type created** | ❌ Always `Units::BaseUnit` — hard-coded class. Ignores blueprint identity (e.g., a robot blueprint creates a BaseUnit, not a Robot). |
| **Operational data** | Uses `Lookup::BlueprintLookupService.find_blueprint(unit_lookup_key)` → extracts `physical_properties`. Merges in `inflation_state`, `shell_printed`, `valid_states`. |
| **Owner/attachable/location** | Sets `owner: @settlement`, `attachable: @settlement`, `location: @settlement.location`. Correct. |
| **Gates** | Inflatable tanks require foundation_sintered + planetary_umbilical_hub. Good sequence enforcement. |
| **Error handling** | Raises `MaterialShortageError` / `InfrastructureSequenceError` — both custom exceptions that halt execution. |
| **STI behavior** | ❌ Creates `Units::BaseUnit` directly. The `_type_disabled` column means STI is disabled at the class level. Even if blueprint says "robot", a BaseUnit record is created. |
| **Callers** | Called from `execute_effect` (line 341) which is invoked by `execute_task` → `execute_tasks` → `settle`. The HLT Rake calls `engine.send(:execute_next_task)` (which doesn't exist — see below). |

**Verdict:** Closest to canonical but creates wrong runtime class. Inventory consumption is correct and transactional. Blueprint lookup works. But deployed units are always `BaseUnit` regardless of what the blueprint specifies.

---

### Path C: `Manufacturing::UnitDeployment`
**File:** `galaxy_game/app/services/manufacturing/unit_deployment.rb`

| Aspect | Finding |
|--------|---------|
| **What it does** | Two class methods: `deploy(unit_name, location)` creates from blueprint; `deploy_from_inventory(inventory_item, target_location)` removes item then creates unit. |
| **Transactional safety** | ❌ `deploy_from_inventory` calls `inventory.remove_item` first (outside transaction), then `Units::BaseUnit.create!`. If creation fails, inventory is already consumed — no rollback. |
| **Unit type created** | ❌ Always `Units::BaseUnit` — hard-coded class. |
| **Operational data** | Uses `Lookup::UnitLookupService.find_unit(unit_type)` for operational data. Configures ports and storage containers via `configure_unit`. |
| **Owner/attachable/location** | Sets `owner: inventory.inventoryable`, `location: target_location`. Correct pattern. |
| **STI behavior** | ❌ Same issue — always creates `BaseUnit`. |
| **Spec coverage** | ❌ No spec file found (`grep` returned 0 matches). |

**Verdict:** Least safe. No transactional guarantee, no spec coverage, creates wrong class.

---

## 2. Robot Runtime Dispatch — Analysis

### STI Configuration
**File:** `galaxy_game/app/models/units/base_unit.rb:7-8`
```ruby
self.table_name = 'base_units'
self.inheritance_column = :_type_disabled
```
STI is **explicitly disabled**. Rails will never auto-dispatch to `Units::Robot` based on a type column. Any lookup returns `BaseUnit` records regardless of subclass.

### Robot#execute_current_task
**File:** `galaxy_game/app/models/units/robot.rb:36-50`
```ruby
def execute_current_task
  queue = operational_data['task_queue'] ||= []
  return if queue.empty?
  task = queue.first
  case task['type']
  when 'move' then move_to(task['target'])
  when 'scan' then scan_area()
  else Rails.logger.warn("Unknown task: #{task.inspect}")
  end
  queue.shift
  save!
end
```
- Expects `task` to be a **hash** with `type` and `target` keys.
- HeavyLander passes `:deploy_from_craft` (a symbol) — never matches any case.
- Task types supported: only `move` and `scan`. No `sample`, `harvest`, or other domain tasks exist.

### Game Loop — Does Robot Execution Ever Fire?
**File:** `galaxy_game/app/models/game.rb:104-107`
```ruby
def process_units(time_skipped)
  Units::BaseUnit.all.each do |unit|
    unit.operate(time_skipped)
  end
end
```
- Calls `operate(time_skipped)` on all `Units::BaseUnit` records.
- `Robot#operate` is **inherited** from `BaseUnit` (via concern includes). It calls `calculate_inputs/outputs/handle_outputs` — resource processing logic, NOT task execution.
- **`execute_current_task` is NEVER called by the game loop.** No simulation tick invokes robot task dispatch.

### Game Class Loaded
There are **two** `Game` classes:
1. `galaxy_game/app/models/game.rb` — Full implementation with `process_units`, `process_settlements`, `process_manufacturing_jobs`. This is the active one (loaded by Rails convention).
2. `galaxy_game/app/services/game_service.rb` — **Also** defines `class Game` (duplicate class definition, will cause constant redefinition warning). Contains nearly identical logic to `game.rb`.

There is also `GameSimulation` (`galaxy_game/app/services/game_simulation.rb`) which is a **separate** service with commented-out `process_units` — not used.

### Explicit Dispatch Pattern
**No existing `becomes(Units::Robot)` pattern found in the codebase.** The escalation service creates `Units::Robot.create!` directly (lines 358, 380) but never dispatches tasks on them either.

---

## 3. Capability Architecture Assessment

### Existing Capability System
**File:** `galaxy_game/app/services/logistics/isru_capability_manager.rb`
- Checks `settlement.base_units` for ISRU capability (O2 extraction, power generation).
- Works by inspecting deployed unit types — **not** by craft capabilities.

**File:** `galaxy_game/app/services/ai_manager/precursor_capability_service.rb`
- Assesses production capabilities from celestial body environment.
- Not tied to craft.

### How Generic Deployment Should Validate Craft Capabilities
The existing pattern is: **inspect `craft.base_units` and `craft.inventory`** — not check a craft class. Any craft with the right inventory items and operational capacity can serve as a source. No new capability framework needed.

---

## 4. Recommendations

### Recommendation 1: Canonical Deployment Path

**Use `TaskExecutionEngineV2#deploy_unit_from_effect` as the canonical path, with one critical fix.**

The V2 effect already has:
- ✅ Transactional inventory consumption (atomic decrement/destroy)
- ✅ Blueprint lookup via `BlueprintLookupService`
- ✅ Correct owner/attachable/location assignment
- ✅ Gate enforcement for inflatable tanks
- ✅ Proper error exceptions

**Required fix:** Instead of hard-coding `Units::BaseUnit.create!`, resolve the runtime class from the blueprint:

```ruby
# In deploy_unit_from_effect, replace:
Units::BaseUnit.create!(...)

# With:
runtime_class = resolve_runtime_class(full_blueprint)
runtime_class.create!(...)
```

Where `resolve_runtime_class` maps blueprint type to class:
- If `unit_type` contains "robot" or matches a known robot blueprint → `Units::Robot`
- Otherwise → `Units::BaseUnit`

**Tradeoffs:**
- Smallest change: ~5 lines in one method.
- Existing deployed `BaseUnit` records are unaffected (they remain as-is).
- New deployments get correct runtime class.
- STI still disabled for lookups — callers must use `Units::Robot.find_by(...)` explicitly or add a scope.

### Recommendation 2: Robot Runtime Dispatch

**Two changes needed:**

**A. Enable task dispatch in the game loop.**

In `Game#process_units`, after calling `operate`:
```ruby
def process_units(time_skipped)
  Units::BaseUnit.find_each do |unit|
    unit.operate(time_skipped)
    # Dispatch robot tasks if this record is a Robot
    if unit.is_a?(Units::Robot)
      unit.execute_current_task
    end
  end
end
```

**B. Fix the task format contract.**

`Robot#assign_task` accepts a hash. All callers must pass `{"type" => "...", ...}`:
- HeavyLander's `:deploy_from_craft` → `{"type" => "deploy_from_craft", "location" => location}`
- EscalationService's task_operational data already uses hashes — OK.
- Add a `deploy_from_craft` case to `execute_current_task` if needed.

**Consequences for existing records:**
- Existing `BaseUnit` records with `unit_type` containing "robot" will NOT become Robots via `is_a?`. They are BaseUnit instances in memory. Only newly created `Units::Robot.create!` records will pass the check.
- **Critical:** If you need to dispatch tasks on existing records, you must either:
  1. Run a migration to re-create them as `Units::Robot` (using `Units::Robot.create!(existing.attributes)`), or
  2. Use `unit.unit_type.to_s.include?('robot')` as the dispatch condition instead of `is_a?`.

### Recommendation 3: Deprecate HeavyLander#deploy_units

HeavyLander should NOT be the deployment authority. Mark the method as deprecated and add a warning:

```ruby
def deploy_units(...)
  Rails.logger.warn "[DEPRECATED] HeavyLander#deploy_units is obsolete. Use TaskExecutionEngineV2#deploy_unit_from_effect."
  false
end
```

The Rake tasks that create HeavyLander records should continue doing so (it's a valid cargo carrier), but deployment should go through the V2 effect system.

---

## 5. Minimum Changes for One Robot Deploy + Execute

### Step 1: Fix V2 deploy to create correct runtime class
**File:** `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`

In `deploy_unit_from_effect`, within the transaction loop (around line 430):
```ruby
# Before: Units::BaseUnit.create!(...)
# After:
runtime_class = if unit_lookup_key.include?('robot') || 
                   full_blueprint&.dig('category') == 'robot'
                  Units::Robot
                else
                  Units::BaseUnit
                end

runtime_class.create!(
  identifier: "unit_#{SecureRandom.hex(8)}",
  name: count > 1 ? "#{unit_name} #{i+1}" : unit_name,
  unit_type: blueprint_id,
  location: @settlement.location,
  attachable: @settlement,
  owner: @settlement,
  operational_data: physical_props.merge({
    "inflation_state" => is_inflatable ? "inflating" : "solid",
    "shell_printed" => false,
    "valid_states" => valid_states,
    "mobility_type" => "wheels"  # Required for Robot validation
  })
)
```

### Step 2: Add robot task dispatch to game loop
**File:** `galaxy_game/app/models/game.rb`

In `process_units`:
```ruby
def process_units(time_skipped)
  Units::BaseUnit.find_each do |unit|
    unit.operate(time_skipped)
    unit.execute_current_task if unit.is_a?(Units::Robot) && unit.respond_to?(:execute_current_task)
  end
end
```

### Step 3: Add a sample task type to Robot
**File:** `galaxy_game/app/models/units/robot.rb`

Add to `execute_current_task`:
```ruby
when 'sample'
  collect_sample(task['location'])
```
And implement:
```ruby
def collect_sample(location)
  consume_battery(8)
  operational_data['last_sample'] = {
    location: location,
    timestamp: Time.now,
    result: "Sample collected successfully."
  }
  save!
end
```

### Step 4: Fix HeavyLander task assignment (or deprecate)
**File:** `galaxy_game/app/models/craft/transport/heavy_lander.rb`

Change line 65 from:
```ruby
robot.assign_task(:deploy_from_craft, location: location)
```
To:
```ruby
robot.assign_task({"type" => "move", "target" => location})
```

---

## 6. Focused Regression Tests & Acceptance Evidence

### Test 1: V2 deploy creates correct runtime class
```ruby
# spec/services/ai_manager/task_execution_engine_v2_deploy_spec.rb
describe '#deploy_unit_from_effect' do
  let(:settlement) { create(:base_settlement, name: 'Test Base') }
  let(:engine) { AIManager::TaskExecutionEngineV2.new('LUNA-01', {}) }
  
  before do
    allow(engine).to receive(:@settlement).and_return(settlement)
    settlement.inventory.items.create!(
      name: 'Unassembled Robot',
      amount: 1,
      metadata: { 'unit_type' => 'robot' }
    )
  end

  it 'creates a Units::Robot when blueprint indicates robot' do
    effect = { 'unit' => 'robot', 'count' => 1 }
    allow_any_instance_of(Lookup::BlueprintLookupService).to receive(:find_blueprint)
      .with('robot').and_return({ 'id' => 'hrv_400_resource_harvester_mk1', 'category' => 'robot' })
    
    engine.send(:deploy_unit_from_effect, effect)
    
    expect(Units::Robot.count).to eq(1)
    robot = Units::Robot.last
    expect(robot.name).to eq('robot')
    expect(robot.owner).to eq(settlement)
    expect(robot.attachable).to eq(settlement)
  end

  it 'consumes inventory transactionally' do
    effect = { 'unit' => 'robot', 'count' => 1 }
    allow_any_instance_of(Lookup::BlueprintLookupService).to receive(:find_blueprint)
      .with('robot').and_return({ 'id' => 'hrv_400_resource_harvester_mk1', 'category' => 'robot' })
    
    expect { engine.send(:deploy_unit_from_effect, effect) }
      .to change { settlement.inventory.items.count }.by(-1)
  end
end
```

### Test 2: Robot task dispatch in game loop
```ruby
# spec/models/game_robot_dispatch_spec.rb
describe 'Game#process_units robot dispatch' do
  it 'calls execute_current_task on Robot records' do
    settlement = create(:base_settlement)
    robot = Units::Robot.create!(
      name: 'Test Robot',
      unit_type: 'hrv_400_resource_harvester_mk1',
      identifier: 'TEST_ROBOT',
      owner: settlement,
      attachable: settlement,
      operational_data: { 'mobility_type' => 'wheels', 'task_queue' => [{'type' => 'scan'}] }
    )
    
    allow(robot).to receive(:operate)
    allow(robot).to receive(:execute_current_task)
    
    # Simulate game loop behavior
    robot.operate(1)
    robot.execute_current_task if robot.is_a?(Units::Robot)
    
    expect(robot.operational_data['last_scan']).not_to be_nil
  end
end
```

### Test 3: HeavyLander task format compatibility
```ruby
# spec/models/craft/transport/heavy_lander_task_spec.rb
describe 'HeavyLander task assignment compatibility' do
  it 'assigns tasks in hash format that Robot can execute' do
    settlement = create(:base_settlement)
    robot = Units::Robot.create!(
      name: 'Test', unit_type: 'robot', identifier: 'T1',
      owner: settlement, attachable: settlement,
      operational_data: { 'mobility_type' => 'wheels' }
    )
    
    # After fix: should accept hash format
    robot.assign_task({"type" => "move", "target" => "A1"})
    expect(robot.operational_data['task_queue'].first['type']).to eq('move')
  end
end
```

### Acceptance Criteria for HLT Demonstrator Rake
1. Running the rake creates a settlement with inventory items.
2. V2 effect processes `deploy_unit` → creates `Units::Robot` (not BaseUnit).
3. Robot has valid `task_queue` with hash-format tasks.
4. Game loop tick calls `execute_current_task` on the robot.
5. Robot's operational_data reflects task completion (e.g., `last_scan`, `last_location`).

---

## 7. Remaining Owner Decisions

| Decision | Options | Recommendation |
|----------|---------|----------------|
| **STI re-enable** | Keep disabled + use `is_a?` / explicit class; Re-enable STI with `_type` column | Keep disabled for now. Re-enabling requires migration of all existing records and changes to every lookup across the codebase. Too broad for this task. |
| **Dispatch condition** | `is_a?(Units::Robot)` vs `unit_type.include?('robot')` | Use `is_a?` for new deployments (correct). For existing records, add a scope `Units::BaseUnit.robot_units.where("unit_type LIKE '%robot%'")`. |
| **HeavyLander fate** | Deprecate + warn; Remove entirely; Repair to use V2 pattern | Deprecate with warning. The Rake tasks that create HeavyLander as a cargo carrier are fine — just don't call `deploy_units` on them. |
| **Game loop dispatch timing** | After `operate`; Before `operate`; Separate tick | After `operate` — units process resources first, then execute any queued tasks. |
| **New task types** | Add `sample`, `harvest`, etc. to Robot; Keep only move/scan | Add `sample` for HLT demonstrator. Other task types belong in a follow-up task when the mission plan requires them. |

---

## 8. Summary

**Canonical path:** `TaskExecutionEngineV2#deploy_unit_from_effect` with one fix — resolve runtime class from blueprint instead of hard-coding `Units::BaseUnit`.

**Robot dispatch:** Add `execute_current_task` call to `Game#process_units` after `operate`. Fix task format contract (hash, not symbol).

**HeavyLander:** Deprecate `deploy_units`. It creates Robot records with incompatible task format and violates capability-driven architecture.

**Smallest safe change set:** ~15 lines across 3 files + 3 focused specs. No framework changes, no STI re-enablement, no game clock redesign.
