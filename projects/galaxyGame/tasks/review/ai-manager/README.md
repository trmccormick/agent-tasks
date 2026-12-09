# AI Manager Review Holding Area

This folder is a **review archive**, not an execution queue. Current AI Manager work is organized in `projects/galaxyGame/tasks/drafts/ai-manager/`.

## Reconciled items

The following useful tasks were moved here as thinned, updated drafts:

| Previous review task | Current draft |
|---|---|
| `2026-11-23-HIGH-FEATURE-AI-MANAGER-END-TO-END-TASK-EXECUTION.md` | `tasks/drafts/ai-manager/03-luna-task-execution.md` |
| `2026-09-01-MEDIUM-FEATURE-CAPTURE-LUNA-WORKED-EXAMPLE.md` | `tasks/drafts/ai-manager/deferred/05-luna-worked-example.md` |
| `2026-06-07-MEDIUM-FEATURE-MULTI-SYSTEM-RESOURCE-COORDINATION.md` | `tasks/drafts/ai-manager/deferred/06-multi-system-resource-coordination.md` |

The 2026-04-17 operational-escalation material was consolidated into the new read-only review draft `tasks/drafts/ai-manager/04-acquisition-escalation-review.md`.

## Related items intentionally left in their original review folders

- The 2026-05-18 expansion blueprint, foothold-establishment, readiness-scorer, and system-discovery tasks are not copied unchanged. The resource-first `FootholdPlanner` and `MissionPlannerService.for_body` now exist; the remaining question is runtime integration, not recreating those proposed service names.
- The 2026-05-27 V2 task-library verification task has stale path assumptions and is superseded by the current profile-loader draft plus the Luna task-execution draft.
- The 2026-06-12 training-pipeline audit has historical file/data assumptions that require a fresh review before it can become actionable.
- The old service-inventory task is historical; a later service-inventory task is recorded completed.

See `galaxyGame/docs/wiki/services/ai_manager.md` for the current source-backed code review and intent. All drafts remain `status: draft`; none is approved for dispatch.
