---
date: 2026-12-04
status: draft
priority: HIGH
type: planning
project: GalaxyGame
---

# Luna Mission Sequence and Legacy Extraction

## Objective

Reconcile the existing precursor-mission and first-human-mission plan against current wiki intent and verified application state. Extract reusable requirements and evidence from older tasks, then produce a mission/capability map that can drive small, coherent implementation phases.

## Scope

- Review the current mission sequence without replacing the documented plan wholesale.
- Extract useful material from completed, deprecated, superseded, backlog, and handoff files. Classify each source as: still-valid requirement, implemented capability/evidence, unresolved gap, obsolete assumption, duplicate, or historical-only context.
- Map each mission/capability to:
  - intended outcome and delivered/deployed equipment;
  - Earth-imported parts and consumables;
  - components and materials that may be manufactured locally;
  - resource, power, storage, safety, and infrastructure prerequisites;
  - mission setup and initial conditions;
  - code areas and JSON data that would need review or change;
  - existing Rake tasks/specs that can verify the capability;
  - dependencies and work that can proceed concurrently.
- Keep precursor preparation distinct from the first human mission. PSR ice mining starts with the first crew; the crew mission must bring the equipment and support needed to begin it.
- Keep Earth-supplied N₂ and CH₄ in the early plan. Do not put Venus/Titan harvesting into early precursor or first-human-mission dependencies.
- Include continued robotic lava-tube development after crew arrival as a concurrent workstream.
- Carry the fuel-production assessment into each relevant early mission rather than treating it as a later add-on.

## Explicit exclusions

- No application code changes.
- No edits to mission JSON, manifests, blueprints, or operational data.
- No Rake implementation changes.
- No dispatch or branch creation.
- Do not invent payload masses, production rates, hardware counts, or mission dates.

## Existing source material to inspect

- projects/galaxyGame/tasks/deprecated/2026-06-21-CRITICAL-FEATURE-LUNA-INITIAL-EQUIPMENT-PROVISIONING.md — useful manifest provisioning discovery (required_hardware, consumables, inventory seeding); original premise is obsolete and must not be revived.
- projects/galaxyGame/tasks/completed/2026-07/2026-07-17-HIGH-FEATURE-PRECURSOR-MISSION-PROFILE.md
- projects/galaxyGame/tasks/completed/2026-07/2026-07-17-HIGH-FEATURE-PRECURSOR-MISSION-MANIFEST.md
- projects/galaxyGame/tasks/completed/2026-07/2026-07-17-HIGH-FEATURE-PRECURSOR-MISSION-RAKE-PHASE1.md
- projects/galaxyGame/tasks/completed/2026-07/2026-07-17-HIGH-FEATURE-PRECURSOR-MISSION-RAKE-PHASE2.md
- projects/galaxyGame/summaries/2026-08-09-LUNA-MVP-VALIDATION-SYNTHESIS.md
- projects/galaxyGame/handoffs/session_handoff_2026-06-21_LUNA_PRECURSOR_STEP5_MANIFEST_V2_AND_MASS_CAPACITY_GAP.md
- projects/galaxyGame/handoffs/session_handoff_2026-07-01_PHASE_C_AND_LUNA_ISRU_DESIGN.md

## Initial source-extraction findings

These are useful starting findings, not a substitute for a full current-code and data audit:

- **Initial equipment provisioning:** The deprecated 2026-06-21 provisioning task has an obsolete premise (it assumed a missing resources section), but its correction is useful: the existing luna_mission.rake seeds inventory from manifest required_hardware and consumables. Do not invent a new initial_equipment/resources section without schema evidence.
- **Precursor manifest/profile:** The completed July 2026 profile/manifest tasks established data-driven phase/hardware mapping and task_affinity concepts. Their Titan/Venus delivery ordering and refuel assumptions are superseded. The July Phase 2 Rake synthesis explicitly says the ISRU step checked manifest outputs/presence rather than validating production quantities.
- **Luna asset inventory:** The 2026-08-24 industrial-asset audit is a useful inventory lead for TEU Mk1, PVE Mk1, regolith printers, solar/RTG and power distribution, communications, CAR-300 deployment robots, HRV-400 harvesters, RPR-200 miners, and the ECR-300 lava-tube constructor. It also reported gaps/unknown provenance for some higher-mark extractors and a CAR-300 operational-data path convention mismatch. Recheck current files and schemas before relying on this inventory.
- **Blueprint/operational-data loading:** The 2026-09-10 contract audit reported recursive blueprint and operational-data loaders rather than a settlement-specific manifest load list. Mission manifests still matter for mission cargo and initial inventory provisioning; do not confuse those two roles.
- **ISRU simulation history:** The 2026-08-09 Luna MVP synthesis found no useful TEU/PVE output in the simulation at that time and identified power/day-night and blueprint connection-schema gaps. Current code now contains TEU/PVE estimates in LunaOperationsSimulationService and data-driven rate estimation in AIManager::ISRUEvaluator, but these paths differ and require current mass-balance/integration verification.
- **Propellant research:** The 2026-07-24 propellant study states that its 0.1 extraction-rate multiplier is a game-economy scaling factor, not an engine performance equation. Do not use it to calculate hydrolox production or transport performance.
- **Historical sequencing:** The 2026-07-01 handoff and older Luna documents include Titan-first and early Venus assumptions, and treat PSR mining as late. Retain only still-valid technical detail; do not carry those sequencing decisions forward.

## Extracted mission and equipment inventory leads

The 2026-08-24 Lunar Industrial / Construction Asset State Audit and July 2026 precursor manifest work provide useful candidate groupings. Treat these as inventory leads, not approved payload assignments; recheck current blueprints, operational data, material inputs, and mission dependencies.

| Capability grouping | Existing inventory leads from the older audit | Mission-planning use / caution |
|---|---|---|
| Power and comms | RTG, solar array/compact panels, Solar Expansion Rig, Planetary Umbilical Hub, Planetary Power Management Unit, power distribution hub, comms equipment | Early precursor deliveries can establish power and communications. Verify power capacity, deployment order, day/night support, and actual unit data. |
| Landing and site preparation | Landing legs/radar, Surface Preparation Unit, landing-pad components | Verify which items support the HLT prototype landing versus later recurring cargo landings; do not assume a landing pad is mandatory until the profile confirms it. |
| Robotic deployment and construction | CAR-300 deployment robot, SMR-500 surveyor, HRV-400 resource harvester, RPR-200 miner, ACR-100/200 space constructors, ECR-300 lava-tube constructor | Candidate precursor and continuing robotic assets. Verify which units can operate at the Marius Hills site, perform PSR access/mining, seal the lava tube, and construct structures. |
| Habitat and storage | Inflatable habitat, greenhouse and general-purpose inflatable units; inflatable pressure and cryogenic tanks; multipurpose cryogenic storage; storage units | Supports human-readiness and imported gas/fuel storage. Early N₂/CH₄ remain Earth imports. Check tank compatibility and gas-specific storage requirements. |
| Regolith processing and fabrication | TEU Mk1, PVE Mk1, boom-mounted construction printer for tank-farm shells; Main 3D Printer for I-beams, regolith-derived panels, and other products | Candidate local material chain for settlement structures. Do not treat TEU/PVE regolith-volatiles processing as proof of PSR ice mining or water extraction. Verify inputs, yields, ports, power, and material recipes. |
| Fuel and volatile handling | LOX tanks, methane tanks, multipurpose cryogenic storage, volatiles storage, inflatable gas storage | Candidate storage assets. The audit did not establish a complete H₂ cryogenic storage/transfer chain; identify the actual hardware and its compatibility. |
| Robot support | Robot charging ports and support/storage units | Needed for continued robotic lava-tube and site work after crew arrival; map power and placement requirements. |

The older mission profile groups work as power/comms, ISRU deployment, gas processing, and robot logistics/site hardening. Preserve these as documented capability groupings for comparison, but do not force every activity into one linear schedule. The July manifest also maps hardware by phase and uses task_affinity; that pattern can help connect delivered units to their intended mission tasks.

**Critical distinction for the fuel plan:** the TEU/PVE assets in the older audit are regolith/volatile-processing equipment. Their presence does not prove that a dedicated PSR ice-mining system, water transport, water purification, or the full electrolysis-to-cryogenic-hydrolox chain exists. The first human mission's PSR mining equipment and supporting logistics must be explicitly identified.

## Existing code and validation entry points to inspect

- galaxy_game/lib/tasks/lunar_precursor_mission_validation.rake
- galaxy_game/lib/tasks/luna_mission.rake
- galaxy_game/lib/tasks/isru_production_validation.rake
- galaxy_game/lib/tasks/lunar_base_with_isru_pipeline.rake
- galaxy_game/lib/tasks/multi_mission_lunar_base_pipeline.rake
- galaxy_game/lib/tasks/lunar_base_pipeline.rake
- galaxy_game/lib/tasks/luna_operations_simulation.rake
- galaxy_game/lib/tasks/cislunar_infrastructure.rake
- galaxy_game/lib/tasks/structures_assembly_validation.rake
- Relevant mission services, missions_v2 profiles/manifests/tasks, and unit/production blueprints.

The July precursor Rake sequence currently includes Titan/Venus delivery before Luna ISRU and L1/LEO checks. Treat that as a code/documentation conflict to reconcile, not as the current mission plan. The older ISRU scripts contain duplicated or stubbed production logic and hardcoded estimates; determine which parts are reusable before relying on their output.

## Deliverables

1. Mission/capability matrix from the first robotic precursor through first crew arrival and initial PSR mining.
2. Separate concurrent-workstream/dependency map for lava-tube development, production, and post-arrival industrial logistics.
3. Legacy-source disposition table with file paths and reasons.
4. Existing Rake/spec inventory with reliable reuse candidates and known limitations.
5. Candidate feature-phase boundaries, each with a single feature objective; do not assign branches until the implementation scope is approved.
6. Wiki updates or precise proposed corrections for any remaining conflict, with unresolved issues added to NEEDS_REVIEW.md.

## Acceptance criteria

- Every existing mission step is accounted for or explicitly identified as obsolete/open.
- Equipment arrival and local-manufacturing assumptions are visible at the mission where they matter.
- PSR mining begins with the first human mission, not during robotic precursors.
- Fuel-production equipment and dependencies are included in early mission planning.
- Earth supplies initial N₂ and CH₄; Venus Mk2 and Titan Mk3 remain later programs.
- Concurrency is represented explicitly; only genuine dependencies are ordered.
- No duplicate Rake task is proposed without evidence that existing tasks cannot be reused.
- No implementation or raw JSON changes are made under this planning task.

## Owner direction — staged AI Manager authority and precursor construction (2026-12-25)

The operational Luna sequence is **Precursor Landing 1 → Precursor Landing 2 → First Human Mission**. The HLT Prototype is a separate bounded validation effort, not either precursor and not a substitute for the full deployment sequence.

The AI Manager has limited, planned responsibilities during the robotic precursor period. This is real asset deployment and work assignment, but it is not yet the full autonomous settlement economy. Map the exact allocation of work between the two precursor missions from the current prepared profiles, manifests, and wiki; do not invent phase assignments where the source material is unresolved.

The initial robotic construction capability map must include:

1. **Landing and access infrastructure:** prepare the landing pad, tank-farm pad, and access roads with the selected robotic equipment. Preserve the established need for a tank-farm pad before placing inflatable tanks. Determine the actual dependencies among landing pad, roads, tank-farm pad, and other site work from the mission/profile evidence; do not infer dimensions or construction rates.
2. **Lava-tube floor preparation:** establish a suitable supply and delivery path for depleted regolith from TEU/PVE processing or an appropriate stockpile. RH-100 is the bulldozer-like earthmoving unit: it spreads and levels the material. RS-100 is the sintering rover: it sinters the prepared floor, using its microwave attachment where selected. Keep bulk hauling distinct from RH-100; a separate hauler role is required if the verified logistics path needs one. Account for charging/working shifts and the available hub/port capacity rather than assuming continuous operation.
3. **Habitat-site prerequisite:** the lava-tube floor work must be complete before inflatable habitat setup begins. Habitat/tank setup then follows its actual manifest and task contract, including site, hub/power readiness, partial inflation, and regolith shell-printing requirements where specified. Do not hard-code an asset name or invent a manifest field; resolve the named target from the current mission data.
4. **Pre-crew readiness:** Precursor Landing 2 completes the required habitat and supporting extraction-infrastructure preparation so the initial occupied habitat is safe for the First Human Mission. Keep PSR ice mining out of both robotic precursors.

At the **First Human Mission**, crew arrival triggers a substantial expansion of AI Manager responsibility and starts the normal continuing settlement loop. The Manager then directs ongoing lava-tube buildout, scalable PSR ice mining and other resource harvesting, processing, storage, manufacturing, logistics, and Earth imports/exports. Locally produced and accumulated materials support construction of the L1 Depot and later cislunar infrastructure. Robotic construction continues in parallel with crew operations; the first human mission is not the end of the Luna buildout.

The capability matrix and dependency map must therefore distinguish bounded, mission-planned precursor assignments; habitat and crew-readiness gates; the post-human-landing expansion of Manager authority and the continuing settlement loop; and later industrial/orbital-depot material demand.

For every step, trace the intended task/profile reference, required asset and material inputs, authoritative operation, persisted result, and independent verification. Keep shared world-agnostic definitions under `missions/tasks_v2/` distinct from prepared Luna mission configuration under `missions_v2/`. Do not turn the mission-specific sequence into hard-coded generic AI Manager strategy.

## Owner clarification — fixed initial build and continuous Luna expansion (2026-12-27)

Treat the initial Luna architecture as mostly fixed. This planning task reconciles mission capability delivery, current evidence, implementation gaps, and unresolved engineering details against that baseline; it does not reopen the overall P1/P2/First Human Mission design.

- **Precursor 1:** tank farm, full power grid, ISRU, large-scale boom-mounted construction printer (formerly called the Shell Printer working name), and second fission unit.
- **Precursor 2:** lava-tube settlement setup and third fission unit.
- **First Human Mission:** crew arrival and the start of PSR ice mining. The PSR mining equipment belongs with this human-rated mission, not either robotic precursor.
- **Printer roles and timing must remain distinct:** `3d_printed_fabricator_mk1` is the early general-purpose Main 3D Printer for I-beams, panels, and mixed structural pieces; its P1/P2 assignment remains unresolved pending the power audit. `regolith_shell_printer_mk*` is a separate early large-format/boom-mounted printer for protective tank-farm shells; Shell Printer is its working name and rename is pending. `planetary_i_beam_printing_unit` is a later dedicated industrial unit for mass-producing I-beams when demand is continuous. Do not conflate the later dedicated unit with the early Main 3D Printer, and do not count either as the boom-mounted shell printer. Historical shell/basic/advanced printer records must be mapped to the correct current unit before their specifications or power figures are reused. Whether the Main 3D Printer and an additional solar farm must be commissioned in P1 or can move together to P2 is unresolved. Do not duplicate the audit or assume its outcome.

Luna's initial build is not a completed/capped settlement. Continuing habitat, industrial, mining, power, manufacturing, transport, and resource-production expansion can overlap with PSR operations, Venus harvesting/methane production, lunar exports, and orbital construction as actual dependencies permit. Preserve the strategic orbital milestone order—L1 Depot, identical near-LEO Depot, then L1 shipyards—without turning it into a global serial execution queue.

For the equipment-allocation deliverable, report the confirmed baseline separately from the audit-dependent printer/solar allocation. Do not force unresolved details into a mission assignment merely to make the matrix appear complete.


## Cross-document reconciliation note — generic precursor deployment sequence

The current `docs/wiki/technical/precursor_mission_deployment.md` describes a generic robotic deployment pattern (power/comms, regolith harvesting and feedstock qualification, then first printed solar-array support). The intended early printer for that support is the **Main 3D Printer** (`3d_printed_fabricator_mk1`), which also makes regolith-derived panels and mixed structural pieces. A separate later `planetary_i_beam_printing_unit` is intended for dedicated industrial I-beam mass production when demand is continuous; it is not the early general printer. The P1 boom-mounted construction printer (`regolith_shell_printer_mk*`) is a different early unit for protective tank-farm shells; Shell Printer was its working name. Keep these two assets and their power loads distinct. The generic pattern is not a fixed equipment sequence for every mission and must not overwrite the owner-confirmed P1/P2 baseline or settle the Main 3D Printer's P1/P2 allocation.
