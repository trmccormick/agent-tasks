# AI Manager Workstream

**Status:** Draft work area — nothing here is approved for dispatch.

This is the cross-cutting AI Manager workstream. It is separate from settlement phase folders because it covers the reusable decision, planning, execution, acquisition, and coordination systems that operate across phases and locations.

The numbered filenames and `tasks/drafts/ai-manager/` staging location are an established project-specific draft layout for this coordinated workstream. Keep these files here while they are drafts; do not rename or promote them merely to satisfy the generic filename convention. After owner approval and the designated final check, standalone approved tasks normally move to `tasks/backlog/current/` unless the owner establishes a documented active workstream location.

The active design source is `galaxyGame/docs/wiki/services/ai_manager.md`. Read the current implementation notes there before using an older task. Code establishes what currently happens; the wiki establishes owner-confirmed intent. Rake scenarios are evidence and validation harnesses, not the AI Manager's permanent operating script.

## Current sequence

| Order | Draft | Purpose |
|---|---|---|
| 1 | `01-manager-runtime-entrypoint-review.md` | Establish the actual production lifecycle and ownership of Manager ticks, Sidekiq jobs, and system coordination before wiring anything. |
| 2 | `02-strategy-state-contract.md` | Align the live StateAnalyzer output with the StrategySelector/MissionScorer inputs and verify decisions against real state. |
| 3 | `03-luna-task-execution.md` | Make the exact Luna-selected V2 task effects produce authoritative, independently verifiable game outcomes. |
| 4 | `04-acquisition-escalation-review.md` | Reconcile local acquisition, imports, player contracts, and shortage escalation against real persisted and delivered outcomes. |

These items are drafts, not a strict all-or-nothing sequence. The runtime entrypoint review and state-contract work can be investigated in parallel. The Luna executor work coordinates with the separate V2 profile-loading package: authoring contract first, then generic loader and profile-data correction. Effect-coverage investigation may proceed while those prerequisites are being resolved, but end-to-end acceptance depends on them.

## Deferred work

- `deferred/05-luna-worked-example.md` — capture a verified Luna operation only after the benchmark is stable.
- `deferred/06-multi-system-resource-coordination.md` — cross-settlement coordination only after local acquisition, transport, and multiple-settlement scenarios work.

## Related draft outside this folder

The generic V2 profile → mission plan → phase → task loading work remains in `tasks/drafts/missions-v2-profile-loading/`. Keep profile loading separate from effect execution and mission-specific Rake setup.

## Reviewed historical material

- The 2026-11-23 Luna end-to-end execution task was thinned into draft 03.
- The 2026-09-01 Luna worked-example task was retained as deferred draft 05.
- The 2026-06-07 multi-system coordination task was retained as deferred draft 06.
- The 2026-04-17 operational-escalation material was narrowed into read-only review draft 04.
- The 2026-05-18 autonomous-expansion, foothold-establishment, readiness-scorer, and system-discovery tasks were not copied unchanged. The resource-first `FootholdPlanner` and `MissionPlannerService.for_body` now exist; remaining integration must be assessed against the current code and wiki.
- The old task-library verification task was superseded by the current V2 profile-loader draft and draft 03.
- The old AI Manager service inventory task is historical; a later service-inventory task is recorded completed.

## Guardrails

- Keep tasks thin, specific, and tied to the current wiki.
- Do not add a second acquisition, logistics, construction, or production subsystem.
- Do not infer runtime behavior from class/file presence or isolated specs.
- Separate decision-making, task loading, effect execution, and domain operations.
- Preserve the Luna Rake as a benchmark; do not make its fixed sequence the generic AI Manager strategy.
- Keep unresolved design decisions explicit. No invented thresholds, resource values, or production wiring.
- Do not dispatch or change status from `draft` without owner approval.
