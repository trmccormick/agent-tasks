# TransitEngine Orbital Data

A focused repair of the data contract between JSONB `CelestialBody#orbital_elements` and `Mission::TransitEngine`'s symbol-keyed calculation helpers.

## Current disposition

- The December 6 full-suite log is the latest baseline: 4,963 examples, 146 failures, 53 pending.
- Six TransitEngine failures are documented in GalaxyGame `docs/wiki/NEEDS_REVIEW.md`, section 11.
- The current source snapshot's `orbital_data` normalizes key spelling but does not symbolize string keys. The logged Earth/Venus/Mars JSONB values are populated but are returned with string keys, while downstream methods read symbols. This drives the orbital radii to zero and the dynamic path to return zero transit days.
- The logged orbital-elements hashes also omit `orbital_period_days`, while phase/synodic helpers expect it. The model-level `orbital_period` values are present and must be reconciled with the calculation contract.
- The Hohmann-duration expression also needs a focused dimensional/formula check before expected transit values are accepted.

## Scope

Repair and test the dynamic orbital-data adapter/calculation path only. Preserve the topology-containment guard and the existing unknown/missing-data fallback behavior. Do not redesign the physical transfer model, invent new orbital values, or change unrelated mission systems.

The task remains a draft until the owner approves dispatch.
