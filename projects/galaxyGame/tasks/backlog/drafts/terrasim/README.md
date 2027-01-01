# TerraSim Review and Planning

This workstream consolidates existing TerraSim proposals against the active GalaxyGame wiki and current source. It is a planning area, not a dispatch queue.

## Current authority

- [TerraSim — Environmental Simulation, Calibration & Evolution](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/terrasim.md) records owner-confirmed purpose and scope.
- [Celestial-Body Sphere Models & Environmental Interactions](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/sphere_models_and_interactions.md) records source-verified sphere ownership, process coverage, orchestration paths, and current simplifications.
- [Game Time and Simulation Loop](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/engineering/game_time_and_simulation_loop.md) records the shared-clock direction and the boundary between pre-player Admin controls and ordinary player operation.

Code establishes current behavior. The wiki establishes owner-confirmed intent. Historical task files are review evidence, not implementation authority.

## Draft work

1. **01 — Runtime entry points and elapsed-time contract.** Read-only reconciliation of the production simulation path, duplicate `Game` class resolution, TerraSim callers, queue/scheduling configuration, and elapsed-time propagation. Its source snapshot was refreshed against GalaxyGame `develop` on 2027-01-01; the actual runtime caller and boot resolution remain open.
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


## Atmospheric escape review — 2026-12-09

The current implementation and historical-task reconciliation are documented in the active wiki:
- [Atmospheric Escape, Retention & Recovery](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/infrastructure/atmospheric_escape_and_recovery.md)
- [Atmosphere Gas Inventories & Evolution](https://github.com/trmccormick/galaxyGame/blob/develop/docs/wiki/technical/atmosphere_gas_inventories_and_evolution.md)

The August 2 atmospheric-loss task is no longer an unimplemented feature request: a simplified per-gas runtime loss calculation exists. The completed magnetosphere task also introduced a generation-time heuristic and static parent influence. The remaining questions are about the actual production cadence/time contract, mass/composition accounting, and whether gameplay justifies any refinement. Do not reopen the old implementation recipe or create a replacement task until those questions are resolved. This review does not authorize implementation; no task was promoted or dispatched.
