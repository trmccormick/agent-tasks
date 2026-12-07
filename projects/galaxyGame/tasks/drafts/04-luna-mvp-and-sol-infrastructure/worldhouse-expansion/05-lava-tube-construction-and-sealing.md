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
- Develop the enclosure incrementally using locally manufactured supports and panels where practical, with regolith-derived I-beams and shell/panel fabrication treated as candidate enabling capabilities to verify.
- The planned transparent enclosure uses two stages: first install a basic transparent panel layer; later add a higher-quality second panel layer with an air gap between the layers. Mars is the more-developed example of this approach, but the same dual-layer concept is intended for Luna.
- The first layer must be a meaningful initial enclosure stage that can be inspected and sealed. Do not make the later premium layer a prerequisite for starting seal validation unless the structural or safety review demonstrates that it is necessary.
- The air gap belongs to the layered panel assembly. It is not the shared lava-tube atmosphere and must not be assumed to be an occupied or automatically pressurized space.
- Seal panel joints, geological interfaces, skylight rims, entrances, penetrations, and service connections. Plan controlled access/airlock interfaces where required.
- After appropriate inspection and sealing work, introduce available test gas and raise the enclosed volume to a selected, structurally appropriate test pressure. The pressure differential is required to meaningfully test gas retention.
- Monitor pressure retention, leakage, structural movement, and the behavior of joints/interfaces. Isolate suspect sections, repair, and retest. An initial pass is not a permanent guarantee; maintain monitoring and repeat validation after expansion, repair, or degradation.
- On Luna, do not assume enough gas exists to bring the full tube to habitat pressure during initial commissioning. Use an achievable low positive test/initial operating pressure based on available stored, produced, recovered, or imported gas, then raise pressure as gas inventory grows.
- Capture and recycle gases released by habitats, life support, and compatible industrial operations where the systems support it. Keep the Worldhouse gas inventory distinct from the independently life-supported starter habitats.
- The shared tube atmosphere does not need to be breathable to begin pressure testing or to operate as an industrial Worldhouse. Final atmospheric composition is a later, resource- and demand-driven program.
- Keep human-rated habitat pressure and Worldhouse shared-volume pressure as distinct state/configuration values. Do not assume the tube's initial pressure equals habitat pressure.

## Planning questions and required investigation

1. **Site and geometry:** What do the existing lava-tube feature model and Worldhouse/segment models represent about openings, segments, coverable surfaces, and access? What site survey information is missing?
2. **Enclosure segmentation:** Which skylights, entrances, and openings can be treated as separate coverable/isolatable sections? What sequence permits incremental construction without blocking robot or crew access?
3. **Support structure:** Identify the actual support/bracing and anchoring needs. Determine whether existing I-beam production and structure construction patterns cover them. Do not invent dimensions, loads, or material quantities.
4. **Panel stages:** Define the first basic transparent panel layer and the later higher-quality second layer with an air gap. Determine how each layer is supported, sealed, inspected, accessed, repaired, and replaced. Clarify whether the air gap is sealed, vented, monitored, or otherwise managed; do not assume.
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
- Do not invent pressure targets, leak tolerances, panel dimensions, structural loads, construction rates, gas quantities, or cost figures.
- Reuse the existing generic structure blueprint and operational-data templates for structures where appropriate; do not introduce a universal Worldhouse shell schema without demonstrating a real representation gap.

## Completion criteria

The draft is ready for human review when it contains an evidence-backed construction sequence, reconciles the v1 profiles against current wiki intent and code, identifies dependencies on existing lunar construction/ISRU capabilities, and clearly separates first-layer commissioning from the later dual-layer upgrade. It must leave unresolved engineering values explicitly unresolved.
