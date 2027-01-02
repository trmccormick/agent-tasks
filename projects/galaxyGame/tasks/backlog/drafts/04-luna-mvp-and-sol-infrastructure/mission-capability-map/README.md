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

## HLT Mk1 onboard crew habitat — prerequisite planning task

The [HLT Mk1 onboard habitat and crew-readiness workstream](../human-rated-hlt/README.md) must be completed before the human-rated HLT Mk1 mission is finalized. It concerns the HLT's shipboard crew accommodation and supporting systems; it is separate from Luna's inflatable surface habitats and lava-tube settlement. Do not treat the HLT Prototype fit as the Mk1 crew fit.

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
- **HLT Mk2 / Venus:** arrives sometime after habitation and the start of PSR mining, while Luna buildup continues. Venus CO₂ enables full-scale lunar methane production and local HLT refuelling; develop this capability alongside L1 Depot construction so HLT craft can transition to local methane when available. It is not a prerequisite for starting the L1 Depot or the identical near-LEO Depot; Earth-imported methane remains the bridge.
- **Depot order:** L1 Depot first, identical near-LEO Depot second, L1 shipyards third. Depots plus local methane production are intended to reduce Earth-export and cislunar logistics costs. Earth exports fill deficits at a cost.
- **After both depots are operational:** Luna's primary infrastructure focus shifts to L1 shipyards while lunar methane production continues ramping up; do not treat full methane independence as a prerequisite for starting shipyard work. Earth develops HLT Mk3 and multiple Titan remote harvesters in parallel.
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

- **Precursor 1:** tank farm, full power grid, ISRU, large-scale boom-mounted construction printer (formerly called the Shell Printer), and second fission unit.
- **Precursor 2:** lava-tube settlement setup and third fission unit.
- **First Human Mission:** crew arrival and the start of PSR ice mining. The PSR mining equipment is part of the human-rated mission, not either robotic precursor. Existing prototype survey robots already provide prospecting/survey capability; do not duplicate that capability in the mining package.

**Power-audit-dependent allocation:** The main 3D printer produces I-beams for the solar-panel support/array structure and regolith-derived panels primarily needed for lava-tube construction. Its assignment to P1 or P2 is not settled. The audit must establish whether P1 can complete its work on the initial power infrastructure and whether P2 can operate the printer before the additional solar farm is commissioned. If the audit supports it, the printer and additional solar farm may move together to P2. Do not duplicate the audit, assume its outcome, or change mission data as part of this planning map.

**Blueprint/profile reconciliation gap — mounted-data review, 2026-12-27:** The mounted P1 profile exists at `missions/tasks/planetary-precursor-1/planetary-precursor-1_profile_v1.json` and references `planetary_precursor_manifest_v1.json`, but that manifest was reported missing on disk. The profile's `solar_primary` value describes the primary-power classification; it does not negate the owner-confirmed second fission unit for P1. The only P2 manifest identified in the supplied review is under `missions/archived_missions/lunar-precursor-2/lunar_precursor_2.json`; it lists an RTG and compact solar panels but no fission unit. Because this file is explicitly archived, it is historical evidence, not proof of the active P2 payload. The review did not identify an active P2 manifest. Treat the missing active P1 manifest reference and the unlocated active P2 manifest/fission representation as reconciliation gaps, not as revisions to the owner-confirmed allocation and not as authorization to invent or edit mission data. Verify exact active service, branch/commit, and local file state before any later data change. Do not assign a fission unit to the HLT Prototype; its separate RTG standby arrangement remains distinct unless the owner changes it.

**TEU/PVE energy-data caution:** The mounted TEU Mk1 and PVE Mk1 operational-data files separately expose `operational_properties.power_consumption_kw` values of 50 and 120, and deployment power values of 10 and 40 respectively. Their `consumables.energy` values (50 and 120 kWh) are a separate energy-consumption field; do not conflate those with the explicit kW fields. The mounted report does not establish cycle duration or reconcile these operational-data values with the older code constants/comments that describe kWh per cycle. Keep the data-model discrepancy open; identify which system consumes each field before calculating average or peak demand. PVE Mk2 is reported at 140 kW operating and 50 kW deployment; Mk3 exists but its content was not read in the supplied review.

The initial Luna build is a baseline, not a terminal settlement state. Continuing expansion—habitation, industry, mining, power, manufacturing, transport, and resource extraction—can proceed alongside PSR mining, Venus harvesting and methane production, lunar exports, and orbital construction as their actual dependencies and resource constraints permit. The L1 Depot → identical near-LEO Depot → L1 shipyards order remains the strategic orbital milestone order, not a universal serial queue.

Use the established baseline to identify only what remains unresolved: exact mission task/profile references, equipment compatibility and quantities, resource and power budgets, construction/commissioning dependencies, and verified software/data gaps. Keep confirmed decisions separate from the power-audit question and other open engineering details.


## Mounted lunar power-data reconciliation — review received 2026-12-27

The following is a **draft evidence record from the mounted-container review**, not a validated power design or permission to change GalaxyGame mission JSON. The review reports the active `web` container uses the bind mount host `./data/json-data` → container `/home/galaxy_game/app/data`. It reports the separate Compose `app` service is not running; the web container is the running service with the shared volume. Exact branch/commit and whether each host-side file is committed or locally modified still need to be recorded alongside any future source-level changes.

### Mission data gaps

- P1 profile: `missions/tasks/planetary-precursor-1/planetary-precursor-1_profile_v1.json`. It references `planetary_precursor_manifest_v1.json`, which the review reports does not exist on disk. This is a concrete missing-reference gap.
- P2 historical manifest: `missions/archived_missions/lunar-precursor-2/lunar_precursor_2.json`. The review reports RTG ×1 and compact solar ×10, but no fission unit. Because the path is under `archived_missions`, do not treat this as the active P2 payload; the supplied review did not locate an active P2 manifest. It does not supersede the owner-confirmed third fission allocation.
- P1's owner-confirmed second fission unit and P2's owner-confirmed third fission unit remain the planning baseline. Their active mission-data representation, delivery form, deployment method, radiator support, and commissioning sequence are unresolved.
- Prototype remains separate: RTG standby is not a fission allocation. Hull solar is bonded/optional fit, but “bonded” does not establish night generation.

### Power evidence and limits

- Reported current blueprint ratings include standard solar panel 500 kW; compact solar Mk1 3 kW; compact solar Mk2 4.1 kW; hull solar band 15 kW; fission unit 40 kWe; small fission unit 10 kWe (draft); RTG 125 W (deprecated); energy storage 500/750 kWh. Preserve blueprint maturity/status and rating conditions when using these values.
- Treat solar outputs as illuminated-condition/nameplate ratings unless source data explicitly defines availability. Do not count hull solar as an always-on night source. Storage nameplate capacity alone does not establish usable night energy or load support.
- Mounted TEU Mk1 / PVE Mk1 reports explicit operating fields of 50/120 kW and deployment fields of 10/40 kW. Their separate `consumables.energy` fields are 50/120 kWh. Cycle duration and the relationship between operational-data fields and legacy code constants remain unresolved. PVE Mk2 is reported at 140 kW operating and 50 kW deployment. PVE Mk3 was not read, so no value is established.
- The reported P2 known-load subtotal of 210 kW is **not verified**: its 40 kW shell-printer input comes from old-code data, while current PVE/TEU values come from mounted operational data. Do not publish it as a current simultaneous-load requirement until printer identity, source version, scheduling, and concurrency are verified.
- The 40 kW CAR-300 draw attributed to P1/Prototype is unsupported in the supplied evidence. Do not use it in a phase balance.
- Panel counts and deployment times are not enough to calculate usable generation or deployment schedule. Confirm exact panel variant, mounting/frame capacity, deployment concurrency, illumination window, losses, storage, and distribution limits.

### Required follow-up for the power audit

1. Preserve the P1 missing-manifest reference as an explicit data defect; trace the intended manifest naming/location and source history before proposing a repair.
2. Reconcile P1/P2 fission allocations to mission task/profile data without changing the owner-confirmed baseline or assuming the units are already deployable.
3. Read the PVE Mk3 file and the operational data for every construction, robot, and grid unit actually assigned to each phase.
4. Identify the current printer blueprint and operating/deployment requirements; separate it from the older shell-printer and basic/advanced printer records.
5. Build phase-specific balances using time-aligned loads and sources: bootstrap, grid commissioning, solar-farm construction, ISRU startup, and steady operations. Include P1's own construction/commissioning loads.
6. Model lunar-night support only after confirming fission availability, storage assignment and usable capacity, charge/discharge limits, conversion losses, and actual night loads.

Until these items are resolved, Prototype/P1/P2 balances remain incomplete. Do not change mission manifests, profiles, blueprints, code, or wiki architecture as part of this evidence reconciliation.


### Printer roles and timing — owner clarification, 2026-12-27

| Unit | Intended timing | Role |
|---|---|---|
| `3d_printed_fabricator_mk1` | Early | Main general-purpose 3D printer; produces I-beams, panels, and mixed structural pieces. P1/P2 assignment remains power-audit-dependent. |
| `regolith_shell_printer_mk*` (rename pending) | Early | Separate large-format/boom-mounted construction printer for protective shells, including tank-farm shells. “Shell Printer” is a working name, not an additional unit. |
| `planetary_i_beam_printing_unit` | Later | Dedicated industrial I-beam mass-production unit for sustained/continuous demand. It is not the early Main 3D Printer. |

The generic precursor first-printed solar-array support requirement is fulfilled by the early Main 3D Printer, subject to its unresolved P1/P2 allocation. Do not insert the later dedicated industrial I-beam unit into the early precursor payload merely because older generic documentation used that label. Keep the boom-mounted shell printer's shell-production role and power load separate from the Main 3D Printer.
