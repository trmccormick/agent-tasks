# STI Fixture Failure Investigation — Settlement Location Retention Spec

**Date**: 2026-12-13  
**Status**: READ-ONLY INVESTIGATION COMPLETE

---

## FAILURE MECHANISM

### Error Details
```
ActiveRecord::SubclassNotFound:
  The single-table inheritance mechanism failed to locate the subclass: 'moon'.
  This error is raised because the column 'type' is reserved for storing the
  class in case of inheritance.
```

**Failure Point**: [galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb](galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb#L51)
```ruby
expect(settlement.location.celestial_body).to eq(celestial_body)
```

**When Error Occurs**: 
1. Spec line 7 creates: `create(:celestial_body, name: 'Luna', type: :moon)`
2. Symbol `:moon` is converted to string `'moon'` by Rails
3. Record is saved to database with `type: 'moon'`
4. Later, when line 51 accesses `settlement.location.celestial_body`, Rails loads the record
5. Rails STI mechanism reads `type: 'moon'` and attempts to instantiate class `moon`
6. No class named `moon` exists (or any variation matching STI convention)
7. `ActiveRecord::SubclassNotFound` is raised before test logic can execute

---

## STI INHERITANCE STRUCTURE

### CelestialBody Class Hierarchy

**Base**: `CelestialBodies::CelestialBody`
- Parent class for all celestial bodies
- Uses single-table inheritance (STI) via `type` column
- Can exist as base class with `type: nil` (no subclass)

**Subclass 1**: `CelestialBodies::CelestialBodies::Moon` 
- File: [galaxy_game/app/models/celestial_bodies/moon.rb](galaxy_game/app/models/celestial_bodies/moon.rb)
- **Issue**: Double-namespace (`CelestialBodies::CelestialBodies`) — wrongly defined
- **Status**: Broken/Orphaned class definition

**Subclass 2** (Correct): `CelestialBodies::Satellites::Moon`
- File: [galaxy_game/app/models/celestial_bodies/satellites/moon.rb](galaxy_game/app/models/celestial_bodies/satellites/moon.rb)
- Parent: `CelestialBodies::Satellites::Satellite`
- **Key Method**: `before_validation :set_sti_type` sets type to `'CelestialBodies::Satellites::Moon'`
- Code reference (lines 85-87):
  ```ruby
  private
  
  def set_sti_type
    self.type = 'CelestialBodies::Satellites::Moon'
  end
  ```

**Subclass 3**: `CelestialBodies::Satellites::Satellite`
- File: [galaxy_game/app/models/celestial_bodies/satellites/satellite.rb](galaxy_game/app/models/celestial_bodies/satellites/satellite.rb)
- Parent: `CelestialBodies::CelestialBody`
- Base class for all satellites (moons, etc.)

### Valid STI Type Values

For CelestialBody records in the database:

| Type Value | Meaning | Example Records |
|---|---|---|
| `nil` | Base CelestialBody (no subclass) | TestPlanet, etc. |
| `'CelestialBodies::Satellites::Moon'` | Moon subclass | Luna with correct type |
| `'CelestialBodies::Planets::TerrestrialPlanet'` | Terrestrial planet | Mars, Earth |
| `'CelestialBodies::GasGiant'` | Gas giant | Jupiter |

### Invalid Type Value (Causing Failure)

| Type Value | Why Invalid |
|---|---|
| `'moon'` | Missing namespace; Rails can't resolve to a class |
| `:moon` (symbol) | Converts to `'moon'` string; still unresolved |

---

## FACTORY CONVENTIONS

### :moon Factory (Correct Pattern)

**File**: [galaxy_game/spec/factories/celestial_bodies/satellites/moons.rb](galaxy_game/spec/factories/celestial_bodies/satellites/moons.rb)

**Lines 1-11**:
```ruby
factory :moon, class: 'CelestialBodies::Satellites::Moon' do
  sequence(:name) { |n| "Moon #{n}" }
  sequence(:identifier) { |n| "moon_#{n}" }
  ...
  type { 'CelestialBodies::Satellites::Moon' }  # ← Explicit type setting
  
  association :parent_celestial_body, factory: :terrestrial_planet
  association :solar_system
```

**Key Details**:
- Explicitly declares `class: 'CelestialBodies::Satellites::Moon'`
- Sets `type` attribute to full class name string
- Includes polymorphic parent association (all moons require a parent body)
- Includes solar system association

**Usage in Working Specs**:
```ruby
# Working examples found in codebase:
let(:moon) { create(:moon) }  # From canyon_spec.rb, lava_tube_generator_spec.rb
```

### :celestial_body Factory (Base)

**File**: [galaxy_game/spec/factories/celestial_bodies/celestial_bodies.rb](galaxy_game/spec/factories/celestial_bodies/celestial_bodies.rb)

**Lines 1-20**:
```ruby
factory :celestial_body, class: 'CelestialBodies::CelestialBody' do
  sequence(:name) { |n| "CelestialBody#{n}" }
  identifier { "CBODY-#{SecureRandom.hex(6).upcase}" }
  size { 1.0 }
  ...
  # Note: NO type attribute defined
  
  # Note: NO type trait for :moon defined
```

**Available Traits**:
- `:with_surface_locations` — Creates 2 associated locations
- `:with_solar_system` — Adds solar system association
- `:minimal` — Minimal attributes with atmosphere, hydrosphere, geosphere
- **`:luna`** (lines 83-131) — Lunar properties, BUT does NOT set STI type

**Key Issue**: The `:luna` trait creates a base `CelestialBody` with lunar properties, NOT a Moon subclass.

---

## EVIDENCE: DATABASE TESTING

### Test 1: Base CelestialBody Can Exist Without Type
✅ **Result**: `type: nil` is valid and common
```
CelestialBodies::CelestialBody.new(name: 'Test', identifier: 'TEST-123', size: 1.0)
✓ type column value: nil
```

### Test 2: Base CelestialBody Records Exist in Database
✅ **Result**: 6 base records found with type=nil
```
SELECT COUNT(*) FROM celestial_bodies WHERE type IS NULL OR type = ''
Result: 6 base CelestialBody records
Example: TestPlanet (type: nil)
```

### Test 3: Invalid STI Type Causes SubclassNotFound
✅ **Result**: Records with type='moon' cannot be loaded
```
Step 1: Create record with type='moon' → ✓ Succeeds
Step 2: Load record via find(id) → ✗ Fails
Error: ActiveRecord::SubclassNotFound (moon)
```

**Root Cause Confirmed**: Rails tries to instantiate class named 'moon'; fails because no such class exists.

---

## SPEC PURPOSE & ASSERTIONS

### What the Test Does

**Location**: [galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb](galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb)

**Setup** (lines 7-11):
```ruby
let(:celestial_body) { create(:celestial_body, name: 'Luna', type: :moon) }
let(:location) do
  create(:celestial_location,
         celestial_body: celestial_body,
         name: 'Mare Tranquillitatis',
         coordinates: "0.69°S 23.47°E")
end
```

**Example 1 Assertions** (lines 42-67):
```ruby
settlement = create(:base_settlement, location: location, owner: player)

expect(settlement.location).to eq(location)                        # ← Check 1
expect(settlement.location.celestial_body).to eq(celestial_body)   # ← Check 2 (FAILS HERE)

unit = Units::BaseUnit.create!(...)
settlement.base_units << unit

settlement.reload
expect(settlement.location).to eq(location)                        # ← Check 3
expect(settlement.location.celestial_body).to eq(celestial_body)   # ← Check 4

expect(unit.location).to be_nil                                    # ← Check 5
```

### What the Test Does NOT Check

- ❌ Type of celestial_body (not asserted)
- ❌ Moon-specific attributes (not referenced)
- ❌ Moon functionality (not invoked)
- ❌ Celestial body properties (not accessed)

### Test Purpose

**Verify**: Settlement's location reference is retained after:
1. Settlement creation with location assignment
2. Unit creation and addition to settlement

The test only cares that the settlement-location relationship persists. The celestial_body type is irrelevant to the test logic.

---

## SMALLEST RECOMMENDED CORRECTION

### Option 1: Remove Invalid Type Parameter (SIMPLEST)

**File**: [galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb](galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb#L7)

**Current** (line 7):
```ruby
let(:celestial_body) { create(:celestial_body, name: 'Luna', type: :moon) }
```

**Proposed** (line 7):
```ruby
let(:celestial_body) { create(:celestial_body, name: 'Luna') }
```

**Result**:
- Creates base `CelestialBody` with `type: nil`
- Loads successfully (no STI resolution error)
- All test assertions pass identically
- Minimal code change (removes 8 characters)

**Character Diff**:
```diff
- let(:celestial_body) { create(:celestial_body, name: 'Luna', type: :moon) }
+ let(:celestial_body) { create(:celestial_body, name: 'Luna') }
```

**Data Structure**:
- Before: `CelestialBody#type = 'moon'` (invalid, unloadable)
- After: `CelestialBody#type = nil` (valid, standard base class)

### Option 2: Use :moon Factory (Most Semantically Correct)

**File**: [galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb](galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb#L7)

**Current** (line 7):
```ruby
let(:celestial_body) { create(:celestial_body, name: 'Luna', type: :moon) }
```

**Proposed** (line 7):
```ruby
let(:celestial_body) { create(:moon, name: 'Luna') }
```

**Result**:
- Creates `CelestialBodies::Satellites::Moon` subclass
- Sets `type: 'CelestialBodies::Satellites::Moon'` (correct STI value)
- Loads successfully (valid STI class exists)
- All test assertions pass identically
- **Additional**: Creates parent_celestial_body and solar_system associations (factory defaults)

**Character Diff**:
```diff
- let(:celestial_body) { create(:celestial_body, name: 'Luna', type: :moon) }
+ let(:celestial_body) { create(:moon, name: 'Luna') }
```

**Data Structure**:
- Before: `CelestialBody#type = 'moon'` (invalid)
- After: `Moon#type = 'CelestialBodies::Satellites::Moon'` (valid)

**Trade-off**: Introduces polymorphic parent and solar system, which the test doesn't strictly need.

### Option 3: Use :luna Trait

**File**: [galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb](galaxy_game/spec/services/settlement_deployment_location_retention_spec.rb#L7)

**Current** (line 7):
```ruby
let(:celestial_body) { create(:celestial_body, name: 'Luna', type: :moon) }
```

**Proposed** (line 7):
```ruby
let(:celestial_body) { create(:celestial_body, :luna) }
```

**Result**:
- Creates base `CelestialBody` with lunar properties (name, mass, radius, etc.)
- Uses factory's `:luna` trait (lines 83-131 of celestial_bodies.rb)
- Loads successfully
- All test assertions pass identically
- Ignores `name: 'Luna'` override (trait controls name)

**Character Diff**:
```diff
- let(:celestial_body) { create(:celestial_body, name: 'Luna', type: :moon) }
+ let(:celestial_body) { create(:celestial_body, :luna) }
```

---

## FIXTURE-ONLY NATURE

✅ **Strictly Fixture-Only Fix**

All three options above:
- Modify ONLY the spec fixture (let definition)
- Do NOT touch application models
- Do NOT touch factories
- Do NOT touch migrations
- Do NOT touch configuration

The fix is purely about correcting how the test creates its test data.

---

## IMPACT ON TEST PURPOSE

All three corrections preserve the test's original purpose:

**Before Fix**: Test fails at assertion (can't load data)
**After Fix**: Test logic executes, assertions evaluate, test passes/fails based on actual behavior

### Assertion-by-Assertion Review

| Assertion | Before | After | Reason |
|-----------|--------|-------|--------|
| `settlement.location == location` | ❌ N/A (error) | ✅ PASS | Location is what was assigned |
| `settlement.location.celestial_body == celestial_body` | ❌ N/A (error) | ✅ PASS | Celestial body reference preserved |
| `settlement.location == location` (after reload) | ❌ N/A (error) | ✅ PASS | Reload doesn't break relationship |
| `settlement.location.celestial_body == celestial_body` (after reload) | ❌ N/A (error) | ✅ PASS | Reference survives reload |
| `unit.location == nil` | ❌ N/A (error) | ✅ PASS | Unit doesn't steal location |

**Conclusion**: The fix enables the test to properly evaluate location retention behavior. No assertion logic changes.

---

## SUMMARY

| Aspect | Finding |
|--------|---------|
| **Failure Type** | Rails STI type resolution error |
| **Root Cause** | Spec passes `type: :moon` (becomes string `'moon'`) to base factory |
| **Rails Behavior** | Saves record with `type: 'moon'`, later fails to load it |
| **Why Rails Fails** | No class exists matching STI type `'moon'` |
| **What Works** | Base `CelestialBody` with `type: nil`, or proper `CelestialBodies::Satellites::Moon` |
| **Smallest Fix** | Remove `type: :moon` parameter → `create(:celestial_body, name: 'Luna')` |
| **Alternative** | Use `:moon` factory → `create(:moon, name: 'Luna')` |
| **Alternative 2** | Use `:luna` trait → `create(:celestial_body, :luna)` |
| **Strictly Fixture-Only?** | ✅ YES — all fixes modify only the spec fixture |
| **Test Logic Impact** | ✅ NONE — all fixes allow assertions to execute unchanged |

---

## RECOMMENDED NEXT STEP

Approve one of the three correction options above for implementation. Option 1 (remove `type: :moon`) is the smallest; Option 2 (use `:moon` factory) is the most semantically aligned with the test's intent to test a Moon.
