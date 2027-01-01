# HLT Prototype Backend Readiness

**Status:** Draft task package — planning only; not approved for backlog promotion or dispatch  
**Purpose:** Correct and verify the existing backend paths that the HLT Prototype demonstrator depends on before attempting another integrated mission test.

This package is deliberately limited to existing backend behavior. It does not authorize a broader satellite redesign, a new robot architecture, a full communications network, or changes to local JSON/blueprint data. The actual local data and mission-profile files must be inspected before any data edits are proposed.

## Why this package exists
**Supersedes:** the September 14 legacy satellite implementation task `2026-09-14-HIGH-FEATURE-GCC-MINING-SATELLITE-FITTING-DRIVEN-OUTPUT-GAMELOOP-INTEGRATION.md` and the September 16 scheduler-containment planning task `2026-09-16-HIGH-PLANNING-GCC-MINING-SCHEDULER-CONTAINMENT-AND-ISSUANCE-FLOW.md` for current HLT Prototype implementation planning. That task targeted the older generic/crypto-mining satellite and proposed a satellite-only game-loop change. Owner-confirmed intent distinguishes the experimental HLT Prototype vehicle from the reusable small GCC-mining/communications Mk1 satellite platform; the HLT mission's actual satellite payload/variant must be established from its current manifest rather than inferred from the vehicle name or an old task. Preserve the Mk1 fit-driven output principle through [Small Satellite Platforms](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/small_satellite_platforms.md); do not carry over old craft IDs, fixed-rate assumptions, or implementation approach.


A read-only audit of the current remote application code found integration defects and unverified behavior in the satellite mining and robot deployment paths. The existing Luna Rake validation checks declarations and modeled outputs; it does not prove that the HLT Prototype can complete a persisted, operational mission.

The audit findings below are leads for targeted verification and correction. Where a behavior is described as a risk or not yet verified, the implementation task must prove it before changing code.

## Work packages

### A. GCC mining operation and satellite scheduling

**Known code paths:** `CryptocurrencyMining`, `BaseSatellite#process_tick`, `MineGccJob`, and `SatelliteMiningSchedulerJob`.

**Game-loop liveness must be resolved before choosing a mining trigger.** `GameSimulationJob#perform` constructs the top-level `Game` constant and calls `advance_by_days`. Both `app/models/game.rb` and `app/services/game_service.rb` currently define a top-level `class Game`. The service-file implementation includes `process_free_crafts` and calls `craft.process_tick`; the model-file implementation follows a different path. The active Game Time wiki already flags this class/autoload ambiguity. Verify which implementation Rails actually loads and the full production caller chain before concluding that satellite ticks are live or disconnected. Do not infer liveness from either file in isolation.

**Do not activate the broken scheduled path as an isolated fix.** `SatelliteMiningSchedulerJob` passes a satellite ID and options to `MineGccJob`, while the current job's `perform(colony)` calls `colony.mine_gcc`; making that receiver work would create another issuance route before trigger, recipient, and idempotency policy are settled. The scheduler self-reschedules after it runs, but that does not prove an initial enqueue/registration exists. Check its actual registration/activation. First compare safe containment options (disable recurrence/initial registration, explicit gate, or queue-level containment) as read-only analysis; do not implement a containment change or repair the job receiver in this package without owner approval.

Preserve the established fit-driven mining rule: installed compatible computer units supply mining capacity, and modules/rigs affect performance only through supported effects. Do not treat a static craft-level base rate as the sole production source, change issuance economics, or retune the Mk1 fit in this backend-correction work. The implementation audit must trace the actual unit/rig calculation separately from the execution-trigger and accounting defects below.

Investigate and correct only the existing mining path needed for the prototype:

- Reconcile the scheduler's job arguments with the job's actual `perform` interface.
- Verify that scheduled work cannot queue duplicates; the current `mining_job_queued?` implementation appears not to detect an existing job.
- Establish one authoritative mining trigger for the demonstrator and ensure tick, scheduler, and mission paths cannot perform the same work twice.
- Trace the complete GCC credit path and prove whether one mining operation credits the owner-approved recipient account exactly once, after the recipient policy is settled. The current combination of mining-concern and tick-level deposits is a duplicate-credit risk that requires a test. Trace whether `account` and the owner account resolve to the same persisted account or different accounts; do not assume the recipient policy is already settled.
- Trace energy consumption across `process_tick`, `CryptocurrencyMining`, `EnergyManagement`, and `BatteryManagement`. Establish which battery/energy state is authoritative and prove that mining neither double-draws nor bypasses the intended power limit.
- Reconcile, but do not automatically unify, `BaseCraft#recalculate_stats` and `CryptocurrencyMining#mine_gcc`: the former stores `current_mining_rate_gcc_per_hour` from a craft base rate plus fitted bonuses, while the latter independently calculates from `MiningUnitAdapter`. The adapter currently has a `45.0` fallback when mining-rate metadata is absent. Inventory actual consumers and compare behavior; do not remove the stored field, choose a canonical formula, or change the fallback until the owner resolves the open capacity contract.
- Record the `0.18` direct-boost conversion's units and actual time basis. Do not treat it as a global game tick or infer a fixed number of mining operations per game day. **Owner clarification (2026-12-11):** use one 24-hour *game-time day* as the intended accounting window for reconciling mining output, battery charge/discharge, and robot activity. This is not one real-world hour or a wall-clock operating cycle. The simulation tick duration and game-time-to-real-time/processing relationship remain undecided; do not hard-code either from this accounting convention. See `docs/wiki/NEEDS_REVIEW.md` for the cross-cutting future design question.
- The September 2026 proposal for LDC-only issuance authorization was held for Gemini/owner review. Do not add an authorization policy/guard in this backend task until the owner resolves that policy; report whether the selected mining path currently enforces any such authorization.
- Add focused regression tests for scheduling, idempotency, account settlement, power availability, and a successful/failed mining cycle.

Do not change mining economics or tune the satellite's hardware fit as part of this work unless the tests establish a necessary interface correction.

### B. Robot deployment and task execution

**Known code paths:** `HeavyLander#deploy_units`, `Units::Robot#assign_task`, `Units::Robot#execute_current_task`, and `BaseTransport#recall_units!`.

- Reconcile the lander and transport callers with the robot's actual task-assignment interface.
- Define the smallest valid persisted task representation for the deployment action using the existing robot task model; do not create a parallel task queue or new robot framework.
- Ensure a robot deployed from a craft is attached to the intended settlement/location and receives a task the robot can actually execute.
- Resolve the return/recall caller mismatch only if it is part of the same required lifecycle or blocks safe prototype cleanup; otherwise record it as a separate follow-up.
- Add focused tests for inventory consumption, robot persistence/settlement attachment, task assignment, execution result, and failure handling.

The demonstrator needs a working sample deployment and basic observable robot activity. It does not require a complete autonomous surface-robot system.

### C. Landing, settlement, and deployed-entity integration

- Trace the actual HLT Prototype/HeavyLander landing path from craft creation through landing/location persistence.
- Verify how the settlement is created or selected and how deployed robots/equipment become associated with it.
- Reconcile the separate `SettlementDeploymentService` and `HeavyLander#deploy_units` paths. Reuse the authoritative path where possible; do not create a third deployment mechanism.
- Add a focused integration test proving that a landed craft, settlement, and deployed sample entities retain consistent persisted locations and associations.
- Identify which existing creation/build/inventory services the eventual Rake demonstrator can safely reuse.
- Before treating craft fit/assembly as ready, reconcile the supporting draft [UnitModuleAssembly inventory-seeding and storage-fixture diagnosis](../../validation-support/2026-12-06-MEDIUM-TEST-FIX-UNIT-MODULE-ASSEMBLY-INVENTORY-SETUP.md). It investigates eight recurring RSpec failures and a likely invalid inventory fixture; it does not yet establish a production assembly defect.

This work must inspect the actual local prototype blueprint/operational data and mission profile before assuming their names, contents, or current state. JSON files may be gitignored and therefore absent from remote GitHub review.

### E. V2 task-library lineage, mission tuning, and Rake examples

Preserve the intended two-layer design:

- `missions/tasks_v2` is the reusable, world-agnostic V2 task library, built from the original mission work. Its operations are shared game capabilities: they are intended to be available to **players and the AI Manager**, across different worlds and missions. This is not a Luna-specific collection and not a Manager-only private command set.
- A task definition describes an operation, its inputs, requirements/preconditions, and effects; it must not hard-code who initiated it. Player-initiated execution and AI Manager-selected/assigned execution should use the same supported task semantics and authoritative application effects. The caller/actor supplies the authority and context: a player chooses and initiates available work, while the AI Manager independently chooses, prioritizes, assigns, and schedules work for the organization/settlement it manages. Do not make the task library itself the strategic decision-maker.
- `missions_v2/tasks` is the slower rollout and tuning of task definitions alongside adjusted mission profiles. It represents evolving mission-facing definitions/configuration and examples, not a replacement generic library or an unrelated competing task system. Reconcile its exact role against the current files and loaders; do not assume it changes the actor-neutral intent of the shared library.
- Mission profiles select, configure, and organize reusable operations for a particular scenario. World-specific assumptions belong in mission/profile configuration or clearly scoped adapters, not silently inside supposedly reusable library operations. Profiles must not turn shared task definitions into world-bound operations.

The Rake tasks are part of the architecture documentation as well as the validation harness. Their descriptions and output should explain this relationship and demonstrate it using the current task/profile examples that are actually built in the repository. Show the path from reusable task definition to mission-specific tuning/profile to engine execution and observable effect. The execution contract must remain available to both player-initiated and AI Manager-initiated work; demonstrate or trace each caller path where supported, and identify whether both reach the same task semantics and persisted effects. Identify which examples are executable today, which are partial or illustrative, and which remain unconnected. Do not invent examples or claim a definition is executable merely because a file exists. Keep the Rake documentation concise and link to the active wiki for durable design detail.

Audit both directories as related generations/layers, not as duplicates:

- Inventory the relevant reusable definitions in `missions/tasks_v2` and determine their contracts, supported inputs, world assumptions, and intended consumers.
- Inventory the current built examples in `missions_v2/tasks` reachable from adjusted mission profiles. Compare them with the reusable definitions and classify intentional tuning, configuration, extensions, omissions, drift, and accidental duplication.
- Confirm whether the execution engine and loaders support the intended separation. Do not blindly merge the directories, redirect constants, or migrate files based on directory age alone.
- Verify that mission-specific examples preserve the generic library's reusable behavior and do not fork common operations without a demonstrated reason.

### F. `TaskExecutionEngineV2` integration and real effect dispatch

The mission-data audit must explicitly follow the execution engine, not stop at the Rake loader. The relevant service is `AIManager::TaskExecutionEngineV2` in `app/services/ai_manager/task_execution_engine_v2.rb`, with related planning/analysis and Rake entry points.

Verify the full path from selected mission/profile and task references through `plan_tasks`, task-library loading, phase/task resolution, action/effect dispatch, and persisted game-state changes. In particular:

- Confirm the exact engine entry point used by the chosen Rake task and whether it invokes `TaskExecutionEngineV2` or merely performs separate hard-coded checks.
- Reconcile `TASKS_V2_PATH`, `MISSIONS_V2_TASKS_PATH`, `MISSIONS_PATH`, profile/phase/manifest paths, and any legacy compatibility paths. Do not blindly redirect constants: establish the intended ownership and role of the broad draft task library versus checked-in Luna/mission test fixtures.
- Determine whether `plan_tasks` actually resolves task references from the V2 profile/manifest or only records inline phase metadata. Verify `load_phase_tasks` and other helpers against the actual intended V2 files.
- Trace each effect/action name in the selected mission tasks to a real supported handler. Identify missing, placeholder, logging-only, silently skipped, or false-success handlers. The current wiki review specifically flags placeholder behavior in construction, resource transfer, manufacturing, and unit-state checks; reconfirm against current code and the subset required by this demonstrator.
- Verify that handler success means the requested state change or validation really happened. Missing settlements, unsupported actions, unavailable equipment, insufficient inputs, failed transfers, and other unmet preconditions must produce explicit failure/blocked outcomes rather than success.
- Test task sequencing, prerequisite handling, failure propagation, idempotency/retry behavior, and persistence using the smallest mission scenario that exercises the selected task definitions.
- Keep unrelated bootstrap/economy capabilities out of the HLT Prototype unless its selected tasks actually depend on them.

The deliverable is an execution traceability matrix: mission stage/task reference → source JSON → loader/planner → engine method/handler → required backend service → persisted effect → test assertion. Mark each link as verified, missing, placeholder, or not required for this demonstrator.

This is not a request to rewrite TaskExecutionEngineV2 wholesale. Fix only confirmed wiring or handler defects required by the selected mission path; record broader autonomous settlement-bootstrap gaps separately for later prioritization.

This is a first-class part of the readiness review, not an optional cleanup item. The demonstrator must be driven by correctly structured mission/task definitions that the existing Rake mission harness can load and execute through the application's real mission paths.

Inspect the actual local `missions_v2/tasks` tree and its related profiles, manifests, schemas, lookup/configuration data, and Rake task loaders. Do not assume that filenames, numbered folders, or a successful JSON parse mean a mission is runnable.

For each task definition relevant to the HLT Prototype demonstrator:

- Identify its intended role: mission-stage/task definition, AI Manager choice, reusable operation, profile/manifest input, or other supported type.
- Verify the filename, folder, metadata/version fields, required keys, references, and value types against the current loader/schema and established project conventions.
- Trace how the Rake task discovers, loads, resolves, and passes the definition into the mission execution path. Confirm the Rake task uses the intended current files rather than stale copies, hard-coded substitutes, or a different legacy task set.
- Verify referenced task IDs, prerequisites, dependencies, handlers, units, equipment, locations, and mission/profile identifiers resolve to real supported records or explicitly documented extension points.
- Check that task ordering and dependency declarations express the intended mission flow without treating folder numbering as a global execution sequence.
- Distinguish executable behavior from descriptive declarations, placeholders, stubs, and AI Manager candidate choices. A task file must not be considered executable merely because a Rake validation reports that its declaration exists.
- Run the narrowest safe validation available for parsing, schema/contract checks, reference resolution, and mission loading. Then verify through the controlled Rake scenario that each required stage is actually invoked and its expected persisted effects occur.
- Report malformed, orphaned, stale, duplicated, unreachable, unsupported, or misleading task definitions. Correct only confirmed defects in the approved task scope; otherwise record the precise follow-up needed.

The output should be a traceable mapping from each demonstrator mission stage to: source task/profile/manifest files, loader/handler entry points, required backend capability, Rake invocation, and observable pass/fail evidence. Include explicit gaps where no supported task/handler exists.

Do not bulk-review or rewrite every historical `missions_v2/tasks` file. Start with files reachable from the selected HLT Prototype mission profile and its Rake entry point, then inspect additional definitions only when a real dependency leads to them. Preserve unrelated work and local-only data.

### D. Communications — conditional, minimal scope

The satellite is intended to provide mining and communications support, but the remote audit has not established a working end-to-end relay/coverage path.

First determine what the demonstrator actually needs to observe or control the deployed equipment. If a minimal local link is a hard mission dependency, identify and implement only that smallest missing capability. If the mission can be validated without a functioning relay path, document the boundary and defer it.

Do not implement the full interstellar communications, routing, store-and-forward, or multi-hop relay architecture in this package.

## Integration and readiness gate

After the independent fixes and mission-data audit above, prepare a controlled integration test of the relevant persisted backend paths. The test must load the selected `missions_v2/tasks` definitions through the intended Rake entry point and prove:

1. A satellite mining operation can be scheduled/run once, consumes the intended energy once, and credits GCC once.
2. The HLT can land with a stable location/settlement relationship.
3. Sample robots can be deployed from the craft, persisted at the intended settlement/location, and perform the minimum supported activity.
4. Failures are surfaced as failures; no placeholder or logging-only path reports success.
5. Repeated test runs are isolated and do not accumulate duplicate jobs, credits, robots, inventory deductions, or stale mission state.

### Persisted-effect acceptance evidence

The gate is not satisfied by a printed success message, a task declaration, a handler returning `true`, a parsed JSON file, or a modeled/estimated output. Each stage must prove that a real persisted entity was created, deployed to the intended owner/location/settlement with the intended configuration, and then operated through a supported application path.

For every operation under test, capture enough evidence to make the result independently verifiable:

- persisted asset/entity IDs and entity type;
- owner, location, settlement, and installed configuration;
- selected task/profile reference and actual handler/operating-cycle entry point;
- starting state, account balance, inventory quantities, and relevant power/material levels;
- inputs actually consumed;
- output actually created and its authoritative destination (inventory/resource store/account/ledger);
- final persisted state and the assertions or records proving the delta;
- outcome: **PASS**, **BLOCKED**, or **FAIL**, with the reason.

For the satellite, prove the mining cycle actually ran, record the energy/battery delta, and show the resulting GCC credit in the owner-approved recipient account/ledger exactly once. Do not count a declared `currency_per_day` value as production evidence.

For robots, prove that the assigned task was accepted and executed and that the resulting persisted state changed as intended. If the selected robot operation is productive, verify the resulting resource/item in the correct inventory and verify input consumption. If the current supported operation is not productive, use its genuine observable effect (such as task completion, location/state transition, or scan result); do not fabricate an inventory item or claim production that the code does not implement.

Apply the same rule to landing and deployment: verify persisted craft location and settlement association, robot/equipment records, and inventory deductions rather than trusting a return value. A stage is **BLOCKED** if the required operation is not implemented or a prerequisite is absent; it is **FAIL** if it runs but yields an incorrect state or violates an invariant. Only a verified persisted effect earns **PASS**.

The full HLT Prototype mission Rake task remains in the parent [HLT Prototype Launch README](../README.md). This package establishes backend prerequisites; it does not replace the mission definition or integrated mission harness.

## Evidence and boundaries

- The audit was read-only against the remote GalaxyGame `main` branch. No application code, tests, wiki pages, local JSON, or mission data were changed.
- The local ignored JSON and any uncommitted local changes have not been inspected. Any task touching prototype data must begin with a local read-only inventory and preserve existing working-tree changes.
- The active wiki remains the design authority. In particular, use the [HLT Prototype Demonstration](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md), [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md), and relevant unit/transport/settlement wiki pages where applicable.
- Code and tests establish current behavior. Rake task descriptions and old task files are intent/evidence, not proof that a capability works.
- Keep implementation tasks thin and bounded. Link to wiki decisions rather than copying them into task files.
- Independent mining and robot work may proceed in parallel if repository review confirms no shared-file or state-model conflict. Landing/settlement integration and the final readiness test depend on the relevant interfaces being stable.
- Do not make phase numbers imply a global build sequence. This is a capability dependency package within the HLT Prototype workstream.

## Draft package contents and next authoring step

This README records the bounded package and evidence-backed work areas. It is **not itself an implementation dispatch task**.

Before creating individual dispatchable task files:
1. Inspect the local checkout read-only: working-tree status, ignored prototype JSON/data, HLT Prototype definitions, satellite fit, robot inventory/task data, the reachable `missions_v2/tasks` definitions, related profiles/manifests, and relevant Rake task loaders/entry points.
2. Build the traceability map described in section E and verify the selected task files are structurally valid, resolvable, and actually invoked by the intended Rake mission path.
3. Reconcile each backend finding above against current code, tests, local data, task definitions, and active wiki.
4. Split A and B into separate implementation tasks only where the remaining defect is confirmed and independently testable.
5. Create C as a bounded integration task after identifying the authoritative landing/deployment path.
6. Create a separate, bounded mission-data/Rake wiring task only if section E finds confirmed defects that cannot be handled as part of the integration harness; otherwise record the verified status and gaps in the parent task handoff.
7. Create a bounded TaskExecutionEngineV2 wiring/handler task only for confirmed defects on the selected demonstrator execution path. Keep broader placeholder-handler remediation separate.
8. Keep D conditional; create no communications implementation task unless a mission dependency is demonstrated.
9. Update the parent HLT Prototype README with the resulting task links and actual dependency order.

No task in this package is approved for promotion, dispatch, commit, or application-code modification.

### D. Satellite chassis and variant lookup contract

The small GCC-mining/communications Mk1 platform is distinct from the oversized original generic satellite, which remains the Mk2 direction. The 2027-01-01 source recheck confirms `BaseSatellite#default_blueprint_id` still returns `generic_satellite`, but mass and ports first read selected operational-data fields before falling back to that default; base construction cost looks up the default directly. `BaseCraft#blueprint_ports` is a separate path that reads `operational_data['blueprint_ports']` or assumes `default_port`. `CraftFactory` validates `blueprint_id` but does not use the returned blueprint to assign a chassis; it chooses/merges operational craft data separately. The current `hlt_prototype_bootstrap.rake` is a placeholder scaffold and does not call `CraftFactory`; the legacy `gcc_mining_sat.rake` is not the current HLT build path. Do not assume the manifest's chassis reference controls a created craft.

The focused read-only research draft [Satellite chassis and variant lookup contract](2026-12-31-MEDIUM-RESEARCH-SATELLITE-CHASSIS-VARIANT-LOOKUP-CONTRACT.md) was refreshed on 2027-01-01 against GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`. It still needs the owner-local HLT manifest/blueprints/variant files, full callers, and legacy compatibility reconciled. It is separate from the mining scheduler and integrated mission work. Do not rename IDs, add aliases, or change chassis selection until the owner/data and code contracts are reconciled.
