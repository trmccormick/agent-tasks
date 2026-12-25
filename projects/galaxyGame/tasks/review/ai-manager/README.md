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
- The 2026-05-27 V2 task-library verification task has stale path assumptions and is superseded as a verification recipe. The current profile-loading package addresses the narrower mission-definition loading chain; `03-luna-task-execution.md` is retained only as a parent map for evidence-based effect/execution task decomposition. Neither proves that the shared JSON library or its effects are complete.
- The 2026-06-12 training-pipeline audit has historical file/data assumptions that require a fresh review before it can become actionable.
- The old service-inventory task is historical; a later service-inventory task is recorded completed.

## Current architecture boundary

- `missions/` contains original mission files across GalaxyGame.
- `missions/tasks_v2/` is the reusable, world-agnostic JSON task library intended for both player and AI Manager use.
- `missions_v2/` contains prepared updated missions and is currently Luna-focused; `missions_v2/tasks` is mission-facing rollout/tuning/configuration where present.
- Player and AI Manager decision/authorization paths remain distinct, but supported task semantics and authoritative persisted effects should be shared.
- The current deployment objective is a functioning Earth–Luna settlement operated by the AI Manager. The HLT Prototype validates a limited part of that path; it is not the full settlement buildout.

See `galaxyGame/docs/wiki/services/ai_manager.md` for current source-backed code review and intent. All drafts remain `status: draft`; none is approved for dispatch.
