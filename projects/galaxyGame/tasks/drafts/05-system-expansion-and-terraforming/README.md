# System Expansion and Terraforming

**Priority:** Longer-term development; reassess after Luna is established and operating  
**Status:** Draft organization only; legacy intent retained for review

Collect work for expansion beyond the initial Solar-System foothold, including Mars, Venus, Titan, additional systems, terraforming, and related large-scale simulation capabilities.

## Later HLT harvesting programs

- [HLT Mk2 — Venus harvesting](hlt-mk2-venus-harvesting/README.md): a later vehicle program, developed after Luna is established and operating. Its intended Luna supply role is to deliver Venus CO₂ for methane synthesis and some supplemental N₂. Venusian N₂ is not assumed to satisfy Luna's full nitrogen requirement.
- [HLT Mk3 — Titan harvesting](hlt-mk3-titan-harvesting/README.md): a later Earth-led development program, pursued in parallel with Luna's shift toward L1 shipyards after the depots are operating and methane production is ramping up. The intended program uses multiple remote harvesters to supply cheaper N₂ and another hydrocarbon source for Luna expansion, L1 shipyards, and new ships. Determine fleet size and throughput from demand; no deployment window is fixed. Earth exports fill remaining deficits at a cost.

Neither program belongs to the HLT Mk1 prototype, robotic precursor missions, or first-human-mission readiness. Keep them separate from early Luna fuel imports and first-crew PSR ice mining.

Retain valid design intent while checking each task against current wiki decisions, actual implementation state, and prerequisites. Do not infer that old numbered phases remain the correct order. When an implementation phase is defined, one feature phase maps to one feature branch; independent workstreams may proceed concurrently where dependencies permit.

## First task: expansion capability definition

The first task in this phase defines the available expansion capabilities, vehicles, remote harvesters, blueprints, materials, extraction/processing chains, transport and delivery systems, and candidate planetary infrastructure strategies. It distinguishes tested Sol options from generic capabilities, identifies missing capabilities and unresolved limits, and derives implementation tasks. Do not assume one buildout path for every world.

## Sol-tested options and reusable strategy selection

Sol is the reference environment in which we can deliberately test one development path and later try alternatives. It does not imply a bespoke fixed plan for every system. The AI Manager must eventually score feasible strategies against local resources, environment, infrastructure, logistics, costs, and development goals, then adapt to hybrid or procedurally generated systems.

- **Mars:** Tugs can deliver suitable smaller asteroids for conversion and assist with moon/orbital buildout. They cannot move Phobos or Deimos; Atlas is the larger-body concept for bodies beyond tug capability.
- **Venus:** Candidate approaches are importing stations; moving asteroids into orbit for conversion; or bringing a cycler as a temporary foothold/staging platform, starting CNT production, and using the material to build stations. The cycler is not permanent infrastructure, and the CNT path is limited by what can actually be extracted and manufactured locally.
- **Cyclers:** Reusable transportation vehicles. They can deliver equipment and temporarily stage early operations, including mining setup near Phobos or Deimos, but are never intended as permanent stations.
- **Tugs:** Move smaller asteroids up to a capability limit still to be established.
- **Atlas:** The much larger Moon Mover, still in design, intended to reposition celestial bodies beyond tug capability, with Phobos and Deimos as intended applications.

These approaches are options to test and compare, not a mandatory sequence or exhaustive catalog. The AI Manager's strategic evaluation must remain capability- and condition-based rather than system-specific scripting.
