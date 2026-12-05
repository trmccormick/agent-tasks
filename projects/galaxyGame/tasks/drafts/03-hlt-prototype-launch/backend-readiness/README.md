# HLT Prototype Backend Readiness

**Status:** Draft task package — planning only; not approved for backlog promotion or dispatch  
**Purpose:** Correct and verify the existing backend paths that the HLT Prototype demonstrator depends on before attempting another integrated mission test.

This package is deliberately limited to existing backend behavior. It does not authorize a broader satellite redesign, a new robot architecture, a full communications network, or changes to local JSON/blueprint data. The actual local data and mission-profile files must be inspected before any data edits are proposed.

## Why this package exists

A read-only audit of the current remote application code found integration defects and unverified behavior in the satellite mining and robot deployment paths. The existing Luna Rake validation checks declarations and modeled outputs; it does not prove that the HLT Prototype can complete a persisted, operational mission.

The audit findings below are leads for targeted verification and correction. Where a behavior is described as a risk or not yet verified, the implementation task must prove it before changing code.

## Work packages

### A. GCC mining operation and satellite scheduling

**Known code paths:** `CryptocurrencyMining`, `BaseSatellite#process_tick`, `MineGccJob`, and `SatelliteMiningSchedulerJob`.

Investigate and correct only the existing mining path needed for the prototype:

- Reconcile the scheduler's job arguments with the job's actual `perform` interface.
- Verify that scheduled work cannot queue duplicates; the current `mining_job_queued?` implementation appears not to detect an existing job.
- Establish one authoritative mining trigger for the demonstrator and ensure tick, scheduler, and mission paths cannot perform the same work twice.
- Trace the complete GCC credit path and prove whether one mining operation credits the intended owner account exactly once. The current combination of mining-concern and tick-level deposits is a duplicate-credit risk that requires a test.
- Trace energy consumption across `process_tick`, `CryptocurrencyMining`, `EnergyManagement`, and `BatteryManagement`. Establish which battery/energy state is authoritative and prove that mining neither double-draws nor bypasses the intended power limit.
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

This work must inspect the actual local prototype blueprint/operational data and mission profile before assuming their names, contents, or current state. JSON files may be gitignored and therefore absent from remote GitHub review.

### D. Communications — conditional, minimal scope

The satellite is intended to provide mining and communications support, but the remote audit has not established a working end-to-end relay/coverage path.

First determine what the demonstrator actually needs to observe or control the deployed equipment. If a minimal local link is a hard mission dependency, identify and implement only that smallest missing capability. If the mission can be validated without a functioning relay path, document the boundary and defer it.

Do not implement the full interstellar communications, routing, store-and-forward, or multi-hop relay architecture in this package.

## Integration and readiness gate

After the independent fixes above, prepare a controlled integration test of the relevant persisted backend paths. The test should prove:

1. A satellite mining operation can be scheduled/run once, consumes the intended energy once, and credits GCC once.
2. The HLT can land with a stable location/settlement relationship.
3. Sample robots can be deployed from the craft, persisted at the intended settlement/location, and perform the minimum supported activity.
4. Failures are surfaced as failures; no placeholder or logging-only path reports success.
5. Repeated test runs are isolated and do not accumulate duplicate jobs, credits, robots, inventory deductions, or stale mission state.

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
1. Inspect the local checkout read-only: working-tree status, ignored prototype JSON/data, HLT Prototype definitions, satellite fit, robot inventory/task data, mission profiles, and relevant Rake tasks.
2. Reconcile each finding above against current code, tests, local data, and active wiki.
3. Split A and B into separate implementation tasks only where the remaining defect is confirmed and independently testable.
4. Create C as a bounded integration task after identifying the authoritative landing/deployment path.
5. Keep D conditional; create no communications implementation task unless a mission dependency is demonstrated.
6. Update the parent HLT Prototype README with the resulting task links and actual dependency order.

No task in this package is approved for promotion, dispatch, commit, or application-code modification.
