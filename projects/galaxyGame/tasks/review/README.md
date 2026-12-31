# GalaxyGame Review Folder

**Last reconciled:** 2026-12-31  
**Purpose:** Holding area for legacy review material that has not yet been resolved, superseded, or converted into a current workstream draft. This is not a dispatch queue.

## Current disposition

### Retained — unresolved / explicitly deferred

These files remain because their questions have not been resolved or their own disposition explicitly defers them. They are not current implementation assignments.

- `phase06-lava-tube-base/2026-04-16-HIGH-REFACTOR-AI_MANAGER-USE-SETTLEMENT_DEPLOYMENT_SERVICE.md` — legacy AI Manager settlement-creation refactor proposal. Its old call-site claims and APIs need a fresh source audit before any reuse. Do not dispatch from this historical task; if still needed, derive a new bounded task from current wiki intent and current code.
- `deferred-cleanup/2026-04-17-ADVANCED-CLAUDE-INVESTIGATE-TERRAIN-QUALITY.md` — explicitly deferred until Map Studio / terrain-generation capability definition; split source-data, generator, processing/resolution, and UI-delivery questions before resuming.
- `deferred-cleanup/2026-07-05-LOW-ARCHITECTURE-EMERGENCY-MISSION-SYSTEM-DESIGN.md` — post-player-entry gameplay design; not current HLT or first-landing scope.
- `deferred-cleanup/2026-08-01-HIGH-DESIGN-SPIN-GRAVITY-CORE-ARCHITECTURE.md` — future settlement/crew-conditioning design; existing numerical assumptions are historical proposals, not approved engineering values.
- `deferred-cleanup/2026-08-16-LOW-DESIGN-QUESTION-SLAG-STORAGE-MECHANISM.md` — speculative low-gravity bulk-material storage question for later tug/cycler hollowing work; not a current Luna landing blocker.

### Superseded — preserved for provenance only

The following historical task copies and reports have been moved under `superseded/`. They must not be dispatched or treated as current intent:

- June 2026 HLT payload-capacity task copy and findings report — duplicate of the task already recorded in `tasks/completed/2026-06/`.
- October 2026 portal design review and recovery drafts — portal intent has since been consolidated in the active GalaxyGame wiki.
- April 2026 raw-resource extraction pricing task — its own YAML status names the June 2026 successor.

## Current project priority

The owner-selected implementation focus is the **experimental HLT Prototype craft** and **Precursor Landing 1**, with code changes that directly support those outcomes. The Prototype and operational P1 mission remain distinct. The current workstream plans and task dependencies live under `tasks/backlog/drafts/03-hlt-prototype-launch/` and `tasks/backlog/drafts/04-luna-mvp-and-sol-infrastructure/`; the GalaxyGame wiki remains the design authority.

Do not promote a retained review file simply because it is old or located here. If a retained question becomes relevant to the current blocker, first reconcile it against the wiki and source, then create or update a focused working draft in the appropriate workstream. If it remains future work, keep it explicitly deferred. If it is resolved, archive it with its complete original entry and evidence.

## Review-folder maintenance rule

A future review pass should update this index whenever a file is added, resolved, moved to a working draft, or superseded. Emptying a directory is not the goal: every item must have a defensible disposition and no duplicate active work order. Folder grouping does not authorize dispatch, promotion, or parallel execution.
