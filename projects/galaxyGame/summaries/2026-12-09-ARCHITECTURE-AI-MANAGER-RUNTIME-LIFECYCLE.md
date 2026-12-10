# Architecture: AI Manager Runtime Lifecycle Investigation

**Date**: 2026-12-09
**Investigator**: Implementation Agent (Qwen3)
**Task**: `projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md`

---

## 1. Repository Identity

### agent-tasks repository
- **Root**: `/Users/tam0013/Documents/git/agent-tasks`
- **Branch**: (current branch recorded at task move)
- **Task file state**: Moved from `projects/galaxyGame/tasks/backlog/current/` -> `projects/galaxyGame/tasks/active/` via `git mv`

### GalaxyGame application repository
- **Root**: `/Users/tam0013/Documents/git/galaxyGame`
- **Branch**: `main`
- **HEAD commit**: `e340824f30c9dff365481288a89724c03773d18e`
- **Worktree state**: One modified file (`galaxy_game/spec/services/star_sim/procedural_generator_output_contract_spec.rb`) -- no untracked files

### Step 0 Evidence
- Source was tracked (modified): `M projects/galaxyGame/tasks/backlog/current/01-manager-runtime-entrypoint-review.md`
- `git ls-files --error-unmatch` returned exit code 0 (confirmed tracked)
- `git mv` succeeded; source absent, destination exists
- Destination tracked: `git ls-files --error-unmatch` returned exit code 0
- `find projects/galaxyGame/tasks -name "01-manager-runtime-entrypoint-review.md"` returned exactly one result: `projects/galaxyGame/tasks/active/01-manager-runtime-entrypoint-review.md`
- YAML status changed from `backlog` to `active`; `resume: false`

---

## 2. Wiki Pages and Project Guidance Read

| Document | Status | Revision/Commit |
|----------|--------|-----------------|
| `rules/GUARDRAILS.md` (agent-tasks) | Read in full | Current HEAD |
| `projects/galaxyGame/README.md` (agent-tasks) | Read in full | Current HEAD |
| `projects/galaxyGame/SESSION_GUIDANCE.md` (agent-tasks) | Read in full | Current HEAD |
| `projects/galaxyGame/status.md` (agent-tasks) | Read in full | Last updated 2026-12-09 |
| `projects/galaxyGame/tasks/drafts/ai-manager/README.md` (agent-tasks) | Read in full | Current HEAD |
| `docs/wiki/services/ai_manager.md` (galaxyGame) | Read in full | Current HEAD at e340824 |
| `docs/wiki/engineering/game_time_and_simulation_loop.md` (galaxyGame) | Read in full | Last updated 2026-11-09, status: DIRECTION |
| `docs/wiki/ui/03_admin_and_ai_manager.md` (galaxyGame) | Read in full | Last updated 2026-11-28 |

---

## 3. Search Commands and Inspected Directories

### Bounded search scope

**Directories searched (production application code only):**
- `galaxy_game/app/services/ai_manager/` -- all 74 Ruby files
- `galaxy_game/app/services/` (non-ai_manager) -- for any cross-service references to AI Manager classes
- `galaxy_game/app/jobs/` -- all job files
- `galaxy_game/app/models/` -- for any model-level construction or calls
- `galaxy_game/app/controllers/admin/` -- for Admin simulation controls
- `galaxy_game/config/initializers/` -- for boot-time wiring
- `galaxy_game/lib/` -- for any library-level construction

**Directories/categories OUTSIDE the boundary:**
- `galaxy_game/spec/` -- searched only to classify test vs. production hits (not evidence of production behavior)
- `galaxy_game/scripts/` -- searched to classify manual/test scripts (not production)
- `galaxy_game/db/` -- schema/migrations (not relevant to runtime entry points)
- Deployment configuration outside the tracked checkout (sidekiq-cron.yml, systemd timers, external schedulers)
- Uncommitted work on other branches

### Construction site searches (bounded evidence)

```bash
# 1. Instance construction of AIManager::Manager in app/
grep -rn 'AIManager::Manager.new' galaxy_game/app/ 2>/dev/null
# Result: 0 matches. Zero instance constructions in production application code.

# 2. Instance construction across entire repo (for completeness)
grep -rn 'AIManager::Manager.new' galaxy_game/ 2>/dev/null
# Result: 7 matches -- all in spec files or documentation:
#   spec/services/ai_manager/manager_integration_spec.rb:214
#   spec/services/ai_manager/manager_system_orchestrator_integration_spec.rb:30,36,42,58
#   docs/wiki/services/ai_manager.md:911 (wiki text quoting code)
#   docs/architecture/ai_manager/INTEGRATION_ASSESSMENT_REPORT.md:78 (doc quoting code)

# 3. Any alternative construction pattern for Manager in app/
grep -rn 'Manager\.new\|Manager\.allocate' galaxy_game/app/ 2>/dev/null | grep -i 'ai_manager\|aimanager'
# Result: 2 matches -- both are DIFFERENT classes (ProductionManager, SettlementManager), not AIManager::Manager:
#   manager.rb:197 -- production_manager = AIManager::ProductionManager.new(settlement)
#   system_orchestrator.rb:58 -- manager = SettlementManager.new(settlement, @shared_context)

# 4. SystemOrchestrator construction in app/
grep -rn 'SystemOrchestrator\.new\|SystemOrchestrator\.allocate' galaxy_game/app/ 2>/dev/null
# Result: 0 matches. Zero constructions in production application code.

# 5. ServiceOrchestrator construction in app/
grep -rn 'ServiceOrchestrator\.new' galaxy_game/app/ 2>/dev/null
# Result: 1 match -- manager.rb:169 (constructed inside Manager#initialize_service_coordination)
# Since Manager is never constructed in production, this is a dead chain.

# 6. ServiceCoordinator construction in app/
grep -rn 'ServiceCoordinator\.new' galaxy_game/app/ 2>/dev/null
# Result: 3 matches:
#   manager.rb:163 -- @service_coordinator = ServiceCoordinator.new(@shared_context) (inside Manager, dead chain)
#   settlement_manager.rb:10 -- StrategySelector.new(shared_context, ServiceCoordinator.new(shared_context)) (inside SettlementManager, also dead since SystemOrchestrator never constructs SettlementManagers in production)
#   task_execution_engine_v2.rb:296 -- coordinator = AIManager::ServiceCoordinator.new(@shared_context) (inside TaskExecutionEngineV2, see section 7 below)

# 7. Class method calls on AIManager::Manager in app/
grep -rn 'AIManager::Manager\.' galaxy_game/app/ 2>/dev/null
# Result: 2 matches -- both are class method calls to fulfill_material_request:
#   material_request_service.rb:298 -- AIManager::Manager.fulfill_material_request(request)
#   manufacturing/material_request.rb:298 -- AIManager::Manager.fulfill_material_request(request)
# These are production callers (see section 7 for details).
```

### advance_time caller searches (bounded evidence)

```bash
# 1. All advance_time references in app/
grep -rn 'advance_time' galaxy_game/app/ 2>/dev/null
# Result: 2 matches:
#   galaxy_game/app/services/ai_manager/manager.rb:29 -- def advance_time (METHOD DEFINITION only)
#   galaxy_game/app/models/game.rb:25 -- def advance_time (Game model, DIFFERENT class)
# Neither is a call to AIManager::Manager#advance_time.

# 2. All advance_time references in spec/ (for classification)
grep -rn 'advance_time' galaxy_game/spec/ 2>/dev/null | wc -l
# Result: ~34 matches -- all test calls to Manager#advance_time or Game#advance_time

# 3. Admin controller search for advance_time
grep -rn 'advance_time' galaxy_game/app/controllers/ 2>/dev/null
# Result: 0 matches -- no Admin controller invokes any advance_time method.

# Bounded negative statement:
# No wrapper, callback, concern, or indirect path to AIManager::Manager#advance_time
# was found in app/services/, app/models/, app/controllers/, or config/initializers/.
# The only Manager instance construction sites are in spec files and test scripts.
```

### Sidekiq job enqueue searches (bounded evidence)

```bash
# 1. GameSimulationJob enqueue sources
grep -rn 'GameSimulationJob\.perform' galaxy_game/ 2>/dev/null
# Result: 3 matches:
#   config/initializers/game_background.rb:5 -- GameSimulationJob.perform_in(10.seconds)
#     (production initializer, runs after Rails boot, excluded in test/Rails::Console)
#   app/jobs/game_simulation_job.rb:40 -- GameSimulationJob.perform_in(1.minute)
#     (self-scheduling within perform -- recursive scheduling loop)
#   spec/integration/game_loop_integration_spec.rb:182 -- test

# 2. LocationOperationsCoordinatorJob enqueue sources
grep -rn 'LocationOperationsCoordinatorJob\.perform' galaxy_game/ 2>/dev/null
# Result: 0 matches anywhere in the repository (including specs).
# Bounded negative: No file in the tracked checkout triggers this job.
# May be triggered by external scheduler not in repo (sidekiq-cron config, systemd timer, manual console).

# 3. LocationOperationsJob enqueue sources
grep -rn 'LocationOperationsJob\.perform' galaxy_game/ 2>/dev/null
# Result: Only internal reference -- location_operations_coordinator_job.rb:11
#   LocationOperationsJob.perform_async(location_id) (called by the coordinator job itself)
# Since the coordinator job has no initial enqueue source, this is a dead chain.

# 4. SafetyNetLogisticsJob enqueue sources
grep -rn 'SafetyNetLogisticsJob\.perform' galaxy_game/ 2>/dev/null
# Result: 1 production match:
#   app/services/star_sim/expansion_manager_service.rb:131 -- SafetyNetLogisticsJob.set(wait: 7.days).perform_later(@primary_settlement.id)
# This is a LIVE production caller (see section 7 for details).

# 5. Initializer search for any AI Manager wiring
cat galaxy_game/config/initializers/zzz_ai_manager.rb
# Result: require Rails.root.join('app/services/ai_manager.rb')
# Only loads the service file; does not construct Manager, inject SystemOrchestrator, or schedule jobs.

# 6. Initializer search for game simulation wiring
cat galaxy_game/config/initializers/game_background.rb
# Result: Rails.application.config.after_initialize do
#   GameSimulationJob.perform_in(10.seconds)
# end
# Schedules GameSimulationJob 10 seconds after Rails boot (excluded in test/Rails::Console).
```

### Admin controller inspection

```bash
cat galaxy_game/app/controllers/admin/dashboard_controller.rb
# Result: Read-only dashboard. Methods: build_system_stats, build_galaxy_stats,
# build_ai_status, build_economic_indicators, build_network_stats, build_recent_activity,
# build_ai_activity_feed, build_celestial_bodies.
# No simulation control actions (no start/pause/resume/advance_time/time-skip endpoints).
```

### Game model inspection

```bash
cat galaxy_game/app/models/game.rb
# Result: Game#advance_time calls process_settlements -> unit.consume_resources.
# Game#advance_by_days calls process_settlements -> process_units -> process_planets.
# Neither invokes AIManager::Manager or any AI Manager class.
```

---

## 4. Lifecycle Diagram

```
+-----------------------------------------------------------------------------+
| Rails Boot                                                                  |
|   config/initializers/game_background.rb                                   |
|     -> GameSimulationJob.perform_in(10.seconds)                             |
+----------------------------+----------------------------------------------+
                             |
                             v
+-----------------------------------------------------------------------------+
| GameSimulationJob (Sidekiq, queue: simulation)                              |
|   - Checks GameState.running                                               |
|   - Calculates elapsed real time -> days_to_simulate                       |
|   - game = Game.new(game_state:)                                           |
|   - game.advance_by_days(days_to_simulate)                                 |
|   - self.class.perform_in(1.minute)                                        |
+----------------------------+----------------------------------------------+
                             |
                             v
+-----------------------------------------------------------------------------+
| Game#advance_by_days (app/models/game.rb:42)                                |
|   - @elapsed_time += days                                                   |
|   - process_settlements(days)                                               |
|     -> Settlement::BaseSettlement.all.each { unit.consume_... }             |
|   - process_units(days)                                                     |
|   - process_planets(days)                                                   |
+-----------------------------------------------------------------------------+

NOTE: AIManager::Manager is NOT in this chain.
```

### Separate Sidekiq path (no enqueue source found)

```
LocationOperationsCoordinatorJob (queue: coordination)
  -> LocationOperationsJob.perform_async(location_id) per location
  -> InterLocationLogisticsJob.perform_async
  -> GlobalResourceMarketJob.perform_async
  -> self.class.perform_in(1.hour)

NOTE: No file in the repository enqueues this job. The perform_in at the end
is dead code unless an external scheduler (e.g., sidekiq-cron gem config,
systemd timer, or manual console command) triggers the first enqueue.
```

---

## 5. Call-Site / Entry-Point Table

| Class / Method | Production Caller | Admin/Pre-player Caller | Test/Manual/Rake Caller | Evidence |
|----------------|-------------------|------------------------|------------------------|----------|
| `AIManager::Manager.new` (instance) | **NONE** -- 0 matches in app/ | None | `spec/services/ai_manager/manager_integration_spec.rb:214`, `spec/services/ai_manager/manager_system_orchestrator_integration_spec.rb:30,36,42,58`, `scripts/test_ai_manager_mvp.rb:72` | grep confirmed 0 app/ matches; 7 total across repo (all spec/doc) |
| `Manager#advance_time` (instance method) | **NONE** -- 0 callers in app/ | None | Same spec files as above (~34 call sites total) | grep confirmed only definition at manager.rb:29 and Game#advance_time at game.rb:25 |
| `AIManager::Manager.fulfill_material_request` (class method) | **YES** -- 2 callers in app/ | None | None found | material_request_service.rb:298, manufacturing/material_request.rb:298 |
| `ServiceOrchestrator.new` | Constructed inside Manager#initialize_service_coordination (manager.rb:169), but Manager never constructed in production | -- | spec/services/ai_manager/service_orchestrator_spec.rb:8 | manager.rb line 169; dead chain |
| `SystemOrchestrator.new` | **NONE** -- 0 matches in app/ | None | manager_system_orchestrator_integration_spec.rb:11, scripts/test_ai_manager_mvp.rb:72 | grep confirmed 0 app/ matches |
| `ServiceCoordinator.new` | Constructed inside Manager (manager.rb:163), SettlementManager (settlement_manager.rb:10), TaskExecutionEngineV2 (task_execution_engine_v2.rb:296) -- all dead chains since Manager never constructed in production | -- | spec files | 3 app/ matches; see section 7 for TaskExecutionEngineV2 live path |
| `GameSimulationJob.perform` | `game_background.rb:5` (initializer), `game_simulation_job.rb:40` (self-schedule) | None | spec/integration/game_loop_integration_spec.rb:182 | game_background.rb initializer |
| `Game#advance_time` | `GameSimulationJob` (via Game.new + advance_by_days) | None | spec/models/game_spec.rb:72,84,91,93 | game_simulation_job.rb line 26 |
| `LocationOperationsCoordinatorJob.perform` | **NONE** -- no enqueue path in repo | -- | None found | grep returned 0 matches |
| `SafetyNetLogisticsJob.perform` | `expansion_manager_service.rb:131` (production caller) | None | None found | expansion_manager_service.rb line 131 |

---

## 6. Verified Production Paths

### Path A: GameSimulationJob -> Game -> Settlement resource consumption (ACTIVE)

1. **Boot**: `config/initializers/game_background.rb` schedules `GameSimulationJob.perform_in(10.seconds)` after Rails boot.
2. **Tick**: `GameSimulationJob#perform` runs every 1 minute (self-schedules), checks `GameState.running`, calculates elapsed real time -> game days.
3. **Advance**: Creates `Game.new(game_state:)` and calls `game.advance_by_days(days_to_simulate)`.
4. **Settlement processing**: `Game#process_settlements` iterates all `Settlement::BaseSettlement` instances, calls `unit.consume_resources(time_skipped)` on each base unit, and processes jobs per settlement.
5. **Result**: Resource consumption and job processing occur; AI Manager strategic decision-making does NOT participate.

### Path B: Admin Dashboard (READ-ONLY)

- `Admin::DashboardController#index` displays AI Manager status (`manager_status: 'online'`, bootstrap capability, learned patterns count, active simulations via Sidekiq).
- **No simulation control actions exist** in the current controller -- no start/pause/resume/advance_time/time-skip endpoints.

### Path C: SafetyNet Logistics (ACTIVE but conditional)

1. `ExpansionManagerService#schedule_safety_net_contract` calls `SafetyNetLogisticsJob.set(wait: 7.days).perform_later(@primary_settlement.id)`.
2. Job checks for unfilled buy orders at the settlement and creates AstroLift logistics contracts if needed.
3. This is a production path but is triggered by expansion events, not by the game tick loop.

### Path D: Class Method Entry -- fulfill_material_request (ACTIVE but narrow)

1. `MaterialRequestService.escalate_unfulfilled_requests` iterates pending critical/urgent material requests.
2. Calls `AIManager::Manager.fulfill_material_request(request)` (class method).
3. The class method delegates to `Manufacturing::MaterialRequestSystem.trigger_resource_gathering()` -- it does NOT construct a Manager instance or call `advance_time`.
4. Same path exists in `Manufacturing::MaterialRequest.escalate_unfulfilled_requests`.

---

## 7. Ownership Map (Evidence-Backed)

### 1. Per-settlement strategic evaluation

| Aspect | Detail |
|--------|--------|
| **Intended owner** | `AIManager::Manager` + `StrategySelector` |
| **Current code owner** | `AIManager::Manager#advance_time` -> `@strategy_selector.evaluate_next_action(@target_entity)` (manager.rb:29-70) |
| **Construction in production** | **NONE** -- zero `AIManager::Manager.new` calls in app/ |
| **Class method entry** | `AIManager::Manager.fulfill_material_request` is a class method (manager.rb:264) called from production code via material request escalation paths. This is the only production entry into the Manager class, but it does not invoke strategic evaluation or advance_time. |
| **Status** | **UNVERIFIED -- no production caller for instance lifecycle**. Class fully implemented; never instantiated outside specs and test scripts. |

### 2. Recurring simulation-time checks and condition/event evaluation

| Aspect | Detail |
|--------|--------|
| **Intended owner** | Coordinated simulation runner (per game_time_and_simulation_loop.md DIRECTION) |
| **Current code owner** | `GameSimulationJob` -> `Game#advance_by_days` -> `process_settlements` (resource consumption only, no strategic evaluation) |
| **Evidence** | game_background.rb:5 (initializer), game_simulation_job.rb:26-40 (self-scheduling loop) |
| **Status** | **PARTIALLY IMPLEMENTED**. Recurring job exists and runs; processes resource consumption but does not invoke AI Manager strategic decision-making. |

### 3. Asynchronous substantive work

| Aspect | Detail |
|--------|--------|
| **Intended owner** | Sidekiq jobs (`LocationOperationsCoordinatorJob`, `LocationOperationsJob`, `SafetyNetLogisticsJob`) |
| **Current code owner** | Job classes defined with `include Sidekiq::Job`. `SafetyNetLogisticsJob` has a live production caller (expansion_manager_service.rb:131). `LocationOperationsCoordinatorJob` has no initial enqueue source. |
| **Evidence** | safety_net_logistics_job.rb exists and is called; location_operations_coordinator_job.rb has 0 enqueue sources in repo |
| **Status** | **PARTIALLY VERIFIED**. SafetyNet path is live but conditional (triggered by expansion events, not game tick). LocationOperationsCoordinatorJob class exists but no initial trigger found. |

### 4. Inter-settlement/system-wide coordination

| Aspect | Detail |
|--------|--------|
| **Intended owner** | `AIManager::SystemOrchestrator` |
| **Current code owner** | `SystemOrchestrator#orchestrate_system` (registers settlements, coordinates via SettlementManagers) |
| **Construction in production** | **NONE** -- zero `SystemOrchestrator.new` calls in app/ |
| **SettlementManager construction** | SystemOrchestrator constructs SettlementManagers internally (system_orchestrator.rb:58), but since SystemOrchestrator is never constructed in production, this chain is dead. |
| **Status** | **UNVERIFIED -- no production caller**. Class fully implemented; only constructed in specs and test scripts. |

### 5. Job completion, failure, and partial-result reconciliation into authoritative state

| Aspect | Detail |
|--------|--------|
| **Intended owner** | Unspecified (wiki notes this as OPEN) |
| **Current code owner** | `ServiceCoordinator#advance_mission` updates `@shared_context` active missions; `SharedContext` tracks mission state transitions. `TaskExecutionEngineV2` constructs its own ServiceCoordinator (task_execution_engine_v2.rb:296). |
| **Evidence** | service_coordinator.rb has advance_mission, fulfill_resource_request, queue_mission methods. task_execution_engine_v2.rb:271-296 delegates to ServiceCoordinator for import logistics. |
| **Status** | **UNVERIFIED**. Service classes exist but depend on Manager construction which has no production path. TaskExecutionEngineV2's self-constructed ServiceCoordinator is a separate, uncoordinated instance (not shared with any Manager). |

---

## 8. SystemOrchestrator vs ServiceOrchestrator vs ServiceCoordinator Distinction

| Class | Purpose | Construction in Production |
|-------|---------|---------------------------|
| `SystemOrchestrator` | Inter-settlement coordination: priority arbitration, resource allocation across settlements, logistics scheduling | **NONE** -- only constructed in specs/test scripts. Never instantiated in app/ code. |
| `ServiceOrchestrator` | Per-settlement service state tracking (active/idle), coordinated operations, priority adjustment | Constructed inside Manager#initialize_service_coordination (manager.rb:169), but Manager never constructed in production. Dead chain. |
| `ServiceCoordinator` | Mission lifecycle, resource acquisition, scouting per settlement | Constructed inside Manager (manager.rb:163), SettlementManager (settlement_manager.rb:10), and TaskExecutionEngineV2 (task_execution_engine_v2.rb:296). All dead chains since Manager never constructed in production. TaskExecutionEngineV2's instance is uncoordinated with any Manager. |

---

## 9. Findings vs Wiki -- Agreement and Conflicts

### Agreements with wiki

- Wiki states `Manager#advance_time` is the intended per-tick entry point -> **Confirmed as implemented code** (manager.rb:29).
- Wiki states Sidekiq jobs form a separate execution path -> **Confirmed**: `LocationOperationsCoordinatorJob`, `LocationOperationsJob`, `SafetyNetLogisticsJob` exist.
- Wiki states default Manager initializer does not inject SystemOrchestrator -> **Confirmed**: `initialize(target_entity:, system_orchestrator: nil)` accepts it as optional.
- Wiki states `ServiceOrchestrator` handles service state tracking -> **Confirmed** in code (service_orchestrator.rb).
- Wiki states `SystemOrchestrator` manages settlement network coordination -> **Confirmed** in code (system_orchestrator.rb).

### Conflicts / Gaps requiring owner review

| # | Conflict | Details | NEEDS_REVIEW? |
|---|----------|---------|---------------|
| 1 | **Wiki implies Manager is the runtime governor; no production construction exists** | The wiki records `AIManager::Manager` as Galaxy Game's "automated economy-and-logistics governor" (section 1). However, zero production callers for `AIManager::Manager.new` exist in the application codebase. The class is fully implemented but never instantiated outside specs and test scripts. The only production entry into the Manager class is the class method `fulfill_material_request`, which delegates to Manufacturing and does not invoke strategic evaluation or advance_time. | **YES** -- strong candidate. Code/wiki conflict: wiki describes Manager as governor; code has no instance construction. |
| 2 | **Wiki describes coordinated simulation advancement; Game#advance_by_days does not invoke AI Manager** | The game_time_and_simulation_loop.md DIRECTION page describes a "coordinated simulation runner" that processes intervals for participating systems including AI Manager. Current `GameSimulationJob` -> `Game#advance_by_days` processes resource consumption only, with no AI Manager participation. The tick path has no hidden hook that reaches AI Manager code -- confirmed by exhaustive grep of app/ for any cross-reference between Game/Simulation and AIManager classes. | **YES** -- strong candidate. Code/wiki conflict: wiki describes coordinated processing including AI Manager; code does not connect them. |
| 3 | **LocationOperationsCoordinatorJob has no enqueue source** | The wiki identifies this as a Sidekiq job path for delegated operations. The job class exists and self-schedules via `perform_in(1.hour)`, but no file in the repository triggers the initial enqueue. This is an unresolved bootstrap gap: either an external scheduler (sidekiq-cron, systemd timer, manual console) triggers it, or the code is incomplete/dead. The wiki does not explicitly claim automatic start, so this is a gap between implementation and deployment rather than a pure code/wiki conflict. | **YES** -- but classified as unresolved bootstrap gap rather than code/wiki conflict. Requires investigation of deployment configuration outside tracked source. |

---

## 10. Unresolved Questions

| Question | Status | Reason |
|----------|--------|--------|
| Is there an external scheduler (sidekiq-cron config, systemd timer, Docker health check) that triggers `LocationOperationsCoordinatorJob`? | **UNRESOLVED** | Not found in repo; may be in deployment config outside tracked source. |
| Does the Admin UI have simulation controls not yet committed to this branch? | **UNRESOLVED** | Current `Admin::DashboardController` has no simulation actions; may exist in a feature branch or uncommitted work. |
| Is the absence of `Manager.new` production caller intentional (future work) or an implementation gap? | **UNRESOLVED** | Requires owner decision. The wiki treats Manager as the governor but code does not instantiate it. |
| Does `GameSimulationJob` running every minute produce meaningful simulation progress? | **UNRESOLVED** | `days_to_simulate = (elapsed_seconds / game_state.seconds_per_game_day).to_i` -- at 60-second intervals, days_to_simulate is likely 0 unless seconds_per_game_day is very small. Requires runtime verification. |
| What is the authoritative path for pre-player time advancement via Admin UI? | **UNRESOLVED** | Wiki describes this as an Admin capability; no implementation found in current controller. |

---

## 11. Follow-Up Recommendations (List Only -- No Task Files Created)

1. Verify whether `LocationOperationsCoordinatorJob` initial enqueue exists in deployment configuration (sidekiq-cron.yml, docker-compose environment, or external process).
2. Determine whether the absence of `AIManager::Manager.new` in production is intentional (future work) or an implementation gap requiring a wiring initializer.
3. Assess whether `GameSimulationJob`'s 1-minute interval produces meaningful `days_to_simulate` values given the current `seconds_per_game_day` setting.
4. Confirm whether Admin simulation controls (start/pause/resume/advance_time/time-skip) are implemented in an uncommitted branch or remain future work.
5. Establish the authoritative coordinated simulation path that integrates AI Manager strategic evaluation with the recurring GameSimulationJob tick.
6. Owner decision: Should `SystemOrchestrator` be injected into Manager at construction time, or should it be resolved via a service locator/inversion mechanism?

---

## 12. Review Gate Status

**STOPPED -- awaiting reviewer assessment.**

Implementation and verification are complete. Evidence recorded in this report. Requesting reviewer assessment per task review gate requirements.

- No source files were edited.
- No application code, configuration, or wiki files were modified.
- This report is saved locally; not committed without explicit human authorization.
