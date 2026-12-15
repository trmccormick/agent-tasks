---
status: draft
resume: false
priority: LOW
type: architecture-review
system_domain: OTHER
mvp_alignment: OTHER
local_worker_safe: true
---

# StarSim Small-Body Population and Materialization Audit

**Status:** Draft — deferred; not part of current StarSim stabilization dispatch  
**Priority:** LOW  
**Created:** 2026-12-08

## Purpose

Reconcile the existing StarSim small-body generation code and prior design notes so a later implementation decision can distinguish:

1. defining a population (for example, an asteroid belt, Kuiper-belt population, or Oort cloud);
2. generating or materializing individual physical bodies from that population; and
3. discovering or characterizing those already-existing bodies through survey.

This is a later world-building follow-up. It is being organized with the StarSim work so the findings are not lost, but it must not delay or overlap the current StarSim stabilization sequence.

## Design boundary to preserve

- StarSim builds worlds and star systems. It is not the mission simulator.
- A physical asteroid/body is not created by a survey. Survey reveals or refines knowledge of a physical body or population.
- A population definition and its individual materialization policy are separate concerns.
- Explicitly placed anchor asteroids may remain individual source-data records; large populations need not eagerly create a database record for every member.
- Resource deposits and their discovery, persistence, extraction, and depletion are separate from physical-body population generation. Do not create physical resource inventory as a side effect of surveying.
- `SystemBuilderService` remains the JSON-to-database world-building path for saved/predefined system data.

See the GalaxyGame wiki page [StarSim World Generation, JSON Loading, and Small-Body Population](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/starsim_world_generation_and_population.md).

## Read-only investigation scope

When this task is prioritized:

1. Inspect current `ProceduralGenerator#generate_asteroids` behavior and the call from `generate_system_seed`.
2. Inspect `AsteroidBeltGenerator` and `OortCloudGenerator`; verify actual callers, inputs, outputs, and whether either is disconnected or intentionally optional.
3. Compare the JSON-to-database path through `SystemBuilderService` with the procedural `SystemGeneratorService#fallback_build` path. Verify which body categories are actually persisted in each route.
4. Reconcile the 2026-11-06 Eden/AOL-732356 asteroid mass/radius/density and host-star calculation note in `projects/galaxyGame/NEEDS_REVIEW.md` against current source and the current generated JSON, if available. The old uploaded JSON was an early, gitignored copy; do not assume it represents the current generator.
5. Reconcile the earlier owner direction for explicit anchor asteroids and parameterized belt/Kuiper/Oort populations with current code and the newer population-versus-materialization distinction.
6. Recommend whether the existing code should be retained, connected, consolidated, or replaced, and identify the smallest follow-up tasks only where evidence supports them.

## Explicit non-goals

- No implementation or refactor.
- No changes to system JSON, seed data, or generated files.
- No changes to resource-deposit spawning, plausibility, survey discovery, inventory, extraction, or depletion.
- No terrain, rendering, GeoTIFF, or general small-body surface-generation work.
- No wormhole/network generation or mission simulation.
- No assumption that every population member must be eagerly persisted.

## Completion evidence

Provide a concise source map and findings that classify each relevant path as working, partial, disconnected, outdated, or unverified. Identify the difference between population definition, physical-body materialization, and survey knowledge. Record unresolved decisions and recommend a bounded implementation task only if the evidence demonstrates a real gap.

## Scheduling

**Do not dispatch now.** Revisit after the current StarSim stabilization work has settled and when small-body population behavior is prioritized. This draft is an organizational placeholder and does not establish an implementation phase or branch by itself.
