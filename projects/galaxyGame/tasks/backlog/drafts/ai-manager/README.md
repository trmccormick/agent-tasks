# AI Manager Workstream

**Status:** Draft work area — nothing here is approved for dispatch.

This is the cross-cutting AI Manager workstream. It is separate from settlement phase folders because it covers the reusable decision, planning, execution, acquisition, and coordination systems that operate across phases and locations.

The numbered filenames and `tasks/drafts/ai-manager/` staging location are an established project-specific draft layout for this coordinated workstream. Keep these files here while they are drafts; do not rename or promote them merely to satisfy the generic filename convention. After owner approval and the designated final check, standalone approved tasks normally move to `tasks/backlog/current/` unless the owner establishes a documented active workstream location.

The active design source is `galaxyGame/docs/wiki/services/ai_manager.md`. Read the current implementation notes there before using an older task. Code establishes what currently happens; the wiki establishes owner-confirmed intent. Rake scenarios are evidence and validation harnesses, not the AI Manager's permanent operating script.

## Current priority and sequence

### Luna deployment sequence — two robotic precursors before crew

The HLT Prototype is a separate Phase 03 prototype-launch/validation effort; it is not one of the Luna precursor missions and does not replace them. The intended operational sequence remains **Precursor Landing 1 → Precursor Landing 2 → First Human Mission**. Precursor Landing 1 establishes the early robotic landing and initial ISRU/tank-farm infrastructure; TEU/PVE processing may yield some water, but this is not PSR ice mining. Precursor Landing 2 expands/prepares the habitat and supporting extraction infrastructure and makes the initial occupied habitat safe. The First Human Mission then brings the crew and begins scalable PSR polar-ice mining, commissioning the extraction, power, processing, storage, and safety systems while robotic settlement construction continues. The Manager's authority expands substantially at this milestone; it is not inactive before crew arrival. Do not collapse these into a single HLT/bootstrap mission or move scalable PSR mining into either precursor.


**Owner direction (2026-12-25; clarified 2026-12-31):** the foundational objective is a functioning Earth–Luna presence with L1 capability, directed by the AI Manager. Earth, Mars, and Venus are core worlds for which some form of presence is intended, but the form, scale, timing, technologies, and infrastructure can vary. After the Earth/Luna/L1 foundations, Mars/Venus programs, Psyche, Ceres, and other developments are opportunities to evaluate rather than a fixed next-step sequence. The HLT Prototype is a bounded validation step, not the complete Luna settlement. Its finite bootstrap establishes the selected scenario, tracked arrival/landing, settlement and cargo handoff, then exits. The Manager's post-handoff operational responsibility is a separate required capability: it must select/assign work and produce real persisted outcomes through the application runtime.

The immediate development sequence is therefore to complete the prototype's required data and mission inputs, establish the EngineV2 loading/execution boundaries, validate the finite bootstrap, and then prove the Manager handoff and a real Manager-owned operation. The bootstrap Rake does not require the AI Manager; the broader demonstrator does require a post-handoff Manager validation. Do not treat Manager work as permanently deferred, but do not pull strategic/runtime integration into the bootstrap or generic loader tasks.

| Draft | Current disposition | Purpose / constraint |
|---|---|---|
| `01-manager-runtime-entrypoint-review.md` | **Complete** — read-only runtime-entrypoint review; no Manager wiring authorized by its completion. | Established runtime/orchestration questions and evidence boundary; retain as completed review material. |
| `02-strategy-state-contract.md` | **Deferred until operational outcomes are available** | StrategySelector/StateAnalyzer integration should follow a proven task-execution and Manager-operation path, not precede it. |
| `03-luna-task-execution.md` | **Parent map only — do not dispatch as one task** | Its effect-authority requirements remain relevant. First resolve the exact prepared Luna profile/plan/phase/task chain, then derive small handler/effect tasks from evidence. Keep this separate from generic profile/phase/task loading. |
| `04-acquisition-escalation-review.md` | **Deferred** | Revisit after local acquisition and operational outcomes can be assessed against the stable domain/runtime path. |
| `07-operational-manager-decision-performance-audit.md` | **Legacy research brief — direct prompt only** | Reuse as a concise read-only prompt if this audit becomes necessary; do not route it through formal task review or implementation dispatch. |
| `08-ai-manager-teaching-and-pattern-knowledge-flow-audit.md` | **Legacy research brief — direct prompt only** | Reuse as a concise read-only prompt if this audit becomes necessary; do not route it through formal task review or implementation dispatch. |
| `2026-12-25-HIGH-RESEARCH-LUNA-V2-TASK-EFFECT-COVERAGE.md` | **Research prompt brief — direct prompt only** | Use as the evidence outline for a read-only investigation of the exact prepared Luna task chain; do not send it through formal implementation-task review or promotion. |



**Owner direction — staged operating scope (2026-12-25):** During the two robotic precursor missions, the AI Manager performs limited, planned deployment and construction work. This includes directing early site preparation and the lava-tube floor sequence: depleted regolith is supplied to the floor, RH-100 spreads/levels it, and RS-100 sinters it. The floor must be complete before inflatable habitat setup. The Manager also directs the other mission-planned early infrastructure work, including landing-pad, tank-farm-pad, and access-road preparation, according to verified mission dependencies. This bounded precursor capability is distinct from full strategic settlement management.

At First Human Mission crew arrival, the Manager's responsibility expands to the continuing settlement loop: directing lava-tube buildout, scalable PSR ice mining and other harvesting, processing, manufacturing, storage, logistics, and Earth imports/exports. Production and accumulated materials support L1 Depot construction and later orbital infrastructure. The crew milestone expands Manager authority; it does not end robotic construction.

The immediate code/data work remains focused on the prepared Luna demonstrator: EngineV2 profile → mission-plan → ordered-phase → phase-task-reference loading, separately scoped task-parameter and result/failure behavior, mission-specific Rake setup, and authoritative domain effects. Do not combine these into a monolithic engine rewrite. Verify persisted domain outcomes rather than treating task dispatch, registration metadata, logs, or successful return values as proof that an operation occurred.

The shared `missions/tasks_v2` JSON definitions are intended to be world-agnostic and usable by both players and the AI Manager. Their caller/authorization paths may differ, but supported task semantics and authoritative effects should be shared. The prepared `missions_v2` mission set is currently Luna-focused; do not mistake that current test scope for a restriction on the shared task library.

The operational event-feed API draft is a secondary parallel candidate only after real domain outcomes and authoritative event producers exist; it must not become a way to manufacture AI Manager activity while the runtime remains parked.


## Workflow: research prompts versus implementation tasks

Do not route every investigation through the formal task lifecycle. Most read-only research is assigned as a direct agent prompt, not as a formal task file that goes through independent task review, promotion, and active-task dispatch. A research prompt should state the question, relevant checkout/source boundary, evidence to collect, stop conditions where useful, and concise report destination. It should not inherit the implementation task's branch ceremony, allowed-file matrix, focused test command, or code acceptance checklist.

Some older research briefs remain in this draft folder as reusable scope/history. They are not a queue of formal tasks to promote or dispatch. Reuse them as prompt material when the investigation is actually needed; do not create duplicate task files or send them through the implementation review gate merely because they have YAML task metadata.

Formal task files and their review lifecycle are primarily for code-changing implementation. Each implementation task should own one small behavior that Qwen and the owner can implement and verify independently. Keep the task sequence incremental: one loader boundary, one failure/result behavior, or one domain effect at a time. Do not create a broad task to complete EngineV2, make the AI Manager operational, or implement all Luna effects at once.

## AI Manager implementation slicing

The current 03-luna-task-execution.md remains a non-dispatchable parent map, not an implementation assignment. The Luna effect-coverage investigation is a direct read-only research prompt when the exact prepared local mission chain is available; its purpose is to identify confirmed effect gaps, not to authorize implementation.

After the evidence is available, derive implementation tasks only for confirmed gaps. Each task should identify one selected action/effect, the existing authoritative domain operation to call (or the precise missing operation), the persisted outcome, a focused regression test, and a narrow dependency. Keep separate tasks for separate effects when they touch different domain operations. Do not create a generic “implement all task effects” task.

The Manager's own operational loop should also be built incrementally after the execution/domain path is reliable: first establish the specific operational input/state it can observe, then one bounded candidate/assignment decision, then the execution handoff, then persisted-outcome observation, and finally the follow-up decision. Each slice needs one independently observable behavior. Do not pull StrategySelector, teaching, acquisition escalation, event-feed infrastructure, or multi-settlement coordination into the first working operation.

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
- Keep broad strategic autonomy and expanded settlement-economy integration separate from the bounded precursor Manager capability. The Luna Rake must first demonstrate real task execution and verifiable domain outcomes; do not interpret that gate as deferring all AI Manager operation until after human landing.
- Establish the shared task-execution/domain path before wiring the limited precursor Manager operations. Keep the Manager's mission-planned assignments distinct from bootstrap Rake work; expand its strategic and economic responsibilities at the First Human Mission boundary.
- Do not invent Manager decisions or operational events. If a required producer does not exist, report it as an explicit dependency.

## UI consumer coordination — 2026-12-30

The paired `galaxy-game-ui` consumer work is consolidated in the [AI Manager live status and operations feed integration draft](https://github.com/trmccormick/agent-tasks/blob/main/projects/galaxy-game-ui/tasks/drafts/2026-12-10-HIGH-INTEGRATION-AI-MANAGER-LIVE-STATUS-AND-OPERATIONS-FEED.md). The UI draft owns API consumption and presentation only; this main-app workstream owns real event production, persisted outcomes/history where appropriate, and API exposure.

The producer task remains draft-only and secondary until the Luna/Rake work has produced real, verifiable domain outcomes and authoritative event producers are available. Do not start the UI consumer by using mock fixtures as a substitute for the main-app producer. The UI may continue clearly labeled prototype work, but live integration is blocked on verified source/API contracts and authorization.
