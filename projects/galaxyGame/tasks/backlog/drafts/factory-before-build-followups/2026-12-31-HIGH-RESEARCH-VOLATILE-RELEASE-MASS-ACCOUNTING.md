---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: TERRAFORMING
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Research volatile-release mass and atmospheric accounting

**Status:** Draft — read-only research. Not approved for promotion or dispatch.

## Objective

Establish the authoritative mass-conservation contract for volatile release from the geosphere into a planetary atmosphere. Determine how released mass must reconcile across geosphere storage, individual gas records, total atmospheric mass, atmospheric pressure, and composition percentages before any correction is proposed.

## Baseline source evidence (2026-12-31 snapshot)

Baseline source snapshot: GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` (2026-12-31 snapshot). Reconfirm the source revision before any future research; these observations are not a claim about later `develop` heads.

- `CelestialBodies::Spheres::Geosphere#calculate_volatile_release` calculates release amounts, subtracts them from `stored_volatiles`, and saves the geosphere.
- `TerraSim::VolatilePhaseTransitionService#add_to_atmosphere` converts released amounts to percentages using a calculated atmospheric mass, merges and normalizes percentages, and updates/creates gas rows. The inspected method does not visibly update each gas row's `mass`, `Atmosphere#total_atmospheric_mass`, or `Atmosphere#pressure`.
- `AtmosphereConcern` provides `update_total_atmospheric_mass` and `update_pressure_from_mass!`; the current volatile-release method does not call them.
- `spec/services/terra_sim/volatile_phase_transition_service_spec.rb` currently asserts percentage normalization for a released gas, not conservation of mass across the geosphere and atmosphere.
- The volatile service's atmospheric-mass calculation multiplies pressure by 101325, while the atmosphere concern contains pressure conversions using kPa-to-Pa (×1000). Confirm the persisted pressure unit before drawing a conclusion; do not assume either formula is canonical.

These are source observations, not a runtime reproduction or a complete physics/accounting diagnosis.

## Current source recheck — 2027-01-01

GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`:

- `Geosphere#calculate_volatile_release` (blob `198c16afc3dde2db36e99c93faaefedf268e7a56`) subtracts released quantities from `stored_volatiles`, saves the geosphere, and returns released amounts.
- `VolatilePhaseTransitionService#add_to_atmosphere` (blob `8eed10136d7651094714ac13e6c10b09d14c2333`) converts released amounts to percentages and updates/creates gas rows with `percentage` only. It does not set gas `mass`, recalculate `total_atmospheric_mass`, or call `update_pressure_from_mass!`.
- `freeze_from_atmosphere` also changes percentages and moves a calculated frozen mass back to the geosphere; it does not update the gas rows' `mass`, total atmospheric mass, or pressure. It must be included in the conservation trace.
- `AtmosphereConcern` (blob `705897b6c36062bf309961de4d9e5dc4237e183d`) has mixed pressure conversions: `calculate_pressure` returns atmospheres, `calculate_atmospheric_mass_for_volume` multiplies by 1000 as if the input is kPa, and `pressure_in_atm` divides by 101.325 as if stored pressure is kPa. The volatile service multiplies stored pressure by 101325 as if it is atm.
- The `atmospheres.pressure` schema field is a float with no unit metadata. The active [Atmosphere Gas Inventories and Evolution](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/atmosphere_gas_inventories_and_evolution.md) page already records that the code paths do not establish one globally enforced pressure unit. Do not choose a canonical unit from one helper or from `known_pressure` alone.
- The focused service spec (blob `2af5501d8b86d7060e48be89d5aaf3479d04d38c`) checks percentage normalization only; it does not assert mass conservation, gas mass, total mass, pressure, or release/freeze round-trip invariants.

No test, Rake task, simulation, database, or data operation was run. This is a current-source confirmation of the existing gap, not a physics/accounting conclusion.

## Required investigation

1. Read the active wiki pages for geosphere volatile reservoirs, atmosphere state, and simulation ordering. Establish owner-approved meanings and units for stored volatile mass, gas mass, total atmospheric mass, pressure, and percentages.
2. Trace `calculate_volatile_release`, `update_volatile_store`, gas transfer methods in `AtmosphereConcern`, `update_total_atmospheric_mass`, `calculate_pressure`, and `update_pressure_from_mass!`.
3. Trace the full `VolatilePhaseTransitionService#simulate` order, including subsequent freezing, and identify whether freezing updates gas mass, total mass, pressure, and geosphere storage consistently.
4. Verify the pressure unit stored by the database, seed/import paths, factories, and wiki. Compare every conversion in the volatile service and atmosphere concern.
5. Define the conservation equation and invariants for a release step, including rounding/tolerance and the case of no pre-existing atmosphere. Do not invent an atmosphere initialization policy.
6. Inspect current focused specs and historical F-01 notes. Identify exactly which mass/pressure/composition invariants are absent.
7. Recommend the smallest correction boundary and focused regression cases. Do not modify code or specs.

## Scope and stop conditions

- Read-only source, spec, schema, factory, seed, and wiki inspection.
- Do not run RSpec, Rake, seeds, migrations, database operations, or simulation.
- Do not edit source, specs, data, wiki, or task lifecycle state.
- If the authoritative pressure unit or mass-transfer contract cannot be established from current evidence, stop and report the unresolved owner/design decision.

## Required report

Save a dated report under `projects/galaxyGame/summaries/` containing exact branch/revision, source trace, field/unit table, conservation invariants, current test coverage, unresolved questions, and the smallest justified follow-up.

## Acceptance criteria

- [ ] Geosphere and atmosphere mass ledgers are traced end to end.
- [ ] Pressure and mass units are verified from schema and data sources.
- [ ] Release and freeze behavior are evaluated together.
- [ ] The missing/covered regression invariants are listed precisely.
- [ ] No code, test, data, wiki, or runtime changes occur.

## Dependencies

Read the December 28 F-01 follow-up in `projects/galaxyGame/archive/NEEDS_REVIEW_CONTEXT_2026-12.md`, `docs/wiki/technical/geosphere_materials_and_volatile_reservoirs.md`, and the current atmosphere wiki contract before starting.

This draft does not authorize implementation or dispatch.
