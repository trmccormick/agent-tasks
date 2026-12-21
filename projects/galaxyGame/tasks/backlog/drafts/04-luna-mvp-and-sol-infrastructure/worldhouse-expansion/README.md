# Luna Worldhouse and Settlement Expansion — Draft Series

**Status:** Consolidated planning series. Draft 05's canonical Luna construction plan is maintained alongside the AccessPoint migration workstream; no further independent review round is intended for the consolidated task specifications. Dispatch still requires Tracy's authorization.

## Purpose

Plan how the initial Marius Hills lava-tube settlement can grow beyond its inflatable starter units into a larger, locally built settlement. The inflatables establish the first crew habitat; they are not assumed to be the final settlement architecture.

The work should draw from useful existing GalaxyGame ideas and assets, reconcile them against current wiki intent and code/data, and separate what the settlement is expected to need from optional long-term development.

## Planning principles

- Treat the lava tube as a sealed, gas-retaining Worldhouse environment, with inflatable modules as the initial independently pressurized habitat units.
- Sealing the tube does not mean filling it to habitat pressure. On Luna, imported gas is too costly initially; the early Worldhouse should capture and retain gases vented by settlement activity, recycle them, and may gradually develop only a slight ambient atmosphere.
- Plan for additional purpose-built structures installed within the tube as population and capability grow.
- The strategic intent to seal the tube is established. The engineering design for sealing and gas retention still needs review, but do not treat sealing as optional or unresolved.
- Do not assume the tube is initially pressurized to a breathable or habitat-level pressure. On Luna, the initial gas supply is too costly to fill the tube; capture and recycle vented gases, allowing only a possible slight atmosphere to accumulate over time.
- Keep habitats and any facilities requiring controlled pressure independently sealed. The open architectural question is which structures can operate in the shared low-pressure Worldhouse environment and which need their own enclosure or pressure boundary.
- Reuse the existing `structure_blueprint_v1` and `structure_operational_data_v1` templates for individual structures. Do not invent a new universal shell schema.
- Reuse existing unit, module, rig, material, manufacturing, connection, and utility models where they fit.
- Build on existing PVE/TEU regolith handling and oxygen capabilities. Early site preparation and suitable regolith printer feedstock for basic regolith panels and I-beams do not depend on the smelter. Treat these as relatively straightforward starter construction options once printer and feedstock capability is available. On Luna, abundant depleted regolith makes basic panel feedstock inexpensive. Additives or other constituents may be needed depending on the application's required properties and which materials are locally available; do not assume one universal panel recipe. Panels can serve many purposes, including walls and floors, while I-beams provide a basic structural option. Both are reusable components across surface construction, orbital structures, and spacecraft when their blueprints call for them—not Worldhouse-specific parts. Keep their use subject to each design's requirements.
- Keep transparent-panel manufacture separate from regolith printing. The first Luna transparent layer is intended to use lunar glass and metal, so its installation depends on the more advanced smelting/material-recovery, glass and metal production, and panel-fabrication/assembly capabilities being available.
- Treat smelter-enabled material recovery as a later expansion of locally available construction and manufacturing feedstocks; do not let that dependency incorrectly block earlier site preparation or regolith structural printing.
- Use the existing Worldhouse, lava-tube construction, settlement, greenhouse, workshop, medical/lab, and fabrication ideas as leads—not as automatically approved requirements.
- Keep the plan capability- and demand-driven. Do not impose one rigid construction sequence beyond genuine prerequisites.
- Preserve the initial crew baseline (6 crew, with the planned follow-on 6 at six months) as the starting demand case, then consider growth scenarios without inventing population limits.
- No code, wiki, mission JSON, blueprints, operational data, or Rake changes in these planning tasks.

## Draft sequence

1. **01 — Legacy concept and capability audit:** recover useful existing Worldhouse/lava-tube/settlement ideas and classify them against current intent and implementation.
2. **02 — Internal structure portfolio:** define the candidate structures the settlement may need, grouped into expected needs and optional expansion.
3. **03 — Worldhouse shared infrastructure:** map common utilities, gas capture/retention, environmental systems, access, safety, logistics, and interfaces that support multiple internal structures. Treat tube sealing as established intent while reviewing its technical implementation; do not assume bulk pressurization.
4. **04 — Growth and local construction strategy:** assess how structures and supporting infrastructure can be added over time using imported enabling equipment and progressively local materials/manufacturing.
5. **05 — Lava-tube construction and sealing:** the canonical physical construction plan is [05-luna-lava-tube-construction-and-sealing.md](05-luna-lava-tube-construction-and-sealing.md). The overlapping [05-lava-tube-construction-and-sealing.md](05-lava-tube-construction-and-sealing.md) is now a superseded pointer. AccessPoint model migration and the reusable TaskExecutionEngineV2/Worldhouse construction tasks are maintained in [the AccessPoint and lava-tube construction workstream](../access-and-lava-tube-construction/README.md). This fills a gap not covered by the current Luna base-establishment phases. Site preparation and general-purpose regolith panel/I-beam production can be developed separately from transparent-panel manufacture. Where selected Worldhouse sections need transparent glazing, the first basic transparent layer uses lunar glass and metal and therefore waits for the required smelting/material-recovery, glass/metal production, and panel-assembly capabilities; a higher-quality second transparent layer with an air gap follows later. Do not assume every enclosure section needs transparent panels: opaque regolith panels, structural/armored covers, solar-generating panel assemblies, and natural geological boundaries can serve other sections according to their functions. Solar electricity generation is distinct from daylight collection. For Luna, plan both photovoltaic panel assemblies that supply settlement electricity and separate daylight-collection surfaces that redirect natural light into selected interior areas through fiber optics. The long-term lighting concept routes both collected natural daylight and artificial light through a shared optical distribution network where practical, with zone-level controls to blend, switch, or schedule the sources. Artificial lighting maintains the managed 24-hour interior day/night cycle through the long lunar night and periods when collected daylight is insufficient; direct fixtures remain an option where more suitable. Mars is a relatively straightforward near-Earth-day-length case (about 24 hours 39 minutes), so its lighting schedule needs less adjustment than Luna's; it is a useful baseline, not an exception to the general system. Treat combined natural/artificial light collection, distribution, and control as reusable settlement infrastructure for most worlds, adapting the collection hardware, distribution layout, and schedule to local daylight, rotation, terrain, and habitat conditions.

These are related planning tasks, not four sequential implementation phases. Work can overlap where useful. The output should identify real dependencies and leave optional investments independently selectable.

## Existing related drafts

- `../2026-12-07-MEDIUM-PLANNING-LUNAR-CONSTRUCTION-AND-SERVICE-FACILITY.md` — lunar construction/service facility, including possible support for settlement construction.
- `../2026-12-07-MEDIUM-PLANNING-LUNAR-REGOLITH-PRODUCTION-EXPANSION.md` — early site preparation and regolith printer-feedstock capacity.
- `../2026-12-07-MEDIUM-PLANNING-LUNAR-SMELTER-MATERIAL-RECOVERY.md` — later material recovery and manufacturing feedstocks.

The Worldhouse series should identify where these capabilities support settlement expansion, not duplicate their detailed work. Draft 05 is a focused construction/sealing workstream; it should reuse the power, ISRU, storage, robot-logistics, regolith-shell, and I-beam capabilities where they fit rather than restating those tasks.
