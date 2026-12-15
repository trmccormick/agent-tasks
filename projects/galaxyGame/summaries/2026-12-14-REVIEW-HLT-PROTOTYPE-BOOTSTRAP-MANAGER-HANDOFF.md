# HLT Prototype — bootstrap → AI Manager handoff architecture review

**Date:** 2026-12-14  
**Status:** READ-ONLY REVIEW — not implementation authorization  
**Primary code baseline:** `upgrade/rails-8.2` @ `6f7491cf219480e29929e2002969b5e24d791f3c` (WIP; Rails ~8.1.x line)  
**Planning authority:** `projects/galaxyGame/tasks/drafts/03-hlt-prototype-launch/bootstrap-and-manager-handoff/`  
**Related:** `2026-12-13-HLT-PROTOTYPE-MISSION-V2-BOOTSTRAP-CAPABILITY-REVIEW.md` (API/blocker matrix still useful; V2-before-Manager ordering is **not** owner-approved)

**Not run:** Rake, specs, live deploy, JSON edits.

---

## 1. Owner-required sequence (do not silently change)

1. Tracked HLT Prototype at **Cape Canaveral** (not spawn-on-Luna).
2. Manifest load; simplified but logged flight legs.
3. GCC/comms satellite released as a **separate orbital craft**.
4. Land on Luna; **named** Luna settlement initialized.
5. Cargo available in **settlement inventory** with deploy metadata (`unit_type`).
6. **AI Manager takes operational responsibility** for equipment deployment and robot operations.
7. Bootstrap Rake is finite: establish + verify handoff, then **exit**. It is not the permanent operating brain.

**Correction vs earlier bootstrap proposal:** “V2 deploys everything, then Manager smoke-ticks” is **not** the accepted sequence unless the owner explicitly allows a minimal Rake seed-deploy exception.

---

## 2. Code findings (VERIFIED on upgrade/rails-8.2)

### 2.1 AIManager::Manager

**Path:** `galaxy_game/app/services/ai_manager/manager.rb`

| API | Behavior |
|-----|----------|
| `initialize(target_entity:, system_orchestrator: nil)` | Settlement (or lavatube-like) is the managed entity |
| `advance_time` | Optional system orchestrate → service orchestrate → economic metrics → pending missions/requests → `StrategySelector#evaluate_next_action` → execute |
| Production `Manager.new` callers | Not established as a continuous production runtime path in this review |

**Critical:** `Manager` does **not** call `TaskExecutionEngineV2#deploy_unit` or surface equipment deployment.

### 2.2 StrategySelector

**Path:** `galaxy_game/app/services/ai_manager/strategy_selector.rb`

- Action types observed: resource acquisition, system scouting, settlement expansion, infrastructure building, cost reduction.
- **Only** `:resource_acquisition` routes through V2 via `execute_via_task_engine` → `TaskExecutionEngineV2.execute_resource_task` (import/pricing path).
- No action type selects inventory → surface `deploy_unit` tasks.

### 2.3 TaskExecutionEngineV2

**Path:** `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`

| API | Behavior |
|-----|----------|
| `initialize(target_body, manifest_or_path = {})` | Body + Hash or path under missions — **not** mission-id-only |
| `settle` / plan / execute | Capability/phase planning; explicit task lists safer for demonstrator honesty |
| Settlement load | Finds existing or **creates temporary** base + location (demo footgun) |
| `deploy_unit_from_effect` | Inventory lookup: `metadata ->> 'unit_type'`; consumes item; creates **`Units::BaseUnit`** |
| Unknown effects | Logged as skip and return **true** (false-success risk) |

**Robot note:** This deploy path does not create `Units::Robot`; STI/handler correctness remains a separate known issue.

### 2.4 Manager ↔ V2 relationship

| Path | Exists? |
|------|---------|
| Manager → StrategySelector → resource import via V2 | Yes (limited) |
| Manager → V2 `deploy_unit` / connect / bus register | **No** |
| Rake/script → V2 deploy | Possible if called correctly |
| Production runtime continuous Manager ticks after Rake exit | **Not verified** |

**Conclusion:** Manager and V2 are largely **parallel**. Owner wants Manager-led deploy; code does not implement that bridge yet.

---

## 3. Responsibility split (current vs intended)

| Responsibility | Today | Intended for Prototype |
|----------------|-------|------------------------|
| Cape craft + flight spine + sat release | Missing / Rake composition | Finite Rake + existing craft/sat patterns |
| Named Luna settlement + inventory seed | Explicit create / V2 temp create | Explicit named settlement; correct `unit_type` seed |
| Equipment deploy from inventory | V2 if invoked | **Manager-directed** (bridge missing) |
| Robot work execution | Incomplete / BaseUnit path | Manager-directed; real persisted effect |
| Ongoing decisions after handoff | Manager callable API | Normal application runtime owns ticks |
| Permanent operating brain | Must not be Rake | Manager + runtime |

---

## 4. Capability matrix

| Capability | Status |
|------------|--------|
| Cape seed pattern | EXISTS |
| Craft transit status spine (Cape → transit → orbit → land) | WEAK / BUILD |
| Sat release as separate orbital craft | PARTIAL (compose; no single release service required if Rake composes honestly) |
| Inventory seed with `unit_type` | REQUIRED; `hardware_type` will fail deploy lookup |
| V2 constructor (body, manifest) | EXISTS |
| V2 deploy consumes inventory | EXISTS |
| V2 creates Robot STI | MISSING on this path |
| Manager selects deploy tasks | MISSING |
| Manager → robot task handlers | MISSING / unverified |
| Production tick owner after Rake | MISSING |
| Unknown V2 effect false success | EXISTS (risk) |

---

## 5. Recommended minimal architecture

```text
Finite Rake
  Cape preconditions → create HLT at Cape → simplified flight log
  → sat release as separate craft → land → named Luna settlement
  → seed settlement inventory (unit_type) → set handoff flag
  → EXIT
  (Do not deploy full surface package in Rake unless owner grants exception)

Minimum Manager-side work (narrow HLT exception; do not unpark full AI strategy/teaching)
  Bridge: action or service that selects deploy from inventory
       → V2 deploy_unit / connect (or dedicated DeployService)
  Optional: one robot assign → handler → persisted effect
  Runtime outside Rake: construct Manager(settlement) and advance_time