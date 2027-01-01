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

# Research satellite chassis and variant lookup contract

**Status:** Draft — read-only code, manifest, data, wiki, caller, and spec reconciliation. Not approved for promotion or dispatch.

## Objective

Establish how a satellite's operational variant selects its host chassis blueprint and how that selected chassis drives mass, ports, construction cost, and fit compatibility. Reconcile the current HLT Prototype small GCC-mining/communications Mk1 platform with the existing large generic satellite, without changing live data or assuming the final identifiers.

Keep these concepts distinct:
- **variant ID** — the operational satellite configuration selected by a manifest/caller;
- **chassis blueprint ID** — the host platform defining physical/interface properties;
- **manifest blueprint ID** — the blueprint reference supplied by the mission/build request;
- **legacy/default ID** — compatibility behavior for older data.

## Current source evidence

GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` (read-only):

- `Manufacturing::CraftFactory.build_from_blueprint` looks up and validates the supplied `blueprint_id`, but the returned blueprint is not used in the inspected factory path. Craft operational data is loaded from `variant_data['craft']['id']`, else `variant_data['id']`, else the hard-coded `crypto_mining_satellite` fallback; variant data is deep-merged into that craft data.
- `Craft::Satellite::BaseSatellite#default_blueprint_id` still returns `generic_satellite`.
- `HasMassCalculation`, `HasBlueprintPorts`, and `HasConstructionCosts` use `default_blueprint_id` for chassis mass, ports, and base construction cost. The selected `chassis_blueprint_id` is not shown as an input in these inspected methods.
- `BaseSatellite#resolved_craft_data` can return stored operational data or load craft data through `CraftLookupService`; `build_units_and_modules` derives recommended installed equipment from that operational data.
- The current [Small Satellite Platforms wiki](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/small_satellite_platforms.md) establishes the small GCC-mining/communications Mk1 and the oversized original generic platform as Mk2, but leaves exact Mk1 blueprint/variant IDs and final component values subject to focused data review.

These are source-level observations. The current owner-local HLT manifest/JSON and all VariantManager callers have not yet been reconciled.

## Required investigation

1. Read `docs/wiki/README.md` first, then Small Satellite Platforms, Unit & Manufacturing Blueprints, the HLT Prototype Launch, and relevant mission/manifest wiki pages. Preserve the owner-confirmed Mk1-small / Mk2-large distinction; do not revive the old proposal to resize the large generic platform into Mk1.
2. Recheck the exact current `develop` revision. Trace `CraftFactory`, `BaseSatellite`, all three blueprint-dependent concerns, `CraftLookupService`, `BlueprintLookupService`, `Craft::VariantManager`, and all readers/writers of `chassis_blueprint_id`, `default_blueprint_id`, `blueprint_id`, and variant IDs.
3. Trace every construction path and caller: HLT mission/Rake, controllers, services, scripts, tests, and other craft factories. Establish whether the manifest blueprint is merely validated, whether the craft variant is independently selected, and what data is actually persisted on the created craft.
4. Inspect the actual current owner-local HLT prototype satellite manifest, craft operational data, chassis blueprints, templates, and variant files if available. Record exact paths and tracked/ignored/untracked provenance. If unavailable, stop before making data-specific conclusions.
5. Build a field/consumer matrix showing which identifier supplies: host mass/dimensions, ports, cost, recommended units/modules/rigs, operational behavior, and mission selection. Confirm whether an operational variant can be paired with a different chassis and how compatibility is validated.
6. Reconcile legacy compatibility. Determine how existing files without `chassis_blueprint_id` behave, whether `generic_satellite` must remain an alias, and how v1.7/v1.8/v1.9 data is loaded. Do not rename or alias IDs by assumption.
7. Inventory all current references to the old generic/crypto mining and wormhole satellite IDs in code, manifests, Rake tasks, and data. Distinguish current local data from stale tracked references and historical reports.
8. Inspect specs and fixtures for factory blueprint validation, chassis-derived mass/ports/cost, variant lookup, and legacy files. State precisely what is covered; do not run tests.
9. Separate code-contract findings from owner decisions about exact IDs, naming pattern, and transition/alias policy. Use the current wiki for platform role; do not invent a naming convention.
10. Recommend the smallest follow-up and any required migration/compatibility order. Do not implement or create additional task files.

## Scope and exclusions

- Read-only source, manifest, JSON, template, wiki, caller, and spec inspection.
- Do not run RSpec, Rake, seeds, migrations, database operations, or satellite mission simulations.
- Do not modify code, specs, schema, JSON, manifests, templates, wiki, or task lifecycle.
- Do not decide final blueprint/variant IDs or alias policy.
- Do not redesign the satellite platform, tune mass/power/ports/costs, or change the Mk1 hardware fit.
- Do not duplicate the broader HLT mission/backend readiness review; focus on identifier resolution and chassis-dependent behavior.

## Required report

Save a concise evidence-based report under `projects/galaxyGame/summaries/` with:

- exact branch and commit inspected;
- caller and identifier-resolution call graph;
- identifier/field-to-consumer matrix;
- actual owner-local manifest/blueprint provenance or a clear data-unavailable limitation;
- compatibility behavior for old files and variant versions;
- existing spec coverage and gaps;
- VERIFIED / REPORTED / PROPOSED / UNRESOLVED distinctions;
- smallest justified follow-up and explicit owner decisions.

## Acceptance criteria

- [ ] Every current reader/writer of variant and chassis identifiers is traced.
- [ ] Manifest blueprint validation and actual chassis selection are distinguished.
- [ ] Mass, ports, construction cost, and fit use the same selected chassis contract or a mismatch is documented.
- [ ] The current HLT Mk1 and generic Mk2 local data is inspected, or data-specific conclusions are withheld.
- [ ] Legacy file compatibility and all relevant ID references are inventoried.
- [ ] Existing specs are inventoried without execution.
- [ ] No code, data, schema, manifest, template, wiki, or runtime changes occur.

## Dependencies

Use [Small Satellite Platforms](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/small_satellite_platforms.md) as the platform-intent authority. Coordinate with the HLT Prototype Backend Readiness package and current JSON data review, but do not repeat the mining scheduler, mission task-engine, robot deployment, or integrated mission audit.

This draft is planning/review material only. It does not authorize promotion, dispatch, implementation, or changes to the GalaxyGame repository.
