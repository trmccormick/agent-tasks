# Suggested Dispatch Sequence

**Status:** Planning recommendation only — not an approved dispatch queue  
**Last reconciled:** 2026-12-09

This file is the cross-workstream view of the work that is suggested for dispatch next. It is deliberately separate from the draft task folders and their READMEs.

- **Task reconciliation** determines which work remains useful and should be retained, rewritten, or created as a draft. This applies to prototype work and to later GalaxyGame capabilities alike.
- **Dispatch planning** recommends when to assign already-drafted work, based on dependencies, current activity, risk, and priority.
- A task does not need to affect the HLT Prototype to remain a valid task or to be represented in the backlog.
- This sequence is a recommendation for owner review. A task or folder being listed here does not authorize promotion, implementation, or dispatch.
- Phase folders are workstream/feature organization, not a claim that all work is serial. Independent tasks may proceed in parallel when they do not conflict over shared files, decisions, or runtime paths.

## Dispatch principles

1. Avoid overlapping an agent with active work on the same files or generator/runtime paths. Reconcile the latest handoff and working-copy state before assigning a task.
2. Keep StarSim stabilization and JSON/material work independent where their dependencies permit. Coordinate at the material-data/provider integration boundary; do not make unrelated StarSim work wait for JSON work.
3. Use owner-review gates where the task READMEs identify them. Do not silently treat a draft or agent-produced artifact as approved.
4. Derive implementation/fix tasks from verified findings. Investigation tasks do not authorize fixes or documentation changes unless their scope explicitly says so.
5. Keep prototype readiness as a downstream integration objective, not the filter for whether other useful work is retained.
6. Update this file as task reconciliation, owner decisions, and agent results change the recommended order. Do not copy detailed technical intent out of the wiki into this sequence.

## Current focus — StarSim planetary-generation stabilization

**Current development focus:** stabilize StarSim planetary generation because it is a dependency for the related UI work. Dispatch decisions should be based on whether a task unblocks, validates, or fixes that active generation/UI path—not simply on its location in the StarSim folder.

### First: SPEC-04 review gate

The existing **SPEC-04 — hybrid seed preservation** task remains on the list and must not be dropped. Its current task file is still marked `status: draft`; its Progress / Resume section says the next step is human review of the `backlog/current/` destination correction, followed by a final repository-aware readiness check. The task has not been promoted or dispatched.

- Incorporate Claude's review from the previous day's work when that review/evidence is available.
- Reconcile any Claude findings with the current task file and repository state.
- Complete the outstanding human review and final readiness check.
- Only then decide whether to promote and dispatch SPEC-04. Do not describe it as completed or dispatched before the repository/task evidence confirms that state.

SPEC-04 is a distinct hybrid-preservation contract task. Keep its existing tests-only scope; do not expand it into the planetary-generator fixes or UI work.

### Then: prioritize verified planetary-generation/UI blockers

After the SPEC-04 gate, or independently where there is no conflict, dispatch the smallest clearly scoped task that addresses a verified issue in the active StarSim planetary-generation path or its UI dependency.

- Use current implementation findings, test failures, and the active developer handoff to identify the actual blocker.
- Create or refine a bounded task for each confirmed correction, with clear files/interfaces, expected behavior, and verification.
- Avoid broad generator refactors or speculative realism work.
- If a small, self-contained defect can be fixed safely without conflicting with ongoing StarSim work, it may be dispatched opportunistically rather than waiting for an artificial sequence.

The immediate objective is a stable, playable planetary-generation path that the UI can consume. The order among generator fixes should follow actual dependencies and shared-file conflicts, not a predetermined numbered chain.

### StarSim items not currently in the dispatch path

The remaining StarSim drafts are retained as legitimate work candidates, but they are **not automatic next dispatches**:

- **Hydrosphere composition-generation audit:** keep available for later review unless current planetary-generation/UI evidence shows it is part of an active defect.
- **Hydrosphere `state_distribution` contract audit:** keep available for later review unless a current consumer or generation failure demonstrates that it blocks the active path.
- **Astronomy provider integration:** defer until a concrete need is established for the current work. Do not assume provider integration is required to stabilize the existing Sol generation/UI path.
- **Small-body population/materialization audit:** remains deferred future StarSim work.

The current understanding is that the JSON loader still works for Sol and these other audits do not presently affect the Sol path being stabilized. Do not create or dispatch a JSON-loader repair or pull these audits forward without new evidence that changes that assessment. Preserve the drafts so they can be selected later if priorities or requirements change.

### Other workstreams and selectable quick fixes

The JSON/material/blueprint workstream remains separately organized. It is not automatically part of the current StarSim dispatch simply because the workstreams were previously described as parallel. Dispatch a Phase 02 task when its own dependency, owner priority, or a concrete downstream need makes it worthwhile.

A dispatch sequence is a **priority guide, not a serial queue**. At any point, Tracy may select a clearly scoped, independently useful fix from another workstream and assign it to an available agent (including Qwen) without waiting for the StarSim chain to finish. Before doing so:

1. Confirm the task is sufficiently defined and has the required handoff/acceptance criteria.
2. Check that it does not conflict with active edits or depend on an unresolved decision.
3. Confirm its priority and expected value against current work.
4. Dispatch only after the normal owner approval and task-lifecycle steps.

### Prototype integration remains downstream

The HLT Prototype is still a later integration milestone, not the sole criterion for dispatch. Prepare it when the required foundation and backend work is ready. Its mission-definition, backend-readiness, manifest, and integrated Rake validation tasks remain in the HLT Prototype workstream. Do not pull those tasks into the current StarSim planetary-generation/UI stabilization unless a real dependency is demonstrated.

## Later work — retain in the backlog, do not lose it

These are valid workstreams and task candidates even though they are not prerequisites for the initial HLT Prototype. Their order should be revisited when the corresponding capability is prioritized and after current code/data/wiki state is rechecked.

- **TerraSim:** the current drafts in `terrasim/` cover runtime entrypoints/time contract and biome/terrain dataflow; reference-world calibration/process evaluation is deferred. These are independent from the HLT Prototype unless a concrete dependency is demonstrated. Dispatch the bounded runtime contract work before any dependent scheduling or elapsed-time corrections; sequence biome/terrain work according to its actual consumers; keep calibration as later evidence-based work.
- **Further StarSim world-building:** retain the deferred small-body population/materialization audit and future terrain, geosphere, atmosphere, magnetosphere, hydrosphere, biosphere, biodiversity, and naming-system options where reconciliation shows a real gap or worthwhile future capability. Rewritten tasks must follow current wiki intent and verified source, not revive stale historical plans unchanged.
- **System expansion and survey foundation:** keep the future survey/body-characterization and optional shared astronomy/planetary-science package work in its existing workstream. It is downstream of current StarSim stabilization and should be dispatched when its dependencies and priority are established.
- **Luna/Sol infrastructure and later expansion:** use the Phase 04 and Phase 05 workstream plans when those capabilities are prioritized. Their detailed mission/capability dependencies belong in their own planning documents, not in this cross-workstream sequence.
- **Gameplay, economy, and UI:** retain useful recovered requirements and bounded future tasks in their appropriate workstreams. Do not promote them merely because they appear in the draft inventory.

## Update procedure

After each meaningful reconciliation or completed dispatch:

1. Record the outcome in the task's own status/handoff and the relevant workstream README.
2. Reassess dependencies and parallelism; move completed, blocked, or superseded items out of the suggested next-up position.
3. Add newly recovered worthwhile work to the appropriate draft/workstream even if it is not prototype-related.
4. Update this file only for cross-workstream ordering, priority, or dependency changes.
5. Keep the single project review log at `projects/galaxyGame/NEEDS_REVIEW.md`; do not create another review log here.

This document is a living recommendation, not a substitute for task acceptance, owner approval, or the detailed phase/task instructions.
