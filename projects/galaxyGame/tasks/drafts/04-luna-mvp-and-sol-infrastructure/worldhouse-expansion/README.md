# Luna Worldhouse and Settlement Expansion — Draft Series

**Status:** Planning drafts only. Nothing in this folder is approved for promotion or dispatch.

## Purpose

Plan how the initial Marius Hills lava-tube settlement can grow beyond its inflatable starter units into a larger, locally built settlement. The inflatables establish the first crew habitat; they are not assumed to be the final settlement architecture.

The work should draw from useful existing GalaxyGame ideas and assets, reconcile them against current wiki intent and code/data, and separate what the settlement is expected to need from optional long-term development.

## Planning principles

- Treat the lava tube as the protected settlement site/environment and the inflatable modules as the initial deployable habitat units.
- Plan for additional purpose-built structures installed within the tube as population and capability grow.
- Do not assume the entire tube is immediately sealed, pressurized, heated, illuminated, or made habitable. The sealed-volume/atmosphere concept has separate parked design intent and needs its own deliberate design review before implementation.
- Reuse the existing `structure_blueprint_v1` and `structure_operational_data_v1` templates for individual structures. Do not invent a new universal shell schema.
- Reuse existing unit, module, rig, material, manufacturing, connection, and utility models where they fit.
- Build on existing PVE/TEU regolith handling and oxygen capabilities. Early site preparation and suitable regolith printer feedstock do not depend on the smelter.
- Treat smelter-enabled material recovery as a later expansion of locally available construction and manufacturing feedstocks.
- Use the existing Worldhouse, lava-tube construction, settlement, greenhouse, workshop, medical/lab, and fabrication ideas as leads—not as automatically approved requirements.
- Keep the plan capability- and demand-driven. Do not impose one rigid construction sequence beyond genuine prerequisites.
- Preserve the initial crew baseline (6 crew, with the planned follow-on 6 at six months) as the starting demand case, then consider growth scenarios without inventing population limits.
- No code, wiki, mission JSON, blueprints, operational data, or Rake changes in these planning tasks.

## Draft sequence

1. **01 — Legacy concept and capability audit:** recover useful existing Worldhouse/lava-tube/settlement ideas and classify them against current intent and implementation.
2. **02 — Internal structure portfolio:** define the candidate structures the settlement may need, grouped into expected needs and optional expansion.
3. **03 — Worldhouse shared infrastructure:** map common utilities, environmental systems, access, safety, logistics, and interfaces that support multiple internal structures. Respect the parked sealed-volume design work.
4. **04 — Growth and local construction strategy:** assess how structures and supporting infrastructure can be added over time using imported enabling equipment and progressively local materials/manufacturing.

These are related planning tasks, not four sequential implementation phases. Work can overlap where useful. The output should identify real dependencies and leave optional investments independently selectable.

## Existing related drafts

- `../2026-12-07-MEDIUM-PLANNING-LUNAR-CONSTRUCTION-AND-SERVICE-FACILITY.md` — lunar construction/service facility, including possible support for settlement construction.
- `../2026-12-07-MEDIUM-PLANNING-LUNAR-REGOLITH-PRODUCTION-EXPANSION.md` — early site preparation and regolith printer-feedstock capacity.
- `../2026-12-07-MEDIUM-PLANNING-LUNAR-SMELTER-MATERIAL-RECOVERY.md` — later material recovery and manufacturing feedstocks.

The Worldhouse series should identify where these capabilities support settlement expansion, not duplicate their detailed work.
