# Virtual Ledger In-Situ Savings Conversion Reconciliation

**Status:** Draft — not dispatched  
**Priority:** LOW — future economic-system correctness; not an HLT Prototype gate  
**Type:** Focused bug investigation and correction  
**Owner:** Owner-selected agent; suitable for a bounded Qwen assignment after approval

## Purpose

Reconcile the in-situ production-savings calculation in `Financial::VirtualLedgerService` with the documented USD/GCC bootstrap peg, and establish how the resulting ledger entry is denominated and consumed.

## Design authority

- [Markets, EAP, and GCC/USD Peg](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/markets/markets_eap_and_peg.md) — canonical 1:1 bootstrap peg and the configured source of truth.
- [AI Manager Economic Loops](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/logistics/ai_manager_economic_loops.md) — Virtual Ledger intent, accounting boundaries, and known implementation gaps.

Do not redefine the currency policy in this task. The wiki already establishes the initial 1:1 peg. Any change to that policy requires a separate owner decision.

## Verified starting evidence

- `galaxy_game/app/services/financial/virtual_ledger_service.rb` implements `record_in_situ_savings` as `savings_usd = amount * eap_price`, then divides by `exchange_rate_to_gcc`.
- The private helper currently returns hardcoded `100.0`.
- `galaxy_game/config/economic_parameters.yml` sets `currency.usd_to_gcc_peg: 1.0`.
- `EconomicConfig.usd_to_gcc_peg` exposes that configured value.
- The in-situ savings `LedgerEntry` is currently created with `currency: nil`.
- The calculation mismatch is verified. The downstream AI Manager impact and the intended currency semantics of this ledger entry are not yet verified.

## Bounded scope

1. Trace callers of `record_in_situ_savings` and readers/aggregators of `:in_situ_savings` entries. Identify whether any AI Manager or project-viability decision consumes the recorded amount.
2. Inspect the `LedgerEntry` model, schema, validations, related specs, and reporting paths to establish whether `amount` is intended to be a GCC value, a currency-neutral valuation, or another accounting quantity. Explain the current `currency: nil` behavior.
3. Check existing tests for assertions tied to the hardcoded 100.0 and determine the smallest regression coverage needed.
4. Reconcile the method with the canonical configured peg. If the value is intended to be GCC-denominated, use the existing `EconomicConfig.usd_to_gcc_peg` source rather than introducing another rate or hardcoded constant, and record the appropriate currency consistently. If the entry is intentionally currency-neutral, preserve that model and document the unit/valuation semantics explicitly.
5. Make only the narrow correction supported by the evidence. Do not change general exchange-rate architecture or Virtual Ledger settlement policy.

## Acceptance criteria

- The caller and consumer paths are identified, including whether the value influences AI Manager decisions.
- The intended unit and currency semantics of `:in_situ_savings` are explicit and consistent with the wiki.
- No conflicting hardcoded USD/GCC rate remains in this calculation path.
- Focused regression coverage demonstrates the configured 1:1 bootstrap behavior and the correct ledger-entry semantics.
- Relevant tests pass; unrelated failures are recorded, not expanded into scope.
- The wiki is updated only if the investigation reveals a durable design clarification beyond the current documented peg.

## Dependencies and scheduling

- This is independent future economic-system preparation. It is not required for the GCC mining satellite or HLT Prototype Rake mission.
- It may be assigned during otherwise-idle agent capacity when the owner selects it and no active work conflicts with the affected files.
- It does not depend on multi-currency unpegging or unification of the in-memory and database-backed exchange-rate systems.

## Out of scope

- Unifying `Financial::ExchangeRateService` and `Financial::ExchangeRate`.
- Designing dynamic exchange rates or GCC unpegging.
- Redesigning Virtual Ledger credit, debt, overdraft, or settlement policy.
- Broad AI Manager financial-decision refactoring.
- Changing EAP calculation or transport pricing.
