# Unresolved: Generic Atmospheric Transfer Boundary

**Origin:** `2026-09-19-HIGH-ARCHITECTURE-PROPORTIONAL-ATMOSPHERIC-HARVESTING.md`  
**Disposition:** Preserve the proportional bulk-intake requirement; do not carry forward the proposed `CelestialBody#removeRawGas` implementation or create an implementation task until the generic transfer boundary is selected.

## Established direction

- Atmospheric skimmers capture the source body's actual current gas mixture in proportion to its composition, subject to craft capacity and extraction throughput.
- The extracted batch preserves every modeled constituent by chemical formula and mass in kg. The `mixed_volatiles` Item's `amount` is total batch mass; its metadata composition is the source of constituent masses. Percentages are derived, not stored as a competing source of truth.
- Raw intake must not be tied to TerraSim. The receiving cargo path is the craft's mixed-volatiles inventory, not the source body's or target body's planetary Atmosphere.
- The HLT Mk2 Venus and HLT Mk3 Titan harvesting programs use this later capability; it is not a dependency of the current HLT Prototype.

See the active design authority: `docs/wiki/logistics/skimmer_and_mixed_volatiles.md`.

## Existing code is partial, not an end-to-end solution

- `AtmosphereConcern#remove_gas(formula, amount_kg)` removes one named gas, updates total atmospheric mass and recalculates percentages, and destroys a record at or below 0.001 kg. It does not itself calculate and return a proportional multi-gas batch.
- `TerraSim::AtmosphericTransferService#perform_raw_transfer` already extracts all source gases proportionally, but it belongs to TerraSim and transfers between planetary Atmosphere records. The inspected implementation applies source-specific extraction limits and a 98% delivery factor; it is not the approved craft-cargo transfer path.
- `AIManager::AtmosphericExtractionService` calls the TerraSim raw mode from a source body directly to a target body's Atmosphere. The subsequent skimmer/cycler offload reads a separate skimmer Atmosphere. The inspected steps are not connected to the craft's mixed-volatiles Item.
- `Resource::AtmosphericHarvester#harvest_gases` is a separate single-gas helper with no production call site found; the current `Craft::Harvester` caller uses an unqualified class name and expects methods not verified on the inspected model.

## Unresolved design choices

1. **Operation home:** Candidate homes are a generic operation adjacent to `AtmosphereConcern#add_gas/remove_gas`, or a corrected/reworked `Resource::AtmosphericHarvester` service. These are candidates only. The old `CelestialBody#removeRawGas` proposal is not adopted.
2. **Result contract:** Decide how the generic transfer returns per-gas masses and provenance while preserving the active `mixed_volatiles` Item metadata contract.
3. **Atomicity and source update:** Define the transaction boundary across source-gas removals, total atmospheric mass, percentages, and cargo creation so partial extraction cannot lose or duplicate mass.
4. **Capacity and loss policy:** Define craft intake capacity, per-body extraction limits, venting/return-to-source behavior, and any real transfer losses. Do not reuse TerraSim's hardcoded 98% delivery or source-specific limits without an owner decision.
5. **Cargo integration:** Reconcile the source extraction result with the craft's actual Inventory/Item path and the cycler/depot handoff. Do not substitute `skimmer.atmosphere`, a plain `raw_cargo` hash, or planetary target Atmosphere for the agreed mixed-volatiles inventory.
6. **Regolith/TEU boundary:** The old task also listed regolith/TEU extraction as a caller. That is not established by the atmospheric-skimmer contract; do not reuse this raw atmospheric operation for regolith processing without a separate source/material model and explicit design decision.

## Implementation boundary

No new implementation task is ready until the owner resolves the operation home and the contract above is sufficiently defined. Once decided, the implementation should be a generic source-to-craft raw atmospheric transfer, not a Venus-specific branch or a TerraSim dependency. Preserve the current HLT Mk2/Mk3 mission sequencing; do not pull this work into the HLT Prototype.
