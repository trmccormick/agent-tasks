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

Keep this scoped to the HLT Mk1 prototype and its first precursor mission. HLT Mk1 does not perform Venus or Titan harvesting; those are later HLT Mk2 and Mk3 programs after the Luna settlement is established and operating. Verify vehicle, payload, deployment, landing, robot capabilities, and mission dependencies against the current project wiki and code before writing execution tasks. Do not assume details that have not yet been validated.

This folder is not a dispatch queue or authorization to implement or launch. Individual tasks must be reviewed and explicitly approved before dispatch.
