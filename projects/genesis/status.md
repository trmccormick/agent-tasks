# Project Genesis — Project Status

**Last updated:** 2026-12-21 — initial wiki index and source-comparison documentation added.

> This is a concise project snapshot, not a session diary. Keep detailed source-specific evidence in the private source repository's wiki or an appropriately private handoff.

## Project purpose

A small standalone experiment in recreating the accessible planetary-management experience of SimEarth with modern technology, using and adapting selected capabilities already developed in GalaxyGame. The objective is to simplify the experience and correct implausible starting conditions and opaque mechanics, not expand Genesis into a second GalaxyGame.

## Current snapshot

- **Existing prototype:** A Rails application, planetary models, StarSim generation/import code, TerraSim services, simulation orchestration, telemetry components, and design documentation already exist.
- **Wiki:** A wiki index, implementation-status page, and GalaxyGame relationship comparison have been added. The existing design pages now identify their intent/implementation limitations.
- **Source comparison:** Initial read-only comparison completed. The two applications share lineage and concepts, but their current service boundaries and implementations are not interchangeable.
- **Application experience:** The prototype contains UI and telemetry pieces, but a complete user-facing application flow has not been verified.
- **Verification:** No local commands, imports, simulations, or RSpec tests were executed during this review. Runtime behavior and numerical correctness remain unverified.

## Governing constraints

- Keep Genesis a small SimEarth-style demo and agent experiment.
- Prefer adapting existing capabilities over rebuilding them.
- Use credible starting data for known worlds.
- Simplify processes without introducing unexplained material sources or unlimited generators.
- Do not reproduce GalaxyGame's full logistics, economy, settlement, or industrial systems.
- Do not extract a gem unless a stable shared module is demonstrated to benefit both applications.
- Preserve existing implementation until it has been assessed.
- Distinguish design intent, code present, tests, and runtime evidence.

## Tracking state

The source wiki is the detailed record of implementation status and the GalaxyGame comparison. This public tracking workspace contains only high-level project context; it must not expose private source locations, repository identifiers, or detailed implementation findings.

Three initial future-work drafts now exist in `tasks/backlog/drafts/`: validate known-world baselines/import, reconcile simulation advance/preview paths, and wire a minimal SimEarth-style application entry. They remain `status: draft`, are not approved for promotion or dispatch, and must complete independent review plus human review before the final readiness gate. Drafts are not authorization to implement.

## Next action

Review the wiki and comparison with the project owner. Decide which, if any, bounded follow-up tasks are worth retaining. No implementation is currently authorized.