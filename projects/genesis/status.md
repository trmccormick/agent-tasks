# Project Genesis — Project Status

**Last updated:** 2026-12-21 — initial tracking workspace created and source repository inspected at a high level.

> This is a concise project snapshot, not a session diary. Keep detailed evidence in dated summaries or handoffs stored in an appropriately private location.

## Project purpose

A standalone, SimEarth-inspired planetary macro-simulation game focused on interconnected planetary systems and scientifically grounded environmental change.

## Current snapshot

- **Existing prototype:** A Rails application and substantial supporting documentation already exist. This is continuation work, not a greenfield build.
- **Source inspection:** Repository structure and selected implementation/spec files have been inspected through the available repository view. No commands or tests have been executed in the local Docker environment during this inspection.
- **Prior project history:** Earlier planning records identify a telemetry implementation milestone and a subsequent simulation-tick/conservation workstream. These are leads to verify against the current source, not assumed completion claims.
- **Documentation gap:** The source repository has domain/design wiki pages, but the required wiki index and root README entry point were not present in the inspected root tree.
- **Verification state:** Runtime behavior, current test status, and full mass/energy conservation behavior remain unverified.

## Governing design constraints

- Preserve existing implementation until it has been assessed.
- Every material transfer or transformation must have an accountable source and destination; no creation of matter from nothing.
- Keep StarSim, TerraSim, simulation orchestration, and presentation responsibilities appropriately separated.
- Do not treat design documents or test doubles as proof that physical behavior is correct.
- Use targeted verification; do not start, stop, rebuild, or recreate containers without explicit authorization.

## Task lifecycle

New tasks begin in `tasks/backlog/drafts/` with `status: draft`, undergo independent review and human final review, and are promoted only through the canonical final-pass gate. Approved tasks remain in backlog until explicitly dispatched.

## Next action

Complete a focused, evidence-based baseline assessment of the existing prototype: map implemented subsystems, compare documentation with code, inspect test coverage and obvious correctness risks, identify unverified behavior, and report findings before proposing implementation tasks.
