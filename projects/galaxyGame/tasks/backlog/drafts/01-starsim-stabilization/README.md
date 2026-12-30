# StarSim Planetary Generation Stabilization

**Status:** Draft organization; tasks are not dispatched.

This phase separates the StarSim output-contract tests from procedural-
generation quality work. SPEC-04 review and task closeout are complete; the
task is recorded under `tasks/completed/2026-12/`. StarSim is not the current
main focus. Current owner-directed priorities are tracked in the project
status and active task records; this README is a planning/reference area, not
an instruction to start parallel work. Do not infer permission for additional
StarSim work from agent availability. The owner selects any next StarSim item
according to current project needs.

## Intent and sequence

**SPEC-04 was the final API/output-contract task in this series; its review is
complete and its task file is recorded as completed under
`tasks/completed/2026-12/`.** The task's implementation closeout is recorded in
the live completed task; this documentation update does not independently
verify test execution or generator behavior. SPEC-04 is not a prerequisite or
current blocker for HLT Prototype deployment/operations. Do not automatically
continue or expand the JSON/blueprint workstream in parallel. The
already-selected equipment naming pass is an existing assignment; any
additional Phase 02 work requires the owner's explicit selection. Any further
StarSim work is selected separately according to deployment need. Once
selected generator corrections are settled, review and adjust StarSim setup
to use the existing Astronomy provider clients. Their isolated specs exist, but live-provider
compatibility and consumer integration remain unverified; validate the clients
rather than treating them as production-ready or recreating them. That setup review must also check compatibility
with the updated material files and conventions being developed in the JSON
workstream; unrelated generator work does not wait for the JSON workstream.

## Playability and progressive-accuracy acceptance

Use the StarSim wiki's [progressive astronomical accuracy and playability principle](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/starsim_world_generation_and_population.md#progressive-astronomical-accuracy-and-playability) when reviewing test findings.

The acceptance question is **whether the generated system is good enough to play on**, not whether every generated value is scientifically exact. Classify findings before proposing work:

- Playability defects that break generation, JSON persistence/loading, or gameplay are stabilization candidates.
- Unrealistic but usable values are generator-tuning findings; they do not automatically block playability.
- Estimates or incomplete knowledge that can be refined through in-game surveying are part of the intended progressive-accuracy loop.
- Broader realism improvements that do not affect the current playable path remain future work.

Generator tuning improves future output; surveying can refine existing systems. Do not require wholesale regeneration of existing systems to benefit from improved generation rules, and do not assign survey/knowledge behavior to StarSim itself. Keep physical-body existence separate from what a player or NPC currently knows about it.

## Experimental convergence and retained findings — 2026-12-30

The owner-shared Alpha Centauri examples show that the hybrid-completion idea
has moved beyond an isolated proposal: partial known-system JSON has been fed
to StarSim, supplied stars and known planets retained, and additional planetary
content generated so the result can be used as a playable game system. The
later experiment used `from_seed` and `from_template` markers and included
game-facing fields such as volatile reservoirs, material-yield bias,
terraforming difficulty, and market status.

Treat those examples as historical experiment evidence, not current source
truth, passing-test evidence, or an approved output schema. The owner confirms
that work has continued since these examples. The wiki now records the
converging intent and the questions they exposed:
[System Blueprints & Procedural Generation](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/system_blueprints.md#hybrid-completion-experiments-are-converging--historical-evidence-2026-12-30).

Carry these concerns forward when existing drafts are reviewed:

- stable unique identifiers for generated additions and retained seed bodies;
- correct host-star association, stellar mass/luminosity use, orbital periods,
  and later multi-star stability work;
- consistency between top-level and nested orbital values and their units;
- physically plausible, mutually consistent planetary properties;
- atmosphere and environmental-data shape/key consistency, including duplicate
  key protection and conflicting duplicate attributes;
- a clear distinction between observed/seeded facts, template-derived values,
  procedural additions, and game-specific state.

The examples raise these questions; they do not prove that every issue remains
in current code. Recheck the current branch and tests before changing or
creating a fix. Preserve the successful seeded-completion intent without
treating `from_seed` / `from_template` as a finalized provenance contract.

This work remains deferred behind current owner-directed priorities. Do not
promote, dispatch, regenerate canonical system data, or create a broad StarSim
rewrite from this note.

## Contract lane

- **SPEC-01 — Helper + procedural path:** completed.
- **SPEC-02 — Template path:** completed.
- **SPEC-03 — Hybrid identifiers:** completed.
- **SPEC-04 — Hybrid preservation:** completed; review and task closeout are
  recorded. The live task is at
  `tasks/completed/2026-12/2026-11-22-HIGH-BUG-FIX-STARSIM-SPEC-04-HYBRID-PRESERVATION.md`.

SPEC-01..04 are the output-contract/API-facing test series. Keep their scope
separate from the generator-quality tasks. SPEC-04 remains tests-only and its
scope is unchanged.

## Generator lane — drafts, not started

These are separate open tasks that have not yet been executed:

- **Hydrosphere composition generation audit:** distinguish standard procedural,
  hybrid/seed-completion, and accretion paths; determine whether any remaining
  composition gap matters to current use.
- **Hydrosphere state_distribution contract audit:** verify existing array-to-hash
  compatibility, inventory consumers, and resolve (or escalate) the conflict
  between phase-state percentages and surface-coverage semantics. No fix or wiki
  change is authorized by this investigation.
- **Generated-star physics correction:** the existing
  `2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md`
  remains a draft for a bounded single-generated-star path correction. It does
  not cover hybrid-path tuning or multi-star dynamics.

The [completed hydrosphere composition schema-consistency task](../../completed/2026-08/2026-08-23-MEDIUM-BUG-FIX-HYDROSPHERE-COMPOSITION-SCHEMA-CONSISTENCY.md)
is a related reference for both tasks. The completed
[magnetosphere data-driven generation fix](../../completed/2026-08/2026-08-15-HIGH-FIX-MAGNETOSPHERE-STUB-CALCULATION.md)
is a pattern reference only, not a design mandate.

## Phase work map

This folder is the planning home for StarSim world-building work. It is a draft/review area; its presence does not authorize dispatch or create an implementation branch.

### Current stabilization work map

The items below describe the bounded StarSim work and its technical dependencies;
they are not an autonomous dispatch queue. The owner selects the next StarSim
piece. Do not start the next listed audit or derived task automatically just
because the preceding item is complete or an agent becomes available.

1. **SPEC-04 — hybrid seed preservation:** completed; its review and task closeout are recorded in the completed task file. SPEC-01 through SPEC-04 are the output-contract/API-facing test series and remain separate from generator-quality work.
2. **Hydrosphere composition-generation audit:** existing draft in this folder. Reassess procedural, hybrid/seed-completion, and accretion behavior against current source and completed schema findings.
3. **Hydrosphere `state_distribution` contract audit:** existing read-only draft in this folder. Verify readers, shape/units, and meaning before deciding whether any implementation or documentation change is warranted.
4. **Generated-star physics correction:** existing draft
   `2026-12-29-MEDIUM-BUG-FIX-STARSIM-SEED-PLANETS-USE-GENERATED-STAR.md`.
   Revalidate its old source/branch assumptions before any promotion; keep its
   single-star generated-seed scope separate from hybrid completion and
   multi-star follow-ups.
5. **Additional hybrid/output corrections:** derive only after checking the
   current generator paths and the historical experiment findings against
   current source and tests. Keep each confirmed defect bounded; no broad
   refactor or automatic task creation.
6. **Astronomy provider integration:** when owner-selected, verify the existing
   SIMBAD/NASA Exoplanet Archive clients against live provider behavior and the
   actual StarSim consumer path. Coordinate with the independent JSON/material
   workstream; do not recreate the clients or block unrelated corrections on
   material changes.

Items 2–4 correspond to existing draft files in this folder. Items 5–6 are
derived work, not yet authorized or dispatch-ready.

### Deferred StarSim world-population follow-up

[StarSim small-body population and materialization audit](2026-12-08-LOW-ARCHITECTURE-STARSIM-SMALL-BODY-POPULATION-AND-MATERIALIZATION-AUDIT.md) has been pulled forward from the open asteroid/data-quality review context into this folder so the work is discoverable. It is **deferred and not part of the current stabilization sequence**.

That later audit distinguishes population definitions (asteroid belt, Kuiper belt, Oort cloud), individual physical-body materialization, and survey/discovery knowledge. It must also compare the existing `ProceduralGenerator`, `AsteroidBeltGenerator`, `OortCloudGenerator`, `SystemBuilderService`, and `SystemGeneratorService#fallback_build` paths. It does not authorize changes to resource-deposit spawning or terrain generation.

### StarSim responsibility boundary

StarSim is world building: generate or complete system/world data, persist generated JSON where applicable, and load saved JSON into the database through `SystemBuilderService`. It is not mission simulation or mission execution. The canonical intent and current source observations are recorded in the GalaxyGame wiki:
[StarSim World Generation, JSON Loading, and Small-Body Population](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/starsim_world_generation_and_population.md).

## Current scope boundary

General terrain-quality improvement, expanded body-class generation, terrain
operations/acquisition infrastructure, and wormhole/network work are identified
future concerns, not current StarSim stabilization tasks. Their inventory and
disposition are recorded separately in
[future-work/README.md](../future-work/README.md). Do not pull them into the
current sequence unless a specific defect is shown to affect the active
five-body path.

This folder is an organization and review area, not a dispatch queue. Every
task remains a draft until reviewed and explicitly promoted. The owner selects
the next StarSim item based on the agreed deployment needs. Agents must not
pull deferred audits or adjacent tasks forward because they have availability.
Agent availability can change scheduling only when the owner explicitly
directs a different bounded piece of work. SPEC-04 review/closeout is complete
and is not the current HLT blocker. Do not add deferred work or start
overlapping tasks merely because an agent is available. Keep durable
design decisions in the project’s authoritative documentation; keep task
files bounded to their specific work.


## Next review and coordination

StarSim generation is not the current main focus. Keep the existing drafts as
the planning record, and reconcile each against current source and any later
implementation handoff before promotion. Do not dispatch overlapping changes
to the same generator paths or shared files.

The existing generator drafts are retained, unexecuted work—not an automatic
dispatch queue. SPEC-04's review and task closeout are complete; any further
StarSim item is selected by the owner according to current project needs and is
not a prerequisite to current active priorities:

1. Reassess the hydrosphere composition-generation audit using the completed
   composition-schema findings as reference. Keep the investigation/decision
   boundary; do not assume procedural composition generation is required.
2. Reassess the hydrosphere `state_distribution` contract audit, especially
   reader coverage, canonical meaning/units, and overlap with composition
   handling. The current draft is investigation-only; implementation follows
   only if the evidence and owner decision justify it. Sequence or split work only where shared files or decisions
   actually conflict.
3. Reassess the existing generated-star physics draft against current source
   and tests before promotion. Keep it bounded to its stated path.
4. Record any additional hybrid-completion corrections only after confirming
   that the historical finding still exists in the current implementation.
   Keep unrelated terrain-quality, coverage, and rendering concerns in the
   future-work area unless evidence ties a defect to a current playable path.
5. After owner-selected generator corrections, define the bounded StarSim setup/API-client
   integration task. Verify provider query/response compatibility and the
   consumer integration path for the existing astronomy clients. Include a compatibility check against the current material
   data files and the conventions emerging from `02-json-data-review/`.

### Parallel work with JSON data

StarSim stabilization and JSON/material review are independent workstreams and
may proceed concurrently. The JSON workstream owns changes to material files
and their data conventions. StarSim tasks should consume the current agreed
material lookup/data interfaces rather than copy material definitions or
introduce a competing format. The later StarSim setup/API integration task
must verify that StarSim reads the updated material files correctly and identify
any required adapter or data-shape changes. This is a coordination checkpoint,
not a blanket blocker on generator fixes that do not depend on material data.


## Historical task reconciliation — 2026-12-09

Older StarSim-related tasks were reviewed as sources of design options, not treated as automatically obsolete or dispatchable. Their recovered ideas and current dispositions are documented in the active GalaxyGame wiki:
[StarSim World Generation, JSON Loading, and Small-Body Population](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/astronomy/starsim_world_generation_and_population.md).

Key dispositions:

- `geosphere_initializer_procedural_architecture.md`: retain the useful JSON → derived → unknown precedence and physics-informed property direction. Its claim that the initializer and PlanetarySeedGenerator are dead files is stale; both exist, though no production caller was established. Current generation still has randomized geosphere fields. Do not dispatch the old wiring/migration plan unchanged.
- `implement_protoplanet_terrain_generation.md` and `implement_small_body_terrain_generation.md`: preserve composition-aware terrain profiles, crater/surface-feature ideas, and mission-data references as future Map Studio/terrain options. Do not fold terrain generation into StarSim stabilization or require terrain maps for every small body.
- The completed magnetosphere work: implementation is present in ProceduralGenerator. Treat it as a simplified gameplay heuristic, not a fully validated dynamo model; preserve distinct known/induced/remanent/parent-field concepts where supported.
- Older biosphere tasks: retain historical habitability, water-loss, and life-stage questions. Do not carry forward the strict current-liquid-water-only or Earth-only biosphere rule as universal intent. The wiki recommends separating habitability potential, actual/past life, and player knowledge.
- `planetary_naming_system_architecture_v2.md`: its stable-identity versus mutable-name idea remains valuable; its rigid naming tiers, one-primary-world rule, and mandatory settlement rename trigger conflict with current wiki intent and are not current requirements.

No historical task was deleted or promoted. Keep these files as review references; any future task must be rewritten against current wiki intent and source evidence.
