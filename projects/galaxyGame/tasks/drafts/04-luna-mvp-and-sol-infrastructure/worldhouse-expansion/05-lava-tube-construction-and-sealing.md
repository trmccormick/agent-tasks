# Draft 05 — Marius Hills Lava-Tube Construction and Sealing

**Status:** Planning draft only. Do not promote or dispatch without review.

## Purpose

Plan the physical construction, enclosure, sealing, pressure testing, and commissioning work needed to develop the Marius Hills lava tube into a gas-retaining Worldhouse. The strategic intent to seal the tube is established. This task is to determine how to do it using the existing GalaxyGame construction, structure, material, unit, and mission systems.

This is a later Worldhouse-development workstream, not a prerequisite for the initial crew landing or first crew readiness.

## Source intent and mission-profile reconciliation

Use the active [Worldhouse Engineering wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/worldhouse_engineering.md) as the durable design-intent source. Review the supplied v1 profile families as historical implementation leads, not as authoritative current sequencing:

- The original `luna_base_establishment` profile focuses on power/comms, ISRU deployment, gas processing/storage, and robot logistics/site hardening. It does not define a complete lava-tube Worldhouse sealing buildout.
- The later `npc-base-deploy` material contains useful candidate work such as habitat-location preparation in the tube, skylight survey/framework work, I-beam production, shell printing, surface power, and tank-mount/tank-farm construction. Audit the newest relevant phase/task versions and manifests rather than copying old task lists or identifiers.
- The Mars settlement material is the more-developed historical Worldhouse example. Its structural/panel concepts are useful, but do not assume its planetary atmosphere, pressure strategy, quantities, or mission order apply unchanged to Luna.

The earlier crew-readiness split is important: the lava tube does **not** need to be sealed before the first crew arrives. The initial crew occupies independently pressurized inflatable habitats inside the tube. The broader tube enclosure and shared atmosphere are developed later when resources and construction capability justify the work.

## Confirmed design direction

- Use the Marius Hills lava tube as the first Luna Worldhouse reference site.
- Survey the tube, skylights, entrances, openings, and intended access routes; assess usable interior areas and the work zones that must remain accessible.
- Prepare/level the relevant interior work areas and provide the required power, logistics, and robot access.
- Develop the enclosure incrementally using locally manufactured components. Keep the regolith-printing chain separate from transparent-panel manufacture: 3D printers can produce basic regolith panels, a versatile panel product used across many construction and equipment applications, as well as I-beams; they do not produce the transparent glass panels.
- Where a lava-tube opening or enclosure section needs transparency for daylight, visibility, or another specific purpose, the first transparent layer is a basic glass-and-metal panel system using lunar glass and metal for the Luna reference build. This is a later construction capability, not an assumed early output of the base's initial 3D printers. Do not assume every opening or Worldhouse segment needs transparent glazing; opaque regolith panels, solar-generating panel assemblies, structural/armored covers, controlled access structures, and the natural rock boundary may be more appropriate elsewhere. Solar generation is a separate function from transparent glazing and should be represented as such unless a specific integrated assembly is supported by the design.
- Before installing that first transparent layer, establish and verify the enabling material and manufacturing capabilities: suitable metal production/refinement (including the required smelting/material-recovery capability), glass production/fabrication, panel assembly, and the associated feedstocks, power, logistics, and installation equipment. The exact chain, dependencies, and which existing facilities can provide each step must be audited; do not assume the required smelter or glass-fabrication capability is already available.
- Regolith printers produce basic regolith panels for many uses across the construction system, as well as I-beams and other supported printed components. Together, basic panels and I-beams are relatively straightforward starter construction options once suitable printer and feedstock capability is available. On Luna, abundant depleted regolith makes basic panel feedstock inexpensive. Additives or other constituents may be needed for particular applications, depending on the required properties and which materials are locally available; do not assume one universal recipe. Panels can serve many purposes, including walls and floors in a Worldhouse or other facility; I-beams provide a basic locally produced structural option. Both are reusable components across surface facilities, orbital structures, and spacecraft when the relevant structure or craft blueprint calls for them. They are not Worldhouse-only products, and their use in a particular application depends on that design's requirements. Basic panels cannot substitute for transparent glass-and-metal panel assemblies.
- For sections selected to use transparent glazing, the planned panel assembly has two stages: first install and validate a basic transparent panel layer; later add a higher-quality second transparent panel layer with an air gap between the layers. This applies only to those transparent sections, not to every Worldhouse segment or every covered opening. Other sections can use opaque regolith panels, structural/armored covers, or natural geological boundaries. Mars is the more-developed example of the dual-layer transparent approach, but the same broad concept is intended for selected Luna sections. Do not assume the exact panel materials or variants are identical at every location.
- The first layer must be a meaningful initial enclosure stage that can be inspected and sealed. Do not make the later premium layer a prerequisite for starting seal validation unless the structural or safety review demonstrates that it is necessary.
- The air gap belongs to the layered panel assembly. It is not the shared lava-tube atmosphere and must not be assumed to be an occupied or automatically pressurized space.
- Some enclosure sections may use photovoltaic panel assemblies to generate electricity for the settlement. Plan their electrical connection and interaction with settlement power storage/supply separately from transparent glazing and daylight collection.
- The Luna concept should also consider dedicated daylight-collection surfaces that capture available natural light and redirect it through fiber-optic distribution into selected Worldhouse areas. Treat this as passive optical collection/distribution, distinct from photovoltaic electricity generation; do not assume the same panel assembly performs both functions unless a specific integrated design supports it.
- The long-term lighting concept routes both collected natural daylight and artificial light into the settlement through a shared optical distribution network where practical. The sources remain distinct and independently controllable, but should be able to use common fiber-optic distribution runs and delivery points where the design supports it. Artificial lighting supplies controllable illumination when natural light is unavailable or insufficient and enables a managed 24-hour interior day/night cycle despite Luna's long external cycle. Consider zone-level source selection/blending, schedule control, optical distribution, power demand, and the needs of internal activities or biological systems; direct fixtures remain an option where more suitable. Do not assume collected daylight is continuously available or that solar electricity alone covers lighting demand at all hours. Treat this as a reusable settlement capability for most worlds, not a Luna-only feature: Mars has a near-Earth-length solar day (about 24 hours 39 minutes) and therefore needs less schedule adjustment, while Luna and other worlds with substantially different rotations or limited daylight make active control and supplementation more important.
- Seal panel joints, geological interfaces, skylight rims, entrances, penetrations, and service connections. Plan controlled access/airlock interfaces where required.
- After appropriate inspection and sealing work, introduce available test gas and raise the enclosed volume to a selected, structurally appropriate test pressure. The pressure differential is required to meaningfully test gas retention.
- Monitor pressure retention, leakage, structural movement, and the behavior of joints/interfaces. Isolate suspect sections, repair, and retest. An initial pass is not a permanent guarantee; maintain monitoring and repeat validation after expansion, repair, or degradation.
- On Luna, do not assume enough gas exists to bring the full tube to habitat pressure during initial commissioning. Use an achievable low positive test/initial operating pressure based on available stored, produced, recovered, or imported gas, then raise pressure as gas inventory grows.
- Capture and recycle gases released by habitats, life support, and compatible industrial operations where the systems support it. Keep the Worldhouse gas inventory distinct from the independently life-supported starter habitats.
- The shared tube atmosphere does not need to be breathable to begin pressure testing or to operate as an industrial Worldhouse. Final atmospheric composition is a later, resource- and demand-driven program.
- Keep human-rated habitat pressure and Worldhouse shared-volume pressure as distinct state/configuration values. Do not assume the tube's initial pressure equals habitat pressure.

## Existing example hardware to audit

The current v1 hardware examples already contain several relevant concepts. Treat these as existing candidate assets to inspect and reconcile, not as automatically approved final designs or as proof that the complete two-layer assembly is implemented.

- `basic_transparent_crater_tube_cover_array` — component blueprint for an early modular transparent cover. It includes transparent glazing plus frame/support and sealing materials. Treat any printed frame or regolith-composite elements as structural components only; the transparent glazing itself requires glass manufacture/fabrication and must not be described as 3D-printed. Audit the actual production dependencies and variant definitions.
- `basic_crater_tube_cover_array` — operational-style infrastructure concept combining regolith-printed I-beams/structural members with separately manufactured reinforced transparent panels, anchoring, monitoring, and repair support. Audit its schema and implementation status; do not assume its stated dimensions, capacities, or automation are validated by the current simulation.
- `transparent_cover_panel` — locally sourced panel concept using silicate glass, aluminum frame, ceramic composite, and local regolith, with standard, enhanced-clarity, heavy-duty, and thermal-optimized variants. This is a glass/metal fabrication product, not a 3D-printer output. The enhanced-clarity variant is a possible higher-quality panel candidate, but the source does not define it as the later second layer.
- `sealed_lava_tube_cover` — a separate entrance/access-control concept with framework, airlocks, hangar/cargo access, and utility integration. Consider it for sealing and controlling entrances, not as a substitute for the broad transparent skylight/opening cover array.
- `3d_printed_ibeam_mk5` and `3d_printed_regolith_panel_mk5` — later advanced structural component examples using regolith composite, aluminum alloy, binding agent, nano-additives, and CNT powder or fiber. Check their technology and material prerequisites before assigning them to the initial Luna enclosure stage; they may represent a later upgrade rather than early available hardware.
- `basic_structural_components_bp` — basic aluminum structural elements that may be relevant to early supports, subject to checking how the generic component blueprint is consumed by construction systems.

**Important gap to resolve:** These examples describe individual panels, cover arrays, structural members, and entrance covers. They do not, by themselves, specify a complete staged dual-layer installation with a defined inter-layer air gap. The task must determine whether the second layer can reuse an existing panel/array pattern with separate mounting and spacing components, or whether a distinct assembly/operational representation is actually needed. Do not claim that the air gap is already implemented. Also do not assume the gap is sealed, evacuated, pressurized, or connected to the Worldhouse atmosphere; its treatment remains to be determined from the design and code audit.

## Manufacturing dependencies and location-specific panel selection

Treat the first transparent-panel installation as dependent on an advanced local manufacturing buildout, not as part of the initial regolith-printing capability. For the Luna reference site, the intended basic transparent panels primarily use lunar glass and metal. The task must trace the actual feedstock and production chain, including the required smelting/material recovery, metal processing, glass production/fabrication, panel assembly, power, transport, and installation capabilities. Identify which facilities and units already exist, which are planned in the separate lunar construction/ISRU drafts, and which are genuine gaps. Do not invent a facility or assume that a named unit is implemented merely because a blueprint exists.

Keep the manufacturing roles distinct:
- 3D printers produce basic regolith panels, a general-purpose panel product used for many applications, as well as I-beams and other supported printed components, subject to their actual feedstock and technology requirements.
- Transparent panels are manufactured from glass and metal through the appropriate processing and assembly chain; they are not printed by the regolith printers.
- Structural regolith components can support the transparent enclosure but do not replace its transparent panels.

The schedule may therefore allow site preparation, general-purpose regolith panel production, and suitable regolith structural-member production to proceed earlier. Only the selected sections that actually require transparent glazing need to wait for the advanced glass/metal material and fabrication capabilities. Do not make the entire Worldhouse project wait on the transparent-panel chain if independent enclosure and preparatory work can proceed safely.

Do not assume a single panel specification applies everywhere. Compare the needs of the actual host location and intended use before selecting materials or variants. The Luna basic glass-and-metal first layer is the current reference case; Mars and other locations may require different glazing, support, insulation, radiation protection, thermal performance, or enclosure arrangements. The later higher-quality second layer and inter-layer air gap remain a separate upgrade stage.

## Planning questions and required investigation

1. **Site and geometry:** What do the existing lava-tube feature model and Worldhouse/segment models represent about openings, segments, coverable surfaces, and access? What site survey information is missing?
2. **Enclosure segmentation:** Which skylights, entrances, and openings can be treated as separate coverable/isolatable sections? What sequence permits incremental construction without blocking robot or crew access?
3. **Support structure:** Identify the actual support/bracing and anchoring needs. Determine whether existing regolith I-beam and basic regolith-panel printing, plus metal components, cover them. Remember that basic regolith panels have broader uses than enclosure supports, and keep them distinct from transparent glazing. Do not invent dimensions, loads, or material quantities.
4. **Panel selection, stages, and manufacturing chain:** Determine which openings or enclosure sections actually need transparent glazing, which can use solar-generating panel assemblies, and which are better served by opaque regolith panels, structural/armored covers, controlled access structures, or the natural geological boundary. For selected transparent sections, define the Luna first basic glass-and-metal layer and the later higher-quality second layer with an air gap. Trace the prerequisite smelting/material recovery, glass and metal production, panel fabrication/assembly, and installation capabilities. Determine how each type of section is supported, sealed, inspected, accessed, repaired, and replaced. Clarify whether the air gap is sealed, vented, monitored, or otherwise managed; do not assume. Compare panel needs by location rather than treating the Luna solution as universal.
5. **Interfaces and seals:** Identify joints, panel edges, irregular geological interfaces, access hatches, airlocks, service penetrations, and transitions between panel and rock/support structures.
6. **Construction equipment and logistics:** Audit the existing unit/robot, shell printer, I-beam printer, materials, power, cargo, and construction-task capabilities. Identify only genuine missing capabilities.
7. **Pressure testing:** Determine how test gas is sourced and tracked; how pressure is introduced and measured; what leak/retention observations the simulation can represent; how a failed section is isolated, repaired, and retested. Numerical acceptance thresholds remain open and must not be fabricated.
8. **Atmospheric development interface:** Show how the sealed tube transitions from test pressure to a controlled low positive pressure and later pressure/composition growth as gas inventory becomes available. Do not turn this construction task into the full gas-processing/atmosphere-management design.
9. **Operations and safety:** Plan pressure monitoring, leak detection, isolation zones, access control, breach response, maintenance, and revalidation as the enclosure expands or ages.
10. **Data and code fit:** Inspect the current Worldhouse, WorldhouseSegment, LavaTube, construction-covering, and lava-tube pressurization implementations. Report where existing models/services support the plan and where a specific gap or mismatch exists. Do not implement schema or code changes in this planning task.

## Expected outputs

- A concise construction concept and dependency map for the Marius Hills lava tube.
- A staged work breakdown that distinguishes survey/site preparation, support installation, first transparent panel layer, sealing, initial pressure test, later second-layer/air-gap upgrade, and ongoing monitoring.
- An inventory of reusable existing tasks, units, structures, materials, blueprints, operational-data patterns, and services.
- A list of genuine capability gaps, each tied to evidence in current code/data/wiki.
- A clear separation between the initial crew habitat mission and later Worldhouse construction.
- Recommendations for thin follow-on draft tasks only where separate work is justified (for example, panel assembly design, seal/pressure-test simulation, or atmospheric operations integration).
- Updates proposed for the Worldhouse wiki only after findings are reconciled; this task itself is planning-only.

## Boundaries

- Do not edit mission JSON, blueprints, operational data, code, or Rake tests.
- Do not convert historical Mars numbers, Luna timelines, or v1 task sequences into current requirements.
- Do not treat tube sealing as optional or reopen the strategic decision to seal.
- Do not require full-tube sealing before first crew arrival.
- Do not require breathable atmosphere or full habitat-level pressure for the first seal test.
- Do not assume the second premium panel layer must be installed before the first layer can be sealed and pressure-tested.
- Do not describe transparent glass panels as 3D-printed. Regolith printers produce the general-purpose basic regolith panel used across many applications, plus I-beams; transparent glass-and-metal panels require their own manufacturing chain.
- Do not schedule first-layer transparent panel installation before the required glass, metal, smelting/material-recovery, panel-fabrication, and assembly capabilities are available and verified.
- Do not assume every Worldhouse section needs transparent panels, solar-generating panels, or one panel material/design; select each section according to its function and location.
- Do not invent pressure targets, leak tolerances, panel dimensions, structural loads, construction rates, gas quantities, or cost figures.
- Reuse the existing generic structure blueprint and operational-data templates for structures where appropriate; do not introduce a universal Worldhouse shell schema without demonstrating a real representation gap.

## Completion criteria

The draft is ready for human review when it contains an evidence-backed construction sequence, reconciles the v1 profiles against current wiki intent and code, identifies dependencies on existing lunar construction/ISRU capabilities, and clearly separates first-layer commissioning from the later dual-layer upgrade. It must leave unresolved engineering values explicitly unresolved.
