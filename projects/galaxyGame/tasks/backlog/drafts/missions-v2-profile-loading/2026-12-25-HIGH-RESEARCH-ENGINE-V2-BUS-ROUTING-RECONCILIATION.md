---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: research
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

# TASK: Reconcile EngineV2 bus registration and runtime routing

## Agent Dispatch Interface

**DRAFT — not approved for promotion or dispatch.** The following lifecycle steps apply only after the owner separately approves this task for dispatch. Dispatch exactly one task at a time; if `tasks/active/` is not empty, stop rather than adding a second active task.

When authorized, run from the `agent-tasks` repository root:

1. Verify the exact source file is tracked and has no unreviewed local changes:
   ```bash
   git status --short -- projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md
   git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md
   ```
2. Confirm `projects/galaxyGame/tasks/active/` is empty. If another task is active, stop and ask the owner; do not move this task.
3. Move this exact file with `git mv` to `projects/galaxyGame/tasks/active/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md`.
4. Change only this task's YAML `status` from `draft` to `active`; verify the source path is absent and exactly one active copy exists.
5. Read the project guardrails, GalaxyGame `README.md`, `SESSION_GUIDANCE.md` if present, this workstream README, the linked historical bus-routing task/evidence, relevant `NEEDS_REVIEW.md` entry, and this task.
6. Perform only the read-only investigation below. Do not modify GalaxyGame source, specs, wiki, mission data, blueprints, operational data, database, branches, or other agent-tasks files. Do not run Rake, tests, seeds, migrations, or application commands. Do not create follow-up tasks.
7. Save the evidence report to the exact path specified below and follow `SESSION_CLOSEOUT.md`.

**Task file:** `projects/galaxyGame/tasks/active/2026-12-25-HIGH-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md`

**Authority:** Read-only source/history/spec inspection and reporting only. No implementation, test execution, database changes, task promotion beyond the separately authorized lifecycle move, follow-up task creation, or application-repository Git writes.

## Objective

Determine whether the current `TaskExecutionEngineV2` bus-registration and routing behavior still satisfies the behavior claimed by the completed July 1–2 Hub Bus Routing task, and whether registered routing metadata is actually consumed to move resources during operations.

This task addresses only the unresolved bus-topology discrepancy recorded in `projects/galaxyGame/NEEDS_REVIEW.md`. It does not audit the whole EngineV2, redesign the topology model, or implement a correction.

## Current source and historical implementation recheck — 2027-01-01

**Source:** GalaxyGame `develop` at `aa8ae697d9e33ee68f82ce3c918797ae6bf4687b`.

- Current `TaskExecutionEngineV2` blob: `c16697370b10e3be62dfc061d0424e1673ce7bb4`. `register_to_bus_from_effect` writes a `bus_routing_table` entry with direction hard-coded to `in`; it checks unit-side available capacity only, skips a port when unavailable and still returns success, and returns success when no settlement is present. It does not call `register_bus_routing_rules`.
- `register_bus_routing_rules` returns success when settlement or hub is missing and has no current production caller. Tracked-code search found no production reader of `bus_routing_table`; it appears as a write plus specs/docs only. No live power/gas/data consumer was found.
- Current engine spec blob: `7290c5a4fda1b63e2bc14dd34b5cbcb192d1b8a1`. The example named `returns false when no settlement is set` expects `true`. The registration/routing examples primarily assert boolean returns; they do not verify persisted table contents, outbound direction, hub-side capacity, or actual resource flow.
- Historical implementation commit `bd549c1511819211490ed623895c79d7498f205d` already contains the missing call to `register_bus_routing_rules`, inbound-only direction, and success-on-skip behavior. The completed July 1–2 task's claim that downstream routing was wired is over-claimed in the original implementation record, not evidence of a later regression.
- The same completion report claims the gas-separator task JSON was migrated, but that JSON is not in the implementation commit's changed-file list, and the claimed historical path is not present in the current tracked tree. Owner-local mission data remains unverified; do not conclude that the migration never existed.
- `LegacyPortAdapter` blob `f7069af43554da208d30fafc5e16e513856ad614` remains a compatibility projection for legacy port schemas, not a bus-routing engine or consumer.

No RSpec, Rake, database, or physical-flow test was run. This is static source/history reconciliation only. Treat the historical test counts as claims about the earlier run, not proof of current end-to-end behavior.

## Required investigation

1. **Historical implementation:** Read the completed July 1 Hub Bus Routing task, its handoff/synthesis and linked implementation commit(s), plus the June 24 LegacyPortAdapter task and relevant blocker/synthesis. Identify the intended registration contract, files changed, claimed tests/Rake results, and any deferred work. Distinguish task claims from independently inspectable code/test evidence.
2. **Current registration path:** Trace the current `register_to_bus` effect from task/effect input through dispatcher and `register_to_bus_from_effect`. Record accepted hub/port identifiers, direction handling, capacity checks, duplicate handling, missing settlement/hub behavior, return values, and error propagation.
3. **Adapter boundary:** Inspect `Lookup::LegacyPortAdapter` and its consumers. Establish whether it remains a compatibility projection for legacy port schemas or participates in current bus registration/routing. Do not infer replacement-topology behavior from adapter presence.
4. **Routing-rule creation and consumption:** Trace `register_bus_routing_rules`, `bus_routing_table`, and every relevant consumer. Determine whether routing rules are created, persisted, read, and applied during a real resource-flow operation, or whether the table is metadata only. Follow the path far enough to identify the service/model writes and observable state that would prove flow.
5. **Tests and evidence:** Inspect existing focused specs and historical test reports. For each claimed behavior, state exactly what is asserted and what is not. In particular, distinguish registration metadata assertions from capacity enforcement, direction correctness, failure propagation, and actual resource movement. Do not run tests.
6. **Contract compatibility:** Compare accepted port names/directions and capacity fields across the engine, adapter, and tracked fixtures/specs. Do not inspect or modify the owner's in-progress local blueprints/OD or mission JSON. If the current operational contract depends on those files, record the evidence gap and stop short of declaring compatibility.
7. **Disposition:** Classify the historical result as still present, regressed, partially integrated, over-claimed, superseded, or unresolved. Recommend the smallest independently verifiable next step, but do not create a task or prescribe an unsupported repair.

## Scope and likely files

Inspect only the files required to answer the objective, expected to include:

- `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb`
- `galaxy_game/app/services/lookup/legacy_port_adapter.rb`
- The current consumers of `bus_routing_table` and relevant resource-flow services/models
- Focused EngineV2 and resource-flow specs
- The completed June 24 LegacyPortAdapter and July 1 Hub Bus Routing task records, their linked summaries/commits, and the relevant `NEEDS_REVIEW.md` entry
- Relevant active wiki contract pages, if needed to resolve terminology

Do not broaden into unrelated effect handlers, mission-plan loading, task parameter interpolation, asset locking, Rake integration, AI Manager strategy, or HLT blueprint/OD review.

## Required evidence report

Save to:

`projects/galaxyGame/summaries/2026-12-25-RESEARCH-ENGINE-V2-BUS-ROUTING-RECONCILIATION.md`

Include:

- Checkout, branch, and source commit inspected.
- Historical intent and implementation disposition, with exact task/commit/spec references.
- Registration call trace and field/schema table.
- Adapter responsibility and boundary.
- Routing-rule write/read/consumption trace through persisted resource-flow outcomes.
- Test-evidence matrix: behavior claimed, exact assertion, what it proves, what remains unproven.
- Finding classification: VERIFIED, REPORTED, INFERRED, or UNRESOLVED.
- Whether the discrepancy is regression, incomplete integration, over-claimed historical completion, contract drift, or cannot yet be distinguished.
- Smallest justified follow-up boundary and prerequisites, without creating a task or choosing a design on the owner's behalf.
- Exact missing evidence and owner decisions, if any.

## Acceptance criteria

- [ ] The historical July completion claim is compared with the current implementation using exact source/history/spec evidence.
- [ ] Registration and routing-rule creation/consumption are traced separately.
- [ ] LegacyPortAdapter is not conflated with replacement bus routing.
- [ ] Existing tests are described according to what they actually assert; no runtime behavior is claimed from metadata-only tests.
- [ ] Any dependence on untracked/in-progress blueprint or mission data is explicitly marked unresolved.
- [ ] No code, spec, wiki, Rake, blueprint, operational-data, mission-data, database, branch, or other task-file changes occur; no tests or application commands are run.

## Stop conditions

- The July implementation commit/task or relevant specs cannot be located.
- The producing source revision is ambiguous.
- The consumer path or persisted outcome cannot be traced from available source.
- A conclusion requires the owner's in-progress local blueprint/OD or ignored mission data.
- The investigation begins to require runtime execution, data mutation, or changes outside the named bus-routing concern.

Stop and report the exact evidence gap rather than broadening scope.

## Dependencies

**Blocked by:** None. This is a read-only reconciliation of an already recorded discrepancy.

**Coordinates with:** The EngineV2 phase-loading, phase-task-reference, parameter, and effect-dispatch drafts only to avoid duplicate scope. This task does not block the generic profile-loader or authoring-contract work unless a later owner decision establishes a direct dependency.

## Completion handoff

Provide the report path, concise finding classification, whether historical behavior is preserved, and any owner decision required. Do not paste large command output into chat.

## Progress / Resume

- **Status:** Draft; not approved for promotion or dispatch.
- **Next step:** Independent draft review and human approval.
- **Last verified context:** `NEEDS_REVIEW.md` records a source-level discrepancy: registration stores `bus_routing_table` entries with direction hardcoded to `in`, does not appear to call `register_bus_routing_rules`, and may return success when prerequisites/ports are skipped. These are investigation leads, not confirmed runtime findings.
