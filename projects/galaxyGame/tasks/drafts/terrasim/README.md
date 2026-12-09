# TerraSim Review and Planning

This workstream consolidates existing TerraSim proposals against the active GalaxyGame wiki and current source. It is a planning area, not a dispatch queue.

## Current authority

- [TerraSim — Environmental Simulation, Calibration & Evolution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/terrasim.md) records owner-confirmed purpose and scope.
- [Celestial-Body Sphere Models & Environmental Interactions](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/technical/sphere_models_and_interactions.md) records source-verified sphere ownership, process coverage, orchestration paths, and current simplifications.
- [Game Time and Simulation Loop](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/engineering/game_time_and_simulation_loop.md) records the shared-clock direction and the boundary between pre-player Admin controls and ordinary player operation.

Code establishes current behavior. The wiki establishes owner-confirmed intent. Historical task files are review evidence, not implementation authority.

## Draft work

1. **01 — Runtime entry points and elapsed-time contract.** Read-only reconciliation of the production simulation path, TerraSim callers, scheduling, and time propagation.
2. **02 — Biome and terrain classification dataflow.** Read-only trace of the actual server-to-client map payload and ownership of biome classification.
3. **Deferred 03 — Reference-world calibration and process evaluation.** Revisit after the runtime/time contract is understood; use existing Earth, Mars, and Venus capabilities as evaluation cases rather than presuming new services are needed.

All tasks remain `status: draft`. No dispatch or implementation is authorized by this folder.

## Explicit boundaries

- TerraSim calculates environmental state and consequences; AI Manager chooses and executes operational objectives.
- StarSim generates celestial systems and initial body data; Map Studio supplies initial terrain/geographic data.
- Digital Twin is a separate Admin/developer scenario workspace that uses TerraSim. Its schema/service backlog is not folded into TerraSim implementation tasks.
- Admin pause/resume, accelerated runs, and deliberate time jumps are testing/buildout controls, not ordinary player controls. Do not confuse test shortcuts or direct service calls with production scheduling.
- Do not invent process coefficients, thresholds, time bands, or a comprehensive scientific model.
- Do not create a new simulation engine or replace existing sphere services merely because older tasks proposed one.

## Historical task disposition

See [review/terrasim/README.md](../../review/terrasim/README.md) for the source tasks retained, rewritten, deferred, or left in their original review areas.
