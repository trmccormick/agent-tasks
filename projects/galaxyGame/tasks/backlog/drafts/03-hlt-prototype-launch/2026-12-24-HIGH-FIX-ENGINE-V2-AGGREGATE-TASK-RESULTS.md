---
status: draft
resume: false
creator: "ChatGPT (planning)"
priority: HIGH
type: bug-fix
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `GalaxyGame`, `galaxyGame`, `drafts/03-hlt-prototype-launch` and `2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS` when drafting the task. Use `current` as the default `drafts/03-hlt-prototype-launch`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md \
              projects/galaxyGame/tasks/active/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md
       test ! -e projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md && test -f projects/galaxyGame/tasks/active/2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-24-HIGH-FIX-ENGINE-V2-AGGREGATE-TASK-RESULTS.md"
    Exactly ONE result should exist. Record this output in the synthesis/evidence report.

READ FIRST (after Step 0), in this order:
  1. <agent-tasks>/rules/GUARDRAILS.md
  2. <agent-tasks>/projects/galaxyGame/README.md
  3. <agent-tasks>/projects/galaxyGame/SESSION_GUIDANCE.md (if the project has one)
  4. If drafts/03-hlt-prototype-launch is not current, read that folder's README.md and follow its dispatch/deployment sequence.
  5. Read <project-repo>/docs/wiki/README.md first; it is the required project wiki and documentation index. Follow relevant links into docs/wiki/ and other docs/ material before acting. The project repository's root README.md must link to this index.
  6. The task file. It holds what is specific to this task; the files above hold standing rules and project knowledge.

IF A SYNTHESIS/HANDOFF REPORT IS REQUIRED BY THIS TASK: Save it as a Markdown file in the project's summaries or handoffs folder, using the project's naming convention.
  Summaries path: <agent-tasks>/projects/galaxyGame/summaries/
  Filename pattern: YYYY-MM-DD-[TYPE]-[SHORT-DESCRIPTION].md
  Record the evidence required by the task and update it at the specified checkpoints. For routine low-risk work where no report is required, provide a concise evidence-based handoff at closeout. Never create a report solely to satisfy a generic template when the task and guardrails do not require one.
  In chat, provide only the report path and concise status; do not paste the report or raw command output.

Closeout: follow SESSION_CLOSEOUT.md only.
```

**IMPORTANT: Do not modify or abbreviate the text above.**
Copy it exactly as-is when dispatching this task to an agent.
This is the startup contract — every element is required.

Everything else (details, gotchas, acceptance criteria, implementation steps) is in the sections below.
The dispatch interface above is ONLY the bootstrap instructions.


---

## 🟡 DRAFT STATUS NOTE (for tasks in tasks/backlog/drafts/)

**This section applies ONLY if status: draft above.**

This task remains a draft in `tasks/backlog/drafts/03-hlt-prototype-launch/`. It is awaiting independent review and human final review. It is not approved for promotion or implementation dispatch.

**Current State:** Draft; no implementation authorization.
**Next Step:** Independent draft review → human final review → designated final-readiness checker. Keep this file in its current draft location through review and revisions.
**Do NOT dispatch implementation** while this task remains a draft. Promotion and implementation dispatch are separate authorizations.

## 📝 HUMAN DRAFT REVIEW CHECKLIST (before authorizing the final readiness check)

**Applies only while `status: draft`.** This records the human's substantive review; it does not direct a move.

- [ ] Acceptance criteria are clear and measurable.
- [ ] Scope is bounded and does not overlap active work.
- [ ] Dependencies are verified against current project status.
- [ ] No contradictions remain.
- [ ] Architecture alignment has been checked through the required review stages.
- [ ] An independent reviewer has issued GO.

**Once satisfied:** Send the revised task to the designated final checker with the canonical final-pass prompt. The checker performs readiness verification and authorized promotion on PASS.

## 🔴 CRITICAL: Task Readiness Checklist

**Completed by the designated final checker with repository access after the human's final-pass handoff.** The checker verifies each item against direct evidence, corrects safe in-scope defects, and leaves the task in drafts if a genuine blocker remains.

- [ ] Canonical Agent Dispatch Interface is complete and accurate.
- [ ] Step 0 and lifecycle instructions are clear and actionable.
- [ ] No unresolved task-specific placeholders remain.
- [ ] Concrete paths and implementation claims are verified; historical observations are labelled.
- [ ] Architecture constraints link to the project wiki.
- [ ] Acceptance criteria are measurable and proportionate.
- [ ] Dependencies and blocked/blocks relationships are accurate.
- [ ] Required focused verification is documented and feasible.

**Do not promote or dispatch until the final checker completes this checklist with evidence.**

---

# TASK: Return an aggregate result from EngineV2 task execution

**Status:** DRAFT
**Priority:** HIGH
**Type:** bug-fix
**Created:** 2026-12-24
**Last Updated:** 2026-12-31

## Agent Assignment (Human-filled, not seen by agents)

**Assigned To:** Not assigned; draft review only.
**Why This Agent:** Human selects the implementation agent after approval and dispatch.
**Local attempts before cloud:** N/A.
**Supervision Level:** Watched carefully on first implementation dispatch.

## Prerequisites — READ FIRST (Sequential Order)

1. Read `<agent-tasks>/README.md` and `<agent-tasks>/rules/GUARDRAILS.md`.
2. Read `<agent-tasks>/rules/WIKI.md`, `<agent-tasks>/rules/TASK_REVIEW.md`, and the applicable GalaxyGame project guidance.
3. Read the documented workstream sequence in `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md`.
4. Read the GalaxyGame wiki pages linked below.
5. Read this task in full before implementation.

## Context

EngineV2 executes task definitions for AI Manager missions. Its aggregate helper must return a truthful overall result to callers rather than allowing a failed task to be mistaken for successful completion. This task is limited to the aggregate execution result and a thin pre-execution structural gate; it does not define mission loading or Manager lifecycle behavior.

**Relevant Architecture Docs** — read before starting:
- [Mission Profiles, Tasks, and Execution](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/ui/07_mission_profiles_tasks_and_execution.md) — mission/task authoring and execution design.
- [AI Manager service](https://github.com/trmccormick/galaxyGame/blob/main/docs/wiki/services/ai_manager.md) — AI Manager responsibilities and service boundaries.
- `<agent-tasks>/rules/WIKI.md` — documentation authority and placement.

If the task conflicts with the wiki or an owner-approved contract, stop and report the discrepancy. Do not infer a new design from a Rake script or local data example.

## Critical Information for This Task

### Architecture gotchas

- Do not adapt inline phase metadata into executable task definitions.
- Do not add deep requirement graphs, dependency solving, capability satisfaction, or full plan validation.
- Do not add retry timing, mission pause/resume, or Manager lifecycle behavior to the aggregate helper.
- Do not treat a `steps` array as an execution sequence unless the current implementation contract proves that it is one.
- Unknown-effect handling is a prerequisite: unsupported effects must be reported as failures, not silently treated as success.

### Multi-domain / multi-tenant routing

N/A — this is an internal EngineV2 service task.

## Optional: Status Synthesis / Evidence Report

N/A for this bounded implementation task unless a genuine implementation ambiguity or stop condition requires a concise evidence record. If one is required, save it under `projects/galaxyGame/summaries/` and follow the canonical naming convention.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING

This task does not authorize commit or push. Implementation and focused verification must be presented for independent review. Any commit or push requires separate explicit human authorization, consistent with the project guardrails.

## Problem Statement

The current reported implementation of private `execute_tasks` iterates over `@task_plan` and prints task results but does not return a reliable aggregate success/failure result. A caller may therefore receive `nil` even when a task has failed. These are reported drafting observations, not claims of current verified repository state; the implementation agent must verify the actual code at the authorized starting point.

**Current behavior (reported, not re-verified):** `execute_tasks` does not provide a reliable aggregate result to its caller.
**Expected behavior:** a caller can distinguish complete success from failure, and a failure outcome preserves the failed task identity and available failure reason.

## Files Involved

### Primary Files — edit only these

| File | Purpose | Key Method/Section |
|---|---|---|
| `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` | EngineV2 task execution and aggregate result | `execute_tasks`, `execute_task` |
| `galaxy_game/spec/services/ai_manager/task_execution_engine_v2_spec.rb` | Focused regression coverage | EngineV2 task execution examples |

### Reference Files — read but do not edit

| File | Why You Need It |
|---|---|
| GalaxyGame wiki pages linked under Context | Authoritative mission/task and AI Manager design |
| Existing EngineV2 implementation and focused spec | Verify the actual execution and failure contracts at the authorized starting SHA |

### Migration

- [x] No migration needed.
- [ ] Migration needed: N/A.

## Implementation Steps

> Read the task and complete dispatch Step 0 before implementation. No additional synthesis approval gate is implied.

### Step 1 — Verify the existing execution contract

Inspect the current `execute_tasks` and `execute_task` implementations and focused specs at the authorized starting SHA. Establish:
- The accepted executable task-definition shapes and the structure that `execute_task` actually reads.
- The existing `execute_task` success/failure signal and where its failure reason is exposed.
- Whether a task identifier/name already exists and how the failed task can be identified.
- Whether the engine represents unprepared and empty plans as distinct states.

Do not infer these details from an old drafting branch or sample JSON. Do not assume a `steps` array is an execution sequence merely because a separate parameterization method reads it.

If the existing return/failure convention is clear, preserve and use it. If `execute_task` can return nil or another ambiguous value without a documented meaning, do not guess whether it means success or failure: stop and report the exact ambiguity and the smallest contract decision needed. If unprepared and empty plans have the same representation, do not manufacture a sentinel or artificial distinction; reject the represented empty/unprepared state with a specific non-empty failure reason.

### Step 2 — Apply a thin structural executability gate

Run the complete structural gate before any task logging or execution. In particular, do not evaluate metadata-dependent logging such as `task["metadata"]["name"]` until the gate has established that every entry is executable and that the metadata access is safe.

Use the existing `execute_task` implementation as the only source for the minimum executable structure. The current Git-aware review reports two execution paths that must be verified at the authorized starting SHA:
- a task-definition Hash with a non-empty `effects` Array; or
- a task-definition Hash with a non-empty `tasks` Array whose nested task definitions each have the non-empty `effects` Array structure consumed by `execute_task`.

Do not require or treat a `steps` Array as an execution sequence. Do not prescribe additional action-specific keys or effect semantics in this task. If the current implementation at the authorized starting SHA differs from the paths above, stop and report the exact code evidence rather than adapting or inventing a schema.

Before executing anything:
- Reject the represented unprepared/empty state with a failure outcome and a specific, non-empty reason.
- Reject phase-metadata-only plans and any entry that does not match one of the verified executable paths.
- Reject empty or missing effects; an empty-effects task can currently succeed as a no-op and must not count as executable work.
- Preflight every entry. If a plan mixes executable and malformed/non-executable entries, reject the entire plan before any task is run. Never skip invalid entries and execute a partial plan.
- Ensure every structural-gate failure occurs before metadata-dependent logging and before any call to `execute_task`.

This is a thin structural gate, not a new schema or full plan validator. Validate only the Hash/Array structure and non-empty effects required for real execution. Do not validate effect semantics, supported action catalogs, requirement graphs, dependencies, capabilities, or other deep behavior.

### Step 3 — Return a truthful aggregate outcome

For a structurally executable plan:
- Execute tasks in declared order and stop immediately after the first failed task; later tasks must not run during that attempt.
- Return an outcome that unambiguously distinguishes complete success from failure. The outcome must identify the failed task using the existing plan Hash key (or an existing task identifier when the implementation demonstrably provides one).
- Preserve the failure information actually available to the aggregate helper. The current Git-aware review found that `execute_task` returns only `true`/`false` and prints the underlying effect failure reason rather than returning it. Do not scrape console output or invent a new `execute_task` API in this task. When it returns `false` without a returned detail, the aggregate failure reason must truthfully state that task execution returned false and that the underlying effect reason is not exposed by the current return contract. Preserve an exception's class/message when an exception is caught and converted to an aggregate failure.
- Do not prescribe a concrete Ruby return shape if the codebase already has an established compatible result convention. If no such convention exists, the implementation agent must stop before coding and report the smallest explicit owner decision needed to approve a return representation carrying success/failure, failed-task identity, and reason. Do not silently invent a Hash, Struct, or public interface.
- Do not treat `nil` or another ambiguous `execute_task` return as success. Follow an established documented convention if one exists; otherwise stop and request the owner decision.
- Exceptions must never be reported as success. If the aggregate helper handles an exception, it must return a failure outcome with the available exception reason and must not continue to later tasks. If existing caller/error-handling contracts require propagation instead, stop and report that compatibility decision before implementation.

The aggregate helper does not pause the mission or schedule retries. The AI Manager owns reporting, pause, and retry of the same failed task.

### Step 4 — Add focused tests

Use isolated examples that seed `@task_plan` directly with executable task hashes, stub `execute_task`, and invoke the private method using `engine.send(:execute_tasks)`. Do not involve mission-plan loading or phase resolution.

Tests must establish:
1. Empty/unprepared represented state returns failure with a specific non-empty reason.
2. A plan containing only non-executable phase metadata returns failure before metadata-dependent logging.
3. A mixed plan containing a valid executable entry and a malformed/non-executable entry is rejected before any execution; assert `execute_task` is never called.
4. Every structural-gate failure asserts `execute_task` is never called.
5. All-success execution returns success and calls tasks in declared order.
6. First task failure stops execution; later tasks are not called; failed-task identity and the failure information actually available from the current `execute_task` contract are preserved. If the underlying effect reason is not returned, assert the truthful generic reason rather than expecting console-output scraping.
7. An exception after an earlier task has succeeded returns failure, preserves its available exception reason, and proves that no later task runs.

Do not add tests for loader behavior, Manager lifecycle, retry scheduling, or unsupported deep validation.

### Step 5 — Run focused verification

Run only the focused EngineV2 spec using the project-documented `web` container command below. Do not run the full suite or demonstrator/mission Rake tasks. If the documented container or command is unavailable, stop and report the exact limitation.

## Acceptance Criteria

- [ ] Empty/unprepared represented plan state returns failure with a specific, non-empty reason; no artificial distinction is introduced when the engine represents both identically.
- [ ] A plan containing only non-executable entries, including phase metadata alone, returns failure before any task runs.
- [ ] A mixed plan with any malformed/non-executable entry is rejected before execution; invalid entries are not skipped.
- [ ] Every structural-gate failure is proven to make zero calls to `execute_task`.
- [ ] A valid executable plan whose tasks all succeed returns an unambiguous success outcome and preserves declared execution order.
- [ ] The first task failure stops the attempt; later tasks do not run; the failed task is identified by an existing plan key/identifier and the reason truthfully reflects the information returned by `execute_task`.
- [ ] When `execute_task` returns only `false`, the aggregate reason does not claim to preserve an underlying effect reason that the method does not return; it identifies the false result and states that the underlying reason is unavailable through the current return contract.
- [ ] Exceptions are never reported as success; the available exception class/message is preserved when handled, and later tasks do not run.
- [ ] An existing compatible aggregate return convention is reused. If none exists, implementation stops for explicit owner approval of the minimal return representation before changing the caller-facing contract.
- [ ] The structural gate checks the verified Hash/Array execution paths and rejects empty/missing effects before logging or execution; it does not implement deep validation.
- [ ] Focused tests cover all cases above and pass.

## Stop Conditions

- The existing `execute_task` contract cannot be inspected sufficiently to identify the executable task-definition structure it reads.
- No established compatible aggregate return convention exists and the owner has not approved the minimal success/failure representation required to carry task identity and reason.
- The aggregate helper cannot truthfully describe a boolean `false` result without scraping console output or inventing an underlying effect reason. The current generic failure reason is acceptable; exposing the underlying effect reason is optional future work and is not required by this task.
- The success/failure signal or exception-handling behavior is ambiguous and cannot be resolved from existing code/tests without an owner decision.
- The existing plan representation cannot distinguish unprepared from empty; do not invent a distinction. Reject the represented empty/unprepared state and report only if the required failure behavior cannot be implemented safely.
- No stable executable task-definition form can be established at the authorized starting SHA.
- The required isolated tests cannot exercise the aggregate helper without changing the separate phase/loader contract.
- The inspected code or prerequisite interface differs materially from the expected contract.
- The task cannot be completed within the two listed primary files without unrelated changes.
- The required focused test cannot run using the documented environment.
- Do not broaden scope to fix newly discovered issues; report them separately.

## Required Verification

Run from the GalaxyGame repository root, using the project's documented `web` container:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/ai_manager/task_execution_engine_v2_spec.rb'
```

Do not start a second RSpec process if one is already running. Do not run the full RSpec suite or any demonstrator/mission Rake task. If the documented container or command is unavailable, stop and report the exact limitation rather than substituting an unverified command.

## Commit Instructions

Do not commit or push as part of this task without separate explicit human authorization. Before any authorized commit or push, confirm the required reviewer GO and the specific human authorization for that operation. Commit and push are separate authorizations. Do not commit or push the task file as part of implementation closeout unless explicitly directed.

## Documentation

- [x] No documentation change is defined for this narrow implementation task.
- [ ] Update a wiki or engineering-history document only if implementation evidence establishes that the authoritative design or durable project knowledge changed; stop and report if that would exceed this task's scope.

## Dependencies

**Blocked by:** Unknown-effect handling must report unsupported effects as failures; verify that prerequisite is integrated at the authorized starting point.
**Blocks:** Public `settle` integration and any caller that requires a truthful mission result.
**Related tasks:** Plan-executability checker is a later, separate task; do not implement it here.

## Git Branch Setup (required for every implementation task)

- **Task branch:** `fix/engine-v2-aggregate-task-results`
- **Starting/base branch:** `develop`
- **Starting commit SHA:** `[MUST BE RECORDED BY THE FINAL-READINESS CHECKER FROM THE VERIFIED CURRENT develop TIP BEFORE PROMOTION]`
- **Integration target:** `develop`

The starting SHA is intentionally deferred to the final-readiness checker. At dispatch, verify that `develop` is the intended integration base and that the required EngineV2 prerequisite is present. Create the task branch from the exact recorded SHA and verify it before editing. Never implement directly on `develop` or `main`. If the SHA is stale, the branch is missing, or the prerequisite is not integrated, stop and request a refreshed readiness check. Integration into `develop` requires independent review and explicit human approval. Promotion of `develop` to `main` is a separate release decision.

## Workstream / Phase Context

**Phase folder:** `03-hlt-prototype-launch`
**Phase README:** `projects/galaxyGame/tasks/backlog/drafts/03-hlt-prototype-launch/README.md`
**Phase integration branch:** `develop`
**Position in phase sequence:** Focused aggregate-result task; follows unknown-effect failure handling and precedes the separate plan-executability checker. Dispatch one implementation task at a time.

## Development and Review Path

**Local verification:** Focused EngineV2 spec only.
**Development/review environment:** GalaxyGame application checkout; implementation branch created from the verified `develop` SHA.
**Review confirmation:** Independent code review against the diff and focused test evidence.
**PR target:** `develop`.

## Progress / Resume

- **Done so far:** Draft specification was revised after Perplexity REVISE, independently reviewed by Gemini (GO), revised after Grok's first Git-aware review (REVISE), and then re-reviewed by Grok (Git-aware targeted re-review) on 2026-12-31. The targeted re-review returned **GO** against task revision commit `2ccc99ddfb9712e8057a1d201da52aed27b75bf5`.
- **Grok targeted re-review evidence:** Grok confirmed the structural gate, effects-based executable forms, mixed-plan preflight, no-call assertions, ordered success, exception-after-success coverage, and honest handling of the boolean-only `execute_task` failure reason. It found no material draft defects. It confirmed the generic reason for a `false` result is acceptable; exposing the underlying effect reason is optional future work.
- **Owner-decision gates:** If no existing compatible aggregate return convention is found at the authorized implementation SHA, the implementer must stop before coding and obtain approval for the minimal representation. Exception conversion versus propagation must likewise follow existing caller contracts or be reported for a decision. These are intentional implementation stop gates, not blockers to draft readiness.
- **Revision status:** Grok's targeted re-review found no required corrections. The stop condition now explicitly records that a truthful generic reason for boolean `false` is acceptable and that exposing the underlying effect reason is not required.
- **Next step:** Human final draft review. If approved, hand off to the designated final-readiness checker using the canonical final-pass prompt. Keep this file in drafts until that gate is completed; Grok GO is not implementation authorization or promotion approval.
- **Last verified fact:** Grok's targeted report records GalaxyGame `develop` at `a1e08b5ffc19f270f052de455bfda414f32fd306` and confirms prerequisite commit lineage `8239e5ae`. The report identifies the task revision inspected as `2ccc99ddfb9712e8057a1d201da52aed27b75bf5`. No tests were run as part of this planning revision.
- **Local-only commits:** N/A — no local repository work performed.
- **Owning session / window label:** Planning/review session.

## Completion Report

*Filled in by the implementing agent after completion.*

**Completed by:** N/A — not implemented.
**Completion date:** N/A.
**Final test result:** N/A — no tests run.

### What was changed
- N/A — implementation has not started.

### Issues discovered
- Record implementation discoveries here; none asserted by this draft revision.

### Follow-up tasks needed
- Separate plan-executability checker remains downstream.

### Lessons learned
- Complete after implementation and verification.

## Handoff Summary

HANDOFF SUMMARY: Perplexity REVISE addressed; Gemini GO; Grok Git-aware review REVISE addressed; Grok targeted Git-aware re-review GO | No material draft defects remain; aggregate return representation and exception propagation remain implementation-time owner-decision gates only if existing conventions do not resolve them | Next: human final draft review, then designated final-readiness check; remain in drafts
