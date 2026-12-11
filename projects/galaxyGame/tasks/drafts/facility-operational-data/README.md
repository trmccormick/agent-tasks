# Facility Operational Data

This workstream defines operational profiles for the shared generic facility shells. It does not create a new physical blueprint for every facility purpose.

## Design authority

- [Settlement Infrastructure](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/infrastructure/settlement_infrastructure.md) — shared shell catalog, size/function separation, and physical blueprint versus operational-data responsibilities.
- [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) — operational fits, installed contents, and code/data compatibility.
- [ISRU Fabrication Chain](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/isru_fabrication_chain.md) — fabrication-unit families and the fabrication-facility direction.
- [CNT Production](https://github.com/trmccormick/galaxyGame/blob/main/docs/architecture/isru/cnt_production.md) — canonical CNT fabricator generations and outputs.

## Workstream boundary

- The facility shell is selected from the shared physical catalog; do not create a bespoke fabrication-plant blueprint.
- Operational data describes the facility's function, recommended equipment fit, operating requirements, inputs, outputs, power, heat, capacity, and operating modes as supported by the current schema.
- Reuse existing CNT fabricator units and supporting equipment; do not duplicate unit blueprints or invent a new fabrication engine.
- Reconcile legacy product names and recipes against the canonical CNT chain and material records. Do not carry forward old placeholder figures without validation.
- Inspect the actual local JSON working copy and templates. The JSON data directory is gitignored and GitHub repository contents do not prove what is currently present locally.
- Check current code consumption. The established `recommended_fit` design convention must not be mistaken for proof that the current structure loader/runtime supports it. Record any compatibility gap clearly; do not silently substitute a different schema or edit runtime code in this data task.

## Current task

- `2026-12-11-HIGH-DATA-FABRICATION-FACILITY-OPERATIONAL-PROFILE.md` — define the fabrication facility operational profile using the shared facility shell and existing CNT fabrication equipment.
