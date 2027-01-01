---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: MEDIUM
type: research
system_domain: LOGISTICS
mvp_alignment: OTHER
local_worker_safe: true
last_updated: 2027-01-01
---

# Research seeded Earth/Venus transit fallback behavior and coverage

**Status:** Draft — read-only research. Not approved for promotion or dispatch.

## Objective

Establish whether the seeded `EARTH-01` and `VENUS-01` records used by `spec/services/mission/transit_engine_spec.rb` actually take the fallback path because orbital data is absent, and determine the smallest focused coverage needed to distinguish that path from the dynamic calculation.

The F-03 synthetic dynamic-path assertion was closed by commit `5a0d04b6d84d17826655886c60cbaad509d05a40`, whose diff changes only `transit_engine_spec.rb`. Do not reopen or modify F-03; this brief is limited to seeded Earth/Venus path selection.

## Baseline source evidence (2026-12-31 snapshot)

Baseline source snapshot: GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` (2026-12-31 snapshot). Reconfirm the source revision before any future research; these observations are not a claim about later `develop` heads.

- `Mission::TransitEngine.orbital_data` returns nil when the body cannot be found or its `orbital_elements` are nil/empty.
- `calculate_transfer_window` uses `fallback_transfer_window` when either endpoint lacks orbital data or dynamic transit duration is zero.
- The current spec has a synthetic dynamic-path example that explicitly expects no fallback, and a synthetic missing-period example that expects fallback.
- The seeded `EARTH-01` → `VENUS-01` example checks the returned 146-day window but does not assert whether the dynamic or fallback path was used.
- The December 28 follow-up reports that the seeded Earth/Venus records take the fallback path. This must be verified against the exact data loaded by the current test setup; local/ignored JSON may affect the result.

## Current source and test-setup recheck — 2027-01-01

GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`:

- `Mission::TransitEngine` (blob `6587747d2d84d8b4b1aff3c60ca8a4a259ab73a3`) reads each body's persisted `orbital_elements` JSONB. If either endpoint has no usable orbital data, or the dynamic duration is invalid, it uses the fallback transfer-window calculation.
- The Earth-to-Venus example in `transit_engine_spec.rb` (blob `383c4415c93c6133b338dc9c6ba31f5d238efa08`) looks up existing `EARTH-01` and `VENUS-01` rows and expects a 146-day window; it does not create those rows in that example or assert whether the dynamic or fallback branch produced the result. Other examples in the same spec create synthetic planets with explicit orbital elements and separately exercise missing-data fallback.
- `spec/rails_helper.rb` (blob `d39947a8279e29423d9671c785ac31c0a1aef156`) does not load seeds. `db/seeds.rb` (blob `08d653806d0ba12a22901365940497eb963ddc10`) requests `sol-complete` through `SystemBuilderService`, but that does not prove how the test database used by this spec was populated. The actual source/provenance of the pre-existing Earth/Venus rows remains unknown.
- Keep the Sol dataset distinction explicit: `sol.json` is a deliberately slim setup/testing convenience; `sol-complete.json` is the fuller dataset and is requested by the normal seed script. Neither fact establishes that this particular RSpec example loads one or the other. Do not infer a production data-selection policy from the test fixture.
- The task therefore needs a Git-aware trace of test DB setup and row provenance before attributing the 146-day result to a particular orbital dataset. Do not modify the fallback or assert the example is exercising the dynamic path based on its expected value alone.

No RSpec, Rake, database, seed, or simulation operation was run. This is a source/test-setup inspection only.

## Required investigation

1. Inspect the exact test database setup, seed loader, and `sol-complete` data source used by the focused spec. Establish whether the body records and orbital elements are tracked, generated, or local-only.
2. Trace `EARTH-01` and `VENUS-01` through `orbital_data` and `calculate_transfer_window`; record the exact reason the dynamic path is or is not selected.
3. Distinguish the normal test seed path from synthetic factory examples and any machine-local database/data state.
4. Review the existing transit fallback and dynamic-path examples. Identify whether the seeded-body path needs an explicit expectation, a dedicated isolated fixture, or no additional test.
5. Recommend a deterministic regression test that proves the intended path without depending on untracked local JSON or weakening the topology guard.
6. Do not run RSpec or change the spec.

## Scope and stop conditions

- Read-only source, seed, fixture, spec, and data-path inspection.
- Do not run RSpec, Rake, seeds, migrations, or database operations.
- Do not edit code, specs, data, wiki, or task lifecycle state.
- If the exact seeded orbital data cannot be recovered from the tracked repository or supplied test data, stop and report that evidence gap.

## Required report

Save a dated report under `projects/galaxyGame/summaries/` with exact checkout/revision, seed provenance, orbital-data availability for both bodies, branch decision trace, current test coverage, and a focused recommendation.

## Acceptance criteria

- [ ] The exact data source for seeded Earth/Venus records is established or explicitly unavailable.
- [ ] The actual dynamic/fallback path is proven from the data and source.
- [ ] Existing synthetic coverage is distinguished from seeded-record coverage.
- [ ] Any proposed new assertion is deterministic and does not rely on ignored local data.
- [ ] No test, code, data, or runtime changes occur.

## Dependencies

Read the December 28 transit-fallback follow-up in `projects/galaxyGame/archive/NEEDS_REVIEW_CONTEXT_2026-12.md` and `docs/architecture/transit_engine_contract.md` before starting. Preserve the accepted F-03 dynamic-path closure.

This draft does not authorize test changes or implementation.
