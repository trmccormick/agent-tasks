# EngineV2 work plan

**Status:** Planning map only — no implementation task is approved or dispatched by this document.  
**Last reconciled:** 2026-12-29

## Design authority

The GalaxyGame wiki owns durable system intent and design. This document coordinates work only; it does not define or revise architecture. Consult the applicable pages before implementation:

- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md)
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md)

If a draft assumption conflicts with the wiki or an owner-approved decision, stop and resolve the design in the wiki first. Then reconcile the task or plan. Do not treat local data examples, Rake behavior, or a draft proposal as an approved contract.

## Purpose

Consolidate the existing EngineV2 review and draft material into a dependency-ordered work queue. The narrow unknown-effect fallback correction has now been implemented and integrated into GalaxyGame `develop`; Tracy's focused EngineV2 spec run passed (24 examples, 0 failures). One exact regression case (`{ 'action' => nil }`) remains deferred for later direct work and is tracked in `NEEDS_REVIEW.md`. The next independent execution-integrity candidate is the existing aggregate-results draft, subject to an owner decision on empty-plan behavior and normal review gates. All data-dependent parameter, loading, and public-entry work must wait until the cleaned local mission data and authoring contract are reconciled. Each implementation task must remain independently testable and small enough for one Qwen session.

This is a planning map, not an authorization to promote, activate, dispatch, edit GalaxyGame application code, change mission data, run tests/Rake, or integrate branches. The owner selects and approves each task separately. Keep at most one implementation task active at a time.

## Owner decisions recorded from 2026-12-28 note

These are owner decisions recorded for planning. The corresponding wiki wording is proposed separately and has not been added to the wiki. Tasks remain drafts until the wiki/design alignment and normal review gates are complete.

1. When a mission task fails, the AI Manager pauses that mission, reports why, and retries the same task later. Later tasks must not run past the failed task.
2. The AI Manager is responsible for running mission tasks. Players and the AI Manager will both build mission plans from reusable tasks; the runtime execution responsibility remains with the AI Manager.
3. Correct the mission JSON first, then change code to read the cleaned data. Code and tests must follow the cleaned data; craft names must not be hard-coded as fallbacks.
4. `missions/tasks_v2` is the unproven, world-agnostic reusable-task draft library. Only needed tasks are copied into `missions_v2/tasks` and tested there.
5. Only parts that can be tested and confirmed move from the work branch into `develop`. Tracy does not merge at this stage; do not infer permission to merge, promote, or dispatch from a planning update.

## Data-first gate — precedes data-dependent code changes

The local 2026-12-28 note reports that the demonstrator data has been cleaned in the local `data/` checkout, but those changes are not on GitHub and were not independently inspectable here. Before any EngineV2 code task that reads, resolves, substitutes, or executes the cleaned mission-definition data:
- Review the cleaned local profile, plan, manifest, phase, and task files against the schema research report and the current wiki.
- Preserve the profile's `mission_plan_ref`, the manifest reference `manifests/hlt_prototype_manifest_v2.json`, and phase `task_ref` values as real task paths as recorded in the note; confirm the actual files and references in the local checkout before implementation.
- Keep the Luna phase data unchanged unless separately selected and reviewed.
- Treat the proposed done checks (`units_connected`, `status_flag`), `only_if_provided`, and `requires_flag` construction sequence as data-note proposals/changes to be checked against the schema report and current wiki, not as approved new design semantics.
- Do not add code fallbacks for craft names or compensate for unclean data in the engine.

The schema report is present at `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md` (blob `510bd0cee24b9c798b37f36a790a74938991df99`). Its research deliverable received Grok GO, and the report records the source checkout as `develop` at `b74315a8b1dddeb8cb98e37108d2752a9042d2b4`. The report is evidence, not an approved authoring contract. Its local mission JSON was gitignored and was inspected only in the research checkout; the report found no phase files in that inventory and noted inconsistent `manifest_ref` forms. The selected cleaned local profile/plan/manifest/phase/task files must still be rechecked in the actual working checkout before any data-dependent implementation.

## Review-folder disposition

| Existing review item | Disposition for EngineV2 planning |
|---|---|
| `tasks/archive/superseded/engine-v2/2026-05-27-HIGH-ARCHITECTURE-VERIFY-TASK-EXECUTION-ENGINE-TASKS-V2.md` | Moved out of review. It targets the legacy `TaskExecutionEngine` and obsolete `app/data/json-data` paths. Retained for provenance only; do not dispatch or repeat its old verification recipe. |
| `tasks/archive/superseded/engine-v2/2026-12-10-HIGH-ARCHITECTURE-TASK-EXECUTION-ENGINE-V2-READINESS-AUDIT.md` | Moved out of drafts. Non-dispatchable parent/scope map; its broad audit was split into focused tasks and evidence work. Do not revive it as a monolithic Qwen assignment. |
| `tasks/archive/superseded/engine-v2/2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md` | Moved out of drafts. Non-dispatchable design parent. Schema research is complete; owner decisions and any resulting documentation-only work remain separate. |
| `tasks/archive/superseded/engine-v2/2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md` | Moved out of drafts. Non-dispatchable broad parent. Use the focused profile-to-plan loader draft below, not this older combined scope. |
| Other old EngineV2/mission-planner references in review folders | Historical context only unless a current focused task identifies a specific, still-present defect. Do not resurrect old tasks solely because they mention V2. |

## Work groups and order

### Group 1 — Independent execution-integrity correction

The unknown-effect fallback correction is complete and integrated on `develop`. Commits `8239e5ae` and `c893ef0f` changed only the EngineV2 service and its focused spec. Tracy's focused run passed 24 examples with 0 failures. The explicit present-but-nil action example remains a deferred coverage follow-up in `NEEDS_REVIEW.md`; do not describe it as a known implementation defect. The data/schema gate remains mandatory before data-dependent execution, parameterization, and loading work.

1. **Unknown effects must fail — completed**  
   Completed task: `projects/galaxyGame/tasks/completed/2026-12/2026-12-24-HIGH-BUG-FIX-ENGINE-V2-UNKNOWN-EFFECT-FAILURE.md`.  
   Integration: commits `8239e5ae` and `c893ef0f` are on `develop`; the change is limited to the EngineV2 service and focused spec. Tracy ran the focused spec: **24 examples, 0 failures**.  
   Scope remained narrow: unsupported actions now return `false` and identify the unsupported action; no missing handlers (`add_to_inventory`, `set_status_flag`, or `gate_open`) were added.  
   Follow-up: explicit `{ 'action' => nil }` regression coverage is deferred and tracked in `NEEDS_REVIEW.md`. This does not reopen the completed implementation slice.

2. **Aggregate task execution results — held; not the next dispatch candidate**  
   Existing promoted task: `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md` (tracked at `tasks/backlog/current/`).  
   The Manager-facing one-task API, `run_next_task`, has since been implemented and merged to GalaxyGame `develop` (task completed 2026-12-29). Its owner-approved outcome shape and one-task-per-request behavior are documented in the completed task and AI Manager wiki. Current source still has no production caller for `run_next_task`; `settle` continues to use the batch `execute_tasks` path. The cursor is in-memory and the batch method does not consume it.  
   The aggregate task is therefore a separate compatibility decision, not an automatic prerequisite to the Manager-facing one-task contract. Hold it until the owner decides whether `execute_tasks` remains a supported batch API (and needs truthful aggregate/stop-on-first-failure semantics) or should be retired/superseded in favor of `run_next_task`. Do not dispatch the aggregate task or the plan-executability checker based on sequence position alone. Do not mix both APIs on one engine instance.
   Dependency: the unknown-effect correction is now integrated on `develop`, so unsupported effects can feed failure into this slice.  
   Readiness: **next candidate for focused draft review**, not approved, promoted, active, or dispatched.

**Group 1 test boundary:** use the existing focused EngineV2 spec. Tests must exercise the actual fallback and aggregate return contract, not just assert log output. Keep task hashes valid and isolate execution dependencies with focused doubles where appropriate. Do not run mission Rake or the full RSpec suite for these slices.

### Group 2 — V2 mission-definition loading

This is a separate chain. It must follow the owner-approved schema, not infer a canonical contract from the Luna Rake or from whichever local JSON happens to be present.

**Gate 2A — Owner schema review and decisions**

Research task completed by Qwen: `2026-12-25-HIGH-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`. Its report is expected at `projects/galaxyGame/summaries/2026-12-25-RESEARCH-MISSIONS-V2-AUTHORING-SCHEMA.md`; verify that the report and closeout commit are present in the current agent-tasks checkout before relying on them as dispatch inputs.

The report is now recovered and reviewed as a research deliverable. It establishes evidence for the five file roles and the current consumer/path mismatches, but it explicitly leaves authoring policy to the owner. The six decision areas and current status are:

1. **Profile → mission plan:** the report found `profile.mission_plan_ref` in the selected profile; the 2026-12-28 owner note says to preserve that reference. The authoritative ownership/compatibility rule still needs explicit wiki alignment.
2. **Manifest reference:** the report found inconsistent example forms. The owner note identifies `manifests/hlt_prototype_manifest_v2.json` for the selected cleaned data; confirm the actual local files and define the canonical resolution rule before loader implementation.
3. **Phase representation:** the report found inline profile phases and plan references to separate phase files. Decide whether both are supported under a compatibility rule or whether one is canonical.
4. **Missing phase file:** the research inventory did not find referenced phase files. Decide whether this means incomplete data, an optional phase, or an invalid mission; do not generate files by assumption.
5. **Task collections:** owner direction clarifies `missions/tasks_v2/` as the world-agnostic reusable draft library and `missions_v2/tasks/` as the mission-facing task definitions into which only selected reusable tasks are copied and tested. Whether the old loader path must remain compatible is still open.
6. **Effect contract:** unknown actions now fail explicitly in the integrated implementation. The complete supported-action set and any malformed-action policy still need owner/wiki alignment; this fix did not add handlers.

The report did not deeply inspect focused specs/fixtures/validators, and the local data remains gitignored. Before any data-dependent loader or parameterization implementation, re-inspect the selected cleaned profile, plan, manifest, phase, and task files in the actual checkout and compare them with the report and wiki. If the resulting contract requires template/wiki changes, create a **documentation-only** task with a minimal example validated against the approved contract. Do not combine policy decisions, research, and loader code.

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

**Task parameter substitution — evidence-gated follow-up**

Existing task: `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-GENERIC-TASK-PARAMETERS.md`  
The 2026-12-28 owner note reports placeholders including `$unit`, `$satellite`, `$robot`, `$area`, and `$result_flag` in preconditions/effects. The schema report did not establish a selected mission use of `$target_body`; exact current occurrences and binding sources have not been independently rechecked against the cleaned local data. Keep the existing parameterization draft conditional on that evidence: confirm every actual placeholder and binding source from the selected mission data and approved schema before implementation. Do not invent a parameter map, substitute craft names as fallbacks, or broaden support beyond confirmed placeholders.

**Group 2 test boundary:** each loader gets focused examples using controlled fixture files or temporary directories that match the approved contract. Cover successful resolution, declared order, and missing/malformed references at that loader's own boundary. Keep the profile, phase, and task loaders separate; do not combine them into one large loader rewrite. Tests should prove the selected path roots and should not rely on ignored local mission files as the only fixture.

### Group 3 — Public execution integration

**Public `settle` composition**

Existing task: `03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-PUBLIC-SETTLE-MISSION-PLAN.md`  
Single behavior: connect the selected public entry point to the already-implemented loaders and execution/result methods. It is not a place to implement those methods again.

Dependencies:
- Group 1 execution failure and aggregate-result contracts are integrated and reviewed.
- Group 2 profile/plan, ordered-phase, and phase-task loaders are integrated and reviewed.
- Required parameter substitution for the selected mission's confirmed placeholders has been implemented and reviewed.
- The owner has recorded the Manager-to-deployment ownership decision, including whether `settle` is the correct orchestration boundary.

Readiness: **blocked by implementation prerequisites and the explicit architecture decision**. Do not use this task to decide architecture or to turn the HLT bootstrap Rake into the permanent operating loop.

**Integration test target:** one selected, supported mission should pass through the public entry point, load the expected ordered definitions, execute only supported effects, and report truthful aggregate success/failure. A test must verify an observable persisted domain outcome where the selected operation has one; a log line or task-registration result is not proof of operation. Keep domain-specific effect-handler implementation as separately scoped work if a selected mission requires unsupported effects.

## Missing focused drafts identified by the 2026-12-28 note — do not create yet

The following work is not covered by a focused draft in the reviewed package. This is an inventory only; no task files are authorized or created here.

- Prerequisite evaluation and task done/completion checks, including the reported `units_connected` and `status_flag` checks.
- Missing or incomplete effect behavior: `release_satellite`, `install_module`, `survey_area`, `work_area`, and `set_status_flag` are identified as missing handlers; `transfer_resource` exists but is currently log-only and returns success without moving inventory. Treat `transfer_resource` as a candidate gap for the existing Luna V2 effect-coverage investigation, not as a proven selected-task requirement or an approved implementation. Each confirmed effect needs its own data/evidence review and bounded scope; this inventory does not approve implementation.
- One-task-at-a-time AI Manager execution with pause, failure-reason reporting, and retry of the same task. This is distinct from merely aggregating a batch result.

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

1. The unknown-effect correction is implemented, integrated on `develop`, and its focused spec passed (24 examples, 0 failures). The explicit present-but-nil action example is a deferred coverage follow-up in `NEEDS_REVIEW.md`.
2. Review the existing aggregate-results draft as the next execution-integrity candidate. Before promotion, inspect current callers/docs and obtain an owner decision if the empty-plan outcome is not already established; align the return contract with the wiki and existing callers.
3. The authoring-schema report is present and has independent research GO. Resolve the remaining owner contract questions and re-inspect the cleaned local data before data-dependent loaders or parameterization.
4. Hold the profile/plan loader until the authoritative reference rules are recorded and the selected local profile/plan/manifest evidence is available.
5. Reconcile the ordered-phase and phase-task drafts to the approved contract and integrated upstream interfaces before promoting either; do not infer phase-file semantics from missing files.
6. Keep parameter substitution conditional on confirmed placeholder occurrences and binding sources in the selected cleaned data. Keep public `settle` blocked until the loaders/results and AI Manager caller boundary are aligned.

**No GalaxyGame application code, specs, mission JSON, wiki, Rake tasks, or branches are changed or authorized by this planning document.**
