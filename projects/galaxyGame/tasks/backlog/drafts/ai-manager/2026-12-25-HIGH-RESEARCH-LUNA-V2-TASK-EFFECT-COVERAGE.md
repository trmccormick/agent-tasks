---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: AI_MANAGER
mvp_alignment: Earth-Luna settlement operational readiness
local_worker_safe: true
last_updated: 2026-12-25
---

# Research the prepared Luna V2 task-effect coverage

**Status:** Draft — read-only investigation only; not approved for promotion or dispatch.

## Objective

Produce an evidence-based map of the task effects selected by the current prepared Luna V2 mission path. For each selected task, trace its definition to the runtime handler, authoritative domain operation, persisted outcome, and independent verification. Identify which confirmed gaps need small follow-up implementation tasks.

This is the evidence-first child of `ai-manager/03-luna-task-execution.md`, which is now a non-dispatchable parent map. It is deliberately separate from generic profile/plan/phase/task loading, the HLT bootstrap Rake, and the one-operation Manager handoff validation.

## Architecture boundaries

- `missions/` contains original mission files across GalaxyGame.
- `missions/tasks_v2/` is the reusable, world-agnostic JSON task library intended for both players and the AI Manager. It is not Luna-only.
- `missions_v2/` contains prepared updated missions and is currently Luna-focused.
- `missions_v2/tasks`, where present, is mission-facing rollout/tuning/configuration; it is not the shared reusable task library.
- Player and AI Manager decision/authorization paths may differ, but supported task semantics and authoritative persisted effects should be shared.
- Do not infer that a task library, caller path, handler, or effect is complete from a directory, class, method, historical task status, or successful log message.

## Required investigation

1. Read `projects/galaxyGame/SESSION_GUIDANCE.md`, the relevant current GalaxyGame wiki pages, the current AI Manager workstream README, this task, and the parent map `ai-manager/03-luna-task-execution.md`.
2. Inspect the actual producing local checkout. Record branch, source commit, and worktree status. Inspect local ignored/untracked mission data in place; do not substitute the remote default branch or a different checkout.
3. Resolve the exact prepared Luna profile → mission plan → ordered phases → task references used by the current intended demonstrator path. Record exact paths, identifiers, and provenance. If the selected chain cannot be established confidently from current local evidence and handoffs, stop and report the missing owner input rather than choosing a plausible profile.
4. For every task reference in that selected chain, trace:
   - Definition path and whether it is a shared `missions/tasks_v2` definition or a mission-facing `missions_v2/tasks` record/configuration.
   - Declared operation/action, required inputs, prerequisites, and expected outputs/effects.
   - Engine dispatch path and exact handler.
   - Authoritative domain service/model/job invoked, if any.
   - Persisted state expected and evidence that the handler actually produces it.
   - Independent test coverage that verifies the persisted outcome and relevant failure cases.
5. Distinguish task dispatch/registration, handler return values, logs, persisted records, completed domain operations, asynchronous work, and sustained operation. These are different levels of evidence.
6. Where the same reusable definition is reachable from player and AI Manager pathways, identify the caller/authorization boundary and whether both paths converge on the same task semantics and authoritative effects. If a player path is absent or cannot be verified, label it UNRESOLVED; do not invent it.
7. Classify each finding as VERIFIED, REPORTED, or UNRESOLVED. Mark unsupported or log-only effects explicitly; do not describe them as successful operations.
8. Recommend the smallest independent follow-up task boundaries for confirmed gaps. Do not create those follow-up tasks or edit any files.

## Existing source leads to revalidate (not selected-chain evidence)

A source/spec pass against the GalaxyGame branch `fix/demonstrator-execution-failure-reporting` found the following leads. Re-open each in the producing checkout and record its actual commit before relying on it; none proves that the current prepared Luna chain selects that effect.

- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`:
  - `construct_structure_from_effect` logs that construction is not implemented and returns `true`.
  - `check_unit_state_from_effect` logs the requested unit/state and returns `true` without looking up the unit.
  - `transfer_resource_from_effect` and `manufacture_from_effect` log the requested operation and return `true` without performing it.
  - `deploy_unit_from_effect` returns `true` when no settlement is loaded; its inventory-to-unit behavior and metadata contract still require outcome-level verification.
  - `register_to_bus_from_effect` also returns `true` without a settlement.
- `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb`:
  - Existing examples cover import requests, bus registration, and dispatcher behavior, but do not directly verify persisted outcomes for the construction, state-check, transfer, manufacturing, or deployment handlers.
  - The bus-registration spec explicitly expects success when the settlement is nil; treat this as a false-success test expectation to correct only if the selected chain or required shared contract makes it actionable.
  - The deployment dispatcher example stubs the handler; it is not a deployment/inventory lifecycle test.

Classify these as source-confirmed implementation/test gaps only after revalidation at the producing commit. Then determine whether each is selected by the exact prepared Luna chain. Do not create a task merely because a handler exists or is incomplete: first establish the selected effect's intended domain outcome and identify the authoritative operation it should reuse. Keep the unknown-action failure correction separate; it is already covered by the generic EngineV2 workstream.

## Rake-path verification lead to revalidate (not proof of task-chain selection)

The current tracked `galaxy_game/lib/tasks/luna_mission.rake` on `fix/demonstrator-execution-failure-reporting` is a separate mission-specific harness that directly calls `TaskExecutionEngineV2#execute_task` for each resolved phase task. It also contains a post-execution verifier. Revalidate this path at the producing checkout and trace the actual selected local profile/plan/phase/task files before drawing conclusions.

Important verifier behavior in that Rake:
- It checks persisted settlement/unit state for `deploy_unit`, `connect_units`, `set_unit_state`, `set_settlement_state`, and `check_unit_state`.
- Other actions are recorded as `<action> (unverified)`.
- Its overall `passed` calculation fails only when a detail begins with `FAIL:`; an empty result or a result containing only unverified actions therefore passes.
- Consequently, a Rake task marked PASS is not sufficient evidence that every effect in that task completed. Report the per-effect verification coverage, not only the task/phase summary.
- The Rake's task-ref resolver and inventory-preseed helper use different path-resolution branches; inspect both against the actual local task files. Do not assume that a task successfully loaded by the execution loop was also found by the preseed helper.

Keep this Rake verifier distinct from the EngineV2 handler's own return value and from independent RSpec coverage. A task can return success, be marked unverified by the Rake, and still be counted as passed. Record each layer separately.

## Scope and exclusions

- Read-only source, data, wiki, and test inspection.
- Limit the task set to the exact prepared Luna V2 profile/plan chain established in step 3.
- Do not audit every original mission under `missions/` or every definition in the shared `missions/tasks_v2/` library.
- Do not implement or modify handlers, services, models, jobs, specs, Rake tasks, wiki pages, templates, or mission JSON.
- Do not run Rake, tests, seeds, migrations, or application commands that mutate database or simulation state.
- Do not stage, copy, normalize, or commit ignored/untracked JSON data.
- Do not duplicate the generic EngineV2 schema/loading audits or the HLT demonstrator baseline evidence sequence.
- Do not turn every finding into a task; include only confirmed, independently actionable implementation gaps in the recommendations.

## Required report

Save the report to:

`projects/galaxyGame/summaries/2026-12-25-RESEARCH-LUNA-V2-TASK-EFFECT-COVERAGE.md`

Include:
- Exact checkout, branch, source commit, and worktree/data status.
- Exact prepared Luna profile → plan → phase → task chain with paths and identifiers.
- One row per selected task reference, with definition source, action, handler, authoritative operation, persisted outcome, and independent test evidence.
- Player and AI Manager caller-path findings, clearly separating verified behavior from unresolved coverage.
- Findings labeled VERIFIED, REPORTED, or UNRESOLVED.
- Unsupported/log-only effects and false-success risks, with source/test evidence.
- Small recommended follow-up task boundaries and their actual dependencies.
- Explicit evidence gaps and stop conditions.

## Acceptance criteria

- [ ] The exact local prepared Luna mission chain is identified from the producing checkout or the task stops with the precise missing evidence.
- [ ] Every task reference in that chain is traced through handler and domain operation as far as evidence permits.
- [ ] Definition paths distinguish the shared library from mission-facing task configuration.
- [ ] Persisted effects are distinguished from logs, dispatch, and return values.
- [ ] Player and AI Manager caller paths are compared only where direct evidence exists.
- [ ] Recommendations are small, independently verifiable, and based on confirmed gaps.
- [ ] No code, data, wiki, test, Rake, database, or branch changes are made.

## Dependencies and coordination

- **Can proceed independently of:** completion of the generic profile/plan/phase/task loader implementation, provided the exact local selected task chain can be read from current mission data.
- **Coordinates with:** `missions-v2-profile-loading/README.md` and the HLT demonstrator baseline reports. Use their evidence where relevant; do not repeat their schema, loader, run-provenance, prerequisite, port-capacity, or inventory-shortage investigations.
- **Parent map:** `ai-manager/03-luna-task-execution.md` — retain as non-dispatchable scope history; this task does not replace it with an implementation monolith.

## Completion handoff

Provide the report path, exact mission chain audited, number of selected task references traced, key VERIFIED/REPORTED/UNRESOLVED findings, and recommended small follow-up boundaries. Stop for independent review and owner direction.