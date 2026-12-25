# Modernize Demonstrator Integration Coverage

**Status:** Draft — planning/review only  
**Priority:** Parallel planning; implementation after the relevant current paths are identified  
**Objective:** Replace stale demonstrator integration scripts with a small maintained, accelerated suite that verifies current application behavior.

## Scope

Inventory only the legacy scripts relevant to the demonstrator and map useful stages/assertions to current JSON inputs, services/domain paths, existing RSpec coverage, and explicit disposition: update, consolidate, or retire.

Start with a small slice:
1. profile/manifest and blueprint preflight;
2. craft/payload readiness and finite landing/settlement handoff;
3. one AI Manager-owned deployment or robot operation.

Use current JSON manifests/profiles/task definitions and supported factories/helpers. Tests should call current application interfaces and assert persisted records/effects. Reuse or consolidate existing RSpec coverage rather than keeping duplicate legacy and modern suites indefinitely.

## Exclusions

- No integration test that merely invokes Rake and checks exit status/log text.
- No long-duration simulation run in the accelerated suite.
- No wholesale migration of every historical integration script.
- No broader LDC economic/recurring-cycle coverage until authoritative ledger and operational paths are verified.
- No parallel duplicate suite without an explicit coverage reason.

## Verification

- Provide the migration/coverage inventory with each legacy script's useful pattern, existing coverage, disposition, and uncovered acceptance criteria.
- Add/update focused tests for success, failure, persisted effects, and repeatability for the selected slice.
- Run the narrow RSpec commands and report exact results.
- Prove tests do not depend on stale hard-coded data, manual effect simulation, rescue-to-zero fallbacks, or private execution shortcuts.

## Acceptance criteria

- The initial suite is accelerated and independently verifies current service/domain behavior.
- Legacy scripts have an explicit update/consolidate/retire decision.
- Tests assert persisted state and meaningful before/after effects.
- Existing coverage is reused; no broad test rewrite is bundled into this task.
- Remaining gaps are listed as follow-up drafts, not silently folded into scope.

## Stop conditions

Stop if current JSON inputs, factories, service contracts, or runtime paths are not sufficiently established. Record the smallest prerequisite needed; do not guess at architecture.
