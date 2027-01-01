# StarSim Initial Celestial Position Snapshot

**Status:** Draft planning/research workstream — not approved for promotion or dispatch.

This workstream reconciles the initial authoritative spatial state created when a universe/system is initialized. It is separate from the shared game-time runtime audit, which covers ongoing advancement and scheduling, and from the terrain-data contract workstream.

## Current authority

- [StarSim Architecture and Protection Classes](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/design/starsim_and_protection_classes.md) — generation baseline, observed/derived/generated position rules, validity, hierarchy, and coordinate-frame intent.
- [System Blueprints and Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md) — seed and real-system identity/provenance boundaries.
- [Game Time and Simulation Loop](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/game_time_and_simulation_loop.md) — game-creation epoch and ongoing position advancement.

## Draft

- [Initial celestial position snapshot research](2026-12-31-MEDIUM-RESEARCH-INITIAL-CELESTIAL-POSITION-SNAPSHOT.md) — read-only trace of StarSim import/build paths, orbital hierarchy, SpatialLocation validity/provenance, real ephemeris inputs, and the UI's display-only fallback.

No ephemeris provider, numerical integration method, schema, or position-generation policy is selected by this draft.
