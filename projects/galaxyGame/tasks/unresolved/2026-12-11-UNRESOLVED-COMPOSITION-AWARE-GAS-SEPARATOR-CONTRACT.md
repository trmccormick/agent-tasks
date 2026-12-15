# Unresolved: Composition-Aware Gas Separator Contract

**Origin:** `2026-09-19-HIGH-FEATURE-GAS-SEPARATOR-COMPOSITION-AWARE-PROCESSING.md`  
**Disposition:** Preserve the need for composition-aware separation, but do not implement the old proposed change to `MaterialProcessingService#complete_job`. The current code path and input contract do not match the old task's assumption.

## Established direction

- A shared Gas Separator consumes a `mixed_volatiles` batch and recovers its actual constituent compounds for compatible product storage.
- The canonical mixed-volatiles batch is one Item with `amount` equal to total mass and metadata composition retaining each constituent's mass. Percentages are derived; they are not an independent source of truth.
- Venus/Titan atmospheric cargo and lunar TEU/PVE volatile output should converge on this shared batch representation, but each producer must derive composition from its own source data.
- The Gas Separator is a later Luna infrastructure capability and part of the later HLT Mk2/Mk3 supply chain; it is not an HLT Prototype dependency.

See `docs/wiki/logistics/skimmer_and_mixed_volatiles.md` and `docs/wiki/technical/geosphere_materials_and_volatile_reservoirs.md`.

## Current code boundary

- `Manufacturing::MaterialProcessingService#complete_job` handles a declared `mixed_volatiles` output as a producer: it reads `geosphere.stored_volatiles`, normalizes the reservoir into fractions, and creates separate compound Items (excluding H2O in that branch). It does not consume a `mixed_volatiles` Item.
- The inspected `Job` model has no `input_item` association. The old task's example assumes `input_item.metadata['composition']` is directly available, but no such service contract was established.
- The current TEU simulation path also creates a scalar `Mixed Volatiles` item without constituent metadata and truncates fractional kg via `amount.to_i`. The PVE/TEU unit-buffer path aggregates buffer levels without preserving constituent identity. These are producer-side representation gaps.
- The current wiki audit did not establish a production Gas Separator job path that consumes a canonical mixed-volatiles batch and produces separated compound Items.
- `geosphere.stored_volatiles` is a solid-body reservoir, not atmospheric gas inventory. Do not use it as the fallback composition for an atmospheric cargo batch.

## Unresolved contract decisions

1. How does a separator job identify and consume the actual input `mixed_volatiles` Item and its metadata?
2. What operational-data schema maps incoming constituents to separated outputs, including compounds that are not directly recoverable by the installed separator?
3. How are separation efficiency, losses, byproducts, and mass balance represented without creating or losing mass?
4. How are outputs routed into compatible tank/storage capacity, and what happens when a tank is missing or full?
5. How do the TEU and PVE producer paths generate the same batch structure from their own actual source/reservoir data, rather than using a global crust composition fallback?
6. Which engine/job path executes the Gas Separator in a real settlement simulation? The current code search did not establish one.

## Do not carry forward from the old task

- Do not patch the `mixed_volatiles` producer branch as though it were a separator consumer.
- Do not use `crust_volatiles` as a generic fallback for a cargo batch with missing composition.
- Do not assume `input_item` exists on the current `Job`/service contract.
- Do not create a second mixed-volatiles representation or a Gas Separator-specific material-processing shortcut.

No implementation task is ready until the input Item contract, output mapping, producer convergence, and live execution path are defined. This record preserves the decision boundary without creating another speculative implementation task.
