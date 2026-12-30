---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: TERRA_SIM
mvp_alignment: OTHER
local_worker_safe: true
---

# Hydrosphere state_distribution contract audit

**Purpose:** Read-only investigation and decision. This task does not authorize
implementation or a broad data migration.

## Problem

The JSON loader already contains compatibility logic for
`hydrosphere_attributes.state_distribution`: array entries are converted to
a state-to-percentage hash before the Hydrosphere record is saved. The active
wiki also documents this conversion.

The remaining question is not simply whether an array fallback exists. The
authoritative meaning of the values is unresolved and documentation conflicts:

- The active [Hydrosphere Water Inventories & Cross-Sphere Cycling](
  https://github.com/trmccormick/galaxyGame/blob/81a7ed1485e1fcfad40365bab0f393b1da7775a7/docs/wiki/technical/hydrosphere_water_inventories_and_cycle.md)
  page describes `state_distribution` as solid/liquid/vapor phase-state
  percentages.
- The older `docs/architecture/simulation/hydrosphere_system.md` describes
  the same values as surface-coverage percentages.
- The active [Sphere Models & Interactions](
  https://github.com/trmccormick/galaxyGame/blob/81a7ed1485e1fcfad40365bab0f393b1da7775a7/docs/wiki/technical/sphere_models_and_interactions.md)
  page explicitly lists the authoritative meaning and unit as an open question.
- Some current consumers use `state_distribution['liquid']` as a phase
  percentage/fraction, while other presentation paths treat it as surface
  coverage. Separate regional `water_bodies[*].coverage` values also exist.

The draft must establish the actual producer/reader contract before proposing
any code or data change. Do not assume surface coverage, mass fraction, or
phase fraction merely because one legacy document says so.

## Owner-shared experiment context (2026-12-30)

The earlier completed Alpha Centauri example included
`hydrosphere_attributes.total_water_mass` and
`surface_coverage`; the later test output omitted a hydrosphere block.
Neither example includes `state_distribution`, so they do not resolve its
meaning or validate the existing array-to-hash conversion. In particular,
do not infer that `surface_coverage` is a phase-state percentage. Treat both
outputs as historical comparison material only and verify current producers
and readers as specified below.

## Investigation questions

1. What shapes are currently produced and stored: array, object/hash, missing,
   or other? Which paths produce each shape?
2. What does `SystemBuilderService#create_hydrosphere` currently normalize,
   and what cases does it not normalize or validate?
3. Which Ruby services/models, JavaScript views/monitors, and other consumers
   read `state_distribution`? What does each assume about keys, units, and
   meaning?
4. Is `liquid` intended to represent a phase-state percentage, surface
   coverage, a mass fraction, or something else? What evidence supports each
   interpretation?
5. How should `vapor` versus `gas` be represented, and are the keys
   consistent across producers and readers?
6. Is surface coverage already represented separately (for example through
   regional `water_bodies` coverage or a dedicated surface-coverage value)?
7. What is the smallest documentation, compatibility, or implementation
   follow-up justified by the evidence?

## Files and references

**GalaxyGame source targets (read-only; verify current paths):**
- `galaxy_game/app/services/star_sim/system_builder_service.rb` —
  `create_hydrosphere` array-to-hash normalization.
- `galaxy_game/app/services/star_sim/hydrosphere_generator_service.rb` —
  generated phase-state values.
- `galaxy_game/app/services/terra_sim/hydrosphere_simulation_service.rb` —
  phase-state updates and key usage.
- `galaxy_game/app/models/celestial_bodies/spheres/hydrosphere.rb` and
  `galaxy_game/app/models/concerns/hydrosphere_concern.rb` — model defaults,
  accessors, and calculations.
- All current Ruby and JavaScript readers, including the admin monitor,
  habitability/biology, body classification, system discovery, and terrain
  presentation paths.
- Relevant current JSON examples and tests.

**Documentation targets:**
- Active: `docs/wiki/technical/hydrosphere_water_inventories_and_cycle.md`.
- Active: `docs/wiki/technical/sphere_models_and_interactions.md`.
- Older conflicting reference:
  `docs/architecture/simulation/hydrosphere_system.md`.
- Related active pages that consume the liquid value, including biology,
  terraforming, and surface/monitor documentation.

## Investigation outline

1. Verify the current code and data producers; do not rely on historical task
   descriptions or old logs as proof of current behavior.
2. Inventory every reader and classify its use of the value: phase calculation,
   habitability, resource evaluation, surface rendering, or another purpose.
3. Compare array and object forms, string/symbol keys, and `vapor`/`gas`
   naming across the importer, generators, models, and consumers.
4. Reconcile the active wiki with the older architecture document. Treat the
   active wiki as the current intent source, but preserve its explicitly open
   semantic question until evidence and owner review settle it.
5. Determine whether separate surface-coverage data already exists and whether
   any consumer incorrectly substitutes phase distribution for coverage.
6. Produce a concise evidence-based recommendation and list any bounded
   follow-up tasks that should be drafted separately.

## Acceptance criteria

- [ ] Current producer and loader behavior is verified, including the existing
      array-to-hash normalization.
- [ ] Current source-data shapes and key conventions are inventoried.
- [ ] All relevant readers are identified and their assumptions documented.
- [ ] The difference between phase-state distribution and surface coverage is
      made explicit.
- [ ] The meaning, units, and key vocabulary are recommended with evidence,
      while any owner decision still needed is clearly identified.
- [ ] Any required compatibility or implementation work is proposed as a
      separate bounded follow-up, not performed here.
- [ ] Documentation conflicts and the smallest correction are identified.
- [ ] No application code, JSON data, tests, or wiki documentation is modified.

## Non-goals

- No implementation of a generic fallback or normalization layer.
- No mass migration or wholesale JSON rewrite.
- No hydrosphere physics redesign or recalibration.
- No unrelated StarSim generator, terrain, or rendering improvements.
- No astronomy API, NASA, or SIMBAD enrichment/wiring.
- No change to SPEC-04 or its hybrid-preservation contract scope.

## Draft handling

This file remains in `tasks/drafts/01-starsim-stabilization/` with
`status: draft`. It is not dispatchable. A human must review and approve it
before any lifecycle promotion. This review does not authorize moving the file,
changing its status, or starting implementation.
