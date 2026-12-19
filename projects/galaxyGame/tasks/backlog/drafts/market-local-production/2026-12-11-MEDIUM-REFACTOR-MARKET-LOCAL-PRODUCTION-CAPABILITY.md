---
status: draft
priority: MEDIUM
type: refactor
system_domain: MARKETS
mvp_alignment: ECONOMY
local_worker_safe: true
created: 2026-12-11
last_updated: 2026-12-11
depends_on: []
blocks: []
notes: "Owner decision is settled in the market wiki. Draft is investigation and implementation reconciliation only; no material JSON schema or code changes are pre-authorized."
---

# Market Local Production Capability and Landed-Cost Reconciliation

## Purpose
## Existing strategy-evaluation API

The public `Market::NpcPriceCalculator.evaluate_strategy(material:, location:, context: {})` API already exists and is used by AI Manager acquisition/decision paths. It evaluates EAP, local extraction, and CapEx-amortization references and selects a location-dependent primary strategy. Do not create a parallel evaluator or re-implement this strategy-selection layer.

This existing API is only a starting point for the reconciliation: its local estimate still relies on the legacy `pricing.lunar_production.cost_per_kg` override or a capability check plus `EconomicConfig.local_production_cost`. The task below is to establish whether the full supply chain is viable and calculate its landed feedstock and operating costs; the current evaluator must not be mistaken for proof that those costs are already complete.

See [Markets, EAP & GCC/USD Peg](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/markets/markets_eap_and_peg.md#verified--ai-manager-acquisition-strategy-evaluation) for the current code-backed behavior.


Reconcile `Market::NpcPriceCalculator` and its tests with the established local-production design. The market must decide whether a settlement can manufacture a good from its complete available supply chain, then value that production using all relevant costs. It must not require a world-specific availability flag in material data.

This is a focused market task, not a redesign of the full economy or manufacturing simulation.

## Owner-confirmed design to preserve

1. **Natural resources are only one source of inputs.** A settlement may use locally extracted resources, existing inventory, and delivered/imported supplies.
2. **Imported feedstocks increase local production cost.** A product made locally from imported inputs is still locally manufactured, but the landed purchase cost of those inputs belongs in its production valuation.
3. **Compare complete alternatives.** Compare the full local production cost with the landed cost of importing the finished good. Avoid double-counting transport or other costs already included in a supplier price.
4. **Production capability is contextual.** Feasibility depends on the available inputs, installed extraction/processing equipment and facilities, process chain, throughput, and operating constraints—not a material-level flag naming a world or facility.
5. **Regional logistics and inventory turnover matter.** Demand close to production can reduce storage residence time and cumulative boiloff losses. Do not change a fuel's physical boiloff rate to represent faster turnover; model the lower accumulated loss from less time in storage.
6. **Capacity and supply can be partial.** Local production may be feasible but unable to satisfy all demand. Imports can supplement local output rather than forcing an all-local or all-imported classification.

### Examples that constrain the design

- **Luna methane:** Hydrogen derived from locally mined PSR ice can be combined with imported/delivered CO2 through the Sabatier process. Methane is locally manufactured, and the CO2 landed cost contributes to its local production cost. Exact recipes and throughput must come from the existing canonical process definitions; do not invent them in this task.
- **Luna hydrolox:** Water-derived hydrogen and oxygen can support local hydrolox production for transports operating around Luna. Nearby recurring demand can turn inventory over faster, reducing storage time and cumulative boiloff exposure. Its actual boiloff rate is not changed.

These are examples of general rules, not methane- or hydrolox-specific pricing exceptions.

## Investigation and implementation boundaries

1. Trace `Market::NpcPriceCalculator` and every relevant caller through its public pricing interface. Document the current paths for:
   - local-production eligibility;
   - precursor/resource capability checks;
   - installed extraction and processing equipment;
   - production cost calculation and any `pricing.lunar_production.cost_per_kg` override;
   - fallback to import/EAP or other landed-price alternatives.
2. Trace how the calculator obtains settlement/world context, available resource quantities, inventories, and delivered/imported feedstock supply. Verify which paths exist and are actually used. Do not assume that a capability service or inventory model is integrated merely because it exists.
3. Determine how production recipes/process chains express required inputs, outputs, throughput, and installed equipment. Reuse canonical definitions; do not create a Sabatier-only or hydrolox-only pricing branch.
4. Establish how imported feedstock prices and transport/delivery costs are represented. Include the landed cost of each imported input in the local production cost, while avoiding double-counting delivery already included in supplier prices.
5. Inspect how production cost accounts for local extraction/processing, energy, equipment operation, maintenance/replacement, and facility/operating overhead. Identify missing cost inputs rather than silently treating them as zero.
6. Inspect storage and boiloff handling where it materially affects regional fuel economics. Determine whether the existing inventory/market path can account for residence time and accumulated losses. Do not build a generalized inventory-aging subsystem unless a demonstrated gap requires a separate proposal.
7. Reconcile the legacy `pricing.lunar_production` behavior. The absence of that block must not automatically mean local production is impossible. Decide whether the optional `cost_per_kg` override has a valid world-neutral role, should be replaced by an existing canonical cost source, or should be retired. Do not preserve a misleading override merely for compatibility.
8. Move or remove misplaced material-schema assertions from `spec/services/ai_manager/sabatier_reactor_spec.rb` as appropriate. Market behavior belongs under market/pricing specs and should be exercised through public behavior rather than a private-method assertion.
9. Implement only the focused changes required to make the market behavior consistent with the established design. If supply, inventory, logistics, or production contracts are missing or cannot be connected without a broader redesign, stop and document the specific gap rather than inventing a new architecture.

## Acceptance criteria

- Local-production eligibility is not gated by `pricing.lunar_production.available` or another world-specific material-level availability flag.
- `facility_required` is not introduced as a required material field; installed capability and the actual process chain establish equipment requirements.
- Local production can use a valid mixture of local resources, existing inventory, and delivered/imported feedstocks.
- Imported feedstocks contribute their purchase and landed delivery costs to the locally manufactured product's production valuation.
- The market compares complete local production cost with the landed cost of importing the finished product.
- Local production can supplement imports when local capacity or feedstock supply is insufficient; no all-or-nothing classification is imposed without a code-contract reason.
- Relevant production costs and losses are included where supported by canonical data and code. Costs are not silently omitted or double-counted.
- Faster regional inventory turnover is represented as reduced storage residence time/cumulative boiloff exposure, not as a changed physical boiloff rate.
- Sabatier and hydrolox remain ordinary examples of reusable production and regional logistics rules; no special-case pricing logic is added for either.
- Tests exercise public market/pricing behavior and cover local-only inputs, imported feedstocks, unavailable/insufficient supply, and comparison with finished-good import cost where the existing contracts permit.
- The AI Manager spec no longer presents market/material-schema assertions as Sabatier operation tests.
- No unrelated market redesign, new generic storage subsystem, or broad production-engine refactor is included.

## Constraints and authorization

- Do not edit material JSON or add `pricing.lunar_production` blocks to make tests pass.
- Do not invent recipes, yields, resource deposits, transport prices, or numerical cost assumptions.
- Do not modify unrelated blueprints or operational data.
- No commit/push unless separately authorized by the owner.
- This file is a draft. It is not approved for dispatch until the owner reviews it.

## Required synthesis before implementation

Record:
- verified current code paths and their actual runtime callers;
- which supply/inventory/logistics/process inputs are available to the calculator today;
- exact behavior when legacy `lunar_production` data is absent;
- cost components already included, missing, or potentially double-counted;
- whether boiloff/residence-time effects are currently represented and where;
- the smallest safe implementation boundary and any prerequisite task.

Do not claim end-to-end capability from isolated classes or tests.
