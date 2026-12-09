# HLT Prototype Review and Mk1 / Mk2 / Mk3 Design Research

**Date:** 2026-12-08  
**Purpose:** Preserve the review of Claude's HLT Prototype summary and the real-world design research needed for Claude's next Mk1/Mk2/Mk3 design pass.

## 1. Claude's HLT Prototype summary — review

Claude's draft `heavy_lift_transport_prototype_bp.json` was based on the existing craft blueprint and retained the original ID and template v1.6.

Changes described in the summary:
- External unit ports increased from 1 to 5:
  - 3 retractable landing legs
  - 1 landing radar
  - 1 solar expansion unit
- An `external_equipment_mounts` list was added to document intent, but the engine does not currently read that list.
- Rig ports remain 0 because the solar assembly is modeled as a unit.
- Modules, empty mass (163,000 kg), payload, and internal ports were left unchanged.
- The solar expansion unit and landing radar did not have corresponding blueprints at the time of the summary.
- It remains unresolved whether the 163 t empty mass includes the reported 16.5 t landing legs.

Claude needed a local inventory of actual engine, tank, navigation, power, and landing equipment files before completing the prototype fit review.

### Prototype data issues to reconcile

- The operational-data record reviewed was version 1.7 using the `craft_operational_data` template.
- Its `modules` and `rigs` arrays were empty.
- Its `recommended_fit` listed:
  - `methane_engine` ×6
  - `lox_tank` ×1
  - `methane_tank` ×1
  - `retractable_landing_legs` ×1
  - `navigation_unit` ×1
  - `power_distribution_unit` ×1
- It listed 130 kW power consumption and 210 kW waste heat.
- It did not establish craft dimensions, dry mass, tank capacity, maximum payload, or engine thrust.
- The plural `retractable_landing_legs` ×1 conflicts with the owner-established singular equipment ID `retractable_landing_leg`, quantity 3. Do not silently normalize this; verify and record the mismatch.
- `recommended_fit` should not be treated as a complete mission cargo manifest.
- The manifest reviewed separately had 10 inventory entries / 14 physical units. It listed Solar Expansion Rig ×1 and four separate `solar_panel_mk1` panels. The rig is the mounting frame; the panels are separate items.
- Verify the panel mass, packed dimensions, rig dimensions, fit, and mounting compatibility. The current blueprint's zero rig ports and solar expansion unit port need to be reconciled with the actual equipment model.

The prototype fit review must use the current local JSON and equipment definitions. The summary alone does not establish that the draft blueprint is physically complete.

## 2. Scope for the next design review

The design subject is the **spacecraft / upper stage itself**, not the complete Starship/Super Heavy launch stack. The booster is outside this review.

Assess:
- Upper-stage external dimensions and usable internal cargo envelope.
- Cargo bay access and packed equipment dimensions.
- Equipment, tank, engine-bay, structural, and payload-space conflicts.
- Cargo mass and equipment mass.
- Which components are internal, external, deployable, or mounted.
- What is actually known versus estimated or still undecided.

Do not use full-stack height as the spacecraft height. Do not assume the entire geometric cylinder is usable cargo volume; tanks, structure, engine area, headers, and access clearances occupy space.

Do not confuse GalaxyGame HLT Mk1/Mk2/Mk3 with SpaceX Starship Block 1/2/3. SpaceX block numbers refer to real-world vehicle development generations; GalaxyGame marks describe in-game vehicle tiers and roles.

## 3. Real-world reference: Starship upper stage

SpaceX's public vehicle information for the V3 spacecraft gives:
- Spacecraft height: 52 m.
- Diameter: 9 m.
- Propellant capacity: 1,600 tonnes.
- Six engines: three sea-level and three vacuum-optimized.
- Published payload capability: 100+ tonnes.

A SpaceX Starship User's Guide from 2020 gives a 9 m outer diameter, an 8 m payload dynamic envelope, and an extended payload volume for payloads up to 22 m high. Treat this as a preliminary design reference, not a verified current internal cargo-bay drawing.

Important limitation: SpaceX does not publicly provide a complete current internal cargo-bay geometry or detailed usable-volume drawing. The 8 m diameter / 22 m height reference is not equivalent to the total usable interior.

## 4. Venus environment and Mk2 implications

NASA reference values:
- Atmosphere: approximately 96.5% carbon dioxide and 3.5% nitrogen.
- Surface: approximately 467°C and 93 bar.
- Around 50 km altitude: temperatures and pressures are much closer to Earth conditions.
- At approximately 53 km: one NASA balloon handbook reference gives about 0.71 bar, 50°C, and density near 1.2 kg/m³.
- Solar flux at Venus orbit is approximately 2,600 W/m²; estimates near the lower cloud layer vary by altitude and wavelength, roughly 520–1,300 W/m² in one contractor report.
- The cloud environment includes sulfuric-acid aerosols.

Design implications to investigate:
- A Venus harvester may not need to land on the surface. Compare three architectures:
  1. Surface-capable lander.
  2. High-altitude aerostat / airship harvesting platform.
  3. Carrier craft that deploys a buoyant harvesting platform.
- Around 50–53 km altitude, pressure and temperature are far less hostile than at the surface, but acid-resistant materials and protection for solar arrays and structures remain important.
- CO2 is abundant. Nitrogen is much more dilute at about 3.5%, so nitrogen collection may be a secondary or less efficient objective.
- Determine whether the HLT itself stays aloft, descends, lands, or deploys a separate harvesting system. Do not assume the answer.

## 5. Titan environment and Mk3 implications

NASA reference values:
- Surface temperature: approximately 94 K (-179°C).
- Surface pressure: approximately 1.5 bar.
- Atmosphere: approximately 95% nitrogen and 5% methane.
- Surface gravity: approximately 0.138 g.
- Titan receives roughly 100 times less sunlight than Earth.
- Liquid methane and ethane occur on the surface; hydrocarbon dunes are also present.

NASA selected an MMRTG for Dragonfly because solar illumination is weak. NASA's environmental assessment also found an exclusively solar-powered alternative infeasible for that mission due to low light, haze, poor power output, and mass penalty. Dragonfly is a small rotorcraft and is an environmental/power reference, not a direct scale model for an industrial HLT.

Design implications to investigate:
- Mk3 likely needs a nuclear power source rather than solar as its primary industrial power source. Consider the distinction between RTG-scale power and a larger fission power system; do not assume Dragonfly's power level is sufficient for industrial processing.
- Waste heat could be useful for thermal management in Titan's cold environment.
- Compare atmospheric gas separation (nitrogen-rich atmosphere with about 5% methane) against collecting liquid hydrocarbons at the surface. Surface collection may avoid processing large quantities of dilute atmospheric methane, but equipment and mission architecture must be evaluated.
- Titan's cold environment may help keep methane liquid, but it does not automatically solve oxygen / LOX storage, cryogenic propellant management, or vehicle thermal-control requirements.
- Dense atmosphere and low gravity are favorable for flight, but full-size craft aerodynamics, landing, and operations need separate evaluation.
- Do not treat an earlier boil-off concern as proof that Mk3 is impractical. Revisit it using Titan's actual temperature and the relevant fluid and tank properties.

## 6. Cryogenic storage considerations

NASA zero-boil-off tank research describes heat leakage, cryogen vaporization, tank pressurization, and propellant loss through venting. Insulation, fluid mixing, and active cooling are areas of research for long-duration storage.

Do not estimate boil-off from tank volume alone. A meaningful estimate also requires:
- Tank geometry and surface area.
- Insulation performance.
- Ambient temperature and heat flux.
- Stored fluid properties and pressure.
- Active cooling / zero-boil-off capability.
- Storage duration and operational cycles.

## 7. Earlier design intent to verify against the current wiki

Earlier project discussions recorded the following intent; treat these as historical context and verify against the current active wiki before using them as current decisions:
- Mk1 was discussed as a general-purpose HLT / transport workhorse, Earth-built by default, capable of serving Earth, Luna, and Venus routes. It could be more capable than strictly required for some jobs.
- Mk2 was assigned the Venus harvesting role.
- Mk3 was assigned the Titan harvesting role.
- Earth was discussed as the likely default build location for Mk2 and Mk3, not a mandatory restriction.
- A separate future craft was discussed for moving Luna-produced material to L1 / LEO. It is not the same design as Mk2 or Mk3 and need not land on an atmospheric planet.
- A prior November discussion described a Mk1 Venus logistics sequence involving imported methane, Venus-side LOX production, a Luna landing, and later automated Luna–Venus operations. This may have evolved; do not treat it as current without checking the latest wiki.

Earlier data audits also reported possible mismatches in engine/tank IDs, template versions, tank capacity versus volume, CO2 splitter outputs, solar power assumptions, and missing cooling metadata on some tank blueprints. These are historical findings only. Recheck current local files before relying on any of them. In particular, do not reintroduce the previously agent-invented `boil_off_enforcement_phase` field without an owner-backed requirement.

## 8. Instructions for Claude's next pass

1. Start with the current active wiki and current local blueprint, operational-data, equipment, and manifest files. Treat the wiki as the intent source; treat older transcript notes as historical context.
2. Complete the Prototype fit review using actual equipment definitions and dimensions where available.
3. Establish the upper-stage envelope and identify the limits of what public Starship references can support.
4. Evaluate Mk1, Mk2, and Mk3 as distinct roles; do not assume they share an identical hull or equipment fit.
5. For Mk2, compare surface, atmospheric, and hybrid Venus harvesting architectures.
6. For Mk3, compare atmospheric gas processing, surface liquid-hydrocarbon collection, and hybrid Titan architectures.
7. Keep published reference values, calculated estimates, historical project notes, and proposed game assumptions clearly separated.
8. Cite real-world sources for factual claims. Label estimates and identify the assumptions used. Do not invent dimensions, masses, capacities, power requirements, or performance figures.
9. Identify missing data that blocks a credible fit or mission simulation, and recommend follow-up JSON-data work in dependency order.
10. Do not make code changes or broaden this into robot/charging refactoring. Keep the work focused on spacecraft design, equipment fit, and the HLT role decisions.

## Reference sources consulted

- SpaceX, Starship vehicle page (V3 spacecraft specifications): https://www.spacex.com/vehicles/starship/
- SpaceX, Starship User's Guide (2020): https://www.spacex.com/media/starship_users_guide_v1.pdf
- NASA, Venus facts: https://science.nasa.gov/venus/venus-facts/
- NASA, Dragonfly mission: https://science.nasa.gov/mission/dragonfly/
- NASA, Titan facts: https://science.nasa.gov/saturn/moons/titan/
- NASA technical material on Venus balloon / cloud-layer environments, HAVOC, Titan environment, Dragonfly power, and cryogenic zero-boil-off storage was also consulted. Verify the exact report and revision before using numerical values in engineering calculations.

