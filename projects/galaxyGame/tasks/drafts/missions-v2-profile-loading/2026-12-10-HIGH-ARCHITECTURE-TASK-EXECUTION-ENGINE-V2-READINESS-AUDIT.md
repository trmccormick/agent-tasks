---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: Luna prototype deployment and repeatable Rake validation
local_worker_safe: true
last_updated: 2026-12-10
---

# TaskExecutionEngineV2 and Luna Rake readiness audit

## Agent Dispatch Interface

**DRAFT — read-only Qwen candidate; not yet promoted or dispatched.**

This is a bounded source/history audit. Do not modify application code, specs, wiki, mission JSON, blueprints, operational data, task files outside this package, or Rake tasks. Produce evidence and a dependency map, then stop for owner review.

Closeout: follow `SESSION_CLOSEOUT.md` only.


## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State**: In `tasks/backlog/drafts/` (committed only when the human directs)  
**Next Step**: Independent review → human final review → final-pass handoff to the designated checker → checker verifies and promotes on PASS to `tasks/backlog/current/` by default, or to the applicable documented workstream/phase folder  
**Do NOT dispatch implementation** until the designated checker has completed the authorized final pass and the task is in its approved backlog location with `status: backlog`. Approval does not itself dispatch or move the task to `active/`; it remains in backlog until the human dispatches it.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`. This records the human's substantive review; it does not direct the human to move the file. The final checker performs the authorized promotion after the human sends the final-pass handoff.**

After review agent has returned assessment:

- [ ] Acceptance Criteria are clear and measurable (no ambiguity)
- [ ] Task scope is well-bounded (not too broad, not overlapping with active tasks)
- [ ] Dependencies listed and verified against status.md (all prerequisites exist)
- [ ] No contradictions in the task specification
- [ ] Architecture aligns with current codebase patterns (review agent verified)
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS. Do not perform a separate manual move or require a second approval after PASS.

## Objective

Establish what the existing TaskExecutionEngineV2 can actually load and execute for the current Luna/HLT Prototype deployment path, what the Luna Rake currently does itself, and which historical engine tasks were completed versus deferred or superseded.

The output must let the owner split the remaining work into small, independently verifiable implementation tasks. The target is not a general engine rewrite. It is a trustworthy path from the current mission/profile definitions through the real engine and Rake harness to persisted, observable simulation outcomes.

This is also foundational work for the AI Manager. The Manager is the strategic decision-maker: it evaluates authoritative world state, chooses objectives, and determines what work should be done, where, when, and under which constraints. TaskExecutionEngineV2 is the execution layer that must turn an authorized task assignment into real work. Mission/task definitions describe reusable operations; domain services and deployed units perform them; persisted domain state and genuine operational events provide the evidence the Manager can observe afterward. The Manager's limited current connection to executable work must not be mistaken for a reason to build a parallel executor or to wire strategic runtime behavior ahead of this foundation.

The audit must therefore map the execution contract and its gaps as dependencies of eventual AI Manager operation, while remaining strictly a read-only EngineV2/Rake audit. It does not audit or implement the Manager's strategic decision logic, runtime wiring, or event-feed UI/API.

## Why this audit comes first

The existing `missions-v2-profile-loading` package already contains three coordinated drafts: the V2 authoring contract, generic engine profile loading, and profile-data correction. The HLT Prototype backend-readiness package also contains a broad engine/Rake traceability requirement. This audit consolidates the engine-specific evidence so those packages do not create competing or overlapping work.

Historical records are inconsistent with current source in at least one important area:

- `LegacyPortAdapter` was completed as a compatibility adapter for legacy port schemas. It is not proof that the intended replacement bus/topology system was completed.
- The July 1 Hub Bus Routing task records `register_to_bus` completion on July 2, including a migrated gas-separator task, six targeted specs, 19 examples with 0 failures, and a 13/13 Luna Rake result.
- Current remote `TaskExecutionEngineV2` source contains `register_to_bus_from_effect` and `register_bus_routing_rules`, but the current registration method appears not to call the routing-rule method, hardcodes registration direction to `in`, and can return success after skipping unsupported/no-capacity ports. This may be a later regression, incomplete behavior, or a contract mismatch. Do not assume which without tracing history, tests and consumers.

## Superseded September 10 mission-integration task — historical findings only

The retired review task `2026-09-10-HIGH-ARCHITECTURE-MISSIONS-V2-PHASE-LIBRARY-INTEGRATION.md` recorded four findings. Preserve them as leads for the Rake/history audit, not as current implementation requirements:

1. **Hardcoded phase order:** it reported that `luna_mission.rake` indexed phases from a then-current nine-phase combined precursor plan but executed only the older four IDs (`power_comms`, `isru_deployment`, `gas_processing`, `robot_logistics`). The current tracked Rake still contains that hardcoded order. The active wiki now records this as a legacy-harness defect; do not solve it by restoring the old plan or adding a Rake-owned topological scheduler.
2. **Reference typo:** it reported a missing `_launch` suffix in the `venus_harvest_launch` phase reference. Recheck only if that combined legacy plan or its files are still relevant; the current mission sequence is split into Landing 1, Landing 2, and First Human Mission, and the combined plan is explicitly legacy/composite.
3. **Four old phase files / 17 tasks:** it described four older phase files as orphaned and requested a separate archiving decision. Do not delete or archive based on that old count; establish whether the files exist in the current local data set and whether any active mission guide/profile still uses them.
4. **Ignored plan metadata:** it proposed topologically sorting the plan's `dependencies` in the Rake. The current architecture assigns mission resolution and execution to the public EngineV2 interface; the Rake is only a test harness. Determine where dependency scheduling belongs from the confirmed authoring contract and actual engine path.

The old task also assumed a broad `missions/tasks_v2` library and used obsolete `app/data` paths. The current wiki and this package explicitly distinguish `missions/tasks_v2` from `missions_v2/tasks`; do not merge them or rely on the old path checks. The current combined Luna plan is not the authority for the split mission sequence.

## Required review

### 1. Harvest and reconcile historical work

Read and classify, at minimum:

- `tasks/completed/2026-06/2026-06-24-HIGH-ARCHITECTURE-LEGACY-PORT-ADAPTER-IMPLEMENTATION.md`
- `summaries/2026-07-01-LEGACY-PORT-ADAPTER-BLOCKER.md`
- `summaries/2026-07-01-HUB-BUS-ROUTING-SYNTHESIS.md`
- `tasks/completed/2026-07/2026-07-01-HIGH-ARCHITECTURE-HUB-BUS-ROUTING.md`
- `summaries/2026-07-05-V2-DESIGN-REVIEW-FEEDBACK-FOR-GEMINI.md`, if present
- `tasks/completed/2026-07/2026-07-06-HIGH-PROFILES-V2-CANONICAL-IMPLEMENTATION.md`, if present
- `summaries/2026-07-07-HANDOFF-V2-MISSION-SYSTEM-TASK-CLEANUP.md`, if present
- Current `SESSION_GUIDANCE.md`, the existing package README and all three existing draft tasks.

For each prior work item, record: original intent, actual files changed, claimed tests/Rake results, deferred steps, follow-up items, and whether current code still contains the result. Distinguish completed implementation from design intent and from test evidence. Do not reopen completed work simply because its original task is old.

### 2. Trace the current engine loading path

Inspect the current application source and tests for:

- `TaskExecutionEngineV2` initialization and public entry points;
- task-library loading and the distinct roles of `TASKS_V2_PATH`, `MISSIONS_V2_TASKS_PATH`, `MISSIONS_PATH`, and the other `MISSIONS_V2_*` constants;
- profile → mission plan → phase → task reference resolution;
- manifest handling;
- `plan_tasks`, phase loading and ordering/dependency behavior;
- existing legacy callers and compatibility paths.

State precisely what the generic engine loads versus what the Luna Rake resolves or injects itself. Do not assume the remote tracked mission data represents the owner's current ignored/local mission data.

### 3. Trace effect dispatch and real outcomes

Inventory the action handlers relevant to the selected Luna/HLT Prototype mission path. For each selected action, map:

`mission/task reference → effect action → dispatch case → handler → service/model writes → persisted observable result → existing test`.

Identify only confirmed missing, placeholder, silently skipped, false-success, or logging-only behavior. Separate the following concerns rather than combining them into one rewrite:

- file/profile/plan/phase/task loading;
- phase ordering and DAG scheduling;
- parameter interpolation;
- asset reservation/locking;
- effect dispatch and handler correctness;
- mission-specific Rake setup and final outcome verification.

Do not create a generic capability checklist for unrelated actions. Begin with actions reachable from the current Luna/Prototype Rake path; mark unneeded actions as out of scope.

### 4. Reconcile bus topology and compatibility behavior

Inspect:

- `Lookup::LegacyPortAdapter` and its specs;
- `register_to_bus_from_effect` and `register_bus_routing_rules`;
- `execute_effect` dispatch;
- all current consumers/readers of `bus_routing_table`;
- relevant `connect_units` and `register_to_bus` call sites;
- the July 2 targeted tests and Rake evidence, where retrievable.

Answer explicitly:

1. Is the adapter still only a compatibility projection for legacy port schemas?
2. Does the current `register_to_bus` implementation preserve the completed July 2 behavior?
3. Are routing rules created, consumed and applied by an actual runtime path, or is the table only metadata?
4. Are input/output direction and port names resolved consistently between blueprint schema, adapter, task effect and hub?
5. What tests currently prove capacity checks, duplicate registration behavior, invalid hub/unit handling, failure propagation and actual resource/power/data flow?
6. Is the current code a regression against a known-good commit, or was the historical completion claim broader than the code ever supported?

Do not edit blueprints or mission JSON. The owner's current blueprint/operational-data work is in progress locally; do not overwrite, normalize, or claim to validate those files. If the exact current local definitions are needed, list them as a follow-up input after that work is stable.

### 5. Compare Rake entry points

Compare `luna_mission.rake` and the V2 demonstrator Rake entry point(s). Trace what each actually loads, initializes, executes and verifies. Separate:

- mission-specific setup/fixtures;
- generic V2 file loading;
- actual engine execution;
- persisted outcome checks.

Identify hardcoded phase sequences, alternate path fallbacks, direct handler calls, declaration-only checks, and any behavior that bypasses the generic engine. Do not refactor the Rake in this audit.

## Deliverables

Create one dated findings report under `projects/galaxyGame/summaries/` with:

1. **Historical disposition table** — completed and still present / completed but regressed / partially completed / deferred / superseded / uncertain.
2. **Engine capability map** — supported, partial, missing, placeholder, or not required for the selected deployment path.
3. **Execution traceability matrix** — source task/profile → loader/planner → action handler → backend service → persisted effect → test/Rake assertion.
4. **Bus-topology findings** — separate adapter compatibility, registration metadata, routing-rule creation, routing consumption and actual flow.
5. **Rake comparison** — what is generic engine behavior and what remains mission-specific harness behavior.
6. **Recommended task split** — small bounded tasks with prerequisites, files likely involved, independent acceptance evidence and explicit non-goals.
7. **AI Manager dependency map** — identify which execution, domain-outcome, and feedback capabilities the Manager will need, which already exist, and which remain blocked or unverified. Keep strategic decision logic and Manager runtime wiring out of scope.
8. **Owner decisions/questions** — only questions that cannot be answered from code, tests, history or active wiki.

Each claim must cite exact repository paths and line ranges or exact test names. Report tests as not run unless actually executed. Do not use a historical test result as evidence that the current branch passes.

## Suggested task boundaries to evaluate (not pre-decided implementation scope)

- V2 authoring contract/template alignment.
- Generic V2 profile/plan/phase/task/manifest loading.
- Plan dependency/order execution, only if required by the active plan contract and current Rake path.
- Runtime parameter interpolation, only if current deployment definitions require it.
- Asset reservation/locking, only if the deployment sequence or parallel mission plan requires it.
- Bus registration/routing correction, only if current tests and consumers confirm a real gap.
- Selected action-handler correctness and persisted outcome checks.
- Luna Rake integration/acceptance harness after the underlying engine contracts are stable.

Do not combine all of these into one implementation task. Do not create every suggested task automatically; recommend only those supported by evidence and deployment need.

## Guardrails

- Read-only. No code, spec, wiki, Rake, blueprint, operational-data, or mission JSON changes.
- No commit or push.
- Do not reimplement `LegacyPortAdapter`.
- Do not treat `register_to_bus` as either complete or broken solely from its method name or historical status; compare current implementation, tests, history and actual consumers.
- Do not move Luna-specific setup into the generic engine.
- Do not merge `missions/tasks_v2` and `missions_v2/tasks`; establish their distinct roles.
- Do not implement AI Manager strategic runtime wiring or unrelated game-loop construction. Explicitly identify EngineV2 capabilities and authoritative domain outcomes that the AI Manager will depend on; this architectural dependency is in scope for the findings, but Manager implementation is not.
- Preserve the current deployment priority: get the required Luna/HLT Prototype path to a real, observable, repeatable simulation.

## Dependencies and handoff

This audit is the first evidence-gathering step for the `missions-v2-profile-loading` package. It informs, but does not replace:

- `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md`
- `2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md`
- `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-PROFILE-DATA-CORRECTION.md

It also harvests the TaskExecutionEngineV2 portion of the HLT Prototype backend-readiness package; it does not replace the mining, robot, landing or overall prototype acceptance work.

**Stop after the findings report.** Owner review determines which focused implementation task is next and whether the existing drafts need revision before promotion.
