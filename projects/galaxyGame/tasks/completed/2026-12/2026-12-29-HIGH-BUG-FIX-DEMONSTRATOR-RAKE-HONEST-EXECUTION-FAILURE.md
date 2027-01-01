---
status: completed
resume: false
creator: "Claude (web coordinator)"
priority: HIGH
type: bug-fix
system_domain: AI_MANAGER
mvp_alignment: OTHER
local_worker_safe: true
---

## 🔴 Agent Dispatch Interface (Required — copy this EXACTLY to send to agent)

**This section is MANDATORY and NON-NEGOTIABLE. Do not edit, abbreviate, paraphrase, or summarize.**
Agents receive this exact text as the startup contract. Every word matters.

**Path convention:** `<agent-tasks>` is the literal shorthand for `~/Documents/git/agent-tasks` on all three MacBooks. Do not substitute a username-specific absolute path or replace the tilde with `/Users/...`. Verify the checkout exists before dispatch; if absent, stop and report the exact expected path. Fill `[project_name]`, `[project]`, `[BACKLOG_FOLDER]` and `[FILENAME]` when drafting the task. Use `current` as the default `[BACKLOG_FOLDER]`; use the exact existing workstream/phase folder only when its README defines the sequence. Preserve any documented project-specific layout. At dispatch, make only those bracketed task/project substitutions. Change nothing else.

```
You are **Implementation Agent**.

Project: GalaxyGame
Task: <agent-tasks>/projects/galaxyGame/tasks/backlog/current/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md

STEP 0 — VERIFY, STAGE IF NEEDED, THEN MOVE WITH GIT MV:
  Run from the agent-tasks repository root.

  1. Inspect the source Git state:
       git status --short -- projects/galaxyGame/tasks/backlog/current/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md
       git ls-files --error-unmatch projects/galaxyGame/tasks/backlog/current/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md
     If the source is not tracked, stage the source first:
       git add projects/galaxyGame/tasks/backlog/current/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md
     Preserve all pre-existing changes; do not discard or overwrite them.

  2. Move the task:
       git mv projects/galaxyGame/tasks/backlog/current/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md \
              projects/galaxyGame/tasks/active/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md

  3. Verify the move:
       git status --short
       git ls-files --error-unmatch projects/galaxyGame/tasks/active/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md
       test ! -e projects/galaxyGame/tasks/backlog/current/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md && test -f projects/galaxyGame/tasks/active/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md
     Confirm the source is absent, destination exists, and Git tracks the destination.

  4. Open the active task file and change YAML status from backlog to active. Verify the updated status.

  5. Record Git-state inspection, any staging command, git mv, verification outputs, and YAML status change in the task handoff or evidence record. If this task requires a synthesis report, record the Step 0 evidence there before proceeding.

If the task YAML has `resume: true`, read the Progress / Resume block first, continue from "Next step", and set `resume: false` when moving the file to `active/`. Do not restart the task.

LIFECYCLE: backlog → active → completed
  - Tracked file: git mv.
  - New/untracked file: git add the source first, then git mv the source to the destination.
  - Never use plain mv or cp for task lifecycle moves.
  - Never leave stale copies in the source folder.
  - Verify with: find <agent-tasks>/projects/galaxyGame/tasks -name "2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md"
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



## Completion Status Note — 2026-12-31

**Status:** `completed`; the honest-exit implementation, focused spec, and change note are integrated into GalaxyGame `develop`.

- The `missions_v2_demonstrator.rake` and `missions_v2_demonstrator_rake_spec.rb` contents on `develop` match the feature branch at `a6be2f674b70e67a2006c0711004a5272183dc4e`. The `docs/changes/2026-12-29-demonstrator-execution-failure-reporting.md` content is also present on `develop`, with the four-case count and corrected command/links.
- Focused spec: **4 examples, 0 failures** (owner-reported). Full suite on `develop`: **5,099 examples, 0 failures, 56 pending** (owner-reported in the December 31 web-session handoff; run before the docs-only `55676d53` commit).
- The earlier **5,076 examples, 4 failures, 56 pending** result at `b383b4ad` is historical and predates the separate four-failure repair (`61abb207`, merged as `fb1ce327`); the later full-suite result supersedes it.
- The fourth spec example—an exception after one successful task—is explicitly required by Step 2. It verifies honest failure reporting after partial execution; it does not count individual task failures. Step 4 requires the focused spec; the later full-suite run is additional integration evidence.
- The change-note correction is present on `develop`. No PR, rebase, cherry-pick, or further dispatch is required for this fix. The feature branch may remain as historical evidence; branch deletion was not authorized.
- The two pre-existing untracked integration-test scripts were not included in this change and remain separate.

The earlier backlog/promotion and pre-dispatch notes below are historical workflow records and are superseded by this completion status.
## 🔴 CRITICAL: Task Readiness Checklist (final repository verification before promotion; reconfirm before implementation dispatch)

**Completed by the designated Git-aware final checker before promotion. Grok returned GO after static repository verification; the human reviewed the result and authorized promotion.**

- [x] Agent Dispatch Interface section above is complete and accurate (no placeholders)
- [x] All Step 0-N instructions are clear and actionable (not vague)
- [x] A synthesis/evidence report template is provided only if this task's risk or workflow requires one; otherwise mark N/A
- [x] No unresolved placeholders remain in any included task-specific steps
- [x] All concrete paths claimed as existing files/directories are verified; investigation leads are labeled as unverified
- [x] Relevant architecture constraints are linked to the project wiki and any task-specific gotchas are concise
- [x] Acceptance criteria are measurable and proportionate to the task
- [x] Dependencies and Blocked/Blocks relationships are stated only where they are real; otherwise mark none

**Verification record:** Grok's static verification confirmed the task paths, Rake loop, EngineV2 method boundary, relevant Paths constants, spec-isolation design, `develop` base, `docs/changes/` creation plan, and wiki documentation standards. Runtime/RSpec behavior remains intentionally unverified because this was a static review. The task is promoted to `tasks/backlog/current/`; implementation dispatch remains a separate human action.

**Task is ready for implementation dispatch, but has not been dispatched.**

---


# TASK: Make the demonstrator Rake report execution failure honestly
**Status**: BACKLOG
**Priority**: HIGH
**Type**: bug-fix
**Created**: 2026-12-29
**Last Updated**: 2026-12-29

## Agent Assignment

**Assigned To**: Human-selected
**Why This Agent**: Select an implementation agent with access to the GalaxyGame application repository and its Docker-backed test environment; this task requires focused RSpec execution and careful persistence isolation.
**Local attempts before cloud**: N/A — no implementation attempt has been made; this file is still a draft.
**Supervision Level**: watched carefully

## Prerequisites — READ FIRST (Sequential Order)

1. `<agent-tasks>/README.md` and `rules/GUARDRAILS.md`
2. `<agent-tasks>/rules/WIKI.md`, `rules/TASK_REVIEW.md`, and the GalaxyGame wiki page `docs/wiki/services/ai_manager.md`
3. `<agent-tasks>/projects/galaxyGame/README.md`, `SESSION_GUIDANCE.md`, `DOCKER_COMMAND_GUIDE.md`
4. This task file, in full

## Context

`missions_v2:demonstrator` sets up a settlement and then runs mission tasks through `AIManager::TaskExecutionEngineV2`. Its result must not read as success when no mission work ran. This task fixes failure reporting only. It does not make the mission executable.

**Relevant Architecture Docs**

- `<agent-tasks>/projects/galaxyGame/wiki/services/ai_manager.md` (as referenced by the project task prerequisites): AI Manager and EngineV2 responsibilities. Confirm the current canonical wiki path during implementation; do not infer that this task changes the architecture.

## Critical Information for This Task

- `execute_next_task` is defined in the old `AIManager::TaskExecutionEngine`, not in `TaskExecutionEngineV2`. Do not add it, alias it, call the old engine, or build another execution path.
- After this change the real Rake is expected to fail at the execution step. That is the intended result.
- Do not run `missions_v2:demonstrator`. It writes persisted game data.
- `spec_helper.rb` sets `verify_partial_doubles = true`, so the V2 engine cannot be partially stubbed with a method it lacks. Have `TaskExecutionEngineV2.new` return a plain double instead.
- Mission data is gitignored. The spec must use its own temporary manifest and profile, never local `data/`. Grok's static repository review verified the exact constants used by the Rake: `GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH` and `GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH`. In Step 1, reconfirm them on the implementation checkout and stub those exact constants with `stub_const` inside the example so they point only to temporary fixtures. Do not guess constant names or use local `data/`.

## Problem Statement

Repository source behavior was statically verified by Grok against GalaxyGame `develop` at `c893ef0f` on 2026-12-29. No Rake or RSpec command was run:

**Current behavior**: the execution loop calls `engine.send(:execute_next_task)` inside `rescue => e`. The rescue prints "Task execution note", says it is continuing, and the task goes on to print the status report and "Demonstrator Mission Complete!". A run that executes zero tasks exits 0.

**Expected behavior**:
- An exception during task execution: print the error class, message and backtrace to stderr, then exit with exact status 1. Do not print a task-count summary on the exception path.
- Zero tasks executed: print `No tasks executed.` to stderr, then exit with exact status 1.
- Neither failure path prints "Demonstrator Mission Complete!".
- One or more tasks and no exception: print the existing success banner and task-count summary to stdout, then exit 0.

**Constructor concern (static review; runtime unverified)**: the Rake calls `TaskExecutionEngineV2.new(mission_id)` with one String argument. Grok verified that the V2 constructor treats a String first argument as a body identifier and a String second argument as a path under `GalaxyGame::Paths::MISSIONS_PATH`. This call shape is a real mismatch and may fail before reaching the loop. Do not change it in this task; report the observed runtime behavior if independently reproduced.

## Files Involved

| File | Access | Purpose |
|---|---|---|
| `galaxy_game/lib/tasks/missions_v2_demonstrator.rake` | edit | Step 10 execution loop and its rescue only |
| `galaxy_game/spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb` | create | Focused coverage of the three outcomes |
| `docs/changes/YYYY-MM-DD-demonstrator-execution-failure-reporting.md` | create | Engineering-history summary; replace the date with the actual completion date, not the task creation date |
| `docs/changes/README.md` | create if absent; otherwise append | Create or append the engineering-history index entry |
| `galaxy_game/app/services/ai_manager/task_execution_engine_v2.rb` | read only | Confirm the method is absent |

Out of scope: EngineV2, the old engine, mission data, other rescue blocks in the Rake, the finite bootstrap, AI Manager integration, and counting individual task failures when a loop ends early after at least one task.

- [x] No migration needed

## Implementation Steps

### Step 0 — Task lifecycle
Follow Step 0 of the dispatch interface above.

### Step 1 — Confirm the starting code and isolate the setup surface

Confirm the loop and rescue are as described and that V2 still lacks `execute_next_task`. Reconfirm the exact fully qualified `GalaxyGame::Paths` constants used to resolve the manifest and profile: `GalaxyGame::Paths::MISSIONS_V2_MANIFESTS_PATH` and `GalaxyGame::Paths::MISSIONS_V2_PROFILES_PATH` (both verified by Grok in the Rake source on `develop` at `c893ef0f`). Identify every setup collaborator that can create or modify persisted records and every Active Record model those collaborators can write. Record the constant names, collaborator/model inventory, and how each write path will be isolated in the evidence report.

Check CI configuration and project documentation for references to `missions_v2:demonstrator`. Record whether they expect the task to fail until a V2 execution API exists, and cite the exact files/lines or commands used in the evidence report. This is an informational compatibility check only and does not authorize changing CI/docs. The implementer owns this check and its evidence. If the code differs, any constant/model/write path cannot be identified, or safe isolation cannot be designed, stop.

### Step 2 — Write the spec and capture the pre-fix baseline

Create the focused spec before changing the Rake implementation. Load the Rake task once for the spec process, re-enable the task between examples, and cover:

1. The engine double raises on its first call: capture `SystemExit` with exact exit status 1; captured stderr includes the exception class, message, and at least one backtrace line identifying the originating failure. Also cover an exception after one successful iteration and require exact exit status 1 there too.
2. The double returns false on the first call: capture `SystemExit` with exact exit status 1; assert the exact `No tasks executed.` diagnostic is on stderr. Do not print a task-count summary on this path.
3. The double returns true twice, then false: no `SystemExit`; assert the existing success banner and the `2 tasks executed` summary on stdout. This is a simulated loop/counting contract only; it does not verify an EngineV2 execution API or prove that a task's internal operation succeeded.

Before each task invocation, isolate every setup collaborator that can create or modify persisted records by stubbing/doubling it; do not permit real settlement creation. Stub the exact manifest/profile `GalaxyGame::Paths` constants identified in Step 1 with temporary fixture paths using example-scoped `stub_const`. Do not guess constant names or use local `data/`.

Also place each task invocation inside an explicit `ActiveRecord::Base.transaction(requires_new: true)` rollback boundary. Because failure examples are expected to raise `SystemExit`, rescue that `SystemExit` *inside* the transaction block, retain the exception for the assertion, and raise `ActiveRecord::Rollback` so Rails rolls back the savepoint; do not rescue `SystemExit` outside the transaction and assume rollback occurred. In `ensure`, re-enable the Rake task. Capture per-model row counts for every setup-affected model immediately before invocation and assert the same counts immediately after rollback, including for both `SystemExit` cases.

The Active Record rollback protects only writes made through the same connection and does not roll back filesystem, Redis, job-queue, other-connection, or other-thread side effects (nor necessarily database sequence values). The collaborator doubles are the primary protection against those effects; do not rely on the transaction/count assertions to cover them. If any setup write path or model cannot be identified, isolated, or covered by the rollback/count assertions, stop rather than invoke the task.

From the GalaxyGame repository root, with no other RSpec process running, run the focused spec against the **unchanged** Rake implementation:

```bash
docker exec web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb'
```

The pre-fix baseline must demonstrate that the new failure expectations fail against the unchanged implementation. Record the exact command, each case's observed pre-fix result, process/`SystemExit` status, and separately captured stdout and stderr in the agent-tasks evidence report. Create the report on the actual first-run date at:

`<agent-tasks>/projects/galaxyGame/summaries/YYYY-MM-DD-TEST-RAKE-DEMONSTRATOR-EXECUTION-FAILURE-EVIDENCE.md`

Use the date the report is first created, and include a section titled `Pre-fix baseline`. Also record the Step 1 constants, collaborator/model inventory, and CI/docs compatibility check in that report. The Completion Report must cite this exact report path and section. Do not rely on an unreferenced terminal transcript.

Do not run `missions_v2:demonstrator`; only run the focused spec. Do not proceed to Step 3 until the pre-fix baseline is saved.

### Step 3 — Change the loop

After the pre-fix baseline is saved, make the smallest edit to the Step 10 execution loop that gives the expected behavior above. Do not change any other rescue block, execution path, engine method, mission data, or unrelated behavior.

### Step 4 — Verify and document

Run the same focused spec command from Step 2 against the changed implementation. Expected: 0 failures. Confirm setup isolation prevents persisted writes even on `SystemExit`; capture stdout and stderr separately and assert failure diagnostics are on stderr with exact exit status 1. For each `SystemExit` example, assert that post-rollback row counts for every setup-affected model equal the pre-invocation counts. Confirm the success path still prints the existing success banner and task-count summary to stdout and exits 0.

Then create the dated `docs/changes/` summary, using the actual completion date in its filename (not the task's creation date). Create `docs/changes/README.md` if absent, or append the summary entry if it exists; do not overwrite existing index content.

**Documentation placement:** Engineering-history records belong in `docs/changes/` and are distinct from durable wiki information in `docs/wiki/`. The dated change summary must be indexed in `docs/changes/README.md`; it does not need an entry in `docs/wiki/README.md`. Do not add a wiki link for a change-history record. No full suite.

## 🔴 REVIEW GATE — STOP BEFORE COMMITTING (MANDATORY)

**You MAY NOT commit, push, or mark any task step as "complete" until BOTH of the following conditions are met:**

1. **Reviewer has issued a GO disposition** — a reviewer has assessed your work and disposed it as one of: `GO`, `REVISE`, or `STOP`. See REVIEW_AGENT_GUIDE.md for reviewer authority definitions.
2. **Human authorization** — Requires an explicit human message that authorizes commit (for example, 'commit it') and an explicit human message that authorizes push (for example, 'push it'). Authorization to commit does not imply authorization to push, and authorization to push does not imply authorization to commit.

Confirming a command in an agent's own approval prompt counts as authorization only after a reviewer GO is on record and the human explicitly authorizes that particular operation; before a GO, a click does not authorize commit or push.

### What This Means In Practice

| You CAN do | You CANNOT do |
|---|---|
| Implement changes per task instructions | Commit/push/mark-complete without both conditions above |
| Run tests and verify your changes locally | Assume reviewer GO is sufficient to proceed to commit |
| Create synthesis and evidence artifacts | Proceed to the next task step if review disposition is REVISE or STOP |
| Report results and request review | Override a reviewer's REVISE or STOP disposition |

### Review-Gate Workflow

1. **Complete all implementation and verification steps** listed below this section
2. **Create evidence artifacts** (test output, synthesis reports)
3. **STOP** — save all evidence in the synthesis/evidence report. In chat, provide only the report path and a concise update stating: *"Implementation and verification are complete. Requesting reviewer assessment."* Do not paste the report or raw command output into chat.
4. **Wait for reviewer disposition** (GO / REVISE / STOP)
5. If **REVISE**: address the listed issues, re-test, return to step 3
6. If **STOP**: do not proceed; await human guidance
7. If **GO**: wait for an explicit human message that authorizes commit. Push needs a separate, later human message that authorizes push.
8. Once **both** conditions are satisfied: proceed to Commit Instructions below

> **This checkpoint is NOT optional.** It applies to all implementation tasks regardless of size or perceived risk. The reviewer does not commit directly; only the human authorizes commits.

---

## Acceptance Criteria

- [ ] An exception during task execution exits with status 1 and its class, message and backtrace are printed to stderr, both before any task runs and after one successful iteration.
- [ ] Zero executed tasks exits with exact status 1 and prints exactly `No tasks executed.` to stderr; it prints no task-count summary.
- [ ] Neither failure path prints "Demonstrator Mission Complete!" or a task-count summary; the exception path prints its class/message/backtrace to stderr and exits 1.
- [ ] A run with a non-zero task count and no exception still exits 0 (shown with a test double) and prints the existing success banner and task-count summary to stdout.
- [ ] The focused spec passes, and cases 1 and 2 were seen failing against the unchanged Rake implementation before the code edit; the exact command, separate stdout/stderr, observed status, constants/collaborator/model inventory, and CI/docs compatibility check are preserved in `<agent-tasks>/projects/galaxyGame/summaries/YYYY-MM-DD-TEST-RAKE-DEMONSTRATOR-EXECUTION-FAILURE-EVIDENCE.md`, section `Pre-fix baseline` (date the report was first created).
- [ ] The exact fully qualified `GalaxyGame::Paths` constants used for manifest/profile lookup are identified in Step 1 and stubbed with example-scoped `stub_const` values pointing to temporary fixtures.
- [ ] Every persistence-capable setup collaborator is doubled; each task invocation also uses `ActiveRecord::Base.transaction(requires_new: true)`, rescues `SystemExit` inside the transaction and raises `ActiveRecord::Rollback`; post-rollback row counts for every setup-affected model equal their pre-invocation counts, including both `SystemExit` cases.
- [ ] Exception coverage verifies stderr class, message, backtrace, and exact exit status 1; both failure cases verify the success banner is absent.
- [ ] No execution path, engine method, or mission data was added or changed.
- [ ] The successful-count test is explicitly documented as a test-double simulation, not evidence of a working EngineV2 execution contract.
- [ ] The implementer records whether CI or project documentation references the demonstrator Rake task and whether its expected failure state is documented, with evidence in the agent-tasks report; no CI/docs changes are made in this task.
- [ ] Only the listed files changed in the GalaxyGame application repository; `docs/changes/README.md` is an explicitly listed conditional file and may be created if absent or appended if present, without overwriting existing content. The separate required evidence report belongs in the agent-tasks workspace, not the GalaxyGame application-repository change set.
- [ ] The completion report does not claim the mission is executable.
- [ ] The dated engineering-history summary uses the actual completion date and is indexed in `docs/changes/README.md`. It is not required to be indexed in `docs/wiki/README.md`.

## Stop Conditions — escalate to the owner immediately if

- Settlement/setup collaborators cannot be isolated and no reliable rollback boundary can be demonstrated; do not run the Rake task or allow persisted test data to escape.
- The documentation layout or owner direction materially differs from the stated separation between `docs/changes/` engineering history and `docs/wiki/` durable knowledge; stop and report the discrepancy.

- The loop, rescue or V2 method list differs from the description.
- The spec cannot reach the loop without changing application code, other parts of the Rake, or local `data/`.
- The fix needs any file not listed.
- The same failure persists after two attempts.

## Commit Instructions

> ⚠️ **PRE-COMMIT CHECK**: Before running ANY of the commands below, confirm:
> - [ ] Reviewer has issued GO disposition (not just pending).
> - [ ] Human has explicitly authorized the command I am about to run (commit or push) in a message that names it.
> - [ ] Both conditions are documented in the completion report.
>
> If either condition is unmet, DO NOT proceed. Wait for the missing authorization.

Run the application-repository commands from the GalaxyGame repository root, not from `agent-tasks`. Do not assume the working tree is clean; inspect it and preserve all pre-existing changes. Stage only the explicit application paths listed below.

After the actual completion date is known, define the summary path in the GalaxyGame repository shell:

```bash
CHANGE_SUMMARY="docs/changes/$(date +%F)-demonstrator-execution-failure-reporting.md"
test -f "$CHANGE_SUMMARY"
git status --short
git diff --check
git diff -- galaxy_game/lib/tasks/missions_v2_demonstrator.rake galaxy_game/spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb docs/changes/README.md "$CHANGE_SUMMARY"
git add galaxy_game/lib/tasks/missions_v2_demonstrator.rake galaxy_game/spec/lib/tasks/missions_v2_demonstrator_rake_spec.rb docs/changes/README.md "$CHANGE_SUMMARY"
git diff --cached --check
git diff --cached --stat
git diff --cached
git commit -m "fix: demonstrator rake fails when no mission tasks run"
```

The `test -f` check must pass before staging; if the summary path differs from the generated date, set `CHANGE_SUMMARY` to the exact existing summary path. Review the full staged diff and confirm only the listed GalaxyGame application files are staged. The separate evidence report lives in the `agent-tasks` repository and is not staged by these application-repository commands.

Push needs a separate, later human authorization. Do not push unless that separate authorization is explicit.

**Task file move on completion:** These commands run in the `agent-tasks` repository root, after the task has been authorized for closeout. Do not run them from the GalaxyGame repository.

```bash
# Tracked file (already committed): use git mv
git mv projects/galaxyGame/tasks/active/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md projects/galaxyGame/tasks/completed/YYYY-MM/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md

# New/untracked file: stage the source first, then move with Git
git add projects/galaxyGame/tasks/active/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md
git mv projects/galaxyGame/tasks/active/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md projects/galaxyGame/tasks/completed/YYYY-MM/2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE.md

git commit -m "chore: move 2026-12-29-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-HONEST-EXECUTION-FAILURE to completed/"
```

Replace `YYYY-MM` with the actual completion month and follow the `agent-tasks` repository's `SESSION_CLOSEOUT.md`. Do not move the task until the applicable review and human authorization gates are satisfied.
## Owner Decisions Recorded

- [x] **Documentation placement:** Human owner confirms dated engineering history belongs in `docs/changes/`, separate from durable wiki information in `docs/wiki/`. Index the change record in `docs/changes/README.md`; no wiki-index entry is required.
- [x] **Intentional real-Rake failure:** The task explicitly documents that the demonstrator is expected to fail at execution until a supported EngineV2 execution API exists. This task fixes honest failure reporting only and does not make the mission executable.
- [x] **Evidence-report disposition:** The required evidence report belongs in the separate `agent-tasks` workspace and must not be included in the GalaxyGame application-repository commit. Any commit to either repository remains subject to the task's explicit human-authorization gates.

## Documentation

- [ ] Create the dated `docs/changes/` summary and create `docs/changes/README.md` if absent; otherwise append without replacing existing entries.
- [ ] Engineering-history records are maintained in `docs/changes/`, separately from durable wiki information in `docs/wiki/`.
- [ ] The owner has confirmed that `docs/changes/` is the correct location for dated engineering history; no `docs/wiki/README.md` entry is required. Do not add one.
- [ ] The implementer records CI/docs compatibility findings in the agent-tasks evidence report.

## Dependencies

**Blocked by**: none
**Blocks**: none
**Related tasks**: `2026-12-24-HIGH-BUG-FIX-DEMONSTRATOR-RAKE-RUNS-MISSION-PLAN.md` (broader, unchanged by this task). A V2 execution path is a separate, later problem.

## Git Branch Setup

- **Repository**: GalaxyGame application repository (`trmccormick/galaxyGame`), not `agent-tasks`.
- **Base branch**: `develop`.
- **Review baseline SHA**: Grok verified `develop` at `c893ef0f` during final static review. At implementation time, record the actual `origin/develop` tip used; do not assume it remains unchanged.
- **Task branch to create**: `fix/demonstrator-execution-failure-reporting`.
- From the GalaxyGame repository root, inspect the worktree before switching branches. If it is dirty, stop and report the exact status; do not stash, discard, overwrite, or carry unrelated changes into this task branch. Only proceed when the worktree is clean:

  ```bash
  git status --short
  git fetch origin
  git switch develop
  git pull --ff-only origin develop
  git switch -c fix/demonstrator-execution-failure-reporting
  ```

- First check whether the task branch already exists locally or on `origin`. If it exists, do not recreate, reset, or overwrite it; inspect its base/worktree and stop for owner guidance if it is not the intended branch.
- Record the resulting branch and exact base commit in the handoff.
- **Integration target**: `develop`, after independent review and explicit human approval. Promotion to `main` is a separate decision.

## Workstream / Phase Context

**Phase reference folder**: `tasks/backlog/drafts/03-hlt-prototype-launch` (planning README retained as context; this task itself is promoted to `tasks/backlog/current/`)
**Phase README**: `tasks/backlog/drafts/03-hlt-prototype-launch/README.md` (read for workstream context; it is not this task's storage location)
**Phase integration branch**: none
**Position in phase sequence**: standalone; does not depend on the demonstrator baseline research

## Development and Review Path

**Local verification**: the focused spec above
**Development/review environment**: local `web` container, task branch
**Review confirmation**: independent reviewer GO, then human authorization
**PR target**: `develop`

## Progress / Resume

- **Done so far:** Packet A review GO; Git-aware final verification GO; owner approved `docs/changes/` documentation placement; promoted to backlog/current
- **Next step:** human-selected implementation dispatch
- **Last verified fact:** Grok statically verified repository claims against `develop` at `c893ef0f`; no Rake or RSpec was run
- **Local-only commits:** none
- **Owning session:** unassigned

## Status Synthesis / Evidence Report

**Separate status-synthesis report**: N/A. This task does not need a second status-only synthesis artifact. The required task-specific execution evidence report is the dated file under `<agent-tasks>/projects/galaxyGame/summaries/` specified in Step 4; it must contain the pre-fix baseline and the implementation/verification evidence.

## Completion Report

**Completed by**: Implementing agent (Haiku); spec and change note corrected by Claude (web); commits, push and merge run by Tracy.
**Completion date**: 2026-12-29
**Final test result and exact exit-code assertions**: Focused spec 4 examples, 0 failures; both failure paths assert exit status 1. Full suite on develop after merge: 5076 examples, 4 failures, 56 pending (none in files this task changed; see NEEDS_REVIEW). REPORTED from Tracy's terminal.
**Spec isolation / no-persisted-write evidence**: Doubled collaborators, transaction rollback and row-count assertions in the spec.
**Pre-fix failing examples (cases 1 and 2), exact command/status, and evidence location (`<agent-tasks>/projects/galaxyGame/summaries/YYYY-MM-DD-TEST-RAKE-DEMONSTRATOR-EXECUTION-FAILURE-EVIDENCE.md`, `Pre-fix baseline` section)**: 4 examples, 3 failures, run after the fix against the old Rake file; see the report.
**Evidence basis:** Pasted terminal output and independent reviewer GO on a6be2f67. Merged into develop as b383b4ad.

### What was changed
### Issues discovered
### Follow-up tasks needed
### Lessons learned

## Handoff Summary

HANDOFF SUMMARY: rake, spec, change note and change index merged into develop (b383b4ad) | failure paths now exit 1 | none for this task

