# EngineV2 work plan

**Status:** Planning map only — no implementation task is approved or dispatched by this document.  
**Last reconciled:** 2026-12-28

## Design authority

The GalaxyGame wiki owns durable system intent and design. This document coordinates work only; it does not define or revise architecture. Consult the applicable pages before implementation:

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)

If a draft assumption conflicts with the wiki or an owner-approved decision, stop and resolve the design in the wiki first. Then reconcile the task or plan. Do not treat local data examples, Rake behavior, or a draft proposal as an approved contract.

## Purpose

Consolidate the existing EngineV2 review and draft material into a small, dependency-ordered work queue. The target is to correct demonstrated execution-integrity defects, load the approved V2 mission-definition chain, and only then connect the public execution entry point. Each implementation task must remain independently testable and small enough for one Qwen session.

This is a planning map, not an authorization to promote, activate, dispatch, edit GalaxyGame application code, change mission data, run tests/Rake, or integrate branches. The owner selects and approves each task separately. Keep at most one implementation task active at a time.

## Review-folder disposition

| Existing review item | Disposition for EngineV2 planning |
|---|---|
| `tasks/archive/superseded/engine-v2/2026-05-27-HIGH-ARCHITECTURE-VERIFY-TASK-EXECUTION-ENGINE-TASKS-V2.md` | Moved out of review. It targets the legacy `TaskExecutionEngine` and obsolete `app/data/json-data` paths. Retained for provenance only; do not dispatch or repeat its old verification recipe. |
| `tasks/archive/superseded/engine-v2/2026-12-10-HIGH-ARCHITECTURE-TASK-EXECUTION-ENGINE-V2-READINESS-AUDIT.md` | Moved out of drafts. Non-dispatchable parent/scope map; its broad audit was split into focused tasks and evidence work. Do not revive it as a monolithic Qwen assignment. |
| `tasks/archive/superseded/engine-v2/2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md` | Moved out of drafts. Non-dispatchable design parent. Schema research is complete; owner decisions and any resulting documentation-only work remain separate. |
| `tasks/archive/superseded/engine-v2/2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md` | Moved out of drafts. Non-dispatchable broad parent. Use the focused profile-to-plan loader draft below, not this older combined scope. |
| Other old EngineV2/mission-planner references in review folders | Historical context only unless a current focused task identifies a specific, still-present defect. Do not resurrect old tasks solely because they mention V2. |

## Work groups and order

### Group 1 — Execution integrity

These tasks address demonstrated defects in the current EngineV2 execution contract. They do not depend on the profile/plan schema decision and should remain separate from mission loading.

1. **Unknown effects must fail**  
   Existing task: `03-hlt-prototype-launch/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md`  
   Finding: the unknown-action fallback in `execute_effect` logs that the action is skipped and returns `true`, allowing an unsupported operation to be represented as successful.  
   Scope: change only the fallback result/message and add focused regression coverage. Do not implement missing handlers such as `add_to_inventory`, `set_status_flag`, or `gate_open`. Those actions should remain explicit failures until separately designed and implemented.  
   Readiness: **best first implementation candidate**, subject to the task's normal independent review, current-code/base-SHA verification, and owner dispatch.

2. **Aggregate task execution results**  
   Existing task: `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md`  
   Finding: `execute_tasks` iterates and reports task outcomes but does not currently return a reliable aggregate result.  
   Scope: return a deterministic boolean for an already-populated list of executable task hashes; false if any task fails, true only if all succeed. Preserve current order and continue-after-failure behavior. Establish the empty-plan contract from existing callers/docs before choosing behavior.  
   Dependency: complete/review the unknown-effect correction first so unsupported actions feed a false result into aggregation.  
   Readiness: **second implementation candidate**, after the first task is integrated and its interface is rechecked.

**Group 1 test boundary:** use the existing focused EngineV2 spec. Tests must exercise the actual fallback and aggregate return contract, not just assert log output. Keep task hashes valid and isolate execution dependencies with focused doubles where appropriate. Do not run mission Rake or the full RSpec suite for these slices.

### Group 2 — V2 mission-definition loading

This is a separate chain. It must follow the owner-approved schema, not infer a canonical contract from the Luna Rake or from whichever local JSON happens to be present.

**Gate 2A — Owner schema review and decisions**

Research task completed by Qwen: `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`. Its report is expected at `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`; verify that the report and closeout commit are present in the current agent-tasks checkout before relying on them as dispatch inputs.

The research found that EngineV2 does not currently resolve the complete profile → mission plan → phase → task chain through the V2 paths; it uses inline manifest phases or capability fallback. It also identified distinct reusable and mission-facing task collections, missing referenced phase documents, inconsistent `manifest_ref` forms, and six owner decisions. The report's GO review means the research deliverable passed review; it does not approve a schema or implementation.

Owner action: review the report and settle the required schema/compatibility decisions. If those decisions require template/wiki changes, create a **documentation-only** task with a minimal example validated against the approved contract. Do not combine those changes with loader code.

**Gate 2B — Profile → mission-plan loader**

Existing task: `missions-v2-profile-loading/2026-12-25-HIGH-FIX-ENGINE-V2-LOAD-PROFILE-AND-MISSION-PLAN.md`  
Single behavior: load one selected profile and resolve its declared mission-plan reference using the owner-approved fields, identifier format, and V2 path roots. Return the agreed profile/plan result. Do not load phases, tasks, manifests beyond the approved boundary, or execute effects.  
Dependency: Gate 2A must be resolved and recorded.  
Readiness: **blocked by owner contract decision**.

**Gate 2C — Ordered phase loader**

Existing task: `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-ORDERED-PHASES.md`  
Single behavior: given an already-resolved plan, load its referenced phase documents in the exact declared order. Missing or malformed required phases must fail explicitly; do not silently skip or sort them.  
Dependency: profile/plan loader and approved phase-reference contract must be integrated/rechecked.  
Readiness: **blocked by Gate 2A and the profile/plan loader**. The draft's original “no dependency” wording must be reconciled with this package order before promotion.

**Gate 2D — Phase → task-definition loader**

Existing task: `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-LOAD-PHASE-TASK-REFERENCES.md`  
Single behavior: for one already-loaded phase document, resolve its task references to task-definition hashes in declared order. Do not execute or parameterize them. Missing/malformed references must fail explicitly.  
Dependency: ordered phase loader and approved task-reference/path contract.  
Readiness: **blocked by Gate 2C and Gate 2A**.

**Conditional item — Task parameter substitution**

Existing task: `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md`  
The draft identifies current `$target_body` substitution only inside `steps` and proposes recursive substitution across nested task values. Do not dispatch this automatically. First confirm that the selected mission's actual task definitions contain a live `$target_body` placeholder outside the already-supported location (or otherwise demonstrate the precise defect). If no current mission data needs the behavior, close/retire the draft as not applicable. If the data uses another placeholder or a different parameter map, stop for a separate contract decision rather than generalizing this task.

**Group 2 test boundary:** each loader gets focused examples using controlled fixture files or temporary directories that match the approved contract. Cover successful resolution, declared order, and missing/malformed references at that loader's own boundary. Keep the profile, phase, and task loaders separate; do not combine them into one large loader rewrite. Tests should prove the selected path roots and should not rely on ignored local mission files as the only fixture.

### Group 3 — Public execution integration

**Public `settle` composition**

Existing task: `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md`  
Single behavior: connect the selected public entry point to the already-implemented loaders and execution/result methods. It is not a place to implement those methods again.

Dependencies:
- Group 1 execution failure and aggregate-result contracts are integrated and reviewed.
- Group 2 profile/plan, ordered-phase, and phase-task loaders are integrated and reviewed.
- Any task parameterization required by the selected mission has been demonstrated and completed—or explicitly determined not to be required.
- The owner has recorded the Manager-to-deployment ownership decision, including whether `settle` is the correct orchestration boundary.

Readiness: **blocked by implementation prerequisites and the explicit architecture decision**. Do not use this task to decide architecture or to turn the HLT bootstrap Rake into the permanent operating loop.

**Integration test target:** one selected, supported mission should pass through the public entry point, load the expected ordered definitions, execute only supported effects, and report truthful aggregate success/failure. A test must verify an observable persisted domain outcome where the selected operation has one; a log line or task-registration result is not proof of operation. Keep domain-specific effect-handler implementation as separately scoped work if a selected mission requires unsupported effects.

## Related but separate work — do not merge into the three groups

| Work | Existing record | Relationship |
|---|---|---|
| EngineV2 bus registration/routing reconciliation | `missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md` | Independent read-only investigation of registration metadata vs actual resource-flow consumption. It does not block profile/plan loading absent a specific owner decision. |
| HLT demonstrator baseline and Rake | `03-hlt-prototype-launch/2026-12-24-HIGH-RESEARCH-DEMONSTRATOR-*` and `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md` | Separate evidence and finite bootstrap work. Rake is setup/validation, not the generic EngineV2 runtime or Manager-owned operational loop. |
| AI Manager task/effect coverage | `drafts/ai-manager/2026-12-25-HIGH-RESEARCH-LUNA-V2-TASK-EFFECT-COVERAGE.md` and `drafts/ai-manager/03-luna-task-execution.md` | Downstream domain-coverage and Manager work. Do not treat successful generic loading/execution plumbing as proof that every mission effect is implemented or persists the intended outcome. |
| Profile data correction | `missions-v2-profile-loading/2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-PROFILE-DATA-CORRECTION.md` | Separate data review/correction. No ignored/local JSON edits without owner approval. |
| Mission authoring UI | `mission-plan-authoring/*` | Downstream authoring capability, not a prerequisite for proving the EngineV2 loading chain. |

## Qwen task sizing and verification rules

Every promoted implementation task should:
- Own one behavior and name the exact source/spec files it may change.
- Reconfirm current code, branch, and starting SHA at dispatch; the SHAs in old drafts are intentionally placeholders.
- State prerequisites and stop conditions that prevent guessing at an unresolved contract.
- Add regression examples that fail for the identified defect and pass for the corrected behavior.
- Use the documented focused test command:
  ```bash
  docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
  ```
- Avoid running a second RSpec process, the full suite, mission Rake, seeds, or database-mutating workflows unless a later task explicitly requires and authorizes them.
- Stop before commit/push/integration unless separately authorized, and provide the exact diff, test output summary, and out-of-scope confirmation.

A task that discovers a separate defect records it for review; it does not absorb the repair. Recheck each downstream draft against the interface actually integrated by its prerequisite. Do not keep a task in the ready queue if its precondition is not met.

## Immediate planning disposition

1. Review and confirm the Qwen schema report is present in the current agent-tasks checkout; owner reviews the six decisions.
2. Prepare the unknown-effect task for independent review/readiness as the first small implementation candidate.
3. Keep aggregate-results as the next small candidate, dependent on the unknown-effect behavior.
4. Hold profile/plan loader until the owner contract decision is recorded.
5. Reconcile the ordered-phase and phase-task drafts to the approved contract and integrated upstream interfaces before promoting either.
6. Keep parameter substitution conditional; keep public `settle` blocked by the architecture decision and completed prerequisites.

**No GalaxyGame application code, specs, mission JSON, wiki, Rake tasks, or branches are changed or authorized by this planning document.**
