---
status: draft
resume: false
priority: MEDIUM
type: architecture
system_domain: TERRA_SIM
mvp_alignment: OTHER
local_worker_safe: true
---

# StarSim hydrosphere composition generation audit

**Purpose:** Investigation and decision first. This task does not authorize implementation.

## Problem

Historical review found inconsistent shapes for
`hydrosphere_attributes.composition`: most bodies used a flat
compound-to-value object, while Earth used an array of compound/percentage
objects. The importer and procedural-generation behavior were not fully
reconciled at that time.

The current source contains relevant behavior that must be verified rather
than rediscovered or assumed:

- `SystemBuilderService#create_hydrosphere` converts array-form composition
  entries into a compound-to-percentage hash and supplies a default H2O
  composition when composition is absent.
- The standard `ProceduralGenerator` path uses
  `HydrosphereGeneratorService#generate`, which supplies a default
  H2O/dissolved-salts composition.
- The separate accretion `PlanetBuilder#generate_hydrosphere_data` path
  appears to emit only basic hydrosphere fields and may omit composition.

These are source-level leads, not a completed current-branch audit. Confirm
which paths are active, how their outputs are consumed, and whether the
accretion-path difference matters to current gameplay. Do not assume that all
procedural paths omit composition or that every path must produce it.

## Owner-shared experiment context (2026-12-30)

One earlier completed Alpha Centauri experiment included
`hydrosphere_attributes.total_water_mass` and
`hydrosphere_attributes.surface_coverage`; a later test output omitted a
hydrosphere block. These are historical examples, not a current schema or
proof that either generation path is defective. Use them only as comparison
fixtures when tracing the actual standard, hybrid, and accretion producers and
their consumers. Do not infer that all generated bodies must have hydrosphere
data or that the absence in the later sample is itself a bug.

## Questions to resolve

1. What composition shapes are present in the current hand-authored Sol data,
   and what does the importer/loader normalize or preserve?
2. Which current consumers read hydrosphere composition, and what shape do
   they expect?
3. Which generation routes produce hydrosphere data (standard procedural,
   hybrid/seed completion, and accretion), and what composition does each
   route emit?
4. Is composition required for the current active StarSim paths, or is any
   omission limited to a separate mode that is not currently needed?
5. Is a schema decision, documentation correction, or separate implementation
   task warranted? Recommend only the smallest justified next step.

Do not duplicate the completed schema inventory. Use it as historical
reference, then verify the current source and active data conventions.

## Files and references

**Investigation targets in the GalaxyGame application repository (read-only):**
- `galaxy_game/app/services/star_sim/system_builder_service.rb` — imported
  hydrosphere composition normalization and defaults.
- `galaxy_game/app/services/star_sim/hydrosphere_generator_service.rb` —
  standard procedural hydrosphere composition generation.
- `galaxy_game/app/services/star_sim/procedural_generator.rb` — standard
  procedural and hybrid generation call paths.
- `galaxy_game/app/services/star_sim/planet_builder.rb` — separate accretion
  body-data path.
- Current Sol system JSON and any other tracked source data carrying
  `hydrosphere_attributes.composition`.
- Current composition readers, if any.

**Project references in agent-tasks:**
- Completed sibling: [Hydrosphere composition schema consistency](../../completed/2026-08/2026-08-23-MEDIUM-BUG-FIX-HYDROSPHERE-COMPOSITION-SCHEMA-CONSISTENCY.md).
- Prior inventory: [Hydrosphere composition schema research](../../../summaries/2026-08-23-RESEARCH-HYDROSPHERE-COMPOSITION-SCHEMA.md).
- The active wiki page [Hydrosphere Water Inventories & Cross-Sphere Cycling](https://github.com/trmccormick/galaxyGame/blob/81a7ed1485e1fcfad40365bab0f393b1da7775a7/docs/wiki/technical/hydrosphere_water_inventories_and_cycle.md) documents the current JSON loader and procedural generator paths. Verify its statements against source rather than treating prose as code evidence.

Use the completed schema-consistency task for its findings; do not duplicate
its schema inventory. The magnetosphere work is a pattern reference, not a
mandate to copy its implementation.

## Investigation outline

1. Read the current StarSim wiki guidance and the relevant code paths.
2. Verify importer normalization, defaults, validation, and downstream
   composition consumers.
3. Trace standard procedural, hybrid/seed-completion, and accretion paths
   separately; identify where each hydrosphere payload is created and consumed.
4. Compare current tracked source data with the completed schema-consistency
   findings.
5. Decide whether any remaining difference is a functional gap, a data-quality
   concern, a mode-specific limitation, or premature to address.
6. Recommend the smallest next step. If implementation is justified, describe
   its boundary and sequencing, but leave implementation to a separately
   approved task.

Record file-and-line evidence for findings. Do not create a new task file as
part of this investigation; list any proposed follow-up in the report only.

## Acceptance criteria

- [ ] Current importer normalization/default behavior is verified.
- [ ] Current consumers of composition and their expected shape are identified.
- [ ] Standard procedural, hybrid/seed-completion, and accretion paths are
      distinguished and checked for composition output.
- [ ] Current data shapes are compared with the completed schema audit.
- [ ] The practical impact of any path-specific omission is explained.
- [ ] A reasoned recommendation states whether action is needed and why.
- [ ] Any proposed schema or implementation boundary is minimal and explicit.
- [ ] Investigation report records evidence and unresolved questions.
- [ ] No application code, JSON data, schema, or documentation is modified.

## Non-goals

- No astronomy API, NASA, or SIMBAD enrichment/wiring.
- No change to SPEC-04 or its hybrid-preservation contract scope.
- No wormhole generation, wormhole StarSim rules, or wormhole documentation.
- No implementation or schema migration in this audit.
- No broad rewrite of hydrosphere generation or unrelated StarSim systems.

## Draft handling

This file is in `tasks/drafts/01-starsim-stabilization/` with
`status: draft`. It is not in backlog or active and is not dispatchable.
A human must review and approve it before any lifecycle promotion. If approved,
update the task’s dispatch/path references as part of that promotion; do not
move or change its status as part of this draft review.

## Completion note

When completed in a future authorized session, record the verified findings,
recommendation, evidence locations, and any proposed follow-up work. Do not
create follow-up task files without separate authorization.
