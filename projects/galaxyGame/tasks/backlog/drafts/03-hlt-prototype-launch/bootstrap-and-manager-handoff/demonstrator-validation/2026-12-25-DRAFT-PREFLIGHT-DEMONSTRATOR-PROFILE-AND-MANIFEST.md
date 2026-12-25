# Preflight the Demonstrator Profile and Manifest

**Status:** Draft — planning/review only  
**Priority:** First validation task  
**Objective:** Establish a read-only, repeatable preflight for the selected HLT demonstrator profile and its JSON manifest.

## Scope

Inspect current loaders and data conventions, then define or update the smallest supported preflight path that validates:
- the selected mission profile and manifest can be located and parsed;
- referenced reusable task definitions resolve through the current loader conventions;
- required blueprint and operational-data references exist;
- required fields, IDs, asset references, and profile/manifest relationships are coherent;
- unsupported, missing, or contradictory inputs are reported with actionable paths/keys.

The preflight must not create or mutate scenario, organization, craft, settlement, inventory, or ledger records.

## Exclusions

- No craft construction, asset preparation, launch, landing, or simulation advancement.
- No new blueprint or mission-data authoring to make the preflight pass.
- No AI Manager execution or robot operation.
- No broad rewrite of mission loaders.

## Verification

- Add/update focused RSpec coverage for valid input, missing file/reference, malformed JSON, and inconsistent profile/manifest references.
- Run the narrow relevant spec command and report the exact command/result.
- Prove the preflight is read-only (no scenario records or other persistent state created).
- Use existing loader/parser interfaces; do not introduce a parallel schema system without evidence it is needed.

## Acceptance criteria

- A developer can identify the exact profile/manifest being checked.
- All missing or invalid references are reported without silently substituting defaults.
- Valid inputs produce a clear readiness result; invalid inputs produce a non-success result.
- Repeated preflight runs have no side effects.
- Existing tests/helpers are reused where appropriate.

## Stop conditions

Stop and report if the selected authoritative profile/manifest is ambiguous, referenced blueprints are not finalized, or current loader behavior cannot be established without broader architecture changes.
