---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Research manufacturing component unit contract

**Status:** Draft — read-only source, schema, wiki, spec, and local-data reconciliation. Not approved for promotion or dispatch.

## Objective

Establish how GalaxyGame represents and consumes bill-of-material quantities when a blueprint mixes mass-based raw materials with discrete components or finished items. Trace the complete contract from blueprint `required_materials` through cost calculation, inventory availability, assembly, and any material/price lookup. Determine whether a declared `unit` is consistently honored or silently treated as kilograms.

The RS-100 microwave-sintering liner is a useful concrete trace case, but do not create a one-off rule for it or infer that its current local JSON is canonical. Separate code-contract findings from owner decisions about the liner's material composition, production values, and research gates.

## Current source evidence

GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b` (read-only; focused source/schema/spec review on 2027-01-01):

- `Manufacturing::CostCalculator#calculate_cogs` reads `required_materials[*].amount`, multiplies by the supplied material price, and labels every breakdown quantity and price as kg / kg. It does not read a per-entry `unit`. Its fallback accepts a `components` array using `quantity_kg` or generic `quantity`, but still stores only an amount and treats the result as kg.
- The current CostCalculator spec includes `unit: "kilogram"` in its fixture but does not test unit conversion or a discrete component. This confirms a kg-shaped example, not enforcement of a unit contract.
- `AssemblyService#check_material_availability` reads `required_materials[*].amount` and compares it directly with `Item.amount` sums filtered by item name and owner. It does not read a unit, filter by `material_type`, or convert between mass and count. It does not use the CostCalculator's `components` array fallback.
- `AssemblyService#calculate_fmv_cost` calls `Market::NpcPriceCalculator.calculate_ask`, whose documented return unit is GCC/kg, then multiplies it by the raw missing amount. This assumes the amount is kilograms even when a BOM entry could represent a discrete component.
- `Blueprint#materials` projects only each `required_materials` entry's `amount`, dropping any accompanying unit. `BlueprintLookupService` loads and returns JSON data without establishing a common amount/unit normalization contract.
- `Item.amount` is a decimal with no dedicated unit column; `metadata` is JSONB and can hold arbitrary data but no standard unit is enforced by the inspected model. `Inventory` sums amounts by item name. `Item#total_weight` multiplies an item's property weight amount by `Item.amount`, without reconciling a declared quantity unit. The Item material-property lookup is a separate data path and does not make AssemblyService unit-aware.
- The current wiki separates material reference price, manufacturing cost, transport cost, and market/EAP price. It also says BOM quantities and declared finished-item mass must be reconciled before a BOM rollup is used for pricing. The separate EAP/BOM/transport draft owns that broader pricing hierarchy; this task owns only quantity/unit compatibility.
- The actual JSON data root defaults to `Rails.root/app/data`; checked-in Compose files mount repository-root `./data/json-data` there. That host data directory is Git-ignored and the current owner-local RS-100/liner records were not available in this remote review. No data-specific liner conclusion is made.

These are source/schema/spec observations. No runtime, test, local-data, or manufacturing behavior was executed.

## Required investigation

1. Read `docs/wiki/README.md` first, then the current Unit & Manufacturing Blueprints, Material Data and Reference Pricing, and Markets/EAP wiki pages. Identify any current owner-confirmed unit conventions and separate them from historical examples.
2. Recheck the exact current `develop` revision. Trace all readers and writers of blueprint `required_materials`, especially `amount`, `unit`, `material_key`, `components`, and any pricing fields. Include blueprint lookup, material price lookup, COGS, assembly/material availability, inventory items, manufacturing jobs, and relevant serializers.
3. Inspect the actual current local RS-100 and liner-related blueprint/operational data, the `alumina_silica_liner` component blueprint, its material record(s), and relevant templates if available. Resolve the effective `GALAXY_JSON_DATA_PATH` or Compose-mounted `./data/json-data` path first. Record exact paths and tracked/ignored/untracked provenance. If the required local files/templates are unavailable, stop before making data-specific conclusions. Keep this liner BOM-unit review separate from the RS-100 modular chassis and any optional microwave-sintering attachment workstream.
4. Trace the liner example end to end: declared quantity and unit → price basis → COGS calculation → inventory lookup/availability → assembly consumption/job record. Verify whether the component is priced per item, by mass, or through a defensible component BOM, and whether the same interpretation is preserved at every stage.
5. Inventory other current examples of discrete components, raw materials, and finished items in BOMs. Do not assume every `required_materials` entry is a raw material or that every `amount` is a mass.
6. Determine whether existing inventory/item models and lookup services can represent the needed distinction without schema changes. Include `Item#total_weight`, item metadata, material properties, material-type filtering, and the separate CostCalculator versus AssemblyService pricing paths. Identify any conversion or normalization behavior already present; do not invent new APIs or a general unit-conversion framework.
7. Inspect existing specs and fixtures for COGS, assembly material availability, blueprint material projection, and inventory consumption. State precisely what is covered and what is not; do not run tests.
8. Reconcile the result with the current EAP/BOM task. Do not duplicate its Earth-price hierarchy, BOM rollup, or transport-cost scope. Identify only the missing component-unit contract and any necessary dependency.
9. Separate code-owner questions from owner/data decisions. In particular, do not decide whether the liner's Surface Harvesting Technology gate, waste percentage, efficiency, production time, alumina:silica ratio, or real-world basis should change.
10. Recommend the smallest follow-up only if the current contract and actual data establish a concrete gap. Do not implement or create another task.

## Scope and exclusions

- Read-only source, schema, wiki, template, spec, and owner-local data inspection.
- Do not run RSpec, Rake, seeds, migrations, database operations, or manufacturing simulations.
- Do not modify application code, specs, schema, templates, wiki, or JSON.
- Do not invent material/component IDs, unit conversions, BOM quantities, prices, mass, density, or manufacturing values.
- Do not decide the liner's material recipe, source basis, production time, efficiency, waste, or research gate.
- Do not redesign the full manufacturing or inventory system.
- Do not duplicate the separate EAP Earth-price/BOM/transport draft.

## Required report

Save a concise evidence-based report under `projects/galaxyGame/summaries/` with:

- exact branch and commit inspected;
- actual local file paths and provenance for the selected RS-100/liner records, or a clear stop due to unavailable data;
- field/quantity/unit contract matrix across blueprint, pricing, inventory, assembly, and manufacturing;
- end-to-end liner trace where evidence permits;
- existing spec coverage and untested behaviors;
- VERIFIED / REPORTED / PROPOSED / UNRESOLVED distinctions;
- smallest justified follow-up and any owner/code-owner decision boundary.

## Acceptance criteria

- [ ] Every relevant reader/writer of `required_materials` quantities and units is traced.
- [ ] The current local RS-100/liner data is inspected, or data-specific conclusions are explicitly withheld.
- [ ] Costing and inventory/assembly paths are compared using the same quantity/unit meaning.
- [ ] Raw material, discrete component, and finished-item roles are distinguished from evidence.
- [ ] Existing EAP/BOM work is not duplicated.
- [ ] Current specs are inventoried without running them.
- [ ] No code, spec, schema, template, wiki, JSON, or runtime changes occur.

## Dependencies

Use the current GalaxyGame wiki pages linked in the workstream README. Reconcile with the existing EAP Earth-price/BOM/transport draft under `tasks/backlog/drafts/06-gameplay-economy-and-ui/` without absorbing its broader pricing policy. The RS-100 entry in `NEEDS_REVIEW.md` and the December 23 demonstrator data closeout are historical leads; actual current local data takes precedence.

This draft is planning/review material only. It does not authorize promotion, dispatch, implementation, or changes to the GalaxyGame repository.
