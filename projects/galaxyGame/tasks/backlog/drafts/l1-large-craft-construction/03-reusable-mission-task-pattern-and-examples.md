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

This task also reconciles the existing tug and cycler construction/deployment plans with the generic build contract. Do not redesign their operational missions or duplicate their mission-specific delivery, deployment, or operations tasks.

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

## Existing mission-plan reconciliation

Review the current tug and cycler mission/profile/phase/task material before proposing edits. Use the active GalaxyGame wiki and current code as authority; older roadmap and task files are historical evidence only.

For each craft:

- Identify which steps actually construct the craft and replace those with the shared generic build request/task pattern.
- Keep deployment, transit, cargo/equipment delivery, docking, operational work, and mission-specific sequencing in that craft's own mission plan.
- Pass the craft's physical blueprint reference, separate operational-data reference, selected L1 shipyard/facility reference, and only legitimate mission-specific constraints.
- Do not copy a craft-specific bill of materials, construction schedule, facility equipment list, or construction-stage sequence into mission/task data.
- Do not change the tug's or cycler's operational capabilities to make the construction pattern fit.
- If source data is incomplete or not construction-ready, document the missing input and leave the example blocked; do not invent it.
- Do not create a separate cycler construction task merely because a cycler mission plan exists. The cycler is a second data-driven example of the same generic workflow.

The old tug-specific task at `tasks/review/phase08-shipyards/2026-04-23-MEDIUM-ARCHITECTURE-TUG-CONSTRUCTION-DESIGN.md` (and its historical duplicate under `tasks/review/oldest-tasks-to-check/backlog_april_2026/`) is superseded. Do not execute its bespoke implementation steps or treat its proposed three-phase procurement/construction/deployment profile as a requirement. Retain useful code/spec references only as evidence to recheck.

## Craft-specific mission data

- **Tug mission:** supplies the tug blueprint and tug operational-data reference, plus the selected L1 shipyard and any actual mission constraints. It must not duplicate generic procurement, assembly, or commissioning logic. Its post-construction mission remains responsible for its supported asteroid relocation and hollowing operations; it must not assume the tug can relocate Phobos or Deimos themselves.
- **Cycler mission:** supplies the cycler blueprint and selected cycler operational-data reference, plus the selected L1 shipyard and any actual mission constraints. It uses the same reusable task pattern. Preserve its own route, transport, cargo, docking, and temporary staging requirements in its operational mission plan; a cycler is not a permanent station.
- **Luna-built transport craft:** future application. Once the transports are designed and Luna's construction facility/capabilities are established, the mission/build request supplies their blueprint, operational-data reference, and lunar facility context. It uses the same generic task pattern; no transport design or construction mission is part of this current draft.
- **Atlas:** future example only; no Atlas mission, blueprint, operational-data, or implementation work is authorized by this task.

Do not copy the old tug integration spec's AI teaching/pattern-learning stages or its unverified bespoke helper calls unless current code and the approved V2 contract establish that they are real supported capabilities.

## Deliverables

- Reusable task definition(s) under the correct V2 task destination, following current wiki and templates.
- A concise reconciliation of existing tug and cycler mission plans identifying construction-only steps versus retained operational/deployment steps.
- Minimal tug and cycler mission/profile references demonstrating that craft-specific data and the selected L1 shipyard are passed rather than embedded in duplicated tasks.
- Tests proving both examples resolve the correct data references and invoke the same generic build capability.
- A wiki cross-reference explaining how to add another craft by supplying data and a capable facility rather than writing another construction workflow.
- Record the later Luna transport application as a supported future use case, without creating transport-specific tasks before the designs exist.

## Acceptance criteria

- [ ] Mission tasks follow the active V2 authoring/execution contract.
- [ ] Existing tug and cycler mission plans have been reviewed against the generic construction contract.
- [ ] Construction steps are represented by the shared generic workflow; mission-specific operational and deployment work remains craft-specific.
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
