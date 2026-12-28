# Mission and Capability Map

This planning workstream reconciles the existing Luna precursor and first-human-mission sequence against the current wiki, application code, mission JSON, and existing Rake validation. It is the backbone for deriving later implementation phases; it is not itself a dispatch queue or a fixed implementation branch.

## Required review

- Review the documented precursor missions and first-human-mission plan step by step, starting after the new Phase 03 HLT Prototype demonstrator.
- Extract still-useful requirements, decisions, code discoveries, and verification evidence from old tasks and handoffs.
- Identify obsolete assumptions, duplicate tasks, already-completed implementation, and unresolved design questions.
- Reconcile every phase and hardware item in `precursor_mission_manifest_v1.json`: assign it to the Phase 03 demonstrator, the thinned first Phase 04 precursor, a later Luna/orbital milestone, or superseded scope, with rationale.
- Define the first Phase 04 precursor's starting state as the demonstrator's verified outcome; avoid duplicating satellite deployment, prototype landing, robot deployment, or site-preparation work already completed.
- For each remaining mission/capability, map equipment delivered, local construction/manufacturing, resource inputs, mission setup, prerequisites, parallel work, and expected outcome.
- Map each software gap to the relevant code domain and JSON data area.
- Reconcile power-unit blueprints against owner-confirmed mission allocations, profile fields, manifests, and deployment tasks. A profile's `power_system` classification (for example, `solar_primary`) describes the primary approach; do not treat it as proof that supplementary fission equipment is excluded.
- Trace every claimed TEU/PVE and construction-unit power draw to the exact current operational-data or blueprint source. Reconcile conflicting values and distinguish operating draw, deployment draw, energy per processing cycle, cycle duration, and historical snapshots; do not label kWh/cycle as continuous kW.
- Resolve Docker bind mounts before interpreting JSON paths. In the development compose files, host `./data/json-data` is mounted at container `/home/galaxy_game/app/data`; production mounts the same host directory at `/home/galaxy_game/app/data` (read-only for web). The host repo path and in-container path are different views of the same mounted data. Inspect the mounted data at the container path actually used by the running service; do not use GitHub's repository tree or an assumed in-container `./data/json-data` path as proof that mounted JSON is absent.
- Record the exact repository branch/commit, host path, container path, and compose service for every source claim. Distinguish committed files from local/uncommitted files, and verify which compose configuration is active before drawing conclusions.
- Inventory existing Rake tasks and tests; reuse/extend suitable coverage rather than inventing duplicate entry points.
- Keep the first crew's arrival and start of PSR ice mining as the milestone boundary. Robotic lava-tube work continues alongside later operations.

## Phase / branch rule

When an implementation feature is sufficiently understood, define one phase for that feature and one feature branch for that phase. Related bounded tasks remain on that branch. This map may identify several concurrent feature phases; it must not force all mission work into one branch or one sequential chain.

## Planning sources

Start with:
- GalaxyGame wiki: docs/wiki/technical/lunar_isru_and_remote_gas_operations.md
- docs/wiki/technical/precursor_mission_deployment.md
- docs/wiki/infrastructure/pre_player_era_logistics_pipeline.md
- docs/wiki/logistics/skimmer_and_mixed_volatiles.md
- docs/wiki/NEEDS_REVIEW.md
- Existing mission profiles/manifests and missions_v2/tasks
- Existing Rake scripts listed in the task linked from this folder

Legacy task material is evidence to evaluate, not current authority. Do not copy its old Titan/Venus-first ordering into the current plan.

## Owner-confirmed vehicle and infrastructure sequence

- **03 HLT Prototype:** experimental demonstration vehicle, distinct from HLT Mk1.
- **04 HLT Mk1:** operational transport vehicle for the Luna buildup precursor missions. Those missions prepare the inhabited base; the first human mission begins PSR ice mining.
- **HLT Mk2 / Venus:** arrives sometime after habitation and the start of PSR mining, while Luna buildup continues. Venus CO₂ enables full-scale lunar methane production and local HLT refuelling; this capability should be available before or during L1 Depot construction.
- **Depot order:** L1 Depot first, identical near-LEO Depot second, L1 shipyards third. Depots plus local methane production are intended to reduce Earth-export and cislunar logistics costs. Earth exports fill deficits at a cost.
- **After both depots and methane ramp-up:** Luna's primary infrastructure focus shifts to L1 shipyards; Earth develops HLT Mk3 and multiple Titan remote harvesters in parallel.
- **After shipyards:** production focus shifts to cyclers and tugs. Cyclers are reusable transport with optional temporary staging uses, never permanent stations. Tugs move smaller asteroids within a size limit still to be defined; Atlas is the much larger Moon Mover for bodies beyond tug capability and remains under design.

The early human-exodus foundation is constrained, but Luna buildup and industrial operations continue in parallel. Later Mars/Venus/system buildouts are options to test in Sol, not universal scripts. The AI Manager should eventually score reusable strategies against local conditions in hybrid and procedurally generated systems.

## Owner direction — construction order and Manager responsibility

The two robotic precursor missions precede the First Human Mission. During this period, the AI Manager has limited, planned responsibility for deploying and directing the available construction assets; it is not yet running the full settlement economy.

The initial lava-tube construction dependency is fixed: **depleted-regolith supply → RH-100 spreading/leveling → RS-100 sintering → completed floor → inflatable habitat setup**. The RH-100 is the bulldozer-like earthmover, not the bulk-hauling truck. The RS-100 performs sintering. Verify the depleted-regolith source, transport path, power/charging schedule, and actual mission task references. Do not begin inflatable habitat setup before the floor is complete. Habitat setup must respect the applicable site, hub/power, partial-inflation, and regolith-shell requirements in the current mission data.

Landing-pad, tank-farm-pad, and access-road preparation are also part of the bounded robotic buildout. The tank-farm pad is a prerequisite for inflatable tanks. Resolve their exact order and allocation across Precursor Landing 1 and 2 from current mission evidence rather than inventing phase assignments.

The First Human Mission brings the crew, starts scalable PSR ice mining, and expands the AI Manager's authority to the normal continuing settlement loop: ongoing lava-tube buildout, harvesting, processing, manufacturing, storage, logistics, and Earth imports/exports. Material production and accumulation then support L1 Depot construction and subsequent orbital infrastructure. Robotic operations continue alongside crew operations.

The HLT Prototype remains a separate, finite validation effort; it must not be mistaken for either operational precursor or expanded settlement buildout.

## Fixed Luna build baseline and scope of this map — owner clarification, 2026-12-27

The initial Luna mission architecture is mostly fixed. This map is for reconciling capability delivery, mission evidence, implementation gaps, and remaining engineering questions against that baseline; it is not authorization to redesign or resequence the core build.

The current owner-confirmed equipment allocation is:

- **Precursor 1:** tank farm, full power grid, ISRU, large-scale boom-mounted construction printer (formerly called the shell printer), and second fission unit.
- **Precursor 2:** lava-tube settlement setup and third fission unit.
- **First Human Mission:** crew arrival and the start of PSR ice mining. The PSR mining equipment is part of the human-rated mission, not either robotic precursor. Existing prototype survey robots already provide prospecting/survey capability; do not duplicate that capability in the mining package.

**Power-audit-dependent allocation:** The main 3D printer produces I-beams for the solar-panel support/array structure and regolith-derived panels primarily needed for lava-tube construction. Its assignment to P1 or P2 is not settled. The audit must establish whether P1 can complete its work on the initial power infrastructure and whether P2 can operate the printer before the additional solar farm is commissioned. If the audit supports it, the printer and additional solar farm may move together to P2. Do not duplicate the audit, assume its outcome, or change mission data as part of this planning map.

**Blueprint/profile reconciliation gap:** Current fission blueprints establish that the units are defined, but their presence alone does not establish deployment. Conversely, the absence of a fission reference in a mission profile or manifest does not override the owner-confirmed P1 second-unit and P2 third-unit allocation above. A reported lunar P1 profile value of `solar_primary` must be read as a primary-power classification, not as an exclusion of the planned fission unit. Verify the exact file through the active Docker bind mount before interpreting its absence from a host-side repository tree. The compose files map host `./data/json-data` to container `/home/galaxy_game/app/data`; the generic profile visible in the GitHub tree is not sufficient to rule out local or mounted P1-specific profile data. Reconcile the actual local/active-branch P1 profile, manifest, phase/task references, radiator and deployment requirements to the owner-confirmed allocation. Do not assign a fission unit to the HLT Prototype; its documented RTG standby arrangement remains distinct unless the owner changes it.

**TEU/PVE energy-data caution:** The checked current code includes `TEU_POWER_KW = 50` and `PVE_POWER_KW = 120` in `galaxy_game/config/initializers/game_constants.rb`, but both comments describe the values as `kWh per cycle`; `LunaOperationsSimulationService` likewise describes 50 and 120 kWh per unit per cycle and executes production on daily ticks. These are evidence of modeled cycle energy, not verified continuous kW draws. The cycle duration, whether one cycle is intended per tick, and conversion to average/peak electrical load remain unresolved. Do not infer that operational-data JSON is absent because a container path does not match the host repository path. Resolve the compose bind mount and inspect the mounted source before reporting absence.

The initial Luna build is a baseline, not a terminal settlement state. Continuing expansion—habitation, industry, mining, power, manufacturing, transport, and resource extraction—can proceed alongside PSR mining, Venus harvesting and methane production, lunar exports, and orbital construction as their actual dependencies and resource constraints permit. The L1 Depot → identical near-LEO Depot → L1 shipyards order remains the strategic orbital milestone order, not a universal serial queue.

Use the established baseline to identify only what remains unresolved: exact mission task/profile references, equipment compatibility and quantities, resource and power budgets, construction/commissioning dependencies, and verified software/data gaps. Keep confirmed decisions separate from the power-audit question and other open engineering details.
