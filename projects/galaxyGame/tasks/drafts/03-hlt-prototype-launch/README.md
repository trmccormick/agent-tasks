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

The Rake task is a validation harness for the HLT mission profile. It should make failures and unmet prerequisites visible so the mission and supporting systems can be corrected before the prototype launch is considered ready.
The Rake task's description is the mission intent and validation target, not a pre-decided hardware specification. Inspect the existing Rake task, code, JSON templates, current data, and wiki before defining the prototype payload or vehicle. Use the integrated test to expose missing capabilities; do not infer that a capability or a particular hardware design already exists because the task names the desired outcome.

This is the experimental HLT Prototype, not the operational HLT Mk1. Its first task must define the prototype-specific vehicle, demonstration payload, satellite, sample robotic hardware, blueprints, materials, deployment/landing requirements, support equipment, and integrated test profile. Do not define the full operational Mk1 vehicle or the Luna precursor mission fleet here. HLT Mk1 is introduced in the subsequent Luna buildup precursor missions. Venus harvesting belongs to later HLT Mk2; Titan harvesting belongs to later HLT Mk3. Verify vehicle, payload, deployment, landing, robot capabilities, and mission dependencies against the current project wiki and code before writing execution tasks. Do not assume details that have not yet been validated.

## Data and simulation simplicity

The prototype uses the equipment and data patterns already present in GalaxyGame. The mission hardware has already been designed at the game-concept level; this work is to review and tune the existing blueprints and variant operational data, not invent a new spacecraft/equipment architecture or turn the prototype into a complete real-world engineering design.

- Reuse existing blueprint, variant, operational-data, inventory, material, and lookup-service conventions. Research and adjust credible game-scale values where needed; do not redesign the schema or add bespoke systems without evidence that the existing pattern cannot support the requirement.
- Treat fuels, gases, materials, components, and finished equipment as ordinary inventory items resolved through the existing lookup services. A tank is equipment that provides capacity and compatibility checks; it does not own a special inventory simulation for each gas or fuel.
- Use aggregate counts for repeated elements. For example, a shade/swarm can record `CNT Panel Mk1: 1,000` and calculate aggregate shading from the panel metadata and quantity. A worldhouse can use estimated counts of panels and I-beams and aggregate damaged/replacement counts. Do not instantiate or track each repeated panel or beam individually.
- A variant's recommended fit is only an NPC/player starting configuration. Every component must still be purchased or manufactured, transported, and installed through the game's normal item/build/assembly concepts. Do not silently grant a completed loadout.

## Integrated prototype Rake validation

The mission Rake task must do more than print a report or create mock representations. It should use the existing application creation/build/deployment path as far as it is currently usable and create real persisted game records for the HLT Prototype, satellite, robots, and other confirmed mission equipment. It must exercise the actual lookup, inventory, blueprint/variant, craft/unit creation, attachment/deployment, and relevant operating/game-loop paths rather than substituting a parallel prototype-only data model.

The Rake task may be a dedicated integration/mission harness outside the normal player game loop. That is acceptable: its purpose is to set up and run a controlled mission scenario. But the entities it creates and the state it records must be the same real game entities and state the running game would use, so deployed equipment can be inspected and tracked after the scenario. Record what was deployed, where it ended up, its installed configuration, and the result of each mission stage using the existing persistence/state conventions. Use test isolation and cleanup/reset conventions so repeated runs are safe; do not fake success when a real creation or deployment step fails.

The Rake task is an executable demonstration and diagnostic of the current implementation, not proof that the blueprint values, operational data, mission design, or implementation are already correct. Report failures, mismatches, missing capabilities, and assumptions clearly. The mission and its data remain subject to review and correction.

This folder is not a dispatch queue or authorization to implement or launch. Individual tasks must be reviewed and explicitly approved before dispatch.


## First task: prototype capability definition

The first task in this phase defines the prototype and demonstration mission hardware, blueprints, materials, payload, deployment/landing capabilities, support systems, and integrated Rake validation needs. It identifies existing versus missing capabilities and derives the implementation tasks. It must not silently expand the prototype into the later operational HLT Mk1 program.
