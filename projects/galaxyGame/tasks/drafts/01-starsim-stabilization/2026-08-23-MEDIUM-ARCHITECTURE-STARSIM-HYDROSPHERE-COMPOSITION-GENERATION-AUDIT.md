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

Historical review of Sol data found inconsistent shapes for
`hydrosphere_attributes.composition`: most bodies used a flat compound-to-value
object, while Earth used an array of compound/percentage objects. The importer
was reported to pass the value through without normalization, while procedural
generation paths were reported to omit composition entirely.

Those findings are starting evidence, not assumed current truth. Verify them
against the current code and data before recommending a change.

## Questions to resolve

1. What shape is present in current hand-authored Sol data, and what does the
   importer/loader do with it?
2. Do any current consumers read composition, and do they require one shape?
3. Which procedural generation paths create hydrospheres, and do they populate
   composition or leave it absent?
4. Is procedural composition needed now? If so, what is the smallest
   data-driven approach consistent with existing generation patterns?
5. Is a schema decision or a separate implementation task warranted?

Do not assume that an absent functional consumer makes the data-quality issue
irrelevant; explain the practical consequences and sequencing either way.

## Files and references

**Investigation targets in the GalaxyGame application repository (read-only):**
- `app/services/star_sim/system_builder_service.rb` — hydrosphere import path
  and any normalization/validation.
- `app/services/star_sim/planet_builder.rb` — procedural hydrosphere generation.
- `app/services/star_sim/procedural_generator.rb` — terrestrial generation path.
- `data/json-data/star_systems/sol-complete.json` and related source data —
  actual composition shapes.

**Project references in agent-tasks:**
- Completed sibling: [Hydrosphere composition schema consistency](../../completed/2026-08/2026-08-23-MEDIUM-BUG-FIX-HYDROSPHERE-COMPOSITION-SCHEMA-CONSISTENCY.md).
- Prior inventory: [Hydrosphere composition schema research](../../../summaries/2026-08-23-RESEARCH-HYDROSPHERE-COMPOSITION-SCHEMA.md).
- Data-driven pattern reference only: [Magnetosphere generation handoff](../../../handoffs/session_handoff_2026-08-02_MAGNETOSPHERE_ARCHITECTURE_AND_DATA_DRIVEN_GENERATION.md), plus the completed magnetosphere generation tasks under `../../completed/2026-08/`.

Use the completed schema-consistency task for its findings; do not duplicate
its schema inventory here. The magnetosphere work is a pattern reference, not
a mandate to copy its implementation.

## Investigation outline

1. Read the project’s current StarSim design guidance and relevant code paths.
2. Verify importer behavior, including downstream consumers and validation.
3. Verify every relevant procedural hydrosphere path and whether composition
   is produced elsewhere.
4. Compare current source data with the completed schema-consistency findings.
5. Decide whether the gap is functional, a data-quality concern, or premature
   to address; explain evidence and impact.
6. Recommend the smallest next step. If implementation is justified, describe
   the boundary and sequencing, but leave implementation to a separately
   approved task.

Record file-and-line evidence for findings. Do not create a new task file as
part of this investigation; list any proposed follow-up in the report only.

## Acceptance criteria

- [ ] Current importer behavior and any normalization/validation are verified.
- [ ] Current consumers of composition and their expected shape are identified.
- [ ] Relevant procedural generation paths are checked for composition output.
- [ ] Current data shapes are compared with the completed schema audit.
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
