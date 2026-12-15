# HLT Prototype deployment and operations — synthesis of existing reviews

**Date:** 2026-12-12  
**Status:** Working synthesis of existing reviews plus narrow source verification; not an implementation authorization.  
**Scope:** Establish what is already known, what blocks a truthful HLT deployment Rake, and the dependency order for follow-up work.

## Executive conclusion

The HLT Prototype is the current priority. Its acceptance objective is a working remote Luna operation:

1. Deploy and operate the GCC mining/communications satellite in lunar orbit.
2. Deliver and land the HLT at the intended Luna surface site.
3. Establish the settlement and deploy the approved robots and support equipment as real active game entities.
4. Run the selected initial surface tasks.
5. Have the Earth-side AI Manager receive and consume base reports sent through the satellite path, make operational decisions, assign work, and observe the results.
6. Expose authoritative simulation state and events through the GalaxyGame API so galaxy-game-ui can render orbital, surface, and operational views.

The two-depot example and further general Mission V2 design are later acceptance work. Do not hold the HLT demonstrator behind a general mission-framework redesign.

The current HLT Rake cannot honestly prove this sequence. The known issues are not simply missing orchestration: several underlying asset lifecycle and runtime paths are incomplete or contradictory. We have already reviewed most of these areas through Claude's HLT handoff/NEEDS_REVIEW, Qwen's reconciliation report, earlier Rake/integration-test inspection, and the inventory/active-unit wiki. This synthesis consolidates that evidence; it is not a request to repeat those reviews.

## What has already been reviewed

- HLT mission intent, manifest boundaries, satellite role, and initial SMR-500/CAR-300 surface sequence.
- missions_v2:demonstrator, luna_mission:execute, and gcc_mining_sat Rake paths.
- Older integration tests for GCC satellite and precursor mission capabilities.
- Satellite deployment methods and current orbital-location representation.
- Inventory-to-active-unit lifecycle, HeavyLander#deploy_units, V2 deployment effect, and robot task API.
- Robot execution versus the active simulation/game-loop paths.
- Mission V2 profile/plan/phase/task layering and current engine loading/consumption gaps.
- Space Operations UI views, fixture data, and the future API adapter boundary.
- AI Manager operational decision/performance/teaching paths and the distinction between production callers and test/teaching paths.

See the current HLT wiki, projects/galaxyGame/NEEDS_REVIEW.md, the Claude 2026-12-12 handoff, Qwen's Mission V2 reconciliation report, and the existing deploy-path/robot-dispatch draft for the full prior evidence.

## Confirmed source-level blockers and limits

### 1. The named HLT demonstrator Rake is not an honest integrated execution path

Current source: galaxy_game/lib/tasks/missions_v2_demonstrator.rake.

- It initializes TaskExecutionEngineV2 with a mission ID string. The current engine initializer expects a target body (identifier or object) and optional manifest/path.
- It does not pass the profile/manifest/plan in the way its own comments imply.
- It creates the HLT directly and marks it deployed/docked at the settlement rather than exercising a launch, transfer, transit, arrival, or landing sequence.
- It creates installed units directly as Units::BaseUnit, rather than proving inventory-to-active-unit deployment.
- Cargo metadata is written as hardware_type; the V2 deploy effect looks for unit_type.
- When cargo is transferred to settlement inventory, the Rake copies name and amount but drops metadata.
- It attempts to call execute_next_task; the current V2 engine has no such method. The exception is rescued, after which the Rake still prints a completion message.

Therefore the printed completion is not evidence that mission tasks executed, that cargo was properly deployed, or that the HLT flew and landed.

### 2. The other Rakes are subsystem harnesses, not proof of the integrated HLT workflow

- gcc_mining_sat.rake creates/installs the satellite in an already-orbital scenario and treats the launch-provider payment as the launch transaction. This is a deliberate subsystem test shortcut; it does not demonstrate Earth-to-Luna transfer or physical orbital insertion.
- luna_mission.rake contains more extensive V2 manifest/phase setup, settlement creation, inventory seeding, and debug/preflight work. It is a separate Luna mission harness and should not be silently treated as the HLT Prototype Rake or as proof of the HLT launch/satellite sequence.
- Direct spawning and direct location assignment in these Rakes are not defects in isolation. They are test shortcuts while the full integrated pipeline is absent. They become insufficient only if presented as proof of the integrated demonstrator.

### 3. Launch, orbital insertion, satellite release, and HLT flight profile remain unresolved

- BaseSatellite#deploy validates a location label, sets current_location, deployed, and orbiting_celestial_body. It does not calculate or perform launch or orbital insertion.
- The current GCC Rake starts from an already-orbital context. It does not establish the satellite's path from Earth to lunar orbit.
- The HLT demonstrator Rake directly marks the craft deployed/docked at Luna. It does not represent flight.
- Claude's handoff identified an unresolved owner choice for the HLT flight profile: starting in lunar orbit versus starting in LEO/another transfer arrangement. The satellite's release/independent delivery relationship also remains open.
- Do not size tanks, change propulsion/blueprint data, or invent a carrier/release mechanism until these scenario choices are made.

### 4. Inventory-to-active-unit deployment has competing incomplete paths

Existing evidence identifies three paths that must not be casually unified:

- HeavyLander#deploy_units consumes craft inventory transactionally and creates Units::Robot, but its inventory lookup uses item name rather than the unit-type metadata/ID contract, and its call to assign_task(:deploy_from_craft, location:) does not match the Robot API. No working deploy_from_craft handler was found in the reviewed path.
- V2 deploy_unit_from_effect consumes settlement inventory and creates a Units::BaseUnit, but uses blueprint physical properties rather than the operational data from Lookup::UnitLookupService; lookup failure can fall back to a minimal unit. It does not establish a functioning Robot runtime class.
- Manufacturing::UnitDeployment has separate paths, including a previously identified risk that inventory may be removed before operational-data lookup succeeds.

The existing draft 2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md already captures the main issues and owner decisions. Its proposed V2 canonical path is a proposal, not an owner-approved decision.

### 5. Robot records do not yet prove robot operations run in the simulation

- Units::BaseUnit has STI disabled; records stored/reloaded through the BaseUnit association are not automatically dispatched as Units::Robot.
- Game#process_units calls BaseUnit#operate for all units. That method processes generic inputs/outputs; it does not call Robot#execute_current_task.
- Robot#execute_current_task supports only its basic move/scan task shape and is not shown to be called by the active loop.
- The repository has two top-level Game class definitions in model/service files with different advancement behavior. The active production caller/autoload path must be established before claiming which simulation loop ticks free crafts, units, and robot tasks.
- Battery host/charging/discharge behavior is not unified. Do not broaden the first robot task into a full battery architecture redesign, but the selected sample operation must have an honest power/battery precondition and observable effect.

### 6. Satellite operation and communications must be separated

The prototype satellite has two relevant purposes: GCC mining and communications relay. These are separate operational claims.

- First establish which simulation tick path actually processes deployed/free satellites and their fitted units, power, and mining.
- The game-loop class ambiguity noted above matters here.
- The communications/report loop is not proven merely by a satellite record or radio module. Need separate evidence for base report generation, queueing, transmission, Earth receipt, AI Manager consumption, command delivery, robot execution, and subsequent report.
- Preserve the project's distance-dependent light-speed and store-forward intent. Do not make Earth/Luna messaging instantaneous.
- The operational-loop readiness draft already covers this separate work package; do not duplicate it inside the deployment task.

### 7. Mission V2 and API/UI should follow the working source state

- Qwen's review found that the engine preserves arbitrary Hash keys but does not resolve/use origin, destination, supply sources, or mission-plan references as a complete runtime configuration contract. The engine reads inline phases from the manifest; Rake performs some profile/plan loading outside it.
- The task-library path discrepancy needs to be resolved only on the execution path selected for the HLT demonstrator. Do not bulk-migrate or redesign the two task directories.
- Do not add fields to precursor_mission_profile_v1.json; it is a transitional V1 artifact. The generic Mission V2 contract can be revisited after the demonstrator teaches us what configuration is actually needed.
- The GalaxyGame API should expose actual persisted state/events. The UI should not create simulation truth or infer orbital/surface positions from fixture data. API and live UI integration follows source-state/event validation, not the other way around.

## Dependency-ordered work sequence

### Step 0 — Owner scenario decisions (must precede flight/data changes)

Resolve only the choices that materially affect the scenario and physical fit:

1. Does the HLT demonstrator begin in lunar orbit, or is a separate Earth-to-Luna transfer/carrier leg represented?
2. How is the GCC satellite delivered to lunar orbit: a separate scenario launch/transfer, carried and released, or an explicitly seeded initial orbital condition?
3. What initial conditions may the Rake seed directly as scenario setup, versus which transitions must be exercised as actual application operations?

The Rake can remain a controlled simulation harness. These decisions do not require full high-fidelity orbital mechanics, but the initial and final states must be explicit and honest.

### Step 1 — Make the HLT deployment harness honest

Reuse missions_v2:demonstrator as the intended entry point only after reviewing its current purpose and correcting its execution contract.

Required capabilities:
- create/find the correct scenario bodies, launch location, and settlement in dependency order;
- load the selected prototype data/manifest without silently substituting missing data;
- instantiate craft and satellite using the real application creation/lookup path;
- represent the approved flight/deployment scenario and persist the expected locations;
- fail non-zero/blocked when required prerequisites or handlers are missing;
- verify entity IDs, ownership, location, settlement association, and state after each stage;
- do not print mission complete after rescued exceptions or unexecuted tasks.

Do not implement the Rake until Step 0 choices and Step 2/3 deployment contracts are clear.

### Step 2 — Choose and repair one canonical inventory-to-active-unit path

Owner decisions already recorded in the deploy-path draft:
- canonical deployment path;
- robot runtime class dispatch (STI versus another explicit dispatch approach);
- whether direct Robot creation in EscalationService is an approved exception.

Then implement only the selected path for the HLT package:
- consistent inventory item identity/metadata from cargo through settlement;
- transactional inventory consumption and rollback on lookup/create failure;
- correct lookup/operational data and robot/unit class;
- correct settlement/location association;
- no false-success fallback to minimal or generic units.

Reuse the existing draft; do not create a duplicate deploy-path task.

### Step 3 — Make one sample robot task genuinely execute

- Integrate robot task dispatch into the actual simulation loop selected by the app, not only a standalone method.
- Select a minimal supported operation (initially scan/survey is the likely candidate) that creates a persisted result and has an observable task status.
- Verify battery/power use only to the extent required by that task; record broader battery-contract issues separately.
- Ensure the task is assigned to the robot created by Step 2 and that a subsequent base state/report can observe its result.

### Step 4 — Prove satellite operation and location state

- Confirm active game-loop caller and deployed craft tick path.
- Verify the satellite's actual persisted orbit representation and the minimum operational state needed for GCC mining and communications.
- Keep GCC mining and comms as separate capability checks.
- Implement only the agreed scenario delivery/deployment transition. Do not add full orbital mechanics unless required by the chosen flight profile.

### Step 5 — Implement the report/AI Manager loop

Use the existing operational-loop draft after the base, robot task, and satellite prerequisites exist. Prove report creation, transmission, Earth receipt, AI Manager consumption, decision/assignment, command delivery, robot execution, and follow-up report as distinct events.

### Step 6 — API and UI integration

Use the existing Space Operations API/UI readiness draft after authoritative data sources are identified:
- current-state snapshots and event history;
- satellite orbital data with frame/epoch/units;
- settlement and asset surface positions;
- robot/task state;
- report/communications lifecycle;
- AI Manager decisions and assignments.

Then replace UI fixtures progressively through the existing adapter boundary. Render the orbital view, surface markers, and scrollers from live GalaxyGame data. Keep mock fixtures visibly distinct until replaced.

### Later — Mission V2 generalization and two-depot acceptance

Only after the HLT workflow works should the prototype experience inform optional origin, destination, and multi-source supply configuration for reusable missions. The two identical depots remain the later validation example: both use the same design and supply split (Luna bulk materials; Earth refined electronics, components, units, and equipment not yet supplied by Luna), with destination as the differing execution context.

## Existing draft inventory and consolidation

- 2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md: existing mission-level capability definition; use as historical design/review evidence, not another broad review request.
- 2026-12-12-MEDIUM-DEMONSTRATOR-DEPLOY-PATH-AND-ROBOT-DISPATCH.md: reuse for Step 2/3 after resolving owner decisions; update its proposal status before dispatch.
- 2026-12-12-HIGH-HLT-PROTOTYPE-PRE-RAKE-DEPLOYMENT-READINESS.md: should be a focused implementation-readiness synthesis/verification, not another broad source audit.
- 2026-12-12-HIGH-HLT-PROTOTYPE-OPERATIONAL-LOOP-READINESS.md: separate Step 5 review; no repeat of deployment audit.
- UI 2026-12-12-HIGH-SPACE-OPERATIONS-LIVE-API-AND-SPATIAL-DATA-READINESS.md: later Step 6 cross-repository review; source data readiness depends on earlier simulation work.

## What is not authorized or verified by this synthesis

- No Rake, tests, or runtime simulation were run.
- No application code or local/ignored JSON/blueprint data was changed or inspected in this synthesis.
- The exact HLT flight profile, satellite delivery/release relationship, canonical deployment path, robot dispatch/class strategy, and communications implementation remain open.
- This synthesis does not authorize implementation, agent dispatch, task promotion, or commit/push of application changes.

## Recommendation

Do not send Qwen another broad repository review yet. First present the Step 0 scenario decisions to the owner and reconcile the existing deployment draft around the chosen canonical path. Once those are settled, Qwen can independently review a small, bounded implementation task. Grok is better reserved for the later architecture/API/UI boundary review or a focused cross-cutting design challenge.
