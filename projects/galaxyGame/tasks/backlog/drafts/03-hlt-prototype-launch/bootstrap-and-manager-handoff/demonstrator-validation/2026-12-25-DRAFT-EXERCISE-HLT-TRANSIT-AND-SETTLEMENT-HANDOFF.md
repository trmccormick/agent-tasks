# Exercise HLT Transit and Settlement Handoff

**Status:** Draft — planning/review only  
**Priority:** After scenario preparation  
**Objective:** Validate the finite craft transit/landing/bootstrap workflow through a persisted handoff to the named Luna settlement.

## Scope

Compare the current EngineV2/Rake implementation with the legacy precursor mission workflow pattern, then define the smallest current-path exercise that:
- verifies craft/payload readiness from the selected manifest;
- exercises the supported transit/arrival/landing path where implemented;
- initializes or binds the named settlement;
- transfers the approved landed cargo into settlement inventory;
- records an unambiguous handoff checkpoint and exits.

Retain the legacy stage comparison (preserved, improved/replaced, missing, intentionally deferred), but do not revive the old script as the executor.

## Exclusions

- No pre-handoff deployment of all surface equipment.
- No AI Manager work assignment, robot operation, construction, production, or logistics.
- No full Luna precursor mission or complete settlement build-out.
- No claims of physical transit realism beyond the behavior actually implemented and verified.

## Verification

- RSpec integration coverage independently asserts persisted craft, location, landing, settlement, and cargo/inventory state.
- Exercise success and prerequisite/failure paths.
- Confirm failed required stages stop the workflow and cannot emit a success/completion result.
- Verify reruns do not duplicate cargo transfers or create duplicate handoff records.
- Record any simulated or stubbed transit behavior explicitly.

## Acceptance criteria

- The finite bootstrap ends at the documented settlement/cargo handoff.
- Handoff evidence is persisted and independently inspectable.
- No Manager-owned operation is performed by Rake.
- The output identifies profile, manifest, scenario/run identity, and any limitations.
- The workflow exits rather than becoming a permanent simulation loop.

## Stop conditions

Stop if the current transit/landing path is not real or callable, if landing semantics are unclear, or if the handoff state cannot be identified without a wider architecture decision.
