# Factory-before-build follow-ups

**Status:** Draft research workstream — accepted follow-ups decomposed for evidence gathering only. No implementation or test execution is authorized.

The December 28 merge follow-ups are separate concerns and must not be bundled into a broad regression cleanup.

## Research drafts

1. [F-01 — volatile-release mass/accounting contract](2026-12-31-HIGH-RESEARCH-VOLATILE-RELEASE-MASS-ACCOUNTING.md) — trace stored volatile mass, gas mass, atmospheric total mass, pressure, and unit conventions. The current service updates gas percentages but does not visibly reconcile the other ledgers.
2. [F-02 — Sabatier landed-input pricing coverage](2026-12-31-MEDIUM-RESEARCH-SABATIER-LANDED-INPUT-COST-COVERAGE.md) — compare the historical removed assertions, current local-production pricing, canonical landed-input-cost intent, and existing specs. Current tests already cover some local-vs-import behavior; the exact missing contract must be established before adding tests.
3. [Transit fallback — seeded Earth/Venus body coverage](2026-12-31-MEDIUM-RESEARCH-TRANSIT-SEEDED-BODY-FALLBACK-COVERAGE.md) — establish the exact tracked/local seed orbital data and whether seeded records take the fallback path; compare that with synthetic fallback and dynamic-path examples.

## Sequence and boundaries

- These are read-only research tasks. They may proceed independently, but each requires its own normal draft review and owner approval before dispatch.
- Do not reopen the accepted GO for `fix/factory-before-build`, redo F-03 dynamic-path coverage, or treat the pre-final full-suite result as a post-merge run.
- The existing [terrain public asset-path draft](../visual-asset-generation-and-presentation/2026-12-06-HIGH-BUG-FIX-TERRAIN-BIOME-ASSET-PATH-CONTRACT.md) owns that optional finding; do not duplicate it.
- Robot unit discovery, shipyard ordering, and Rails test-guard findings remain low-priority/unverified until separately selected.
- Dependabot alerts are a separate security review and must be rechecked against the live repository before triage.
- No RSpec/Rake, database operation, code/spec change, task promotion, or dispatch is authorized by this folder.
