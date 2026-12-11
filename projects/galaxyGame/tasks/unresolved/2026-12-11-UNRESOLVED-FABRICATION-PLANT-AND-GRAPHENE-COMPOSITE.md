# Fabrication Plant and Graphene Composite Production — Unresolved

**Status:** Unresolved design question  
**Origin:** `2026-08-20-HIGH-DATA-CREATE-FABRICATION-PLANT-BLUEPRINT.md`  
**Area:** ISRU manufacturing / advanced composites  
**Disposition:** Preserve the concept for later evaluation; do not implement the old task as written.

## What the old proposal assumed

The August 2026 task proposed a separate `fabrication_plant` facility to manufacture `graphene_composite` from graphite and epoxy resin. It specified an 8-hour cycle, 10 kg output, and 45,000 GCC cost, and tied availability to an old Phase 11 milestone.

Those values and the separate-facility requirement are not established by current design intent or current code evidence.

## Current project context

- The current [ISRU Fabrication Chain](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/isru_fabrication_chain.md) describes two fabrication-unit families: 3D-printed fabricators for structural components and CNT fabricators for advanced composites.
- The canonical [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) distinguishes units from the structures/facilities that host them.
- `Units::Fabricator` exists in code, but supported-parts and fabrication-job orchestration remain placeholders.
- The reviewed code and current wiki did not establish the proposed graphene-composite recipe or a separate `fabrication_plant` facility.

## Questions to resolve only when a concrete requirement arises

1. Is graphene composite still a required material/product, and what gameplay or manufacturing need consumes it?
2. Does its production belong to the existing CNT fabricator unit family, another unit, or a separate facility that hosts production units?
3. What feedstocks, by-products, power/heat requirements, throughput, and costs are justified by the current material and equipment data?
4. What deployment point follows from actual mission and infrastructure dependencies, rather than the old Phase 11 label?

## Review boundary

Do not create a blueprint, operational-data record, code change, or future-work implementation task from the old proposal alone. Reassess the question against current wiki intent, current JSON templates and records, and the actual manufacturing code path when a consuming requirement is established.
