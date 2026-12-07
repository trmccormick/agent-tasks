---
name: "Define Reusable Mission Tasks for Generic Craft Construction"
priority: MEDIUM
phase: future-craft-construction
status: draft
type: mission-data
---

# Task: Define reusable mission tasks for generic craft construction

**Status:** Draft — future work; not approved for dispatch.

## Goal

Create a small reusable set of mission-facing task definitions that drives craft construction at a selected capable facility. A craft-specific mission/build request should be minimal: provide the blueprint reference, operational-data reference, target facility/location, and legitimate mission constraints. The reusable tasks drive the construction workflow.

## Preconditions

- The V2 mission authoring and execution contract is confirmed.
- Task 01's construction input contract is approved.
- Task 02's generic construction pipeline is implemented and verified, or its callable capabilities are explicitly documented.
- Tug and cycler blueprint/operational-data pairs are available and construction-ready for their respective demonstrations.
- Luna transport construction is a later application and is not a prerequisite for the initial tug/cycler demonstration.

## Design direction

Prefer a generic build-request task or a small reusable task sequence that invokes supported generic capabilities. Candidate responsibilities to map to existing V2 task/effect conventions:

1. Validate craft build request and selected-facility suitability.
2. Stage/procure required materials and equipment.
3. Execute craft structure/hull assembly.
4. Install and configure the operational fit.
5. Run construction and operational verification.
6. Commission the craft and report the resulting craft reference/state.

The exact number and boundaries of task files must follow the current V2 task contract and actual engine capabilities. Do not create one task per craft or one near-duplicate task for every construction stage. If one reusable task can express the whole build request while the service handles its internal lifecycle, prefer that simpler design.

## Craft-specific mission data

- Tug mission: supplies the tug blueprint and tug operational-data reference, plus the selected L1 shipyard and any actual mission constraints. It must not duplicate generic procurement, assembly, or commissioning logic.
- Cycler mission: supplies the cycler blueprint and selected cycler operational-data reference, plus the selected L1 shipyard and any actual mission constraints. It uses the same reusable task pattern.
- Luna-built transport craft: future application. Once the transports are designed and Luna's construction facility/capabilities are established, the mission/build request supplies their blueprint, operational-data reference, and lunar facility context. It uses the same generic task pattern; no transport design or construction mission is part of this current draft.
- Atlas: future example only; no Atlas mission, blueprint, operational-data, or implementation work is authorized by this task.

Do not copy the old tug integration spec's AI teaching/pattern-learning stages or its unverified bespoke helper calls unless current code and the approved V2 contract establish that they are real supported capabilities.

## Deliverables

- Reusable task definition(s) under the correct V2 task destination, following current wiki and templates.
- Minimal tug and cycler mission/profile references demonstrating that craft-specific data and the selected L1 shipyard are passed rather than embedded in duplicated tasks.
- Tests proving both examples resolve the correct data references and invoke the same generic build capability.
- A wiki cross-reference explaining how to add another craft by supplying data and a capable facility rather than writing another construction workflow.
- Record the later Luna transport application as a supported future use case, without creating transport-specific tasks before the designs exist.

## Acceptance criteria

- [ ] Mission tasks follow the active V2 authoring/execution contract.
- [ ] Tug and cycler profiles pass blueprint and operational-data references plus selected facility explicitly.
- [ ] Generic task definitions contain no craft-specific BOMs or hardcoded fit quantities.
- [ ] The same reusable construction task pattern handles both craft types.
- [ ] Differences in facility capabilities or commissioning checks are data-driven where possible and explicitly modeled where genuinely unique.
- [ ] Luna transport craft are recognized as a future use of the same workflow, not a separate construction implementation.
- [ ] No duplicate mission-specific generic tasks are created.
- [ ] No Atlas work is introduced.
- [ ] The demonstration reports truthful construction/commissioning results.

## Dependencies

Tasks 01 and 02. Coordinate with the current mission V2 profile-loading and task-execution work; do not invent a parallel mission loader or task schema.
