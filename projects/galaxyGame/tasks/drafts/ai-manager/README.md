# AI Manager Workstream

**Status:** Draft work area — nothing here is approved for dispatch.

This is the cross-cutting AI Manager workstream. It is separate from settlement phase folders because it covers the reusable decision, planning, execution, acquisition, and coordination systems that operate across phases and locations.

The numbered filenames and `tasks/drafts/ai-manager/` staging location are an established project-specific draft layout for this coordinated workstream. Keep these files here while they are drafts; do not rename or promote them merely to satisfy the generic filename convention. After owner approval and the designated final check, standalone approved tasks normally move to `tasks/backlog/current/` unless the owner establishes a documented active workstream location.

The active design source is `galaxyGame/docs/wiki/services/ai_manager.md`. Read the current implementation notes there before using an older task. Code establishes what currently happens; the wiki establishes owner-confirmed intent. Rake scenarios are evidence and validation harnesses, not the AI Manager's permanent operating script.

## Current priority and sequence

**Owner direction (2026-12-10): the prototype / HLT Rake readiness path is primary.** The immediate work is to complete the blueprints, operational data, and mission JSON needed for the prototype, then prove verifiable domain outcomes through the Luna/HLT Rake. The AI Manager strategic and production-runtime workstream is parked until a working Luna Rake baseline exists.

| Draft | Current disposition | Purpose / constraint |
|---|---|---|
| `01-manager-runtime-entrypoint-review.md` | **Complete** — read-only runtime-entrypoint review; no Manager wiring authorized by its completion. | Established the runtime/orchestration questions and evidence boundary. Retain as completed review material. |
| `02-strategy-state-contract.md` | **Parked** | Do not advance StrategySelector/StateAnalyzer integration ahead of the working Luna Rake baseline. |
| `03-luna-task-execution.md` | **Parked as AI Manager implementation** | Its domain-outcome requirements inform Rake/EngineV2 hardening, but do not pull Manager runtime integration forward. Revisit after the Rake baseline and required V2 loading prerequisites are established. |
| `04-acquisition-escalation-review.md` | **Parked** | Revisit only after local acquisition and operational outcomes can be assessed against the stable Rake/domain path. |
| `07-operational-manager-decision-performance-audit.md` | **Draft — read-only investigation** | Trace the older OperationalManager decision callers, performance-file provenance, and decision/outcome feedback. Does not authorize runtime wiring. |
| `08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md` | **Draft — read-only investigation** | Trace teaching/extraction Rake tasks, knowledge-file writers/readers, and actual runtime consumers. Does not authorize training-system redesign. |

The next parallel code-work priority is **TaskExecutionEngineV2 and Rake/domain-path hardening**, not Manager wiring. Keep the generic V2 profile-loading work separate from mission-specific Rake setup and effect execution. Verify persisted domain outcomes rather than treating task dispatch, registration metadata, logs, or successful return values as proof that an operation occurred.

The operational event-feed API draft is a secondary parallel candidate only after real domain outcomes and authoritative event producers exist; it must not become a way to manufacture AI Manager activity while the runtime remains parked.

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

## Additional investigation scope (2026-12-12)

The active `01-manager-runtime-entrypoint-review.md` concerns the newer `AIManager::Manager` instance lifecycle and its game-time entry point. It must not be treated as a complete audit of every historical AI Manager path. Drafts 07 and 08 investigate the older `OperationalManager` decision/performance path and the separate teaching/knowledge-artifact pipeline. They are read-only documentation investigations and do not change the established priority: Luna Rake/domain-path readiness remains ahead of AI Manager runtime implementation.

## Guardrails

- Keep tasks thin, specific, and tied to the current wiki.
- Do not add a second acquisition, logistics, construction, or production subsystem.
- Do not infer runtime behavior from class/file presence or isolated specs.
- Separate decision-making, task loading, effect execution, and domain operations.
- Preserve the Luna Rake as a benchmark; do not make its fixed sequence the generic AI Manager strategy.
- Keep unresolved design decisions explicit. No invented thresholds, resource values, or production wiring.
- Do not dispatch or change status from `draft` without owner approval.
- Keep AI Manager strategic/runtime implementation parked until the Luna Rake demonstrates a working baseline with verifiable domain outcomes.
- Parallel implementation should strengthen TaskExecutionEngineV2 and the Rake/domain path; do not advance Manager runtime wiring to fill the gap.
- Do not invent Manager decisions or operational events. If a required producer does not exist, report it as an explicit dependency.
