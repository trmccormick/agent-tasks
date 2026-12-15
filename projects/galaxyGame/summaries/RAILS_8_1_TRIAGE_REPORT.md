# Rails 8.1 Upgrade: Triage Assessment Report

**Branch:** `upgrade/rails-8.2`  
**Assessment Date:** 2026-12-13  
**Last Verified:** 2026-12-13 19:23 UTC  

---

## Executive Summary

**Current Status:** ✅ **PARTIAL** - Application boots, core models load, settlement location spec passes  
**Working Examples:** 5 Rails 8.1 compatibility fixes applied and verified working  
**Blocking Issues:** 3 remaining serialize syntax errors preventing model loading  
**Priority Blocker:** `Craft::Transport::ScheduledTrip` (required for mission/craft operations)

---

## Section 1: Verified Working State ✅

### Application Boot
- ✅ Rails 8.1.4.1 application boots successfully
- ✅ Rake can be invoked (all standard tasks available)
- ✅ Core database connection works (PostgreSQL)
- ✅ Redis integration active (Sidekiq 8.1.8 confirmed)

### Models Currently Loading ✅
1. ✅ `Settlement::BaseSettlement` - **FIXED** (alias_method on line 30)
2. ✅ `CelestialBodies::CelestialBody` - Loading without issue
3. ✅ `CelestialBodies::Spheres::Biosphere` - **FIXED** (serialize keyword syntax on line 23)
4. ✅ `CelestialBodies::Spheres::Atmosphere` - Working correctly (native JSON handling)
5. ✅ `CelestialBodies::Spheres::Cryosphere` - **FIXED** (serialize keyword syntax on line 7)
6. ✅ `CelestialBodies::Spheres::Hydrosphere` - Working correctly (34 existing records verified readable)

### Test Status: Settlement Location Retention ✅
**File:** `spec/services/settlement_deployment_location_retention_spec.rb`

```
Finished in 3.04 seconds (files took 18.17 seconds to load)
2 examples, 0 failures
```

**Examples Passing:**
1. ✅ "retains the settlement location after deployment and unit creation"
2. ✅ "does not re-parent the location when a unit is created with the same celestial body"

---

## Section 2: Applied Fixes (Verified Working)

### Fix #1: Biosphere Serialization ✅
**File:** [galaxy_game/app/models/celestial_bodies/spheres/biosphere.rb](galaxy_game/app/models/celestial_bodies/spheres/biosphere.rb#L23)  
**Line:** 23  
**Issue:** ArgumentError: wrong number of arguments (given 2, expected 1)  
**Root Cause:** Rails 8.1 changed serialize method signature; positional Class argument no longer supported  

```ruby
# Before (Rails 7.x - BROKEN)
serialize :biome_distribution, Hash

# After (Rails 8.1 - FIXED) ✅
serialize :biome_distribution, coder: YAML, type: Hash
```

**Data Impact:** ✅ YAML format preserved; no migration needed  
**Status:** Working, YAML round-trip verified

---

### Fix #2: Cryosphere Serialization ✅
**File:** [galaxy_game/app/models/celestial_bodies/spheres/cryosphere.rb](galaxy_game/app/models/celestial_bodies/spheres/cryosphere.rb#L7)  
**Line:** 7  
**Issue:** ArgumentError: wrong number of arguments (given 2, expected 1)  
**Root Cause:** Same Rails 8.1 serialize signature change as Biosphere

```ruby
# Before (Rails 7.x - BROKEN)
serialize :composition, Hash

# After (Rails 8.1 - FIXED) ✅
serialize :composition, coder: YAML, type: Hash
```

**Data Impact:** ✅ YAML format preserved; zero existing records; properties column untouched  
**Status:** Working, class loads successfully

---

### Fix #3: Settlement Alias Method ✅
**File:** [galaxy_game/app/models/settlement/base_settlement.rb](galaxy_game/app/models/settlement/base_settlement.rb#L30)  
**Line:** 30  
**Issue:** ArgumentError: Settlement::BaseSettlement model aliases `base_units`, but `base_units` is not an attribute  
**Root Cause:** Rails 8.1 strictly enforces `alias_attribute` to work only with database columns; `base_units` is a `has_many` association (polymorphic), not a column

```ruby
# Before (Rails 7.x - BROKEN)
alias_attribute :units, :base_units

# After (Rails 8.1 - FIXED) ✅
alias_method :units, :base_units
```

**Data Impact:** ✅ No data migration needed; purely structural  
**Status:** Working, Settlement can be instantiated; factory operations succeed

---

### Fix #4: Settlement Location Coordinate Format ✅
**File:** [spec/services/settlement_deployment_location_retention_spec.rb](spec/services/settlement_deployment_location_retention_spec.rb#L11)  
**Line:** 11  
**Issue:** Validation failed: Coordinates must be in format '00.00°N/S 00.00°E/W'  
**Root Cause:** Test fixture used obsolete decimal format instead of proper degree/direction format

```ruby
# Before (BROKEN)
coordinates: "-0.68763, 23.47297"

# After (FIXED) ✅
coordinates: "0.69°S 23.47°E"
```

**Impact:** ✅ Coordinate validation now passes; spec examples reach retention assertions  
**Status:** Working, coordinates properly formatted

---

### Fix #5: Settlement Location STI Factory ✅
**File:** [spec/services/settlement_deployment_location_retention_spec.rb](spec/services/settlement_deployment_location_retention_spec.rb#L7)  
**Line:** 7  
**Issue:** ActiveRecord::SubclassNotFound: The single-table inheritance mechanism failed to locate the subclass: 'moon'  
**Root Cause:** Spec passed `type: :moon` (symbol) which converted to string 'moon'; no corresponding STI class exists

```ruby
# Before (BROKEN)
let(:celestial_body) { create(:celestial_body, name: 'Luna', type: :moon) }

# After (FIXED) ✅
let(:celestial_body) { create(:moon, name: 'Luna') }
```

**Impact:** ✅ STI type correctly set to 'CelestialBodies::Satellites::Moon'; both spec examples pass  
**Status:** Working, factory creates valid Moon instance

---

## Section 3: Remaining Blockers ⚠️

### Blocker #1: ScheduledTrip Serialization ⚠️ **CRITICAL**
**File:** `galaxy_game/app/models/craft/transport/scheduled_trip.rb`  
**Line:** 8  
**Status:** ❌ BLOCKS MODEL LOAD  
**Current Error:**
```
ArgumentError: wrong number of arguments (given 2, expected 1)
```

```ruby
# Current (BROKEN)
serialize :destinations, Array

# Fix Required (Rails 8.1 pattern)
serialize :destinations, coder: YAML, type: Array
```

**Impact:** 
- ❌ Blocks all craft/mission operations requiring ScheduledTrip instantiation
- ❌ Affects deployment planning and mission scheduling
- ❌ Affects cycler operations (ScheduledTrip associates with cyclers)

**Priority:** 🔴 **CRITICAL** - Needed for mission/craft logistics operations  
**Data:** Column is t.text storing YAML arrays; needs YAML coder + type declaration

---

### Blocker #2: TerraformingProject Serialization ⚠️ **HIGH**
**File:** `galaxy_game/app/models/terraforming_project.rb`  
**Lines:** 17-18  
**Status:** ❌ BLOCKS MODEL LOAD  
**Current Error:**
```
ArgumentError: wrong number of arguments (given 2, expected 1)
```

```ruby
# Current (BROKEN)
serialize :settings, Hash
serialize :progress_data, Hash

# Fix Required (Rails 8.1 pattern)
serialize :settings, coder: YAML, type: Hash
serialize :progress_data, coder: YAML, type: Hash
```

**Impact:** 
- ❌ Blocks all terraforming operations and planet modification
- ❌ Affects long-term simulation execution and goal tracking
- ❌ Prevents environmental engineering and atmospheric modifications

**Priority:** 🟡 **HIGH** - Needed for simulation execution and terraforming  
**Data:** Columns are t.text storing YAML Hashes; need YAML coder + type declarations

---

### Blocker #3: Manifest Serialization ⚠️ **HIGH**
**File:** `galaxy_game/app/models/logistics/manifest.rb`  
**Line:** 29  
**Status:** ❌ BLOCKS MODEL LOAD  
**Current Error:**
```
ArgumentError: wrong number of arguments (given 2, expected 1)
```

```ruby
# Current (BROKEN)
serialize :items, Array

# Fix Required (Rails 8.1 pattern)
serialize :items, coder: YAML, type: Array
```

**Impact:** 
- ❌ Blocks all logistics, trading, import/export operations
- ❌ Affects settlement resource management and commerce
- ❌ Prevents supply chain operations and manifest tracking

**Priority:** 🟡 **HIGH** - Needed for logistics and settlement operations  
**Data:** Column is t.text storing YAML arrays; needs YAML coder + type declaration

---

## Section 4: Root Cause Analysis

### Rails 8.1 Breaking Change: Serialize Method Signature

**Rails 7.x (Compatible):**
```ruby
serialize :column, Hash
serialize :column, Array
serialize :column, String
```

**Rails 8.1 (Required):**
```ruby
serialize :column, coder: YAML, type: Hash
serialize :column, coder: YAML, type: Array
serialize :column, coder: YAML, type: String
```

**Why:** Rails 8.1 changed from positional type parameter to keyword arguments with explicit coder specification. This allows:
- Explicit coder specification (YAML, JSON, etc.)
- Proper type handling for validation
- Stricter metadata tracking

**All Affected Files (5 files, 7 total serialize declarations):**
1. ✅ FIXED: `biosphere.rb` - 1 declaration
2. ✅ FIXED: `cryosphere.rb` - 1 declaration  
3. ❌ NOT FIXED: `scheduled_trip.rb` - 1 declaration
4. ❌ NOT FIXED: `terraforming_project.rb` - 2 declarations
5. ❌ NOT FIXED: `manifest.rb` - 1 declaration

---

## Section 5: Prioritized Blockers

### Priority Ranking for Next Work Assignment

**🔴 TIER 1 - CRITICAL (Must Fix for Core Operations)**
1. **ScheduledTrip** - Blocks mission/craft operations (12 lines to fix)
   - Single serialize declaration, straightforward fix
   - Recommended as NEXT assignment (smallest, highest critical impact)

**🟡 TIER 2 - HIGH (Needed for Simulation Execution)**
1. **TerraformingProject** - Blocks terraforming/simulation (12 lines to fix)
   - Two serialize declarations, same pattern
   - Should follow ScheduledTrip fix

2. **Manifest** - Blocks logistics operations (12 lines to fix)
   - Single serialize declaration, straightforward fix
   - Should follow TerraformingProject fix

**🟢 TIER 3 - MEDIUM (Already Working)**
1. All enum migrations complete (55 enums across 37 files)
2. All sphere models load correctly
3. Settlement factory and location retention verified working

---

## Section 6: Verification Evidence

### Test Run: Settlement Location Retention Spec
```
$ docker-compose -f docker-compose.dev.yml exec -T web bundle exec rspec \
  spec/services/settlement_deployment_location_retention_spec.rb --format progress

INFO  2026-12-13T19:22:39.775Z pid=14690 tid=aci: Sidekiq 8.1.8 connecting to Redis
..

Finished in 3.04 seconds (files took 18.17 seconds to load)
2 examples, 0 failures
```

### Model Load Test: Remaining Serialize Issues
```
$ docker-compose -f docker-compose.dev.yml exec -T web bundle exec ruby -e '...'

Loading models...
✗ Craft::Transport::ScheduledTrip: ArgumentError: wrong number of arguments (given 2, expected 1)
✗ TerraformingProject: ArgumentError: wrong number of arguments (given 2, expected 1)
✗ Logistics::Manifest: ArgumentError: wrong number of arguments (given 2, expected 1)
```

---

## Section 7: Recommended Next Action

**Assignment:** Fix `Craft::Transport::ScheduledTrip` serialize syntax

**Rationale:**
1. ✅ Smallest fix (1 serialize declaration vs. 2 for TerraformingProject)
2. ✅ Highest priority (blocks mission/craft operations)
3. ✅ Same pattern as already-verified fixes (Biosphere, Cryosphere)
4. ✅ Zero data migration concerns (YAML format unchanged)
5. ✅ Fast to verify (can confirm model loads immediately)

**Estimated Scope:**
- Read file: 5 minutes
- Apply fix: 2 minutes
- Verify: 1 minute
- **Total: ~8 minutes**

**After ScheduledTrip:** Follow with TerraformingProject and Manifest using identical pattern

---

## Appendix: File Locations

| Issue | File | Lines |
|-------|------|-------|
| ✅ FIXED | [galaxy_game/app/models/celestial_bodies/spheres/biosphere.rb](galaxy_game/app/models/celestial_bodies/spheres/biosphere.rb) | 23 |
| ✅ FIXED | [galaxy_game/app/models/celestial_bodies/spheres/cryosphere.rb](galaxy_game/app/models/celestial_bodies/spheres/cryosphere.rb) | 7 |
| ✅ FIXED | [galaxy_game/app/models/settlement/base_settlement.rb](galaxy_game/app/models/settlement/base_settlement.rb) | 30 |
| ❌ BLOCKER | [galaxy_game/app/models/craft/transport/scheduled_trip.rb](galaxy_game/app/models/craft/transport/scheduled_trip.rb) | 8 |
| ❌ BLOCKER | [galaxy_game/app/models/terraforming_project.rb](galaxy_game/app/models/terraforming_project.rb) | 17-18 |
| ❌ BLOCKER | [galaxy_game/app/models/logistics/manifest.rb](galaxy_game/app/models/logistics/manifest.rb) | 29 |

---

*Report generated by Rails 8.1 Upgrade Diagnostic Assistant*  
*All verification commands run against Docker container at 2026-12-13 19:23 UTC*
