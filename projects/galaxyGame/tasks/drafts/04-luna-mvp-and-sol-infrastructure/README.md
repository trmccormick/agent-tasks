# Luna MVP and Solar-System Infrastructure

**Priority:** Follows the HLT Prototype demonstration; HLT Mk1 is introduced in this phase's Luna buildup precursor missions  
**Status:** Draft workstream organization; mission, code, JSON, and Rake reconciliation required before implementation phases are defined

The central objective is to establish Luna as a human-habitable and progressively industrializing base, then develop the Sol logistics infrastructure. The existing first-human-mission plan is substantially documented. Treat the current project wiki and verified code as the starting point; tune and reconcile the existing plan rather than replacing it wholesale.

## Owner-confirmed mission and resource constraints

- The HLT Prototype demonstration (03) is a new, smaller mission before the Luna buildup precursor sequence. It deploys the small Mk1 GCC-mining/communications satellite, lands the experimental HLT Prototype on Luna, deploys a limited robot package, and demonstrates initial landing-site preparation. It is not the first full precursor mission.
- The Phase 04 first precursor mission begins from the state established by the Phase 03 demonstrator. It must not repeat completed demonstrator objectives or carry the full original precursor manifest unchanged. HLT Mk1 is the operational vehicle used during the thinned Luna buildup precursor missions; those missions progressively deliver equipment and infrastructure needed to make Luna human-habitable.
- Initial N₂ and CH₄ are imported from Earth. No early precursor or first-human-mission requirement depends on Venus or Titan harvesting.
- PSR ice mining begins with the first human mission. That mission brings the mining equipment and support needed to start extracting water; precursor missions may prepare power, access, storage, and other enabling infrastructure.
- Water processing and electrolysis provide the planned H₂/O₂ production path. Hydrolox production supports the planned Luna-built transport and mass-driver logistics for moving lunar materials toward L1.
- Robotic lava-tube sealing and development continue after crew arrival, in parallel with human operations, production, and industrial expansion.
- After the first human mission has inhabited the base and PSR ice mining has begun, HLT Mk2 and Venus harvesting arrive as a later capability while Luna buildup continues. Venus CO₂ combines with PSR-derived H₂ through the Sabatier process to scale lunar methane production; some Venusian N₂ is supplemental, not the full nitrogen supply. HLT Mk2 and this supply chain are needed before full-scale lunar methane production and should be available before or during L1 Depot construction so HLT craft can refuel from Luna-produced methane.
- HLT Mk3 later brings Titan hydrocarbons and N₂. Titan harvesting is not part of Mk1, early precursors, or first-human-mission readiness.
- Major orbital milestones: L1 Depot first, an identical depot near LEO second, then L1 shipyards. The depots and methane production are intended to lower Earth-export and cislunar logistics costs; Earth exports still fill deficits at a cost. Luna development continues throughout. Once both depots are operational and methane production is ramping up, Luna's primary infrastructure focus shifts to L1 shipyards.

## Planning workstreams

- [Mission and capability map](mission-capability-map/README.md) — review the mission plan step by step, extract usable older task content, and map dependencies/concurrency to implementation, JSON, delivery/setup, and verification.
- [Luna fuel production](luna-fuel-production/README.md) — determine when fuel-production parts arrive, what can be manufactured from local materials, and how production scales from first-crew PSR mining to hydrolox and later methane.
- [Lunar transport and cislunar infrastructure](lunar-transport-and-cislunar-infrastructure/README.md) — map the hydrolox/mass-driver transport system and the L1 → identical LEO → L1 shipyard buildout.

## Precursor-mission work

- Inventory existing mission profiles, manifests, and Rake scripts before proposing replacements. Reconcile the original `precursor_mission_manifest_v1.json` against the demonstrator and revised Phase 04 sequence; do not treat its original phases, hardware counts, or success conditions as fixed.
- Reuse or extend existing verification entry points when appropriate; do not create duplicate Rake tasks without a demonstrated need.
- Connect mission-profile validation to the actual mission outcomes and supporting systems. A successful script must verify real state changes or meaningful checks, not merely print a success message.
- Treat each Rake task as a statement of intended mission behavior and a validation target, not as a complete hardware or implementation specification. Inspect its implementation, the code and JSON paths it exercises, templates, existing data, and wiki before deriving vehicle, equipment, blueprint, or operational-data requirements. Where the task's desired outcome exceeds current capability, record the gap rather than assuming the capability exists.
- Preserve the distinction between required capabilities, preferred paths, and optional settlement approaches.

## Phase and branch workflow

These planning folders are not themselves implementation phases. Once a coherent feature objective is ready for implementation, define one phase for that feature and assign it one feature branch. All bounded tasks within that phase stay on the same branch. Independent phases/workstreams may proceed concurrently when their dependencies allow. Do not create branches or dispatch implementation merely because these drafts exist.

## Source and authority rules

- The current GalaxyGame wiki is the durable design/architecture reference.
- Code wins when implementation and documentation conflict; record the discrepancy and evidence.
- Older task files are source material only. Extract valid requirements, implementation discoveries, test coverage, and unresolved gaps; do not revive obsolete assumptions or old phase numbering.
- Preserve filenames and metadata versioning conventions. Do not edit application JSON, blueprints, operational data, or runtime code during planning-only work.
- Keep tasks thin, linked to wiki pages, and in draft/backlog until explicitly authorized.

## First task: Luna capability definition

The first task in this phase defines the mission-by-mission hardware, equipment, blueprints, operational data, materials, recipes, imports, local manufacturing, fuel systems, infrastructure, logistics, and verification requirements. It must identify existing versus missing capabilities and derive implementation tasks. Preserve the existing first-human-mission plan and its sequence; reconcile it against code and wiki rather than replacing it. The definition task maps dependencies and concurrent workstreams rather than making all Luna buildup sequential.

## Post-depot and post-shipyard direction

After both depots are operating and lunar methane production is ramping up, Luna's primary infrastructure focus moves to L1 shipyard construction. Earth develops HLT Mk3 and a scalable Titan remote-harvesting program in parallel. The Titan program must eventually use multiple remote harvesters, with capacity derived from projected N₂ and hydrocarbon demand for expanding Luna, L1 shipyards, and new ships. Earth exports cover any remaining deficits at a cost.

After the L1 shipyards are complete, the production focus shifts to cyclers and tugs. Cyclers are reusable transportation vehicles, never permanent infrastructure; they can provide early equipment delivery and temporary staging/footholds (for example, near Phobos or Deimos during mining setup). Tugs move smaller asteroids within a still-to-be-defined size limit, but cannot move Phobos or Deimos. Atlas is the much larger Moon Mover, intended to move bodies beyond tug capability; Phobos and Deimos are intended applications, not a finalized schedule or specification. Atlas remains under design.
