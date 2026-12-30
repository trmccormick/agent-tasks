---
status: draft
priority: MEDIUM
type: test-fix
system_domain: ASSET_GENERATION
mvp_alignment: UI
local_worker_safe: true
---

# AssetRegistry Artifact-Path Spec Isolation

**Priority update — 2026-12-29:** This draft remains deferred behind the current owner-selected Rake execution and JSON/data-contract work. It is not selected for execution and must not be dispatched or implemented unless the owner separately prioritizes it. Its recorded scope and dependencies remain intact.

## Context

The Dec 6, 2026 full RSpec run reported two failures in `spec/services/asset_registry_spec.rb`:

- `stores blueprint_path when file exists`
- `stores operational_data_path when file exists`

The examples write temporary test files under `Rails.root/app/data/blueprints` and `Rails.root/app/data/operational_data`, but the setup shown in the spec does not create those directories. GalaxyGame data files are not necessarily present in the Git checkout, so these examples may depend on untracked local data-directory setup.

The production lookup methods in `galaxy_game/app/services/asset_registry.rb` use the injected base paths and check exact and recursive matches. The failure output available for this review lists the examples but does not include exception details, so do not assume the implementation is defective before reproducing the failure.

## Objective

Make the artifact-path resolution specs deterministic and independent of a developer's local operational-data checkout, then fix any genuine lookup defect exposed by isolated tests.

## Scope

1. Inspect the full failure trace from the Dec 6 run if available and reproduce both failures.
2. Replace shared `Rails.root/app/data` test writes with isolated temporary directories (for example, RSpec-managed temporary paths) and explicitly create the blueprint and operational-data subdirectories.
3. Inject those paths into `AssetRegistry`, write the test files, and verify the resolved paths.
4. Cover the supported filename conventions already intended by the service, including blueprint `_bp.json` and operational-data `_data.json`, without broadening matching behavior unintentionally.
5. Ensure cleanup occurs even when an expectation fails.
6. Change production lookup code only if the isolated tests demonstrate a real defect; document that defect and add a focused regression example.

## Out of scope

- Editing operational JSON or blueprints.
- Changing the asset identity/visual-definition architecture.
- Scanning or rewriting user data directories.
- Changing unrelated registry behavior.

## Acceptance criteria

- Both examples pass with no pre-existing `app/data` directory or files.
- Tests create and clean up only their own temporary data.
- Lookup behavior is verified for the intended filename conventions.
- Any production-code change is supported by a reproducible regression test.
- The full AssetRegistry spec remains green in the supported Docker environment.

## Dispatch notes

Draft only. This is a test-isolation investigation first, not authorization to edit production data or blueprints.
