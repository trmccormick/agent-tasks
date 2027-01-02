# Luna MVP and Solar-System Infrastructure

**Priority:** Follows the HLT Prototype demonstration; HLT Mk1 is introduced in this phase's Luna buildup precursor missions  
**Status:** Draft workstream organization; mission, code, JSON, and Rake reconciliation required before implementation phases are defined

The central objective is to establish Luna as a human-habitable and progressively industrializing base, then develop the Sol logistics infrastructure. The existing first-human-mission plan is substantially documented. Treat the current project wiki and verified code as the starting point; tune and reconcile the existing plan rather than replacing it wholesale.

## Owner-confirmed mission and resource constraints

- HLT Prototype work is a separate track from the operational Luna buildup precursor missions. Do not use the unauthorized HLT Prototype Demonstrator mission/profile as a template, prerequisite, or source of approved mission requirements; it was removed from the current plan. Use only the currently approved HLT Prototype tasks and blueprint work when that track is resumed.
- HLT Mk1 is the operational vehicle used during the Luna buildup precursor missions; those missions progressively deliver equipment and infrastructure needed to make Luna human-habitable. Review the current precursor mission/profile material and preserve useful first-draft content while tuning it against current code, tasks, and completed blueprint work.
- Initial N₂ and CH₄ are imported from Earth. No early precursor or first-human-mission requirement depends on Venus or Titan harvesting.
- Robotic precursor missions run before any human presence and perform enabling work only: power, access, storage, landing-site prep, and infrastructure. They do not mine PSR ice. PSR ice mining starts when the human crew arrives and depends on the shared resource/deposit spawning system being operational; ore mining has the same spawning-system prerequisite. The spawning system is broader than mining: surveys and exploration may cause asteroids or other on-demand world objects to be materialized as well. After human arrival, PSR mining continues; robots continue harvesting materials and 3D-printing to build out the lava-tube base in parallel with crew operations.
- Water processing and electrolysis provide the planned H₂/O₂ production path. Hydrolox production supports the planned Luna-built transport and mass-driver logistics for moving lunar materials toward L1.
- Robotic lava-tube sealing and development continue after crew arrival, in parallel with human operations, production, and industrial expansion.
- **Staged AI Manager responsibility:** During the two robotic precursor missions, the Manager has limited, planned responsibility for asset deployment and early construction. The First Human Mission is the authority-expansion milestone: the Manager then directs the continuing settlement loop, including lava-tube buildout, scalable resource harvesting, production, storage, logistics, and Earth imports/exports. The human landing does not end robotic construction.
- **Lava-tube habitat prerequisite:** Before inflatable habitat setup, depleted regolith is delivered to the tube floor, the RH-100 spreads and levels it, and the RS-100 sinters the prepared surface. The floor must be complete before habitat setup. The Manager directs these bounded precursor operations; habitat setup then observes its actual site, hub/power, partial-inflation, and regolith-shell requirements. Do not assume the exact division between Precursor Landing 1 and 2 until current mission data is reconciled.
- After human arrival on Luna, PSR ice mining is ongoing and robotic precursors continue harvesting materials and 3D-printing to build out the lava-tube base in parallel with crew operations. The launch date for HLT Mk2 is not decided; Mk2 is required to supply Luna with CO₂ needed for full methane production (with PSR-derived H₂). HLT Mk2 and this supply chain are needed before full-scale lunar methane production and should be available before or during L1 Depot construction so HLT craft can refuel from Luna-produced methane.
- HLT Mk3 is for Titan, later than Mk2. Titan harvesting supplies N₂ and hydrocarbons; it is not part of Mk1, early precursors, or first-human-mission readiness.
- Major orbital milestones: Luna-built hydrolox transport together with mass drivers is the intended path to deliver lunar materials to L1 for L1 depot construction. L1 depot first, then the near-LEO depot. Both depots are intended to receive fuel generated from Luna, which should lower Earth-export costs; Earth exports still fill remaining deficits at a cost. Luna development continues throughout. Once both depots are operational, Luna's primary infrastructure focus shifts to L1 shipyards while local methane production continues ramping up; full methane independence is not a prerequisite for starting shipyard work.

## Planning workstreams

- [AccessPoint and lava-tube construction architecture](access-and-lava-tube-construction/README.md) — held read-only investigation of model ownership, natural openings, engineered entrances, sealing, airlocks, construction lifecycle, and AI Manager integration. The legacy `Structures::AccessPoint` enum compatibility investigation is complete and recorded in `tasks/completed/2026-12/2026-12-13-HIGH-ARCHITECTURE-ACCESS-POINT-CONVERSION-STATUS.md`; compatibility remediation was explicitly deferred and is not a prerequisite for this later architecture review. Keep this broader architecture draft held for its own Git-aware review.

- [HLT Mk1 onboard habitat and crew readiness](human-rated-hlt/README.md) — prerequisite planning for the HLT Mk1 human-rated mission; reconcile the shipboard habitat and crew-support fit before finalizing that mission. This is distinct from Luna's surface inflatable habitat and lava-tube work.

- [Mission and capability map](mission-capability-map/README.md) — review the mission plan step by step, extract usable older task content, and map dependencies/concurrency to implementation, JSON, delivery/setup, and verification.
- [Luna fuel production](luna-fuel-production/README.md) — determine when fuel-production parts arrive, what can be manufactured from local materials, and how production scales from first-crew PSR mining to hydrolox and later methane.
- [Lunar transport and cislunar infrastructure](lunar-transport-and-cislunar-infrastructure/README.md) — map the hydrolox/mass-driver transport system and the L1 → identical LEO → L1 shipyard buildout.
- [Luna industrialization and hybrid craft production](lunar-industrialization/README.md) — integrate the lava-tube settlement, local bulk-material production, imported precision equipment, lunar craft-manufacturing facility, and surface-to-orbit export chain. This coordinates existing mining, regolith, smelter, Worldhouse, fuel, construction-facility, and transport drafts rather than duplicating them.
- [Deferred Luna He-3 and fusion placeholders](lunar-industrialization/future-he3-and-fusion/README.md) — incomplete future-work reminders only; not part of current precursor or settlement planning and not ready for dispatch.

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

## Owner-confirmed initial Luna build baseline and continuing expansion — 2026-12-27

The initial Luna build is mostly fixed and is the baseline for downstream capability planning. Do not reopen the overall mission architecture when the remaining work is to reconcile equipment, evidence, implementation gaps, or unresolved engineering choices.

- **Precursor 1:** tank farm, full power grid, ISRU, large-scale boom-mounted construction printer (formerly called the shell printer), and second fission unit.
- **Precursor 2:** lava-tube settlement setup and third fission unit.
- **First Human Mission:** crew arrival and the start of PSR ice mining. PSR mining equipment belongs with the human-rated mission, not P1 or P2.

The main 3D printer produces I-beams for the solar-panel support/array structure and regolith-derived panels primarily needed for lava-tube construction. Its P1/P2 allocation, and whether an additional solar farm must be commissioned in P1, remain subject to the active power audit. The printer and additional solar farm may move together to P2 if P1 can complete its work on the initial power infrastructure and P2 can operate the printer before the additional farm is commissioned. This is an unresolved engineering allocation, not a settled mission change; do not start a duplicate audit.

The initial build is not a finished or capped settlement. Luna is expected to continue expanding its habitats, industrial capacity, mining, power, manufacturing, transport, and resource extraction. This expansion proceeds alongside PSR operations, Venus CO₂ harvesting/methane production, lunar material exports, and orbital infrastructure wherever dependencies, resources, equipment, and operational capacity permit.

Keep the strategic orbital milestone order distinct from the broader activity schedule: Earth–Moon L1 Depot first, an identical near-LEO Depot second, then L1 shipyards. That order does not require all Luna expansion or all local methane production to finish before depot work can begin. Hydrolox transports and mass drivers support lunar material exports; local methane reduces HLT refuelling costs as it scales, while Earth imports continue to cover deficits.
