# GalaxyGame Draft Organization

These folders organize draft workstreams and legacy backlog material for review against the current project wiki and verified repository state. They are not dispatch queues or a fixed schedule. Folder numbering is organizational, not a claim that all game development or in-game activity is sequential.

## Development workflow

- A defined implementation **phase corresponds to one feature branch**.
- All bounded tasks belonging to that phase use the same feature branch, with review checkpoints and integrated verification before merge.
- Do not create a branch merely because a planning folder exists. Establish the phase boundary, base branch, dependencies, task sequence, and acceptance criteria first.
- Independent workstreams may proceed concurrently when their dependencies permit. In-game production, settlement construction, robotic work, crew operations, and logistics do not have to wait for one another unless a real dependency requires it.
- Keep drafts thin and wiki-linked. Do not dispatch work because a file or folder exists.

## Current development priorities

1. **In parallel:** StarSim planetary-generation repair and NASA data API access; JSON data/materials and active-unit blueprint-build corrections.
2. **Next milestone:** HLT Mk1 prototype launch and its initial precursor mission. The initial concept deploys the crypto-mining/communications satellite, then lands and deploys sample hardware robots. A landing pad may be included if confirmed by the reviewed mission scope.
3. **Luna and Sol infrastructure work:** review the existing mission plan step by step, extract still-useful requirements from older tasks, reconcile the wiki and current code, and map mission requirements to implementation, JSON, equipment delivery, local manufacturing, setup, and verification.
4. **Later vehicle programs:** HLT Mk2 is for Venus harvesting and HLT Mk3 is for Titan harvesting. Neither is part of the Mk1 prototype, early precursor missions, or first-human-mission prerequisites.
5. **Further development:** broader system expansion, terraforming, gameplay, economy, and UI.

## Luna and Sol workstreams

The 04-luna-mvp-and-sol-infrastructure folder is divided into related planning areas:

- mission-capability-map/ — reconcile the documented mission sequence and extract useful legacy task content.
- luna-fuel-production/ — plan imported fuel, first-crew PSR mining, water processing, electrolysis, hydrolox, and later methane production.
- lunar-transport-and-cislunar-infrastructure/ — plan lunar-built transport, mass drivers, L1 and near-LEO depots, and L1 shipyards.

These are related workstreams, not a forced serial chain. The mission/capability map identifies actual dependencies and concurrency. Fuel production must be considered in the earlier delivery plans: early N₂ and CH₄ come from Earth; PSR ice mining begins with the first human mission; Venus CO₂ and supplemental N₂ arrive later with HLT Mk2; Titan hydrocarbons and N₂ arrive later with HLT Mk3.

Legacy tasks should be harvested only after their contents, dependencies, current code status, and overlap with completed/draft/superseded work have been checked. Preserve useful historical evidence, but do not copy stale sequencing or assumptions into new tasks. Record documentation/code conflicts rather than silently resolving them.

Do not edit application JSON, blueprints, operational data, or runtime code during planning-only audits unless a separate implementation task is explicitly authorized.