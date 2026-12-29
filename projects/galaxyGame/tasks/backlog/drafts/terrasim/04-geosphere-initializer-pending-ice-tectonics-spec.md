---
status: draft
priority: normal
area: TerraSim
type: test-reconciliation
---

# Reconcile the pending GeosphereInitializer ice-tectonics example

## Purpose

Resolve the pending RSpec example in the misspelled `geosphere_initalizer_spec.rb` by reconciling it with the current Geosphere API, initializer behavior, existing tests, and approved TerraSim design intent.

This is a test-reconciliation task, not authorization to implement an ice-tectonics simulation feature.

## Current evidence

- [Pending example](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/spec/services/terra_sim/geosphere_initalizer_spec.rb) is in the misspelled `geosphere_initalizer_spec.rb` file. It is pending with the message that the Geosphere attribute does not exist, but it calls `ice_tectonics_enabled` (without the predicate suffix) and expects an ice giant initializer to set it to true.
- [Correctly named initializer spec](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/spec/services/terra_sim/geosphere_initializer_spec.rb) already checks `ice_tectonics_enabled?` and expects it to be false for an ice giant by default.
- [Geosphere model](https://github.com/trmccormick/galaxyGame/blob/main/galaxy_game/app/models/celestial_bodies/spheres/geosphere.rb) includes the current Geosphere implementation. The current public accessor is `ice_tectonics_enabled?`; do not infer that a missing non-predicate method means the feature is absent.
- [TerraSim design intent](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/terrasim.md) and [sphere models and interactions](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/sphere_models_and_interactions.md) describe ice-moon coupling and cryovolcanism as relevant broader modeling considerations, while explicitly distinguishing future modeling considerations from current implementation commitments. Existing ice-related fields or paths do not establish complete physical behavior.
- The active TerraSim draft grouping already contains runtime/time, biome/terrain dataflow, and deferred reference-world evaluation work. This test reconciliation belongs with the Geosphere initialization/process questions, but should remain narrowly scoped.

## Work

1. Confirm the pending example is still present and determine why RSpec reports it as pending in the current branch.
2. Trace the current Geosphere attribute/store accessor and initializer assignment behavior. Confirm whether the public API is intentionally predicate-shaped and whether the stored value is initialized or left at its default.
3. Compare both initializer specs and determine whether the misspelled file is a stale duplicate, whether any unique coverage in it remains valuable, and whether it should be consolidated, corrected, or retired.
4. Reconcile the two conflicting expectations:
   - old pending example: ice giants enable ice tectonics;
   - current correctly named spec: ice giants do not enable it by default.
   Use current wiki intent and source behavior. Do not choose an expectation merely to make the pending marker disappear.
5. Review relevant prior GeosphereInitializer task history, including the procedural-initialization proposal, for any still-valid requirements that affect this test. Do not revive the broader architecture task as a prerequisite unless the evidence shows it is necessary.
6. Make the smallest justified test-only correction, if the intended behavior is established. If the expected behavior is not established, retain an explicit pending/open question and report what decision is needed rather than inventing a rule.
7. Run the focused specs and report the resulting example counts and outcomes. Do not claim broader TerraSim validation from this focused run.

## Boundaries

- Do not add an `ice_tectonics_enabled` non-predicate alias solely to satisfy the stale example.
- Do not make ice tectonics automatically true for all ice giants without an approved physical/design rule.
- Do not implement tectonic, cryovolcanic, tidal-heating, ice-shell, or subsurface-ocean simulation as part of this task.
- Do not introduce a Cryosphere model or another simulation engine.
- Do not expand this into a general GeosphereInitializer rewrite, schema migration, or procedural world-generation project.
- If the investigation identifies a genuine broader design gap, record the question against the relevant wiki section and propose a separately scoped follow-up; do not silently broaden this task.

## Acceptance

- The source and status of the pending example are explained.
- The duplicate/misspelled spec relationship is resolved deliberately, preserving any unique useful coverage.
- The remaining test expectation matches current approved intent and actual initializer behavior, or the unresolved decision is clearly documented.
- Focused RSpec results are recorded.
- No new simulation behavior is introduced without separate design approval.

## Design authority

Use the current TerraSim and sphere-interaction wiki pages linked above for design intent. This task records the narrow test-reconciliation work only; the wiki remains authoritative for domain behavior.
