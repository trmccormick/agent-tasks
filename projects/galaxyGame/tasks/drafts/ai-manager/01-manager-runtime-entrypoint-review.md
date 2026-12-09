---
status: draft
resume: false
priority: HIGH
type: architecture review
system_domain: ai-manager / runtime-orchestration
mvp_alignment: Luna operational benchmark
last_updated: 2026-12-09
---

# Establish the AI Manager runtime entry point and orchestration ownership

## Objective

Determine how the AI Manager is intended to run in the actual application: who creates each Manager, what advances it, how per-settlement work is scheduled, and whether system-wide coordination is part of the same lifecycle or a separate service.

The current wiki records a source review finding that `AIManager::Manager#advance_time` exists but a production constructor/tick caller was not found in the tracked application search. `SystemOrchestrator` is optional and was found constructed in specs/manual tooling, not the default Manager path. Sidekiq location jobs form a separate path.

## Required review

1. Trace production boot, game-time/tick processing, NPC settlement lifecycle, Sidekiq schedules, job enqueue points, and admin/pre-player simulation entry points.
2. Search all current production callers of `AIManager::Manager`, `advance_time`, `SystemOrchestrator`, and the location-operation jobs. Include configuration and deployment scheduling, not only Ruby call sites.
3. Map which component owns:
   - per-settlement strategic evaluation;
   - recurring simulation-time checks;
   - asynchronous substantive work;
   - system-wide coordination;
   - job completion/failure reconciliation into authoritative state.
4. Identify whether `Manager` should be instantiated per settlement, whether a shared/system orchestrator is injected, and how those objects live across ticks. Do not choose an architecture by assumption.
5. Compare the actual lifecycle with the canonical AI Manager wiki and record any conflict in `projects/galaxyGame/NEEDS_REVIEW.md`.

## Deliverable

A concise source-backed lifecycle diagram and call-site table showing verified production entry points, test/manual-only paths, missing links, and the smallest recommended follow-up tasks.

## Boundaries

- Read-only review; no code, schema, scheduler, or job changes.
- Do not make every operation a Sidekiq job. Preserve the distinction between simulation-time checks and asynchronous work.
- Do not claim a missing deployment scheduler solely because no Ruby caller was found; inspect the actual configuration available in the checkout.
- Stop for owner review if the intended Manager lifecycle or ownership of the game tick is unclear.

## Acceptance criteria

- [ ] Production and test/manual call paths are distinguished.
- [ ] Manager construction, tick invocation, and object lifetime are traced or explicitly unresolved.
- [ ] Sidekiq job scheduling and result reconciliation are traced.
- [ ] SystemOrchestrator ownership/injection is documented.
- [ ] The wiki is updated only with verified findings and approved intent.
- [ ] Follow-up implementation work is split into thin drafts; no code is changed.

**Status:** Draft — not approved for dispatch.
