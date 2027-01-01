---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2026-12-31
---

# Research manufacturing component unit contract

**Status:** Draft — read-only source, schema, wiki, spec, and local-data reconciliation. Not approved for promotion or dispatch.

## Objective

Establish how GalaxyGame represents and consumes bill-of-material quantities when a blueprint mixes mass-based raw materials with discrete components or finished items. Trace the complete contract from blueprint `required_materials` through cost calculation, inventory availability, assembly, and any material/price lookup. Determine whether a declared `unit` is consistently honored or silently treated as kilograms.

The RS-100 microwave-sintering liner is a useful concrete trace case, but do not create a one-off rule for it or infer that its current local JSON is canonical. Separate code-contract findings from owner decisions about the liner's material composition, production values, and research gates.

## Current source evidence

GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` (read-only):

- `galaxy_game/app/services/manufacturing/cost_calculator.rb` reads each `required_materials` entry's `amount`, multiplies it by the lookup price, and its breakdown labels every quantity and price as kg / kg. The shown path does not read a per-entry `unit`.
- `galaxy_game/app/services/manufacturing/assembly_service.rb#check_material_availability` reads `amount` and sums inventory rows matched by `name` and `owner`; the shown query does not use a declared unit or distinguish a raw material from a discrete component.
- `galaxy_game/app/models/blueprint.rb#materials` projects only each `required_materials` entry's `amount`, dropping any accompanying unit information.
- The current canonical wiki establishes BOM/mass consistency and a pricing hierarchy, but these source paths raise a cross-service quantity/unit compatibility question.

These are source-level observations. No runtime or test behavior was reproduced, and the actual owner-local RS-100/liner JSON was not available in the tracked repository inspection.

## Required investigation

1. Read `docs/wiki/README.md` first, then the current Unit & Manufacturing Blueprints, Material Data and Reference Pricing, and Markets/EAP wiki pages. Identify any current owner-confirmed unit conventions and separate them from historical examples.
2. Recheck the exact current `develop` revision. Trace all readers and writers of blueprint `required_materials`, especially `amount`, `unit`, `material_key`, `components`, and any pricing fields. Include blueprint lookup, material price lookup, COGS, assembly/material availability, inventory items, manufacturing jobs, and relevant serializers.
3. Inspect the actual current local RS-100 microwave-sintering blueprint and operational data, the `alumina_silica_liner` component blueprint, its material record(s), and the relevant templates if available. Record exact paths and whether each is tracked, ignored, or untracked. If the required local files/templates are unavailable, stop before making data-specific conclusions.
4. Trace the liner example end to end: declared quantity and unit → price basis → COGS calculation → inventory lookup/availability → assembly consumption/job record. Verify whether the component is priced per item, by mass, or through a defensible component BOM, and whether the same interpretation is preserved at every stage.
5. Inventory other current examples of discrete components, raw materials, and finished items in BOMs. Do not assume every `required_materials` entry is a raw material or that every `amount` is a mass.
6. Determine whether existing inventory/item models and lookup services can represent the needed distinction without schema changes. Identify any conversion or normalization behavior already present; do not invent new APIs or a general unit-conversion framework.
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
