# Factory-before-build follow-ups

**Status:** Draft research workstream — accepted follow-ups decomposed for evidence gathering only. No implementation or test execution is authorized.

The December 28 merge follow-ups are separate concerns and must not be bundled into a broad regression cleanup.

**Review checkpoint (2027-01-01):** All three research drafts remain bounded, read-only research proposals. A focused static source/test-setup recheck was completed against GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`; current findings were added to each draft. This was not a dispatched full research run: no RSpec/Rake, database, seed, simulation, market, or application command was run. F-01 confirms the volatile service updates gas percentages without reconciling gas mass, total atmospheric mass, or pressure, and the pressure conversion paths remain inconsistent. F-02 confirms local-vs-import pricing coverage exists, but no dedicated Sabatier reactor implementation was found in tracked app source; the existing local-production pricing is not a feedstock landed-cost model. F-03 confirms `db/seeds.rb` requests `sol-complete`, while `spec/rails_helper.rb` does not load seeds; the pre-existing Earth/Venus test rows' provenance remains unknown. The accepted GO and follow-up dispositions are recorded in [December 2026 NEEDS_REVIEW context](../../../../archive/NEEDS_REVIEW_CONTEXT_2026-12.md). F-03 dynamic-path closure is preserved: commit `5a0d04b6d84d17826655886c60cbaad509d05a40` changes only `transit_engine_spec.rb`. F-02 remains a focused evidence check feeding the existing [Market Local Production implementation draft](../market-local-production/2026-12-11-MEDIUM-REFACTOR-MARKET-LOCAL-PRODUCTION-CAPABILITY.md), not a second implementation task. No research prompt was dispatched.

## Research drafts

1. [F-01 — volatile-release mass/accounting contract](2026-12-31-HIGH-RESEARCH-VOLATILE-RELEASE-MASS-ACCOUNTING.md) — trace stored volatile mass, gas mass, atmospheric total mass, pressure, and unit conventions. The current service updates gas percentages but does not visibly reconcile the other ledgers.
2. [F-02 — Sabatier landed-input pricing coverage](2026-12-31-MEDIUM-RESEARCH-SABATIER-LANDED-INPUT-COST-COVERAGE.md) — recover the historical removed assertions and compare them with current pricing policy/specs. This is a read-only evidence brief feeding the existing `market-local-production/` implementation draft, not a second implementation task. Current tests already cover some local-vs-import behavior; establish the exact missing contract before proposing tests.
3. [Transit fallback — seeded Earth/Venus body coverage](2026-12-31-MEDIUM-RESEARCH-TRANSIT-SEEDED-BODY-FALLBACK-COVERAGE.md) — establish the exact tracked/local seed orbital data and whether seeded records take the fallback path; compare that with synthetic fallback and dynamic-path examples.

## Sequence and boundaries

- These are read-only research tasks. They may proceed independently, but each requires its own normal draft review and owner approval before dispatch.
- Do not reopen the accepted GO for `fix/factory-before-build`, redo F-03 dynamic-path coverage, or treat the pre-final full-suite result as a post-merge run.
- The existing [terrain public asset-path draft](../visual-asset-generation-and-presentation/2026-12-06-HIGH-BUG-FIX-TERRAIN-BIOME-ASSET-PATH-CONTRACT.md) owns that optional finding; do not duplicate it.
- Robot unit discovery, shipyard ordering, and Rails test-guard findings remain low-priority/unverified until separately selected.
- Dependabot alerts are a separate security review and must be rechecked against the live repository before triage.
- No RSpec/Rake, database operation, code/spec change, task promotion, or dispatch is authorized by this folder.
