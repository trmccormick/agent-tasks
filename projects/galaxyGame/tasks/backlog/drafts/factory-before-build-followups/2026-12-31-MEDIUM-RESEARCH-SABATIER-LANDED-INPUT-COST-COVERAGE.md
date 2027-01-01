---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: ECONOMY
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Research Sabatier local-production pricing and landed-input-cost coverage

**Status:** Draft — read-only research. Not approved for promotion or dispatch.

## Objective

Determine whether the current NPC pricing path and its specs preserve the owner-established rule that local-production eligibility and price evaluation account for the complete supply/production chain, including the landed cost of imported feedstocks. Reconcile the historical Sabatier assertion removals with the current implementation and tests before proposing any new test task.

This brief is a read-only evidence check for the existing [Market Local Production Capability and Landed-Cost Reconciliation draft](../market-local-production/2026-12-11-MEDIUM-REFACTOR-MARKET-LOCAL-PRODUCTION-CAPABILITY.md). It does not create a second Sabatier implementation task; findings should be folded into that canonical draft.

## Baseline source evidence (2026-12-31 snapshot)

Baseline source snapshot: GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` (2026-12-31 snapshot). Reconfirm the source revision before any future research; these observations are not a claim about later `develop` heads.

- `Market::NpcPriceCalculator#calculate_import_cost` selects local production when `can_produce_locally?` succeeds; otherwise it uses Earth import cost.
- `calculate_local_production_cost` currently returns material `pricing.lunar_production.cost_per_kg` when present, otherwise `EconomicConfig.local_production_cost` for the settlement maturity. The inspected method does not itself roll up imported feedstock landed costs or a production BOM.
- `can_produce_locally?` checks material availability, the body's precursor capability, and whether settlement units expose the target resource in `output_resources`.
- `npc_price_calculator_spec.rb` already contains local-vs-import examples, including a local price of 2.0/kg and cheaper-than-import behavior. Therefore, do not claim there is no local-production coverage.
- `sabatier_reactor_spec.rb` currently has only a nil-settlement local-production check; `sabatier_refinements_spec.rb` contains a weak boolean-membership assertion. The exact three historical assertions and their intended semantics must be recovered before concluding what is missing.

## Required investigation

1. Read the canonical economy/EAP wiki pages and the December 11 owner direction: local-production eligibility must account for the complete supply and production chain, including landed cost of imported feedstocks.
2. Inspect the historical commits that removed the three Sabatier pricing assertions. Recover their exact expectations, setup, and rationale; distinguish valid behavior from stale/incorrect assertions.
3. Trace the current Sabatier material and feedstock chain, including CO2/H2 sourcing, import/transport cost, local availability, facility/equipment requirements, and the path from those inputs to the produced CH4 cost.
4. Trace `Market::NpcPriceCalculator`, `Tier1PriceModeler`, `EconomicConfig`, and relevant material JSON fields. Distinguish Earth EAP, landed import cost, local extraction cost, production input cost, CapEx amortization, and market price.
5. Compare the current `npc_price_calculator_spec.rb`, `sabatier_reactor_spec.rb`, `sabatier_refinements_spec.rb`, and any relevant service specs. Identify which contracts are already covered and which are not.
6. Recommend a small set of deterministic tests that prove the established landed-input-cost behavior without freezing unapproved numeric assumptions. Do not edit specs.

## Scope and stop conditions

- Read-only source, commit-history, wiki, data-template, and spec inspection.
- Do not run RSpec, Rake, market simulation, seeds, or database operations.
- Do not modify code, specs, data, wiki, or task lifecycle state.
- If the intended Sabatier input sourcing/price policy is not canonical, record the exact owner decision required and stop before recommending numeric expectations.

## Required report

Save a dated report under `projects/galaxyGame/summaries/` with exact source revision, historical assertion comparison, feedstock-to-product price trace, current test coverage, verified policy, and recommended missing regression cases.

## Acceptance criteria

- [ ] The three removed assertions are recovered and classified.
- [ ] Existing local-vs-import test coverage is accurately acknowledged.
- [ ] Imported feedstock landed cost is traced through the actual Sabatier production chain.
- [ ] Current pricing behavior is compared with canonical owner intent.
- [ ] No code, spec, data, wiki, or runtime changes occur.

## Dependencies

Read the December 28 F-02 follow-up in `projects/galaxyGame/archive/NEEDS_REVIEW_CONTEXT_2026-12.md`, the existing [Market Local Production draft](../market-local-production/2026-12-11-MEDIUM-REFACTOR-MARKET-LOCAL-PRODUCTION-CAPABILITY.md), `docs/wiki/markets/markets_eap_and_peg.md`, and the current local-production pricing specs before starting.

This draft does not authorize test changes or implementation.
