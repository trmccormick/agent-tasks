---
date: 2026-12-07
status: draft
review_state: final_consolidated
priority: MEDIUM
type: planning
project: GalaxyGame
---

# Plan Construction, Sealing, and Pressure Validation of the Marius Hills Lava Tube

**Status:** Final consolidated planning specification. It is not awaiting another independent draft-review round. Implementation and mission changes remain subject to Tracy's dispatch authorization.

## Objective

Define a practical, evidence-based construction workflow for turning the Marius Hills lava tube at the established Luna base site (14.1°N, 58.2°W; `Structures::LavaTube`) into a sealed, gas-retaining Worldhouse.

This is the missing physical-enclosure workstream between the current Luna base setup and later expansion inside the tube. The strategic decision to seal the tube is established. This task determines how existing game systems, units, materials, and construction workflows can accomplish it without inventing a new generic structure model or assuming that the entire tube is initially pressurized to habitat conditions.

This is a planning and implementation-readiness audit. It does not authorize code, mission-profile, blueprint, operational-data, or Rake changes.

## Source material to review

Use the uploaded v1 mission packages as historical design inputs, not as automatically authoritative or internally consistent specifications:

- **Luna Base Establishment** — `luna_settlement_profile_v1.json` and its four referenced phases. It establishes power/comms, ISRU deployment, gas separation/storage, and robot-logistics/site-hardening. Its success conditions include ISRU production and a leveled construction zone, but it does not include a lava-tube enclosure/sealing phase.
- **NPC Base Deployment** — `npc_base_deploy_profile_v1.1.json` references `initial_setup_phase_1_v1.1.json`, `initial_regolith_processing_phase_2_v1.4.json`, and `infrastructure_construction_phase_3_v1.3.json`. The referenced setup provides mapping robots, PVE/TEU, an I-beam printer, and inflatable habitats; the referenced infrastructure phase uses the printer for the solar-array framework and adds robot charging ports. The package also contains `infrastructure_construction_phase_3_v1.4.json` (an unreferenced variant with regolith shell printing) and `infrastructure_construction_phase_4_v1.json` (an additional, unreferenced prelude with habitat-site preparation and skylight survey/framework work). Treat those as historical design leads only until their status is reconciled; do not imply that they are part of the active v1.1 profile.
- **Mars Settlement** — especially `mars_genesis_phase4_worldhouse_construction.json`. It separates structural framework, panel/enclosure installation, seal-integrity testing, and subsequent pressurization. Its Valles Marineris scale, canyon-spanning dual-panel arrangement, material quantities, pressure values, atmospheric recipe, and construction durations are Mars-specific historical proposals; do not copy them into the lunar lava-tube design.

Record which source elements are reusable, location-specific, inconsistent with current wiki intent, or unsupported by current code/data.

## AccessPoint architecture prerequisite

Use the feature/structure boundary established in `2026-12-20-HIGH-ARCHITECTURE-ACCESS-POINT-AND-LAVA-TUBE-LIFECYCLE.md` and the active Worldhouse Engineering wiki. Natural openings are `CelestialBodies::Features::AccessPoint` records; airlocks, seals, hangars, connector tunnels, supports, and other engineered hardware are structures associated with the relevant feature. Construction operations belong to jobs/services. Do not use or preserve the legacy `Structures::AccessPoint` / `conversion_status` model. Complete that code migration before implementing construction consumers that depend on it. This is a development-stage code/schema migration; there is no persisted production data to convert or backfill. Reconcile only actual development fixtures, seeds, and operational-data references found.

## Established design constraints

- The initial Luna settlement is at Marius Hills Skylight, 14.1°N 58.2°W, using `Structures::LavaTube`.
- Initial crew occupancy is supported by independently life-supported inflatable habitat modules. The baseline is six crew, with the planned follow-on six at six months.
- Robotic construction and sealing may continue after crew arrival, provided work zones, access, and safety boundaries are addressed. Starter habitats do not mean the entire tube is already sealed or human-rated.
- The lava tube's natural geology supplies most of the enclosing volume. Do not design it as a Mars-style roof over an open canyon. Focus on actual openings, skylights, entrances, access routes, defects, and any sections requiring stabilization or reinforcement.
- Sealing is required Worldhouse intent. The design work concerns construction method, materials, interfaces, validation, and maintenance—not whether to seal.
- Luna has no useful ambient atmosphere to capture. Test and operating gas must come from available stored, recovered, produced, or imported inventory.
- The shared tube does not need an initial breathable atmosphere or habitat-level bulk pressure. Use a controlled, low positive test/early operating pressure appropriate to available gas and structural limits. Increase pressure only as gas inventory and validation permit.
- A pressure test is required to evaluate whether the enclosure retains gas under load. Test pressure is not automatically the final operating pressure. A successful test at one pressure does not certify the tube for a higher pressure.
- Inflatable habitats and other independently life-supported spaces retain their own pressure boundaries. The shared Worldhouse environment and each internal structure remain distinct assets and operating contexts.
- Reuse the existing generic structure and operational-data templates, Worldhouse/WorldhouseSegment and geological-feature models, construction jobs, covering services, and lava-tube pressurization facilities where they fit. Do not create a competing enclosure abstraction without evidence that the current model cannot represent the requirement.

## Panel, lighting, and manufacturing design direction

- The natural geology supplies most of the enclosure. Do not assume every opening or Worldhouse segment needs transparent glazing; opaque regolith panels, structural/armored covers, controlled-access structures, solar-generating panel assemblies, and sound natural rock boundaries may be more appropriate depending on function.
- Regolith printers produce basic regolith panels for broad construction uses and I-beams/other supported printed components. These are reusable across surface facilities, orbital structures, and spacecraft when the relevant blueprint calls for them; they are not Worldhouse-only products. Feedstock is relatively straightforward on Luna, but application-specific additives or constituents may be required. Do not assume one universal recipe.
- Transparent glazing is a separate glass-and-metal product, not a regolith-printer output. For selected Luna sections, the first transparent layer is a basic lunar-glass-and-metal panel system. Its installation depends on verified glass and metal feedstocks, smelting/material recovery where required, processing, fabrication, assembly, power, transport, and installation capabilities. Site preparation and suitable regolith component production can proceed independently where safe; do not make the entire Worldhouse project wait for transparent-panel capability.
- The planned transparent-panel upgrade has two stages: install and validate the basic first layer, then add a higher-quality second transparent layer with an inter-layer air gap. This applies only to selected transparent sections. The air gap belongs to the panel assembly, not the shared Worldhouse atmosphere; do not assume it is sealed, evacuated, pressurized, occupied, or connected to the tube atmosphere. Determine whether existing panel/array patterns can represent the second layer with separate mounting/spacing components or whether a specific representation gap exists.
- Photovoltaic panel assemblies generate settlement electricity; passive daylight-collection surfaces capture and redirect natural light through fiber-optic distribution. These are separate functions from transparent glazing and from each other unless an explicitly supported integrated design is found. Plan their electrical and optical distribution interfaces separately.
- The long-term lighting direction is to route collected natural daylight and artificial light through a shared optical distribution network where practical, with independent source control and zone-level blending/scheduling. Artificial lighting supports a managed interior day/night cycle during Luna's long night or when natural light is insufficient. Direct fixtures remain appropriate where more suitable. Treat this as reusable settlement infrastructure adapted to local daylight, terrain, and rotation; Mars' near-Earth day length is a useful comparison, not a reason to omit the capability elsewhere.
- Do not assume one panel specification applies across all worlds or even every section of this tube. Select materials and variants based on the actual host environment and use; do not transfer Mars-specific quantities, materials, pressure values, or schedules into the Luna design.

## Existing hardware and blueprint candidates to audit

These are candidate assets, not proof that the complete assemblies or workflows are implemented:

- `basic_transparent_crater_tube_cover_array` — modular transparent cover concept with glazing, frame/support, and sealing materials. Printed/regolith elements are structural only; transparent glazing requires glass manufacture/fabrication.
- `basic_crater_tube_cover_array` — concept combining regolith-printed structural members with separately manufactured reinforced transparent panels, anchoring, monitoring, and repair support. Verify schema and implementation; do not treat stated dimensions/capacities as validated.
- `transparent_cover_panel` — glass/metal panel concept with multiple variants. An enhanced-clarity variant may be a candidate for a later layer, but is not defined as that layer by the source.
- `sealed_lava_tube_cover` — entrance/access-control concept with framework, airlocks, hangar/cargo access, and utilities. Treat it as an entrance interface, not as a replacement for broad skylight/opening cover arrays.
- `3d_printed_ibeam_mk5` and `3d_printed_regolith_panel_mk5` — advanced printed structural examples with additional material/technology prerequisites; do not assume they are early Luna capabilities.
- `basic_structural_components_bp` — candidate basic aluminum structural elements; verify how the generic component blueprint is consumed.

The candidate assets do not by themselves establish a complete two-layer installation or the inter-layer air-gap representation. Confirm the actual code/data path before creating a new assembly abstraction.

## Work required

1. **Audit current implementation and data.**
   - Inspect `Structures::LavaTube`, `Structures::Worldhouse`, `Structures::WorldhouseSegment`, geological-feature suitability/conversion, segment covering, construction-job creation, sealing checks, and lava-tube pressurization services.
   - Confirm what is represented for tube openings, skylights, access points, segments, enclosure progress, seal status, gas inventory, pressure, leak checks, and repair.
   - Check the known suitability mismatch between the Worldhouse model's accepted feature types and the generic feature conversion path. Classify it as an implementation gap or design question; do not silently redefine intent.
   - Inspect existing task_v2 tasks and current mission profiles before proposing new generic tasks. Reuse existing task definitions where they already express a needed capability.

2. **Establish the physical survey and construction boundary.**
   - Identify the information needed from mapping/survey robots to characterize the tube, skylights, entrances, secondary openings, geometry, structural condition, hazards, and access.
   - Determine how survey results drive the enclosure plan and identify any sections requiring stabilization or support before sealing.
   - Separate the natural geological boundary from engineered closure components. Avoid assuming every surface inside the tube needs a new pressure shell.
   - Define controlled access and construction staging so the occupied starter habitat can remain independent while work continues.

3. **Plan the enclosure construction workflow.**
   - Identify which existing units, rigs, robots, printers, construction jobs, materials, and utilities can perform each part of the work.
   - Evaluate support/anchoring or local reinforcement only where survey and current design require it.
   - Plan closure of skylights, entrances, openings, and other leakage paths using appropriate frames, panels/barriers, joints, seals, and controlled-access interfaces.
   - Determine whether the tube should be divided into sealable/isolatable sections for construction, inspection, testing, and future repair.
   - Reuse regolith-derived I-beams, shell-printing, panel, and assembly capabilities where supported. Do not assume the Mars aerogel dual-panel system is the lunar solution.
   - Identify imported enabling equipment versus materials that can be supplied by existing Luna ISRU and manufacturing chains. Do not make the smelter a prerequisite unless the material audit demonstrates that it is required.

4. **Define commissioning and pressure-based seal testing.**
   - Specify pre-pressure inspection and non-pressure checks before introducing gas.
   - Identify a suitable test-gas source and transfer/compression capability using available or planned Luna gas inventories. Do not invent gas quantities or pressure values.
   - Define how pressure is introduced and monitored, how leakage and pressure retention are evaluated, and how structural behavior and seals/interfaces are inspected under load.
   - Determine how to isolate a suspect section, repair defects, and repeat validation.
   - State explicitly that test pressure is selected for available gas and structural limits; it is not assumed to be final Worldhouse pressure or breathable.
   - Define continued monitoring after initial acceptance and repeat validation after repairs, expansion, or pressure increases.
   - Keep pressure testing distinct from long-term atmospheric development and final gas-composition tuning.

5. **Connect the sealed tube to later Worldhouse operation.**
   - Identify gas capture/recovery paths from starter habitats, life support, and compatible industrial operations; include storage, recycling, leak detection, pressure regulation, and controlled isolation.
   - Keep the shared tube's early low positive pressure separate from independently pressurized starter habitats.
   - Describe how later pressure increases are gated by gas inventory and renewed structural/seal validation.
   - Do not assume the shared atmosphere is breathable or that oxygen generation alone establishes a usable atmosphere.

6. **Reconcile and propose reusable task structure.**
   - Map the physical work to generic tasks and existing mission-task patterns; avoid one-off task definitions that duplicate existing survey, deploy, print, assemble, connect, inspect, or resource-handling tasks.
   - Identify genuine dependencies: survey and prerequisite utilities/equipment before construction; enclosure completion before pressure testing; pressure-test acceptance before treating the tube as commissioned for gas retention.
   - Allow parallel preparation where possible without forcing all Luna settlement development into one rigid sequence.
   - Identify what belongs in the durable Worldhouse wiki versus thin task files.

## Deliverables

- A concise implementation audit of current lava-tube/Worldhouse construction and pressurization paths.
- A Marius Hills lava-tube enclosure concept showing natural boundaries, openings to close, any required support, controlled access, and possible isolation sections.
- A construction capability/material map identifying reusable units, tasks, jobs, templates, and genuine gaps.
- A commissioning and pressure-test workflow covering prechecks, selected test pressure, monitoring, repair/retest, acceptance, and ongoing validation.
- A clear separation between tube construction/sealing, pressure-based integrity testing, low-pressure gas retention, and later atmospheric development.
- A proposed reusable mission/task pattern and evidence-based follow-up implementation tasks, if needed.
- A source-reconciliation note explaining what was reused or rejected from the three v1 mission packages and why.

## Acceptance criteria

- [ ] The design is specific to the Marius Hills lunar lava tube and does not copy Mars canyon-scale construction.
- [ ] Current Luna base-establishment phases are reused for power, ISRU, gas storage, robot logistics, and site preparation where appropriate.
- [ ] NPC deployment precedents are audited without assuming every packaged phase is part of the active profile.
- [ ] Natural geology is treated as the primary host boundary; engineered work focuses on openings, interfaces, defects, and demonstrated reinforcement needs.
- [ ] Tube sealing is treated as established intent.
- [ ] The workflow includes pressure-based seal testing before long-term atmospheric conditioning.
- [ ] Luna's initial test/operating pressure is controlled and gas-limited; no habitat-level bulk pressurization or breathable atmosphere is assumed.
- [ ] Pressure retention, leakage, structural behavior, repair/retest, and ongoing monitoring are addressed.
- [ ] A pass at one test pressure is not treated as certification for higher pressure.
- [ ] Starter habitats remain independently life-supported and can coexist with robotic construction under defined separation controls.
- [ ] Existing models, templates, task definitions, and services are reused where possible.
- [ ] No unsupported pressure, leak-rate, gas-inventory, material-quantity, power, or schedule values are invented.
- [ ] No code, mission JSON, blueprint, operational-data, or Rake files are changed by this planning task.

## Out of scope

- Detailed internal-structure portfolio (covered by draft 02).
- Detailed shared settlement utilities (covered by draft 03).
- Lunar construction/service facility design (covered by its separate draft).
- Smelter and mineral-recovery chain design (covered by its separate draft).
- Mars Worldhouse construction or planetary atmospheric enrichment.
- Implementing the construction or pressurization workflow.
