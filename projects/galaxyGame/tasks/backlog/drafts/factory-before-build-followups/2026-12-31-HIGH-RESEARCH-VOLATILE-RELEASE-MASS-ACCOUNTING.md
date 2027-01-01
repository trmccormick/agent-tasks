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
