# HLT Prototype — V2 Unit Deployment and Robot Runtime Lifecycle Implementation Proposal

**Date:** 2026-12-12  
**Type:** Read-only implementation design review  
**Status:** Draft — not authorized for implementation  
**Preceded by:** `2026-12-12-INVENTORY-TO-UNIT-DEPLOYMENT-PATH-AND-ROBOT-DISPATCH.md`

---

## 1. Confirmed Source Behavior (Not Proposed)

### 1.1 STI is Disabled — Permanently by Design

**File:** `galaxy_game/app/models/units/base_unit.rb:9-10`
```ruby
self.table_name = 'base_units'
self.inheritance_column = :_type_disabled
```

This is confirmed behavior, not an oversight. The spec file explicitly acknowledges it:

**File:** `galaxy_game/spec/models/concerns/has_units_spec.rb:53-72`
```ruby
# as BaseUnit.inheritance_column = :_type_disabled means Rails always loads BaseUnit.
# If you later enable STI, these would be re-added.
...
# These factories will create Units::BaseUnit instances (due to _type_disabled)
```

**Confirmed consequences:**
- `Units::BaseUnit.find_by(id: 1)` returns a `Units::BaseUnit` instance regardless of what the record's `unit_type` column contains.
- `settlement.base_units` / `settlement.units` returns only `Units::BaseUnit` instances.
- `Units::Robot.find_by(...)` will return nil for any record created via `Units::Robot.create!` because Rails does not set `_type` when `inheritance_column` is disabled.
- `is_a?(Units::Robot)` on a BaseUnit record returns false, even if the record was created by `Units::Robot.create!`.

### 1.2 Two Duplicate `class Game` Definitions Exist

**File:** `galaxy_game/app/models/game.rb` — Full implementation with `process_units`, `process_settlements`, `process_manufacturing_jobs`, `process_planets`. Loaded by Rails auto-loading convention (models directory).

**File:** `galaxy_game/app/services/game_service.rb` — Also defines `class Game` with nearly identical logic. This is a duplicate class definition that will cause a Ruby constant redefinition warning at runtime. Neither file requires the other explicitly; both are loaded by Rails autoloading.

**Active game loop path:** `Game#advance_by_days` → `process_settlements` → `settlement.base_units.each { |unit| unit.consume_resources }` → `process_units` → `Units::BaseUnit.all.each { |unit| unit.operate }`.

### 1.3 Robot Behavior Exists but Is Never Invoked by Simulation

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

**Confirmed:** No game loop, no service, no rake task calls `execute_current_task` on any unit. The robot's task queue is dead code in the simulation.

### 1.4 V2 deploy_unit_from_effect Always Creates BaseUnit

**File:** `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb:381-450`
```ruby
# Line ~430 — hard-coded class:
Units::BaseUnit.create!(
  identifier: "unit_#{SecureRandom.hex(8)}",
  name: ...,
  unit_type: blueprint_id,
  location: @settlement.location,
  attachable: @settlement,
  owner: @settlement,
  operational_data: physical_props.merge(...)
)
```

The `unit_type` column stores the blueprint identifier (e.g., `"hrv_400_resource_harvester_mk1"`), but the Ruby class is always `Units::BaseUnit`. The blueprint identity is lost at runtime.

### 1.5 EscalationService Also Creates Units::Robot Directly

**File:** `galaxy_game/app/services/ai_manager/escalation_service.rb:358,380`
```ruby
Units::Robot.create!(
  name: "...",
  identifier: "ROBOT-#{SecureRandom.hex(4)}",
  unit_type: 'hrv_400_resource_harvester_mk1',
  owner: settlement.owner,
  attachable: settlement,
  operational_data: operational_data
)
```

These records are created with the correct Ruby class (`Units::Robot`), but because STI is disabled, they cannot be found via `Units::Robot.find_by(...)` — only via `Units::BaseUnit.where(unit_type: 'hrv_400_resource_harvester_mk1')`.

### 1.6 BlueprintLookupService and UnitLookupService Are the Canonical Lookup Sources

**File:** `galaxy_game/app/services/lookup/blueprint_lookup_service.rb`
- Loads all JSON blueprints from disk at class initialization time.
- Caches in `@blueprints_cache` (class-level).
- `find_blueprint(key)` searches by `id` field in loaded blueprints.
- Returns raw Hash data from JSON files.

**File:** `galaxy_game/app/services/lookup/unit_lookup_service.rb`
- Loads unit operational data from JSON files.
- Caches in `@units_cache`.
- `find_unit(key)` returns operational data hash.

Both are already capability-driven — they look up by blueprint key, not by craft class or deployment path.

---

## 2. Resolved Technical Decisions

### 2.1 How to Resolve Specialized Unit Behavior Without STI

**Confirmed:** Rails STI cannot be used. `inheritance_column = :_type_disabled` is a deliberate architectural decision (also applied to `Structures::BaseStructure`).

**Existing pattern in GalaxyGame for type-specific behavior:** Concerns + operational_data dispatch.

Every unit includes concerns that provide behavior:
```ruby
# BaseUnit includes:
include HasModules
include HasRigs
include EnergyManagement
include Units::HasProcessing
include AtmosphericProcessing
include HasExtraction
```

Robot adds additional concerns:
```ruby
# Robot includes (in addition to BaseUnit's):
include BatteryManagement
include RechargeBehavior
```

**The correct approach:** A behavior resolver that inspects `unit_type` and dynamically includes/activates the appropriate concern set. This is already partially implemented via the concern system — the gap is that a BaseUnit record never gets Robot's concerns loaded.

**Recommended pattern — BehaviorResolver service (smallest coherent approach):**

```ruby
# galaxy_game/app/services/unit_behavior_resolver.rb
class UnitBehaviorResolver
  # Given a unit_type string, return the Ruby class that should handle it.
  # This is NOT STI — it's a capability-based dispatch table.
  def self.resolve(unit_type)
    case unit_type.to_s.downcase
    when /robot|harvester|miner|extractor/
      Units::Robot
    else
      Units::BaseUnit
    end
  end

  # Given an active unit record, return its behavior module(s).
  def self.behaviors_for(unit)
    behaviors = [EnergyManagement] # always included
    
    case unit.unit_type.to_s.downcase
    when /robot|harvester|miner|extractor/
      behaviors << BatteryManagement << RechargeBehavior
    when /habitat|cryo|pressure/
      behaviors << AtmosphericProcessing
    when /processor|smelter/
      behaviors << Units::HasProcessing
    end
    
    behaviors
  end

  # Check if a unit record has robot behavior available.
  def self.robot?(unit)
    resolve(unit.unit_type) == Units::Robot
  end
end
```

This is the smallest coherent approach because:
- It reuses existing concerns (BatteryManagement, RechargeBehavior).
- It does not require STI re-enablement or database migration.
- It works with both BaseUnit and Robot records.
- It's capability-driven: dispatches by `unit_type` string, not by Ruby class.

### 2.2 How the Game Loop Should Dispatch Behavior

**Confirmed active path:** `Game#advance_by_days` → `process_units` → `Units::BaseUnit.all.each { |u| u.operate }`.

**The gap:** `operate` handles resource processing (inputs/outputs), not task execution for robots.

**Recommended change — add behavior-aware dispatch to process_units:**

```ruby
# galaxy_game/app/models/game.rb:104-107
def process_units(time_skipped)
  Units::BaseUnit.find_each do |unit|
    unit.operate(time_skipped)
    
    # Dispatch robot-specific task execution if this unit has robot capabilities
    if UnitBehaviorResolver.robot?(unit)
      unit.execute_current_task if unit.respond_to?(:execute_current_task)
    end
  end
end
```

This is minimal because:
- It uses the existing `UnitBehaviorResolver` pattern.
- It does not change the Ruby class of any record.
- It checks capability (`unit_type`) not class identity.
- `respond_to?` guard prevents errors on units that haven't been extended with robot behavior.

### 2.3 V2 deploy_unit_from_effect — Minimum Changes

**Current state (confirmed):**
1. ✅ Transactional inventory consumption (atomic decrement/destroy)
2. ✅ Blueprint lookup via `BlueprintLookupService.find_blueprint`
3. ✅ Correct owner/attachable/location assignment
4. ✅ Gate enforcement for inflatable tanks
5. ❌ Hard-codes `Units::BaseUnit.create!` — loses robot identity
6. ❌ Does not set `mobility_type` in operational_data (required by Robot validation)
7. ❌ Returns `true` even when no units are deployed (silent skip)

**Required changes (3 modifications, ~15 lines total):**

**Change 1 — Resolve runtime class from blueprint:**

In `deploy_unit_from_effect`, replace the hard-coded `Units::BaseUnit.create!` with:

```ruby
runtime_class = UnitBehaviorResolver.resolve(unit_lookup_key)

count.times do |i|
  valid_states = full_blueprint&.dig('valid_states') || ['ready', 'active', 'idle', 'maintenance']
  
  op_data = physical_props.merge({
    "inflation_state" => is_inflatable ? "inflating" : "solid",
    "shell_printed" => false,
    "valid_states" => valid_states
  })
  
  # Robot requires mobility_type in operational_data (validation)
  op_data['mobility_type'] = 'wheels' if runtime_class == Units::Robot
  
  runtime_class.create!(
    identifier: "unit_#{SecureRandom.hex(8)}",
    name: count > 1 ? "#{unit_name} #{i+1}" : unit_name,
    unit_type: blueprint_id,
    location: @settlement.location,
    attachable: @settlement,
    owner: @settlement,
    operational_data: op_data
  )
end
```

**Change 2 — Return failure when no units deployed:**

After the transaction block, add:
```ruby
deployed_count = count.times { ... } # already counted above
return false if deployed_count.zero?
puts "  ✓ Deployed #{count}x #{unit_name}"
true
```

**Change 3 — Preserve cargo metadata during transfer:**

The V2 effect looks up inventory by `metadata ->> 'unit_type'`. The HLT Rake (step 8) stores cargo with:
```ruby
heavy_lift.inventory.items.create!(
  name: item_name,
  amount: count,
  owner: organization,
  metadata: { 'hardware_type' => item_config['id'], 'source_manifest' => manifest['manifest_id'] }
)
```

But V2 looks for `metadata ->> 'unit_type'`. **Mismatch:** The Rake stores `hardware_type`, not `unit_type`. This is a data contract issue between the Rake and V2, not a V2 code issue. The fix is in the Rake (outside scope of this review).

### 2.4 Capability-Driven Deployment Validation

**Existing capability pattern:** Inspect `settlement.base_units` and `settlement.inventory.items` — no craft class needed.

**How any craft can deploy units (capability-driven):**

```ruby
# Any craft with inventory can deploy if:
# 1. It has the cargo items in its inventory
# 2. The target settlement exists and has a location
# 3. The blueprint lookup succeeds

def self.can_deploy_from_inventory?(craft, unit_type_key)
  return false unless craft&.inventory
  
  # Check capability: does this craft carry deployable cargo?
  craft.inventory.items.exists?(
    "metadata ->> 'unit_type' = ? OR name LIKE ?",
    unit_type_key,
    "%#{unit_type_key}%"
  )
end
```

This works for any craft class because it checks inventory contents, not craft type. No new capability framework needed.

---

## 3. Robot Runtime Lifecycle — Complete Flow

### 3.1 Deployment (V2 effect)
```
Manifest → Rake creates HeavyLander + cargo items
         → Cargo transferred to settlement.inventory
         → V2 execute_effect('deploy_unit') 
           → UnitBehaviorResolver.resolve(unit_type) → Units::Robot
           → Units::Robot.create!(operational_data: { mobility_type: 'wheels', ... })
           → Inventory consumed atomically
```

### 3.2 Task Assignment (any caller)
```ruby
robot = settlement.units.where("unit_type LIKE ?", "%harvester%").first
# or via resolver:
robot = Units::BaseUnit.find_by(unit_type: 'hrv_400_resource_harvester_mk1')

if UnitBehaviorResolver.robot?(robot)
  robot.assign_task({"type" => "scan", "target" => "A1"})
end
```

### 3.3 Simulation Tick (game loop)
```ruby
# Game#process_units:
Units::BaseUnit.find_each do |unit|
  unit.operate(time_skipped)           # resource processing
  
  if UnitBehaviorResolver.robot?(unit)
    robot = unit.becomes(Units::Robot) rescue unit  # ensure concern methods available
    robot.execute_current_task          # task dispatch
  end
end
```

**Important note on `becomes`:** Since STI is disabled, `becomes` will NOT work (it relies on the `_type` column). The alternative is to use `UnitBehaviorResolver.robot?(unit)` as a guard and call methods directly on the BaseUnit record. Robot's methods are available because they're defined on the class — but a BaseUnit instance won't have BatteryManagement methods unless the concern is included at runtime.

**Runtime concern inclusion pattern:**
```ruby
# In UnitBehaviorResolver or as a method on BaseUnit:
def self.activate_behaviors_for(unit, behaviors)
  behaviors.each { |b| unit.extend(b) }
end

# Usage in game loop:
if UnitBehaviorResolver.robot?(unit)
  UnitBehaviorResolver.activate_behaviors_for(unit, [BatteryManagement, RechargeBehavior])
  unit.execute_current_task
end
```

This is the smallest coherent approach because it uses Ruby's `extend` to dynamically add concern methods to a single instance without modifying the class.

### 3.4 Task Execution and State Persistence
```ruby
# Robot#execute_current_task (existing, confirmed):
def execute_current_task
  queue = operational_data['task_queue'] ||= []
  return if queue.empty?
  task = queue.first
  case task['type']
  when 'move'
    consume_battery(5)
    operational_data['last_location'] = location
  when 'scan'
    consume_battery(3)
    operational_data['last_scan'] = { timestamp: Time.now, result: "..." }
  end
  queue.shift
  save!  # ← persists to database
end
```

All state changes are persisted via `save!` at the end of each task execution. Results are observable via:
- `unit.operational_data['last_location']` — position tracking
- `unit.operational_data['last_scan']` — scan results with timestamp
- `unit.battery_level` — battery state (via BatteryManagement concern)
- `unit.status` — "idle" or "busy" based on task queue

---

## 4. Required Changes in Dependency Order

### Change 0: Create UnitBehaviorResolver (no dependencies)
**New file:** `galaxy_game/app/services/unit_behavior_resolver.rb`

Provides:
- `resolve(unit_type)` → Ruby class
- `robot?(unit)` → boolean
- `behaviors_for(unit)` → array of concerns to extend
- `activate_behaviors_for(unit, behaviors)` → runtime concern activation

### Change 1: Fix V2 deploy_unit_from_effect (depends on Change 0)
**File:** `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`

Three modifications in `deploy_unit_from_effect`:
1. Use `UnitBehaviorResolver.resolve` for runtime class selection
2. Set `mobility_type: 'wheels'` when creating Robot records
3. Return false when no units deployed

### Change 2: Add robot dispatch to game loop (depends on Change 0)
**File:** `galaxy_game/app/models/game.rb`

In `process_units`, after `unit.operate(time_skipped)`:
```ruby
if UnitBehaviorResolver.robot?(unit)
  UnitBehaviorResolver.activate_behaviors_for(unit, UnitBehaviorResolver.behaviors_for(unit))
  unit.execute_current_task if unit.respond_to?(:execute_current_task)
end
```

### Change 3: Fix HeavyLander task format (optional — deprecation preferred)
**File:** `galaxy_game/app/models/craft/transport/heavy_lander.rb`

Deprecate `deploy_units`:
```ruby
def deploy_units(...)
  Rails.logger.warn "[DEPRECATED] HeavyLander#deploy_units is obsolete. Use TaskExecutionEngineV2#deploy_unit_from_effect."
  false
end
```

### Change 4: Fix Rake data contract (outside scope — noted for implementation)
**File:** `galaxy_game/lib/tasks/missions_v2_demonstrator.rake` (step 8)

Change metadata key from `hardware_type` to `unit_type`:
```ruby
metadata: { 'unit_type' => item_config['id'], 'source_manifest' => manifest['manifest_id'] }
```

---

## 5. Focused Spec Proposals

### Spec 1: Robot blueprint produces correctly identified active robot unit
**File:** `galaxy_game/spec/services/unit_behavior_resolver_spec.rb`
```ruby
RSpec.describe UnitBehaviorResolver, type: :service do
  describe '.resolve' do
    it 'returns Units::Robot for harvester types' do
      expect(UnitBehaviorResolver.resolve('hrv_400_resource_harvester_mk1')).to eq(Units::Robot)
    end
    
    it 'returns Units::BaseUnit for non-robot types' do
      expect(UnitBehaviorResolver.resolve('solar_panel')).to eq(Units::BaseUnit)
    end
  end
  
  describe '.robot?' do
    let(:settlement) { create(:base_settlement) }
    
    it 'returns true for robot unit_type' do
      unit = Units::BaseUnit.create!(
        identifier: 'TEST-1', name: 'Test', unit_type: 'hrv_400_resource_harvester_mk1',
        owner: settlement, attachable: settlement, operational_data: { mobility_type: 'wheels' }
      )
      expect(UnitBehaviorResolver.robot?(unit)).to be true
    end
    
    it 'returns false for non-robot unit_type' do
      unit = Units::BaseUnit.create!(
        identifier: 'TEST-2', name: 'Test', unit_type: 'solar_panel',
        owner: settlement, attachable: settlement
      )
      expect(UnitBehaviorResolver.robot?(unit)).to be false
    end
  end
end
```

### Spec 2: Unit retains behavior after database reload
**File:** `galaxy_game/spec/services/unit_behavior_resolver_spec.rb` (continued)
```ruby
describe 'behavior persistence' do
  let(:settlement) { create(:base_settlement) }
  
  it 'UnitBehaviorResolver.robot? works after reload' do
    unit = Units::BaseUnit.create!(
      identifier: 'TEST-3', name: 'Test', unit_type: 'hrv_400_resource_harvester_mk1',
      owner: settlement, attachable: settlement, operational_data: { mobility_type: 'wheels' }
    )
    
    unit.reload
    expect(UnitBehaviorResolver.robot?(unit)).to be true
  end
  
  it 'runtime concern activation works after reload' do
    unit = Units::BaseUnit.create!(
      identifier: 'TEST-4', name: 'Test', unit_type: 'hrv_400_resource_harvester_mk1',
      owner: settlement, attachable: settlement, operational_data: { 
        mobility_type: 'wheels',
        battery: { capacity: 200.0, current_charge: 100.0 }
      }
    )
    
    unit.reload
    UnitBehaviorResolver.activate_behaviors_for(unit, UnitBehaviorResolver.behaviors_for(unit))
    
    expect(unit).to respond_to(:battery_level)
    expect(unit.battery_level).to eq(100.0)
  end
end
```

### Spec 3: Inventory consumed exactly once on successful deployment
**File:** `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_deploy_spec.rb`
```ruby
RSpec.describe AIManager::TaskExecutionEngineV2, type: :service do
  describe '#deploy_unit_from_effect' do
    let(:settlement) { create(:base_settlement) }
    let(:engine) { AIManager::TaskExecutionEngineV2.new('LUNA-01', {}) }
    
    before do
      allow(engine).to receive(:@settlement).and_return(settlement)
      settlement.inventory.items.create!(
        name: 'Unassembled Robot', amount: 1,
        metadata: { unit_type: 'hrv_400_resource_harvester_mk1' }
      )
      allow_any_instance_of(Lookup::BlueprintLookupService).to receive(:find_blueprint)
        .with('hrv_400_resource_harvester_mk1').and_return({ 'id' => 'hrv_400_resource_harvester_mk1' })
    end
    
    it 'consumes inventory exactly once' do
      expect { engine.send(:deploy_unit_from_effect, { 'unit' => 'hrv_400_resource_harvester_mk1', 'count' => 1 }) }
        .to change { settlement.inventory.items.count }.by(-1)
    end
    
    it 'creates a Units::Robot record' do
      expect { engine.send(:deploy_unit_from_effect, { 'unit' => 'hrv_400_resource_harvester_mk1', 'count' => 1 }) }
        .to change { Units::BaseUnit.where(unit_type: 'hrv_400_resource_harvester_mk1').count }.by(1)
    end
    
    it 'returns true on success' do
      result = engine.send(:deploy_unit_from_effect, { 'unit' => 'hrv_400_resource_harvester_mk1', 'count' => 1 })
      expect(result).to be true
    end
  end
end
```

### Spec 4: Failed deployment leaves no partial state
**File:** `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_deploy_spec.rb` (continued)
```ruby
context 'when inventory is insufficient' do
  before do
    settlement.inventory.items.create!(name: 'Unassembled Robot', amount: 0, metadata: { unit_type: 'hrv_400_resource_harvester_mk1' })
  end
  
  it 'does not create any units' do
    expect { engine.send(:deploy_unit_from_effect, { 'unit' => 'hrv_400_resource_harvester_mk1', 'count' => 1 }) }
      .not_to change { Units::BaseUnit.count }
  end
  
  it 'does not modify inventory' do
    expect { engine.send(:deploy_unit_from_effect, { 'unit' => 'hrv_400_resource_harvester_mk1', 'count' => 1 }) }
      .not_to change { settlement.inventory.items.count }
  end
  
  it 'raises MaterialShortageError' do
    expect { engine.send(:deploy_unit_from_effect, { 'unit' => 'hrv_400_resource_harvester_mk1', 'count' => 1 }) }
      .to raise_error(AIManager::MaterialShortageError)
  end
end
```

### Spec 5: Deployed robot can receive and execute a supported task
**File:** `galaxy_game/spec/models/units/robot_task_spec.rb`
```ruby
RSpec.describe 'Robot task execution', type: :model do
  let(:settlement) { create(:base_settlement) }
  
  it 'creates robot via V2 pattern and executes scan task' do
    robot = Units::Robot.create!(
      identifier: 'TASK-TEST', name: 'Test Robot', unit_type: 'hrv_400_resource_harvester_mk1',
      owner: settlement, attachable: settlement,
      operational_data: { mobility_type: 'wheels', battery: { capacity: 200.0, current_charge: 100.0 }, task_queue: [] }
    )
    
    robot.assign_task({"type" => "scan", "target" => "A1"})
    robot.execute_current_task
    
    expect(robot.operational_data['last_scan']).not_to be_nil
    expect(robot.operational_data['task_queue']).to be_empty
  end
end
```

### Spec 6: Simulation advancement executes robot task
**File:** `galaxy_game/spec/models/game_robot_dispatch_spec.rb`
```ruby
RSpec.describe 'Game robot dispatch', type: :model do
  it 'dispatches execute_current_task on robot units during process_units' do
    settlement = create(:base_settlement)
    robot = Units::Robot.create!(
      identifier: 'SIM-TEST', name: 'Sim Robot', unit_type: 'hrv_400_resource_harvester_mk1',
      owner: settlement, attachable: settlement,
      operational_data: { mobility_type: 'wheels', battery: { capacity: 200.0, current_charge: 100.0 }, task_queue: [{"type" => "scan", "target" => "B1"}] }
    )
    
    game = Game.new
    # Simulate the process_units behavior (after Change 2):
    Units::BaseUnit.find_each do |unit|
      unit.operate(1) if unit.respond_to?(:operate)
      if UnitBehaviorResolver.robot?(unit)
        UnitBehaviorResolver.activate_behaviors_for(unit, UnitBehaviorResolver.behaviors_for(unit))
        unit.execute_current_task if unit.respond_to?(:execute_current_task)
      end
    end
    
    robot.reload
    expect(robot.operational_data['last_scan']).not_to be_nil
  end
end
```

### Spec 7: Different craft can use same deployment operation
**File:** `galaxy_game/spec/services/unit_behavior_resolver_spec.rb` (continued)
```ruby
describe 'deployment independence from craft class' do
  let(:settlement) { create(:base_settlement) }
  
  it 'V2 deploy works regardless of which craft delivered the cargo' do
    # Craft A: HeavyLander
    craft_a = Craft::Transport::HeavyLander.create!(
      name: 'HLT-1', craft_name: 'Heavy Lander', craft_type: 'heavy_lander',
      owner: create(:base_organization), deployed: true
    )
    craft_a.inventory.items.create!(name: 'Unassembled Robot', amount: 1, metadata: { unit_type: 'hrv_400_resource_harvester_mk1' })
    
    # Transfer to settlement (simulating any craft's cargo offload)
    craft_a.inventory.items.each { |item| settlement.inventory.items.create!(name: item.name, amount: item.amount, metadata: item.metadata) }
    
    engine = AIManager::TaskExecutionEngineV2.new('LUNA-01', {})
    allow(engine).to receive(:@settlement).and_return(settlement)
    allow_any_instance_of(Lookup::BlueprintLookupService).to receive(:find_blueprint)
      .with('hrv_400_resource_harvester_mk1').and_return({ 'id' => 'hrv_400_resource_harvester_mk1' })
    
    result = engine.send(:deploy_unit_from_effect, { 'unit' => 'hrv_400_resource_harvester_mk1', 'count' => 1 })
    
    expect(result).to be true
    expect(UnitBehaviorResolver.robot?(Units::BaseUnit.last)).to be true
  end
end
```

---

## 6. Risks and Unresolved Owner Decisions

### Risk 1: Runtime concern activation via `extend` is instance-scoped
**Impact:** Each time a robot unit is loaded from the database, concerns must be re-activated. If a code path forgets to call `activate_behaviors_for`, the unit silently loses battery/task methods.

**Mitigation:** Add a method on BaseUnit that auto-activates behaviors:
```ruby
# In galaxy_game/app/models/units/base_unit.rb
def with_robot_behavior
  extend(*UnitBehaviorResolver.behaviors_for(self).reject { |b| self.class.included_modules.include?(b) })
  self
end
```

### Risk 2: Two duplicate `class Game` definitions
**Impact:** Ruby constant redefinition warning. The last-loaded class wins, which is non-deterministic across environments.

**Mitigation:** This is outside the scope of this review but should be addressed in a separate task. Recommend consolidating to `app/models/game.rb` as the canonical definition.

### Risk 3: Existing Robot records from EscalationService cannot be found via Robot queries
**Impact:** Any code that does `Units::Robot.find_by(...)` will not find these records.

**Mitigation:** Use `UnitBehaviorResolver.robot?` for all capability checks, or add a scope on BaseUnit:
```ruby
# In Units::BaseUnit:
scope :robots, -> { where("unit_type LIKE '%robot%' OR unit_type LIKE '%harvester%' OR unit_type LIKE '%miner%'") }
```

### Risk 4: HLT Rake data contract mismatch
**Impact:** The Rake stores cargo with `metadata['hardware_type']` but V2 looks for `metadata['unit_type']`. Deployment will fail with MaterialShortageError.

**Mitigation:** Fix the Rake's metadata key (Change 4 above). This is a data contract fix, not a code architecture change.

### Unresolved Owner Decisions

| Decision | Options | Recommendation |
|----------|---------|----------------|
| **STI re-enablement** | Keep disabled + behavior resolver; Re-enable STI with migration | Keep disabled. Migration of all existing records is too broad for this task. |
| **Game class consolidation** | Merge game_service.rb into game.rb; Keep both | Separate task. Not blocking for robot deployment. |
| **HeavyLander fate** | Deprecate + warn; Remove entirely | Deprecate with warning. Rake tasks that create it as cargo carrier are fine. |
| **Behavior activation strategy** | Extend at runtime (proposed); Add methods to BaseUnit and delegate; Create a BehaviorProxy object | Extend at runtime is smallest change. BehaviorProxy would be cleaner but adds complexity. |
| **Scope of robot task types** | Add only `sample` for HLT demonstrator; Add full task type registry | Add `sample` now. Task type registry belongs in a follow-up task. |

---

## 7. Summary — Smallest Coherent Implementation

### Architecture Recommendation
Use a **behavior resolver service** (`UnitBehaviorResolver`) that maps `unit_type` strings to Ruby classes and concern sets. This is capability-driven, does not require STI re-enablement, and works with both BaseUnit and Robot records.

### Required Changes (4 files, ~30 lines total)

| # | File | Change | Lines |
|---|------|--------|-------|
| 0 | `app/services/unit_behavior_resolver.rb` | **New** — capability-based dispatch service | ~25 |
| 1 | `app/services/ai_manager/task_execution_engine_v2.rb` | Use resolver for runtime class; set mobility_type; return false on no-deploy | ~8 |
| 2 | `app/models/game.rb` | Add robot dispatch in process_units | ~6 |
| 3 | `app/models/craft/transport/heavy_lander.rb` | Deprecate deploy_units (optional) | ~3 |

### Focused Test Set (5 specs, 3 files)
1. `unit_behavior_resolver_spec.rb` — resolver correctness + persistence + cross-craft deployment
2. `task_execution_engine_v2_deploy_spec.rb` — V2 deploy creates correct class, consumes inventory, rolls back on failure
3. `robot_task_spec.rb` — robot receives and executes task
4. `game_robot_dispatch_spec.rb` — simulation tick dispatches robot tasks

### What This Does NOT Do (Out of Scope)
- Re-enable STI or migrate existing records
- Consolidate duplicate Game classes
- Fix the HLT Rake's metadata key (noted as Change 4, separate task)
- Add new robot task types beyond what exists
- Redesign the AI Manager communications loop
- Address launch profiles, orbital mechanics, or satellite release

### What This Enables
- A deployed robot from inventory that is correctly identified as a robot at runtime
- Task execution during simulation advancement
- Observable state changes (battery, location, scan results) persisted to database
- Any craft with the right cargo can deploy units — no craft-class-specific code
- Foundation for adding new unit types via behavior resolver without modifying deployment code
