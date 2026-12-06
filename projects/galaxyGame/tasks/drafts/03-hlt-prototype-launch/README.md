# HLT Prototype Launch

**Priority:** Next milestone after the parallel StarSim and JSON foundation work  
**Status:** Draft organization only; mission details and test entry point require review against current wiki and repository state

Collect the planning and implementation tasks needed to prepare and validate the HLT prototype launch.

The current mission concept is:
1. Deploy the crypto-mining/communications satellite.
2. Land and deploy sample hardware robots.
3. Evaluate construction of a landing pad as part of the first precursor mission.

## Mission-profile test

This milestone must be tied to a Rake task that runs a repeatable test of the complete mission profile and the systems it depends on. The test should exercise the mission as an integrated scenario—not merely test the satellite, landing, or robots independently—and report whether each required stage and its supporting systems behave as expected.

Review the existing Rake task and test conventions before choosing the task name or implementation location. Define the mission profile and its test data against the current wiki and code. Include the landing-pad step only if it is confirmed as part of the selected precursor profile. Keep the test safely within the project's simulation/test workflow; it must not trigger a live deployment or imply launch authorization.

The Rake task is a validation harness for the HLT mission profile. It should make failures and unmet prerequisites visible so the mission and supporting systems can be corrected before the prototype launch is considered ready. Its task description and output should also document the V2 task architecture: `missions/tasks_v2` is the world-agnostic, reusable task library; `missions_v2/tasks` is the gradual rollout and tuning of task definitions for adjusted mission profiles. The Rake examples should show how reusable operations are selected/configured by mission-specific profiles and then executed, rather than presenting the two directories as competing or interchangeable libraries. Keep the examples grounded in task/profile files that actually exist and are built; label any illustrative or incomplete example clearly.
The Rake task's description is the mission intent and validation target, not a pre-decided hardware specification. Inspect the existing Rake task, code, JSON templates, current data, and wiki before defining the prototype payload or vehicle. Use the integrated test to expose missing capabilities; do not infer that a capability or a particular hardware design already exists because the task names the desired outcome.

This is the experimental HLT Prototype, not the operational HLT Mk1 or the full Luna precursor run. The prototype scope, data-first preparation sequence, reuse preference, and separation from later HLT programs are defined in the [HLT Prototype Demonstration wiki page](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/hlt_prototype_demonstration.md). The operational HLT Mk1/Mk2/Mk3 roles are documented in the [Propulsion Classes & Heavy-Tug Economy page](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/propulsion_and_heavy_tug_economy.md). Use those pages as the design authority; verify mission-specific capabilities against current code and data before writing execution tasks.

## Data and simulation simplicity

Use the shared equipment, inventory, material, fit, and build conventions in [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) and [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/material_data_and_pricing.md). The prototype task must inspect and reuse those existing patterns rather than restating or redefining them. Mission-specific requirements and any genuine deviations must be justified by the current data, code, or prototype demonstration need.

## Integrated prototype Rake validation

The mission Rake task must do more than print a report or create mock representations. It should use the existing application creation/build/deployment path as far as it is currently usable and create real persisted game records for the HLT Prototype, satellite, robots, and other confirmed mission equipment. It must exercise the actual lookup, inventory, blueprint/variant, craft/unit creation, attachment/deployment, and relevant operating/game-loop paths rather than substituting a parallel prototype-only data model.

The Rake task may be a dedicated integration/mission harness outside the normal player game loop. That is acceptable: its purpose is to set up and run a controlled mission scenario. But the entities it creates and the state it records must be the same real game entities and state the running game would use, so deployed equipment can be inspected and tracked after the scenario. Record what was deployed, where it ended up, its installed configuration, and the result of each mission stage using the existing persistence/state conventions. Use test isolation and cleanup/reset conventions so repeated runs are safe; do not fake success when a real creation or deployment step fails.

### Required evidence for a productive mission run

Every required mission stage must be validated against real persisted game state, not just task declarations or console output. For each asset or unit, the harness must establish the full evidence chain:

1. **Asset exists:** identify the real persisted craft, unit, equipment, or other game entity created through the normal application path.
2. **Deployment is correct:** record its persisted owner, location, settlement association, and installed configuration as applicable.
3. **Operation actually runs:** invoke the supported operating cycle or task handler used by the application; a scheduled job or assigned task that never executes is not a successful stage.
4. **An observable effect occurs:** compare persisted state before and after execution. For productive operations, verify the actual output is recorded in the authoritative inventory, resource store, or account/ledger. Also verify relevant inputs such as power or materials are consumed once.
5. **The result is evidenced:** retain entity IDs and before/after values or records sufficient for a test assertion and a reviewer to verify the result.

A unit is not required to manufacture inventory if its demonstrated role is not productive. In that case, define and verify the smallest real effect its supported operation should produce (for example, a persisted task completion, location change, or scan result). Do not invent a production capability or synthetic inventory output to make the test pass. Where the mission expects production, however, a modeled yield or success message is insufficient: the produced item/resource/credit must appear in the correct persisted destination.

The harness must not report **PASS** solely because JSON parsed, a task/profile reference resolved, a message was printed, a handler returned `true`, or a modeled output was calculated. Use **PASS** only when the expected persisted effect is verified; **BLOCKED** when a required capability or prerequisite is unavailable; and **FAIL** when an attempted operation produces the wrong result or violates an invariant. A repeated run must not create duplicate assets/jobs or duplicate credits/outputs, nor repeat inventory or energy deductions unexpectedly.

The Rake task is an executable demonstration and diagnostic of the current implementation, not proof that the blueprint values, operational data, mission design, or implementation are already correct. Report failures, mismatches, missing capabilities, and assumptions clearly. The mission and its data remain subject to review and correction.

This folder is not a dispatch queue or authorization to implement or launch. Individual tasks must be reviewed and explicitly approved before dispatch.


The readiness review explicitly includes the reachable `missions_v2/tasks` definitions and their profiles/manifests, schemas, loader paths, handlers, and Rake entry points. The goal is to verify that the intended mission files are valid, resolvable, and actually drive the mission stages through the Rake harness—not simply that the files parse or declarations exist. See work package E in [backend-readiness/README.md](backend-readiness/README.md). The review is targeted to the selected HLT Prototype mission and its dependencies; it is not a bulk audit of every historical task file.

## Backend readiness before the next integrated test

The remote code audit has identified backend integration defects and unverified paths in GCC mining/satellite scheduling, robot deployment/task execution, and landing/settlement integration. Prepare and review the bounded package in [backend-readiness/README.md](backend-readiness/README.md) before attempting another integrated demonstrator run.

Mining and robot work may be independently repairable and tested in parallel. The landing/settlement integration and final readiness check depend on the relevant interfaces being reconciled. Communications remains conditional: add only a minimal local capability if the mission demonstrates that it is required. Do not expand this into a full relay network.

The backend package is a planning container, not a dispatch task. Individual implementation tasks must be created only after the local ignored JSON/data and current mission definitions have been inspected and each remote finding has been reconfirmed against the actual working checkout. The existing mission-definition task below remains relevant, but its integrated Rake validation should consume the backend readiness results rather than being treated as proof that these backend paths already work.

## First task: demonstrator mission definition

Start with [2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md](2026-12-05-HIGH-ARCHITECTURE-HLT-PROTOTYPE-DEMONSTRATOR-MISSION-DEFINITION.md). It defines the minimum mission stages, maps existing versus missing capabilities, evaluates communications and deployment support, and derives the bounded follow-up work needed to run the demonstration end-to-end.

Phase 02 owns the detailed asset/data reviews for the HLT Prototype hardware and the new small Mk1 GCC-mining/communications satellite. Phase 03 consumes those findings and owns the integrated mission profile and Rake validation; do not repeat the Phase 02 component/data audits here.

## Out of scope

Phase 03 does **not** include:

- Operational HLT Mk1
- Robotic Luna precursor missions (beyond this prototype evaluation)
- PSR ice mining (mining starts at human crew arrival in later Luna work)
- L1 / near-LEO depot construction
- Luna hydrolox + mass-driver logistics for depot materials
- Venus (HLT Mk2) or Titan (HLT Mk3) harvesting

Keep the prototype mission concept confined to GCC-mining/comms satellite, sample robots, and an optional landing-pad evaluation. Do not expand this prototype scope.
