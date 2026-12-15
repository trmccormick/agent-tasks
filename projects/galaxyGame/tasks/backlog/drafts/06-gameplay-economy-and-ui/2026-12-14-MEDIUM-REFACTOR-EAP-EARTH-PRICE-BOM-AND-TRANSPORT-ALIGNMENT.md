---
status: draft
resume: false
priority: MEDIUM
type: refactor
system_domain: ECONOMY
mvp_alignment: LUNA_MVP
local_worker_safe: false
last_updated: 2026-12-14
---

# Align EAP calculation with the wiki: Earth price, BOM rollup, mass fallback, one transport source

## Agent Dispatch Interface

**DRAFT ONLY, NOT DISPATCHABLE.** Tracy must approve. Code task: run on the Rails 8 branch, not main. Read `docs/wiki/markets/markets_eap_and_peg.md` first; it is the design authority and already states the intended model. Needed before the HLT harvest missions are priced (methane and N2 delivered from Venus and Titan are valued at EAP), so not deferred-by-default.

## Objective

Make the code match the wiki: EAP(destination) = Earth-side value of the shipped item + route transport. The Earth-side value comes from, in order: (1) researched blueprint or catalog Earth price, (2) BOM rollup at each material's Earth price plus an optional finishing fee, (3) mass-based last resort. The refining factor is not part of EAP.

## Findings this task fixes (VERIFIED by reading `galaxygame` main `24bc606`; not run)

1. `Tier1PriceModeler#calculate_eap` multiplies the Earth price by `determine_refining_factor` (config `refining_factors`, `ore_to_metal` 2.5). The wiki says this must be removed. The config also has separate spot prices for ore and metal, so the factor double counts.
2. `Tier1PriceModeler` has no BOM rollup path and no mass-based fallback; it handles raw commodities only. A finished Earth price on a blueprint is not read (the wiki notes the v1.6 template stores it at `cost_data.purchase_cost` while the code prefers `pricing.earth_usd.base_price_per_kg`).
3. `AiManager::MissionPlannerService` (about L717-719) applies `refining_factor('default')` to an Earth price separately.
4. Three launch costs disagree: `INITIAL_TRANSPORTATION_COST_PER_KG` 1,320 USD/kg (`game_constants.rb`), 544.22 USD/kg (`lib/tasks/ai_manager_sol_test.rake`), and the config route rates (bulk 100 GCC/kg x route modifiers; Earth to Luna 100 GCC/kg). Only the config feeds EAP.
5. `TransportCostService.determine_category` never returns `specialized`, so cryogenic cargo is priced as bulk. `in_situ_refueling_available?` always returns false. `technology_multiplier` was not seen applied.

## Scope

- Remove the refining factor from EAP (default 1.0 only if an explicit per-material `eap_modifier` is added; fee formula stays OPEN per the wiki).
- Read the Earth price from one canonical field; add the BOM rollup and mass fallback as separate, tested steps.
- Make `economic_parameters.yml` the single transport source; stop other callers using the 1,320 and 544.22 constants for pricing (leave the constants if other code needs them, and list them).
- Fix `determine_category` for cryogenic cargo only if Tracy agrees (design choice).
- Update specs. Report which specs fail on the Rails 8 branch before and after.

## Out of scope

JSON data edits, wiki edits, settlement import-fee policy, NPC price bands, `in_situ_refueling_available?` wiring, GCC unpeg.

## Owner decisions needed

1. Which launch cost is the authority (config route rates, or another). Real reference (REPORTED, New Space Economy 2026-06-21): no verified Starship price exists; targets imply about $7 to $100/kg to orbit; $300 to $1,000/kg is called disruptive.
2. Whether `specialized` (cryogenic) cargo should be priced at the 250 GCC/kg rate.
3. Finishing-fee formula for BOM rollups (OPEN in the wiki).

## Acceptance

- `calculate_eap` no longer references a refining factor; specs cover blueprint price, BOM rollup, mass fallback, zero Earth price plus transport.
- No other EAP caller applies a refining factor.
- A short report lists every remaining use of the 1,320 and 544.22 constants.
