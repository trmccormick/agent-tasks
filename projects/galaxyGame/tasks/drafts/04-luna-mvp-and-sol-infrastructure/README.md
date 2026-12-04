# Luna MVP and Solar-System Infrastructure

**Priority:** Follows the HLT Mk1 prototype and its initial precursor-mission work  
**Status:** Draft workstream organization; mission, code, JSON, and Rake reconciliation required before implementation phases are defined

The central objective is to establish Luna as a human-habitable and progressively industrializing base, then develop the Sol logistics infrastructure. The existing first-human-mission plan is substantially documented. Treat the current project wiki and verified code as the starting point; tune and reconcile the existing plan rather than replacing it wholesale.

## Owner-confirmed mission and resource constraints

- Each robotic precursor mission progressively brings equipment and infrastructure needed to make Luna human-habitable.
- Initial N₂ and CH₄ are imported from Earth. No early precursor or first-human-mission requirement depends on Venus or Titan harvesting.
- PSR ice mining begins with the first human mission. That mission brings the mining equipment and support needed to start extracting water; precursor missions may prepare power, access, storage, and other enabling infrastructure.
- Water processing and electrolysis provide the planned H₂/O₂ production path. Hydrolox production supports the planned Luna-built transport and mass-driver logistics for moving lunar materials toward L1.
- Robotic lava-tube sealing and development continue after crew arrival, in parallel with human operations, production, and industrial expansion.
- Local methane production is later: HLT Mk2 brings Venus CO₂ and some supplemental N₂; CO₂ combines with PSR-derived H₂ through the Sabatier process. Venusian N₂ must not be assumed to satisfy the full nitrogen requirement.
- HLT Mk3 later brings Titan hydrocarbons and N₂. Titan harvesting is not part of Mk1, early precursors, or first-human-mission readiness.
- Major orbital milestones: L1 Depot first, an identical depot near LEO second, then L1 shipyards. This milestone order does not serialize all contributing work.

## Planning workstreams

- [Mission and capability map](mission-capability-map/README.md) — review the mission plan step by step, extract usable older task content, and map dependencies/concurrency to implementation, JSON, delivery/setup, and verification.
- [Luna fuel production](luna-fuel-production/README.md) — determine when fuel-production parts arrive, what can be manufactured from local materials, and how production scales from first-crew PSR mining to hydrolox and later methane.
- [Lunar transport and cislunar infrastructure](lunar-transport-and-cislunar-infrastructure/README.md) — map the hydrolox/mass-driver transport system and the L1 → identical LEO → L1 shipyard buildout.

## Precursor-mission work

- Inventory existing mission profiles, manifests, and Rake scripts before proposing replacements.
- Reuse or extend existing verification entry points when appropriate; do not create duplicate Rake tasks without a demonstrated need.
- Connect mission-profile validation to the actual mission outcomes and supporting systems. A successful script must verify real state changes or meaningful checks, not merely print a success message.
- Preserve the distinction between required capabilities, preferred paths, and optional settlement approaches.

## Phase and branch workflow

These planning folders are not themselves implementation phases. Once a coherent feature objective is ready for implementation, define one phase for that feature and assign it one feature branch. All bounded tasks within that phase stay on the same branch. Independent phases/workstreams may proceed concurrently when their dependencies allow. Do not create branches or dispatch implementation merely because these drafts exist.

## Source and authority rules

- The current GalaxyGame wiki is the durable design/architecture reference.
- Code wins when implementation and documentation conflict; record the discrepancy and evidence.
- Older task files are source material only. Extract valid requirements, implementation discoveries, test coverage, and unresolved gaps; do not revive obsolete assumptions or old phase numbering.
- Preserve filenames and metadata versioning conventions. Do not edit application JSON, blueprints, operational data, or runtime code during planning-only work.
- Keep tasks thin, linked to wiki pages, and in draft/backlog until explicitly authorized.