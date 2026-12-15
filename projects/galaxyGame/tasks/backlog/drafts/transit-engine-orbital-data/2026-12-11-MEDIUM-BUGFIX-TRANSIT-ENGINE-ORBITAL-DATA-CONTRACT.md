---
status: draft
priority: MEDIUM
type: bugfix
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
created: 2026-12-11
last_updated: 2026-12-11
depends_on: []
blocks: []
notes: "Focused runtime calculation repair derived from the Dec 6 full-suite log and current source review. Draft only; no code changes or dispatch authorized."
---

# TransitEngine Orbital Data Contract and Dynamic Duration Repair

## Purpose

Repair the data contract between JSONB `CelestialBody#orbital_elements` and `Mission::TransitEngine` so valid stored orbital data reaches the dynamic transfer calculation correctly.

This replaces the stale September 29 refactor task. It is not a general TransitEngine refactor and does not authorize changes to the physical transfer model or mission architecture.

## Evidence and current diagnosis

The December 6 full-suite run is the latest full-suite baseline: **4,963 examples, 146 failures, 53 pending**. Six failures occurred in `spec/services/mission/transit_engine_spec.rb`:

| Spec line | Observed result |
|---|---|
| 66 — Earth→Venus window | Expected arrival 10 Jun 2030; got 15 Jan 2030 |
| 84 — Earth→Mars window | Expected 259 transit days; got 0 |
| 124 — scheduled departure | Expected arrival 10 Jun 2030; got 15 Jan 2030 |
| 148 — `has_arrived?` before arrival | Expected false; got true |
| 164 — `days_remaining` before arrival | Expected positive; got -100 |
| 169 — `days_remaining` on arrival day | Expected 0; got -146 |

The current GitHub source snapshot shows:
- `orbital_data` reads `body.orbital_elements` and calls `transform_keys` to normalize key spelling, but the block returns downcased strings and never symbolizes them.
- `transform_keys` preserves string keys. JSONB hashes returned by ActiveRecord use string keys, while calculation helpers such as `orbit_radius_km` access symbol keys (for example `:semi_major_axis`). The key lookup therefore resolves to nil/zero.
- When both radii resolve to zero, `compute_transit_days_dynamic` calls `fallback_transit_days`, which returns zero when both orbital hashes are present but both radii are zero. The zero-day result propagates into the arrival date and downstream helper failures.
- The December 6 SQL log shows populated string-keyed JSONB orbital data for Earth, Venus, and Mars, including numeric `semi_major_axis` values. The fallback warnings printed later in the TransitEngine spec run belong to explicit fallback-characterization examples, not the six failures.

There are two adjacent data/calculation-contract questions that must be checked before calling the repair complete:
1. The logged `orbital_elements` hashes include `semi_major_axis`, `eccentricity`, `inclination`, and `mean_anomaly`, but do not include `orbital_period_days`. The celestial-body records do have a model-level `orbital_period` value. The phase and synodic helpers currently expect `orbital_period_days` inside the orbital hash. Reconcile these fields using the existing canonical data source; do not add duplicate or invented values.
2. Verify the Hohmann transfer-time expression in `compute_transit_days_dynamic`. The code computes `semi_major_sum = (r1 + r2) / 2` and then uses `semi_major_sum**3 / (8 * μ)`, while the documented expression is based on `(r1 + r2)**3 / (8 * μ)`. Confirm the derivation and units before changing the formula or accepting expected durations. Do not simply preserve or replace the legacy 146/259-day constants without validating the calculation contract.

The December 6 log does not identify its Git commit/branch or Docker image. Correlate the local run's source version with the current GitHub snapshot before implementation.

## Investigation and implementation boundaries

1. Compare the December 6 local version of `transit_engine.rb` and its spec with the current repository snapshot. Record any relevant version differences before changing code.
2. Trace the actual ActiveRecord type and shape returned by `CelestialBody#orbital_elements`. Confirm how JSONB keys are represented and whether mixed string/symbol inputs can occur.
3. Normalize the returned orbital-data hash to the key type already used by the calculation helpers. Prefer one consistent contract; do not leave a mixture of string and symbol keys.
4. Reconcile `orbital_period` and `orbital_period_days` using the existing model/data definitions. Do not create a second period source in JSON unless the existing contract explicitly requires it.
5. Validate the Hohmann transfer-time expression, units, rounding, and phase/synodic wait behavior against the documented calculation. Keep any physics-model change limited to a demonstrated defect in this calculation.
6. Ensure invalid or incomplete orbital data is distinguished from valid orbital data. Do not silently turn a populated but unusable hash into a zero-day successful transit.
7. Preserve the Phase 1 topology-containment guard and its existing characterization tests. Do not weaken or bypass it to reach the dynamic calculation.
8. Preserve the established missing-orbital-data fallback and its separate characterization tests unless code inspection demonstrates a distinct defect there.
9. Keep `schedule_departure`, `has_arrived?`, and `days_remaining` behavior derived from the same calculated transit record. Avoid separate hardcoded duration logic in downstream helpers.
10. Stop and report any broader orbital-data schema or physical-model decision that cannot be resolved from existing code/data and the documented contract.

## Acceptance criteria

- `orbital_data` returns a consistent key type compatible with every downstream orbital calculation helper.
- A regression example using JSONB-style string-keyed orbital data proves `semi_major_axis` is read as a positive radius rather than silently becoming zero.
- The calculation receives a valid orbital period through the canonical model/data contract; phase propagation and synodic-period calculations do not silently operate on zero or infinite period values.
- The dynamic transfer calculation uses the validated Hohmann expression, correct units, documented rounding, and explicit handling of phase/synodic wait behavior.
- Earth→Venus and Earth→Mars examples exercise the intended dynamic path with controlled orbital inputs. Expected values are derived from those inputs and the validated formula; they are not copied blindly from legacy constants.
- Arrival dates equal departure dates plus the calculated transit duration.
- `schedule_departure` carries the same `transit_days` and arrival date returned by the transfer-window calculation.
- `has_arrived?` and `days_remaining` pass before-arrival, arrival-day, and overdue boundary examples using the returned transit record's actual duration.
- Topology rejection and missing-orbital-data fallback characterization remain intact.
- Targeted TransitEngine specs pass. Do not run the full suite as part of this task; the full-suite baseline is human-owned.
- No unrelated refactor, broad astronomy rewrite, schema migration, or mission-system redesign is included.

## Constraints and authorization

- Do not edit star-system JSON, blueprints, or operational data to make tests pass.
- Do not invent orbital parameters or transit durations.
- Do not weaken the topology guard or force route-table fallback for known planets.
- Do not change unrelated mission, Rake, AI Manager, or StarSim behavior.
- No commit/push unless separately authorized by the owner.
- This file is a draft. It is not approved for dispatch until the owner reviews it.

## Required synthesis before implementation

Record:
- the exact December 6 source version compared with the current repository;
- the ActiveRecord JSONB key types observed in the test environment;
- the canonical source of orbital period values;
- the validated transfer-time formula and units;
- the smallest safe code/spec boundary;
- targeted test output and any remaining runtime question.

Do not claim the full mission transit capability is operational based only on an isolated unit spec.
