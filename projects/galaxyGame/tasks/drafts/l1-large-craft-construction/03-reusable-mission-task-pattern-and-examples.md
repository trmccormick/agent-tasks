---
name: "Define Reusable Mission Tasks for L1 Large-Craft Construction"
priority: MEDIUM
phase: future-l1-shipyards
status: draft
type: mission-data
---

# Task: Define reusable mission tasks for L1 large-craft construction

**Status:** Draft — future work; not approved for dispatch.

## Goal

Create a small reusable set of mission-facing task definitions that drives large-craft construction at an operational L1 shipyard. A craft-specific mission should be minimal: provide the blueprint reference, operational-data reference, target shipyard, and legitimate mission constraints. The reusable tasks drive the construction workflow.

## Preconditions

- The V2 mission authoring and execution contract is confirmed.
- Task 01's construction input contract is approved.
- Task 02's generic shipyard pipeline is implemented and verified, or its callable capabilities are explicitly documented.
- Tug and cycler blueprint/operational-data pairs are available and construction-ready for their respective demonstrations.

## Design direction

Prefer a generic build-request task or a small reusable task sequence that invokes supported generic capabilities. Candidate responsibilities to map to existing V2 task/effect conventions:

1. Validate craft build request and shipyard suitability.
2. Stage/procure required materials and equipment.
3. Execute craft structure/hull assembly.
4. Install and configure the operational fit.
5. Run construction and operational verification.
6. Commission the craft and report the resulting craft reference/state.

The exact number and boundaries of task files must follow the current V2 task contract and actual engine capabilities. Do not create one task per craft or one near-duplicate task for every construction stage. If one reusable task can express the whole build request while the service handles its internal lifecycle, prefer that simpler design.

## Craft-specific mission data

- Tug mission: supplies the tug blueprint and tug operational-data reference, plus any actual mission constraints. It must not duplicate generic procurement, assembly, or commissioning logic.
- Cycler mission: supplies the cycler blueprint and selected cycler operational-data reference, plus any actual mission constraints. It uses the same reusable task pattern.
- Atlas: future example only; no Atlas mission, blueprint, operational-data, or implementation work is authorized by this task.

Do not copy the old tug integration spec's AI teaching/pattern-learning stages or its unverified bespoke helper calls unless current code and the approved V2 contract establish that they are real supported capabilities.

## Deliverables

- Reusable task definition(s) under the correct V2 task destination, following current wiki and templates.
- Minimal tug and cycler mission/profile references demonstrating that craft-specific data is passed rather than embedded in duplicated tasks.
- Tests proving both examples resolve the correct data references and invoke the same generic build capability.
- Wiki cross-reference explaining how to add another large craft by supplying data rather than writing another construction workflow.

## Acceptance criteria

- [ ] Mission tasks follow the active V2 authoring/execution contract.
- [ ] Tug and cycler profiles pass blueprint and operational-data references explicitly.
- [ ] Generic task definitions contain no craft-specific BOMs or hardcoded fit quantities.
- [ ] The same reusable construction task pattern handles both craft types.
- [ ] Differences in required capabilities or commissioning checks are data-driven where possible and explicitly modeled where genuinely unique.
- [ ] No duplicate mission-specific generic tasks are created.
- [ ] No Atlas work is introduced.
- [ ] The demonstration reports truthful construction/commissioning results.

## Dependencies

Tasks 01 and 02. Coordinate with the current mission V2 profile-loading and task-execution work; do not invent a parallel mission loader or task schema.
