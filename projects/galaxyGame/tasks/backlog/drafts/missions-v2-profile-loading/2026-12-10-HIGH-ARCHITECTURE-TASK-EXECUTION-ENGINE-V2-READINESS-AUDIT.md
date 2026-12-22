---
status: draft
resume: false
priority: HIGH
type: architecture
system_domain: OTHER
mvp_alignment: Luna prototype deployment and repeatable Rake validation
local_worker_safe: true
last_updated: 2026-12-17
---

# TaskExecutionEngineV2 and Luna/HLT Rake readiness audit

## Agent Dispatch Interface

**DRAFT — read-only; Qwen candidate. Not yet promoted or dispatched.**

This is a bounded source/history audit. Do not modify application code, specs, wiki, mission JSON, blueprints, operational data, task files outside this package, or Rake tasks. Produce evidence and a dependency map, then stop for owner review.

Closeout: follow `SESSION_CLOSEOUT.md` only.

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task is in draft status and awaiting independent review and the human's final review. It has NOT yet been approved for promotion or dispatch.

**Current State:** In `projects/galaxyGame/tasks/backlog/drafts/missions-v2-profile-loading/` as part of a draft planning package; commit only when the human directs.  
**Next Step:** Independent review → human review of the task and package → follow the package's documented lifecycle and the designated final-check procedure before any promotion.  
**Do NOT dispatch or promote this task yet** until the human authorizes the final-pass handoff.

See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" for full procedure.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`.** After review agent has returned assessment:

- [ ] Acceptance criteria are clear and measurable
- [ ] Task scope is well-bounded (read-only; no implementation)
- [ ] Dependencies and package order are correct (this audit is first)
- [ ] No contradictions in the task specification
- [ ] Review agent disposition is GO (not REVISE or STOP)

**Once satisfied:** Send the revised task to the designated final checker with `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes promotion on PASS.

## Objective

Establish what the existing `AIManager::TaskExecutionEngineV2` can actually **load** and **execute** for the current Luna / HLT Prototype deployment path, what each Rake harness does itself, and which historical engine tasks were completed versus deferred, superseded, or regressed.

The output must let the owner split remaining work into small, independently verifiable implementation tasks. The target is **not** a general engine rewrite. It is a trustworthy path from mission/profile definitions through the real engine (and Rake harnesses) to **persisted, observable** simulation outcomes.

This is foundational for the AI Manager: the Manager chooses work; EngineV2 must turn assignments into domain results the Manager can observe. Do **not** audit or implement Manager strategy, runtime wiring, or event-feed UI/API.

## Why this audit comes first

The `missions-v2-profile-loading` package already contains three coordinated drafts (authoring contract, generic profile loader, profile-data correction). The HLT Prototype bootstrap Rake is the next integrated instrument (Cape spawn → land → EngineV2 surface deploy → Manager handoff smoke). This audit consolidates engine-specific evidence so those drafts and the bootstrap path do not create competing or overlapping work.

**HLT bootstrap context (for scope only; do not implement the Rake in this task):**

- Scaffold: `missions_v2:hlt_prototype_bootstrap` (Cape → tracked craft → land → inventory seed → EngineV2 deploy → Manager `advance_time` smoke → **exit**).
- Phase 1 craft at Cape = test-style **spawn** (Earth industrial capacity is not simulated; cost may matter later; availability is given). See wiki: `docs/wiki/markets/markets_eap_and_peg.md` § Earth supply assumptions.
- Phase 4 is the first real EngineV2 consumer in this path: correct constructor args, settlement binding to the **named** Luna settlement, explicit surface tasks, **abort on failed required effects**, post-verify domain state (not return values alone).
- Deploy identity must resolve inventory/manifest lines to unit types EngineV2 actually reads (known tension: `unit_type` vs `hardware_type`); active-unit operational data should come from the unit’s own OD when present, not only chassis physical props.
- Owner blueprint/OD work (HLT Prototype and fit units) is in progress locally — **do not edit, normalize, or “validate” those files** in this audit.

## Historical inconsistencies to reconcile (leads, not assumptions)

- **LegacyPortAdapter** was completed as a compatibility adapter for legacy port schemas — not proof that the replacement bus/topology system is complete.
- **July 1 Hub Bus Routing** task records `register_to_bus` completion (2026-07-02) with targeted specs and a Luna Rake result. Current `TaskExecutionEngineV2` still has `register_to_bus_from_effect` and `register_bus_routing_rules`, but the registration path may not call the routing-rule method, may hardcode direction to `in`, and may return success after skipping unsupported/no-capacity ports. Determine from history, tests, and consumers whether this is regression, incomplete behavior, or a broader-than-code completion claim.
- Do not treat method presence or historical “complete” status as current proof.

## Superseded September 10 mission-integration findings — leads only

Retired review task `2026-09-10-HIGH-ARCHITECTURE-MISSIONS-V2-PHASE-LIBRARY-INTEGRATION.md` recorded:

1. Hardcoded phase order in `luna_mission.rake` (legacy harness defect; do not “fix” by restoring old plans or adding a Rake-owned topological scheduler).
2. Possible phase reference typo in legacy combined plan — recheck only if that plan is still relevant.
3. Older phase files may be orphaned — establish presence and active references before any archive decision.
4. Plan dependency metadata vs Rake ordering — scheduling belongs with the confirmed authoring contract and engine path, not as a Rake-only invention.

Do not merge `missions/tasks_v2` with `missions_v2/tasks`. Do not use obsolete `app/data` paths.

## Required review

### 1. Harvest and reconcile historical work

Read and classify at minimum:

- `tasks/completed/2026-06/2026-06-24-HIGH-ARCHITECTURE-LEGACY-PORT-ADAPTER-IMPLEMENTATION.md`
- `summaries/2026-07-01-LEGACY-PORT-ADAPTER-BLOCKER.md` (if present)
- `summaries/2026-07-01-HUB-BUS-ROUTING-SYNTHESIS.md` (if present)
- `tasks/completed/2026-07/2026-07-01-HIGH-ARCHITECTURE-HUB-BUS-ROUTING.md`
- `summaries/2026-07-05-V2-DESIGN-REVIEW-FEEDBACK-FOR-GEMINI.md` (if present)
- `tasks/completed/2026-07/2026-07-06-HIGH-PROFILES-V2-CANONICAL-IMPLEMENTATION.md` (if present)
- `summaries/2026-07-07-HANDOFF-V2-MISSION-SYSTEM-TASK-CLEANUP.md` (if present)
- Current `SESSION_GUIDANCE.md`, this package `README.md`, and the three sibling draft tasks in this folder
- Relevant entries in `projects/galaxyGame/NEEDS_REVIEW.md` (EngineV2, deploy path, demonstrator, bus routing)

For each: original intent, files changed, claimed tests/Rake results, deferred steps, whether current code still contains the result. Distinguish **completed implementation** vs **design intent** vs **test evidence**.

### 2. Trace the current engine loading path

Inspect source and tests for:

- `TaskExecutionEngineV2` initialization and public entry points (`new(target_body, manifest_or_path)`, `settle`, `plan_tasks`, `execute_task` / `execute_effect`, any other public API)
- Task-library loading and distinct roles of `TASKS_V2_PATH`, `MISSIONS_V2_TASKS_PATH`, `MISSIONS_PATH`, and other `MISSIONS_V2_*` constants
- Profile → mission plan → phase → task reference resolution (what the **engine** does vs what **Rakes** inject)
- Manifest handling
- **Manifest-to-task parameter flow:** determine whether a mission can pass a manifest-supplied equipment/unit identifier and other configured values into a generic task/effect at runtime; trace the actual source, binding, validation, and resolution path. Confirm whether the engine supports only literal task values or also runtime parameter interpolation/resolution. Use the inflatable-tank family as a generic example: one task should consume the exact tank unit identifier supplied by the manifest and use the same routine for Mk1/Mk2/Mk3 variants. Do not assume this capability exists; if it is missing, report it as a separately bounded engine follow-up rather than expanding the loader task or changing mission data in this audit.
- Ordering / dependency behavior if any

State precisely what the generic engine loads versus what each Rake resolves itself. Do not assume remote tracked mission JSON matches the owner’s current local/ignored data.

### 3. Trace effect dispatch and real outcomes (HLT/Luna-relevant only)

Inventory action handlers reachable from the selected Luna / HLT Prototype path. For each selected action, map:

`task/effect action → dispatch case → handler → service/model writes → persisted observable result → existing test`

Flag confirmed: missing, placeholder, silently skipped, false-success, or logging-only behavior.

**Explicit Phase 4 concerns to answer (evidence only):**

- Constructor argument shape and settlement resolution timing (temp base vs named settlement)
- Whether the engine can bind to an existing settlement or only finds/creates by body
- Deploy identity key(s) actually read (`unit_type`, `hardware_type`, other)
- Whether deploy attaches unit operational data from the unit OD vs chassis physical properties
- Which surface effects can fail honestly vs return success without domain writes

Separate concerns; do not bundle into one rewrite recommendation:

- file/profile/plan/phase/task loading  
- phase ordering / DAG scheduling  
- parameter interpolation  
- asset reservation/locking  
- effect dispatch and handler correctness  
- mission-specific Rake setup and outcome verification  

Mark actions not needed for the current deployment path as out of scope.

### 4. Reconcile bus topology and compatibility behavior

Inspect `Lookup::LegacyPortAdapter`, `register_to_bus_from_effect`, `register_bus_routing_rules`, consumers of `bus_routing_table`, and July 2 tests/evidence where retrievable. Answer:

1. Is the adapter still only a compatibility projection for legacy port schemas?  
2. Does current `register_to_bus` preserve the claimed July 2 behavior?  
3. Are routing rules created, consumed, and applied at runtime, or metadata only?  
4. Are direction and port names consistent across blueprint, adapter, effect, and hub?  
5. What tests prove capacity checks, duplicates, invalid hubs, failure propagation, actual flow?  
6. Regression vs over-claimed completion?

Do not edit blueprints or mission JSON.

### 5. Compare Rake entry points

Compare at least:

- `luna_mission.rake` (or current Luna mission entry)
- Any `missions_v2` demonstrator entry still present
- Scaffold intent of `hlt_prototype_bootstrap` (even if not fully implemented — use the task’s documented phase contract and any local scaffold file if present)

For each, separate:

- mission-specific setup/fixtures  
- generic V2 file loading  
- actual engine execution  
- persisted outcome checks  

Identify hardcoded phase sequences, fallbacks, direct handler calls, declaration-only checks, and anything that bypasses the generic engine. **Do not refactor Rakes in this audit.**

## Deliverables

One dated findings report under `projects/galaxyGame/summaries/`:

1. **Historical disposition table** — completed and still present / completed but regressed / partial / deferred / superseded / uncertain  
2. **Engine capability map** — supported, partial, missing, placeholder, or not required for the selected deployment path  
3. **Execution traceability matrix** — source task/profile → loader → action handler → backend → persisted effect → test/Rake assertion  
4. **Bus-topology findings** — adapter vs registration vs routing consumption vs flow  
5. **Rake comparison** — generic engine behavior vs harness-only behavior (include HLT bootstrap phase contract vs current engine gaps)  
6. **Recommended task split** — small bounded tasks with prerequisites, likely files, independent acceptance evidence, explicit non-goals  
7. **AI Manager dependency map** — which execution/domain-outcome/feedback capabilities the Manager will need; which exist; which are blocked (no Manager implementation)  
8. **Owner decisions/questions** — only what code/tests/history/wiki cannot answer  

**Stop after the findings report.** Owner review decides which focused implementation task is next and whether sibling drafts need revision before promotion.

## Acceptance criteria

- Report exists at the summaries path with all eight sections (mark N/A only where truly empty after search).  
- Every capability claim is labeled with evidence (file path, method, test name, or “not found / could not search”).  
- No application code, specs, wiki, Rake, BP/OD, or mission JSON was modified.  
- Recommended task split does not combine loader + all handlers + Rake rewrite into one task.  
- HLT Phase 4 binding/deploy/verify questions are explicitly answered or listed as owner decisions with evidence.  
- Sibling drafts in this package are referenced for follow-on order, not rewritten by this task.

## Guardrails

- **Read-only.** No code, spec, wiki, Rake, blueprint, operational-data, or mission JSON changes.  
- No commit or push unless the human explicitly requests it after review.  
- Do not reimplement `LegacyPortAdapter` or bus routing inside this audit.  
- Do not move Luna/HLT-specific setup into the generic engine in recommendations without evidence.  
- Do not merge `missions/tasks_v2` and `missions_v2/tasks`.  
- Do not implement AI Manager strategic runtime wiring.  
- Do not treat Claude’s in-progress local BP/OD as review targets.  
- Preserve deployment priority: required Luna/HLT path → real, observable, repeatable simulation outcomes.

## Dependencies and handoff

This audit is the **first** evidence step for the `missions-v2-profile-loading` package. It informs, but does not replace:

- `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-AUTHORING-CONTRACT-AND-TEMPLATE.md`  
- `2026-12-07-MEDIUM-FEATURE-TASK-EXECUTION-ENGINE-V2-PROFILE-LOADER.md`  
- `2026-12-07-MEDIUM-ARCHITECTURE-MISSIONS-V2-PROFILE-DATA-CORRECTION.md`  

It also covers the EngineV2 portion of HLT Prototype backend readiness; it does not replace craft spawn, landing, inventory transfer, mining, robot, or full prototype acceptance work.

**After owner review of the findings report:** revise sibling drafts only as the evidence requires; promote and dispatch the smallest next implementation task supported by the matrix.
