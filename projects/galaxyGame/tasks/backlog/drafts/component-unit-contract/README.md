# Manufacturing Component Unit Contract

**Status:** Draft planning/research workstream — not approved for promotion or dispatch.

This workstream isolates the shared meaning of quantities and units in manufacturing bills of materials, especially where discrete components and mass-based materials coexist. The RS-100 microwave-sintering liner exposed the issue, but the investigation must trace the common contract rather than hard-code an RS-100-only exception.

## Current authority

- [Unit & Manufacturing Blueprints](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/unit_and_manufacturing_blueprints.md) — blueprint composition, BOMs, manufacturing and assembly.
- [Material Data and Reference Pricing](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/material_data_and_pricing.md) — material reference-price methodology and BOM/mass consistency.
- [Markets, EAP, and GCC/USD Peg](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/markets/markets_eap_and_peg.md) — Earth-anchor and landed-cost policy.

## Current source recheck — 2027-01-01

GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b` shows a cross-service unit gap: COGS labels amounts as kg and ignores each BOM entry's `unit`; AssemblyService compares BOM `amount` directly with Item.amount and multiplies by a GCC/kg ask price; Blueprint#materials drops unit; Item.amount has no dedicated unit field. The CostCalculator spec includes a kilogram example but does not test non-kg or discrete components. The owner-local RS-100/liner data is in the ignored data mount and was not available in this review.

This workstream is limited to the liner BOM quantity/unit contract. Keep the RS-100 modular chassis and any optional microwave-sintering attachment as separate workstreams. The EAP Earth-price/BOM/transport draft remains the authority for the broader pricing hierarchy; do not duplicate it here.

## Draft

- [Manufacturing component unit contract research](2026-12-31-MEDIUM-RESEARCH-MANUFACTURING-COMPONENT-UNIT-CONTRACT.md) — read-only trace of quantity/unit semantics across blueprint data, COGS, inventory availability, assembly, and pricing. Uses the alumina-silica liner as a trace case if the current owner-local data is available.

The task remains a draft. It does not authorize code, spec, schema, wiki, template, or JSON changes.
