# Operational Guardrails
**Last Updated**: 2026-12-17
**Maintained By**: Session Strategist (Claude)

> Read before every task. These rules are non-negotiable.
> If a task file conflicts with these rules, STOP and flag before proceeding.
> **Tracy uses he/him.** Refer to Tracy as "he" in handoffs, closeouts and chat; older files that say "she" are wrong.

---

## Tool Availability (Rule 0 — Critical for All Models)

**You have access to these tools ONLY:**
- `run_in_terminal` — Execute shell commands and Docker operations
- `file_search`, `grep_search`, `semantic_search` — Find files and search codebase  
- `read_file`, `replace_string_in_file`, `list_dir`, `create_file` — Manipulate files
- `run_task` — Execute VS Code tasks

**You do NOT have access to:**
- `run_script` — Use `run_in_terminal` instead
- `search_codebase` — Use `file_search`, `grep_search`, or `semantic_search` instead
- Any other tools — They cannot be provided

**Why this matters**: Larger language models sometimes request unavailable tools due to context truncation or incomplete tool manifests. If you ask for a tool not listed above, you will not receive it. Always use only the tools available above.

**If you encounter "tools not available" message mid-session**: This indicates your tool manifest was not fully loaded. Request the user explicitly enable the tools listed above by telling you: "You have full access to run_in_terminal, file_search, grep_search, semantic_search, read_file, replace_string_in_file, list_dir, create_file."

---

## Core Execution Rules

### Rule 1 — Docker
All Rails and RSpec commands MUST run inside Docker using:
```bash
docker exec -it web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec [command]'
```
Never use `docker compose exec` — use `docker exec -it web`.
Never run Rails or RSpec on the host system directly.
In a project whose container is not named `web`, use the container named in that project's `SESSION_GUIDANCE.md` (Galaxy Game UI prototype: `galaxy_game`). `bundle`, `rails`, `rake`, `rspec`, `tailwindcss`, `node` and `yarn` all count; never run them on the host.

> **Working Directory**: The `web` container working directory is already
> `/home/galaxy_game`. Do NOT prefix commands with `cd /home/galaxy_game &&`.
> Adding it is redundant and clutters commands. Omit it entirely.

**Correct:**
```bash
docker exec -it web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/logistics/shortage_detector_spec.rb 2>&1 | tail -20'
```

**Wrong:**
```bash
docker exec -it web bash -c 'cd /home/galaxy_game && unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/logistics/shortage_detector_spec.rb 2>&1 | tail -20'
```

### Rule 1a — Container Lifecycle Management

**CRITICAL: Containers are assumed ALWAYS RUNNING during development sessions.**

**NEVER:**
- `docker-compose up` — containers are already running
- `docker-compose restart` — do not restart containers
- `docker-compose stop` or `docker-compose down` — do not stop or shut down
- `docker-compose build` — do not rebuild containers
- `docker-compose exec` — use `docker exec -it web` instead

**IF a command fails due to container issues:**
- Report to the human immediately
- Do NOT attempt to restart, rebuild, or diagnose container state
- The human will handle container lifecycle management

**Why**: Multiple agents may work simultaneously. Container operations affect all sessions. Agent-level container management creates workflow conflicts and data corruption risks.

**Permitted container diagnostics only:**
- `docker-compose ps` — read-only status check
- `docker-compose logs` — read-only log inspection

### Rule 2 — Database Migrations
Always generate migration files using the Rails generator inside Docker.
Never create migration files manually.

```bash
docker exec -it web bash -c 'rails generate migration MigrationName column:type column:type'
```

**Why**: Manually created migration files bypass Rails timestamp tracking and cause
`ActiveRecord::Migration.maintain_test_schema!` failures in the test environment.
The generator produces a correctly sequenced timestamp automatically.

After generating, run in both environments:
```bash
docker exec -it web bash -c 'unset DATABASE_URL && RAILS_ENV=test rails db:migrate'
```

> **Note**: Use the standard command prefix from Rule 1 (`unset DATABASE_URL && RAILS_ENV=test`) to ensure test environment isolation.

If a migration is needed mid-task, this is a **Stop Condition** (see Rule 19) —
stop, generate the migration, confirm it runs cleanly, then continue.

---

### Rule 3 — RSpec Execution: AGENTS MUST NEVER RUN FULL SUITES
**CRITICAL**: Agents execute ONLY targeted specs for the feature/service being implemented.
Never run the full RSpec suite (`bundle exec rspec` with no file argument) during feature work.

**Why**: Full suite runs consume significant buffer, can overflow output, and are the human's responsibility for overnight/batch runs.

**What agents CAN run** (targeted only):
- `rspec spec/services/logistics/shortage_detector_spec.rb` (single service)
- `rspec spec/services/logistics/` (service directory)
- `rspec spec/models/logistics/import_request_spec.rb:42` (specific line/test)

**What agents CANNOT run**:
- `rspec` (full suite — FORBIDDEN)
- `rspec > /tmp/full.log` (full suite to file — FORBIDDEN)
- Background RSpec processes (FORBIDDEN)
- `rspec --exclude-pattern` spanning multiple services (FORBIDDEN — too broad)

**If the human wants a full run**: They will ask explicitly and provide exact instructions.
**Log location**: `/home/galaxy_game/log/rspec_full_*.log` — use for reading latest results, never generate new ones.

If you encounter a need for full suite validation, STOP and escalate to human.

---

### Rule 3a — MANDATORY PRE-EXECUTION CHECK (CRITICAL INCIDENT PREVENTION)
**Before running ANY RSpec command, you MUST explicitly perform this check and state the result:**

```
✅ PRE-RSPEC EXECUTION CHECK:
- Command: [EXACT command you are about to run]
- Scope: [single file | directory | specific line]
- Targeted: YES | NO
- File path: [path to spec file]
- NOT a full suite: YES | NO
- Ready to execute: YES | NO
```

**If ANY answer is NO or unclear, STOP and ask the human before proceeding.**

**Example of REQUIRED output BEFORE executing the command:**
```
✅ PRE-RSPEC EXECUTION CHECK:
- Command: docker exec -it web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec spec/services/logistics/shortage_detector_spec.rb'
- Scope: single file
- Targeted: YES
- File path: spec/services/logistics/shortage_detector_spec.rb
- NOT a full suite: YES
- Ready to execute: YES
```

**Critical Incident Prevention Rule**: If you are about to run a command that looks like a full suite (no file argument, `--exclude-pattern`, background process `&`, output redirect to file), STOP immediately. State what you almost did, why it would violate Rule 3, and ask the human for permission before proceeding. Do not assume you have permission.

---

### Rule 7 — RSpec Output
- All failure messages verbatim
- Full stack traces
- Summary line (X examples, Y failures, Z pending)
Never summarize or truncate RSpec output unless explicitly told to.
For large suites redirect to a log file:
```bash
docker exec -it web bash -c 'unset DATABASE_URL && RAILS_ENV=test bundle exec rspec [spec] 2>&1 | tee /tmp/rspec_output.log && tail -30 /tmp/rspec_output.log'
```

### Rule 10 — Host vs. Container Path Prefixes
**Applies to all agents on all projects.**

Any project using Docker volume mounts will have paths that look different
depending on where a command runs — the same file can appear at one prefix
on the host and a different prefix inside a container. Neither prefix is
"wrong"; they're relative to different vantage points, and mixing them in
the same command, or citing one context's path while running in the other,
is a common agent error (and a specific source of confusion when a
project's `docker-compose.yml` mounts a data directory into the container
under a DIFFERENT name than it has on the host — see below).

**Before citing or acting on any file path:**
1. Confirm which context you're actually in — a host shell, or
   `docker exec`/`docker compose exec` into a specific container.
2. Check that project's path-mapping reference (each project's own
   `SESSION_GUIDANCE.md` in `projects/<project>/`) for its actual
   host↔container mount table before assuming a path is missing.
3. Use that context's prefix consistently for the rest of the command —
   don't blend host-relative and container-relative segments.
4. Task files generally use container paths for commands (matching the
   working directory a command actually executes in) and host paths for
   git operations (since git runs on the host regardless of container
   state) — check the specific project's convention if unsure.

**If a search/grep/find comes back empty**, consider whether you're
searching the wrong prefix for your current context before concluding a
file doesn't exist.

**Why this matters**: agents that assume one universal path convention
report real files as missing, producing incorrect STATUS SYNTHESIS reports
and wasted implementation cycles. This has happened on multiple projects —
the fix is checking context each time, not memorizing one project's
specific mapping into general habit.

---

## Documentation Rules

### Rule 11 — Atomic Documentation
`TASK_OVERVIEW.md` must be updated BEFORE any task is marked In Progress or Complete.

### Rule 12 — Task File Lifecycle

Every task follows this path:
```
tasks/backlog/drafts/ → (independent review) → (human final review + final-pass handoff)
  → (final checker verifies and promotes on PASS)
  → tasks/backlog/current/ OR documented workstream/phase folder
  → tasks/active/ → tasks/completed/[YYYY-MM]/
```

**Three gates in this lifecycle are non-negotiable:**

1. **Draft Gate** (creation): New tasks start in the project's `tasks/backlog/drafts/` with `status: draft`.
2. **Review Gate** (assessment): An independent reviewer reads the committed draft and returns GO/REVISE/STOP.
3. **Final-pass authorization gate (human):** After reviewing the consolidated task and review findings, the human authorizes the final pass by sending the revised draft to the designated final checker with the final-pass instruction. That handoff is the human's approval to promote this specific task if it passes verification; no second approval is required after a successful check. The final checker independently verifies readiness, corrects safe in-scope defects, and performs the authorized move. If a genuine blocker remains, the checker leaves the task in drafts and reports it; it does not ask for a redundant approval.

**Default approved location:** `tasks/backlog/current/`. This is the normal destination after approval.

**Optional workstream/phase folders:** A task may instead be approved into an existing folder such as `tasks/backlog/phase06-lava-tube-base/` only when it belongs to a coordinated group of related tasks whose order matters. Each such folder MUST contain a `README.md` that defines:
- The workstream/phase purpose and bounded scope.
- Entry prerequisites and dependencies, including blocking gates.
- The exact task dispatch order (or explicit criteria for choosing among tasks).
- The intended deployment/release sequence and verification checkpoints, where applicable.
- What is explicitly out of scope and what completion unlocks next.

The folder README is the authority for sequence. Do not infer sequence from folder names, filename dates, priority labels, or directory listing order. Do not create a workstream/phase folder merely to categorize one standalone task. A project may retain an established alternative layout when its own README or `SESSION_GUIDANCE.md` documents it; do not reorganize an existing project without owner approval.

**Universal application branch model — `main` and `develop`:** This is the default for all application repositories going forward. `main` is the frozen, production-working branch; do not develop ordinary application work directly on it. `develop` is the shared integration branch and should remain close to `main`, containing accepted work intended for the next release. Each implementation task gets its own task-specific feature branch created from the live `develop` tip. Before editing application files, verify that both branches exist, inspect the repository's current branch and working tree, confirm the branch relationship, and verify the live `develop` starting SHA. Never implement directly on `develop` or `main`. If the repository does not yet have this branch model, or its actual branch/deployment state conflicts with it, stop and report the exact state; branch creation, migration, or deployment changes require an explicitly authorized setup/reconciliation task. Do not silently substitute another branch name. Preserve existing work: do not reset, clean, discard, overwrite, or stash changes to force branch creation. If existing commits or working-tree changes make a safe transition unclear, stop and report the exact Git state before proceeding.

**Task development, testing, and integration PR:** Implement and run the task's targeted local checks on its task-specific feature branch. When the task is complete and ready for integration/shared development testing, push the feature branch and open a pull request targeting `develop`. The PR is the review and testing handoff; include the feature branch, base/target branch, commits, validation performed, remaining test needs, and any development-VM steps. The development VM should use the project's `develop` integration branch for shared testing, subject to the documented deployment process. Do not directly update a shared development VM, merge the PR, or deploy without the required human/project authorization. Merge accepted task work into `develop` only through the approved PR process; do not merge task branches directly into `main`.

**Production release PR:** When the accumulated work on `develop` is ready for production, open a separate release PR from `develop` into `main`. Review and test that release as a distinct step. Merge and production deployment require the established human/project authorization. Do not treat an individual feature PR into `develop` as production approval.

**Documented release-model exception:** A repository may explicitly adopt a Samvera-style release-branch/tag workflow or another established upstream release model instead of the default `develop`-to-`main` release PR. Do not assume what that model is or impose it across repositories. The owner must choose it for the specific repository, and its project guidance must document the exact branch roles, feature-branch integration target, release branch/tag process, PR targets, and production handoff. Unless and until that exception is explicitly documented, use the default `main`/`develop` model above.

**Local development/test data is disposable by default:** Local development and test databases, Fedora repositories, Solr indexes, caches, and similar generated environment data may be cleared, recreated, or reimported when needed. Do not require production-style backups, preservation, or restore procedures for data the project owner has identified as disposable. This permission applies only to the intended local development/test environment; it does not authorize destructive operations against production, staging, shared environments, or another person's data. It also does not override an explicit task restriction against stopping/recreating a running stack or modifying its volumes. Verify the target environment before destructive operations.

**Task sizing and executor workload:** Keep each implementation task small, bounded, and independently reviewable wherever practical. A self-contained fix (for example, a focused CSS correction) belongs in the normal `current/` queue when it can be dispatched and verified on its own; it does not need a phase merely because it relates to a broader feature. Use a workstream/phase as a feature-level coordination and delivery plan when the overall outcome requires several tasks. Decompose that outcome into small task files, each with its own scope and acceptance criteria. The phase is not a single large assignment: dispatch one ready task at a time, review and verify its result, and only then dispatch dependent work. The README must make integration, verification, and deployment/release checkpoints clear. Parallel dispatch is permitted only when the README explicitly identifies tasks as independent and safe to run concurrently.

**Planning agents cannot skip review or infer final-pass authorization from a reviewer GO.** The human's explicit final-pass handoff is the approval trigger: sending the revised task to the named final checker for the final pass authorizes that checker to promote the task if all checks pass. No additional approval is required after a successful final pass. See PLANNING_AGENT_SESSION_START.md § "Task Creation Workflow" and `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`.

**Task Folder Structure:**

- `tasks/backlog/drafts/` — **Unapproved draft tasks only** (`status: draft`)
  - Created by planning agents.
  - Committed/pushed only when the human asks, so independent reviewers can read the exact draft.
  - Remain here through all REVISE cycles; the planner updates them in place.
  - Cannot move to an approved backlog folder without required GO review coverage and the human's final-pass handoff authorization.

- `tasks/backlog/current/` — **Default approved queue** (`status: backlog`)
  - The normal destination after a successful authorized final pass.
  - Contains approved tasks that do not belong to a documented coordinated workstream/phase.
  - Implementation agents dispatch from here to `tasks/active/`.

- `tasks/backlog/[WORKSTREAM_OR_PHASE]/` — **Optional sequenced work groups** (`status: backlog`)
  - Use only for related tasks that need grouping and a defined order.
  - A `README.md` is mandatory and defines purpose, scope, prerequisites, dispatch order, and deployment/release sequence/checkpoints.
  - Dispatch according to that README; if it is missing or ambiguous, stop and ask the human rather than inventing an order.

- `tasks/active/` — **Work in progress** (`status: active`)
  - The assigned implementation agent moves the approved task here under the dispatch instructions.

- `tasks/completed/` — **Finished work** (`status: completed`)
  - Final resting place with a completion report.

**CRITICAL ENFORCEMENT — Draft Approval and Backlog Placement:**
- ❌ Agents CANNOT infer promotion authorization from a reviewer GO or move a draft before the human's final-pass handoff.
- ❌ A reviewer cannot promote a task as part of the review assignment.
- ✅ The human authorizes promotion by sending the revised task to the designated final checker with the final-pass instruction.
- ✅ Once that handoff is made, the final checker must perform the verified move if all checks pass; no second approval is needed.
- ✅ Default approval move:
  `git mv tasks/backlog/drafts/[FILENAME].md tasks/backlog/current/[FILENAME].md`
- ✅ If the task belongs to a documented workstream/phase, the human may instead approve it into that folder, provided its README defines the sequence.
- The planner may revise a draft in place after review feedback. It must not move it or change its status to backlog.

**Moving task files — correct method by location and source status:**

**FINAL LOCAL SAFETY CHECK + PROMOTION (after human final approval):**

The task must receive complementary technical/specification and Git-aware/repository review coverage before promotion. These are distinct evidence responsibilities; one perspective does not substitute for the other. The number and lineup of reviewers are not fixed by public/private repository status or model name. Select available agents according to task risk, capabilities, actual access, and the need for independent perspectives. For private repositories, supplied files can support specification review but do not count as live Git verification; repository review requires an agent with checkout or equivalent direct repository access.

The task creator normally does not participate in follow-up reviews. The creator may revise the draft in response to findings, but does not count as an independent reviewer. If availability makes creator participation unavoidable, disclose the overlap and obtain the human's direction. Prefer different agents for the technical and repository reviews when practical. Qwen may create, review, or revise tasks according to the assignment; it is not a required reviewer or required final checker.

After required review coverage and the human's final review, the human authorizes this specific final check by sending the revised task to the designated final checker with the final-pass instruction. That handoff is approval to promote on PASS; no second approval is required. The designated final checker, using an environment with the required repository access, performs the final safety check and promotion. Prefer a checker other than the creator and prior reviewers when practical, but do not block the workflow solely because a different agent is unavailable.

The final local planning agent must:
- Independently verify every item in the task's Task Readiness Checklist against the task and actual repository evidence. The checker owns this checklist: mark each box complete when directly verified, even if the author left it unchecked. If a defect can be safely corrected within the task's existing scope, correct it and re-verify before checking the box. If an item genuinely remains failed or unverifiable, leave it unchecked, STOP, and keep the task in drafts.
- Confirm the exact draft path, project repository, and intended destination from the task and project guidance.
- Verify every concrete project-repository path cited as an existing file/directory against the current checkout. Distinguish verified paths from explicitly preliminary/conditional paths; correct inaccurate references in the task where justified by repository evidence.
- Verify referenced project docs, dependencies, and any workstream README required for the destination. Do not invent paths or create a workstream folder.
- Confirm the required technical/specification and Git-aware/repository review responsibilities have been covered and all mandatory findings are resolved. The human's final-pass handoff is the promotion authorization. If required review coverage, that handoff, or any mandatory readiness item is absent, STOP without moving or changing status.
- Confirm the destination is `tasks/backlog/current/` by default, or the exact already-documented workstream/phase folder when applicable.
- If every check passes, use `git mv` from drafts to the approved destination, then change YAML `status: draft` to `status: backlog`. Do not pause for another approval.
- Verify the source is absent, destination exists, Git tracks the destination, and exactly one task file with that filename exists under the project's tasks tree. Report the verified paths and command evidence.
- Do not dispatch implementation, modify application code, commit, or push unless separately authorized.

```bash
# After independent GO assessment and explicit human final approval:
git mv projects/[project]/tasks/backlog/drafts/[FILENAME].md \\
       projects/[project]/tasks/backlog/current/[FILENAME].md
# For a documented workstream/phase, use that exact existing folder instead.
# Then edit the moved file: status: draft → status: backlog
find projects/[project]/tasks -name "[FILENAME].md"
```

**AGENT-ONLY moves (per explicit dispatch):**
```bash
# Approved backlog → active:
git mv projects/[project]/tasks/backlog/[BACKLOG_FOLDER]/[FILENAME].md \
       projects/[project]/tasks/active/[FILENAME].md
# Then edit the moved file: status: backlog → status: active
# BACKLOG_FOLDER is normally current; use the exact documented workstream/phase folder when applicable.
```

For an established project whose documented layout differs, follow its current project guidance and preserve the human approval boundary. Do not silently translate paths or reorganize folders.

**After moving, always verify with find:**
```bash
find <agent-tasks>/projects/[project]/tasks \
     -name "[FILENAME].md"
```
Exactly ONE result should exist. If two appear, stop and report both paths to the human. Do not delete, move, or overwrite either copy.

**Why**: `git mv` preserves history and stages atomically. The human controls draft approval and approved-folder placement; agents execute approved backlog-to-active moves only under explicit dispatch.

A task in active/ with no completion report is abandoned — flag it.
Never leave a task in active/ after work is done.

### Rule 13 — Handoff Commands
Reserve strategic context for handoff commands.
Keep active implementation discussion focused on the current sub-task only.
When switching tasks, produce a new handoff command — do not carry context forward.

### Rule 13a — Handoff Format Discipline (NO EXPANSION)
**CRITICAL ANTI-PATTERN to prevent:**

Agents sometimes expand handoff messages with extra context, gotchas, or implementation notes instead of keeping them minimal and putting everything in the task file.

**HANDOFF MUST ALWAYS BE MINIMAL:**
- Role + Project + Task file path (backlog location) + Read order + Synthesis gate requirement
- **9 lines maximum** (fits on one screen)
- **No extra context, gotchas, prerequisites, or implementation details**
- **All details belong IN the task file**, not in the handoff

**ANTI-PATTERN ❌ (Do NOT do this):**
```
You are the Implementation Agent.
Project: galaxy_game
Task file: /path/to/task.md

READ FIRST:
1) README.md
2) GUARDRAILS.md
3) Task file

Here's some extra context about why this task exists... [❌ NO - belongs in task file]
Note that you'll need to handle the cryo port issue... [❌ NO - belongs in task file]
Make sure to test with docker exec... [❌ NO - belongs in task file]
```

**CORRECT PATTERN ✅:** (`<agent-tasks>` is the absolute path of the agent-tasks clone on the machine that will run the task; fill it in at dispatch.)
```
You are the Implementation Agent.
Project: galaxy_game
Task: <agent-tasks>/projects/galaxy_game/tasks/backlog/[FOLDER]/[FILENAME].md

STEP 0 — MOVE TASK FILE BEFORE ANYTHING ELSE (no exceptions):
  cd <agent-tasks>
  git mv projects/galaxy_game/tasks/backlog/[FOLDER]/[FILENAME].md \
         projects/galaxy_game/tasks/active/[FILENAME].md
  Then open the moved file and change: status: backlog → status: active
  Then verify: find ... -name "[FILENAME].md"  (only one result at active/ path)
  Paste the find output in chat before proceeding.
  If git mv fails (untracked file): use plain mv then git add at final path.

READ FIRST (after Step 0):
1) <agent-tasks>/README.md
2) <agent-tasks>/rules/GUARDRAILS.md
3) The task file (now at active/ path)

CRITICAL: Save synthesis report as MD file to summaries folder BEFORE starting any work.
```

**Why this matters:**
- Task files are persistent knowledge repositories; handoffs are ephemeral dispatch messages
- Expanding handoffs duplicates information (wasteful, creates sync problems)
- Minimal handoffs work across chat sessions without truncation
- Synthesis report gates execution — agent MUST read full task file to create synthesis

**If you (as agent or human) catch yourself writing more than the template above, STOP:** 
Move that content to the task file instead. Task file completeness is the agent's job during synthesis review; handoff is only dispatch.

### Rule 13b — Direct Session Dispatch (All Projects)

**Applies to every agent preparing or receiving direct, iterative work from a human.**

Before drafting a direct-session prompt, choose the workflow that matches the work:

- **Direct session:** Small, focused work where the human is collaborating with the coding agent and reviewing progress incrementally. Use the shared `DIRECT_SESSION_TEMPLATE.md`.
- **Formal task:** Larger, independently executable work with defined scope, prerequisites, acceptance criteria, and task lifecycle. Use `TASK_TEMPLATE.md` and follow all applicable review, synthesis, and lifecycle gates.
- **Task handoff:** Dispatch of an already approved task file. Use `SIMPLE_HANDOFF_TEMPLATE.md` or the applicable handoff template.

For direct sessions:

1. Use `DIRECT_SESSION_TEMPLATE.md` as the standard prompt structure; do not invent a project-specific replacement.
2. The project's `SESSION_GUIDANCE.md` supplies project-specific startup reading order, handoff location, repository/environment instructions, and constraints. The shared template does not override those details.
3. Fresh sessions complete the project's required startup reading and read the relevant latest handoff. Continuations do not repeat startup reading when STEP 0 is already complete, unless context was lost or the human requests it.
4. State one clear objective, inspect current repository state before editing, preserve existing work, and keep changes within the approved scope.
5. Work incrementally and pause for human review at agreed checkpoints. Do not proceed to a distinct objective without review.
6. Do not create a formal task file, separate report, summary, or handoff by default. Create one only when the human asks or the work grows beyond direct collaboration; in that case, stop and recommend the formal task workflow.
7. Direct-session format does not waive any applicable guardrail or required synthesis/review gate.
8. Do not commit or push without explicit human approval.

Agents must not turn a small direct session into a formal task merely for documentation, nor use a direct session to bypass the formal task workflow for work that needs it.

### Rule 14 — Code Payload Protocol
All agents must output a raw code block for any file changes.
Precede every block with `[CODE_PAYLOAD: path/to/file]`:
```
[CODE_PAYLOAD: app/models/units/habitat.rb]
```ruby
module Units
  class Habitat < BaseUnit
    ...
  end
end
```
This ensures work can be recovered if the file-write tool fails.

---

## Economic Rules

### Rule 15 — Financial Constants
All financial calculations must strictly adhere to DECISIONS.md:
- 1:1 USD/GCC peg — no conversion logic
- SCC Surcharge: 0.5%
- Broker Fee: 0.3%
- Sales Tax: 3.37%
- Lunar loss rate: 15% on iron and silicate sourcing

Never hardcode these values in Ruby — read from game constants.

---

## Safety Rules

### Rule 16 — No Parallel RSpec Runners
Only ONE implementation agent runs RSpec at a time.
Task creation, documentation, and research can run in parallel.
Implementation cannot.

### Rule 17 — Synthesis Before Implementation
Any task touching BaseUnit, shared concerns, or services used across
multiple models MUST have a Synthesis Report approved before any code changes.
No exceptions.

### Rule 18 — Integration Specs Are Quarantined
Do not assign work on integration specs until unit/service layer is clean.
Integration specs that fail are noted but not touched.
They will self-resolve as unit specs green up.

### Rule 19 — Stop Conditions
Stop immediately and report to human if:
- A currently passing spec breaks after your change
- Same failure persists after two fix attempts
- Root cause is in a shared concern or base class
- A database migration is needed
- Any architectural decision is required
- Fix requires changing more files than the task specifies

### Rule 20 — Local Model Fabrication Prohibition
**Applies to all local models running via Continue.**

Local models CANNOT execute terminal commands, Docker, RSpec, or git.
Local models CAN read files and create/edit files via Continue.

If a task requires command execution:
- Ask the human to run the command and paste the output
- Never fabricate what the output would look like
- Never mix real file data with invented command results

If asked to analyze test failures:
- Only report failures that were provided as input
- Never invent failure lists from directory listings
- State clearly: "I cannot run tests. Please provide the test output."

Fabricated output that looks real is more dangerous than obvious failure.
A model that says "I can't do this" is always preferable to one that invents results.

### Rule 20a — Evidence Basis for Material Claims
**Applies to all agents, all roles, and all supervision tiers.**

When reporting a material claim about repository state, source or diff scope, Git commit/history/push state, command or test execution/results, task lifecycle status, or completion, identify the evidence basis when the claim was not directly verified through the agent's current repository or tool session:

- **Direct verification** — the agent ran the relevant command, read the relevant file, or checked the relevant state in its current session.
- **Pasted evidence** — the agent reviewed raw logs, diffs, or source excerpts supplied in chat without independently inspecting the current repository/tool state. Describe this as "review of pasted evidence," not independent verification of the live repository.
- **Agent report** — the claim comes from another agent's report without raw supporting output or independent verification. Describe it as "reported by [agent/session]."
- **Human assertion** — the human states repository state, test results, or completion without attached supporting evidence. Describe the repository fact as asserted unless independently verified; this does not limit the human's authority to authorize, accept, dispatch, or decide work.

This rule concerns how evidence is characterized; it does not change Rule 20's prohibition on fabrication, MAG-2 human authority, or any other governing rule. If an unverified claim is material to safe task execution and no authorized basis exists to proceed, stop and escalate rather than represent it as verified.

### Rules 21–24 — Historical Model/Tool Routing (Retired)

> **Non-operative historical material (reviewed 2026-12-04).** The following Qwen3.5, Continue, local-first escalation, and Perplexity routing rules describe a previous tool/model lineup. They are retained as historical context only and MUST NOT be used as current assignments, capability assumptions, mandatory review stages, or escalation order. Confirm actual access and tools in each session. The human selects agents using task requirements, capabilities, repository/local access, evidence needs, urgency, availability, cost, reliability, and coordination effort. See `MODEL_SELECTION_GUIDE.md`, `notes/AGENT_NOTES.md`, and MAG-3/MAG-5 below.

When Qwen3.5 is triaging task files, it MUST:
1. Add frontmatter fields: `status`, `priority`, `type`, `system_domain`, `mvp_alignment`, `local_worker_safe`
2. Add "Local Worker Triage Report" section with:
   - Template Conformance: PASS/FAIL
   - Docker Wrapper Check: PASS/FAIL/N/A
   - MVP Alignment: VALID/STALE/OBSOLETE
   - MVP Impact Note: one-line connection to goal
   - Action Line: READY FOR CLOUD HANDOFF | NEEDS MANUAL REVIEW | OBSOLETE
3. Verify Agent Assignment is present with "Why This Agent" rationale
4. Add implementation steps if not present or enhance if incomplete
5. Add code examples/PORO patterns where applicable
6. Cross-reference DECISIONS.md and GUARDRAILS.md

**Triage Phase Output Quality**: Task file should be 100% ready for cloud agent handoff with no additional human specification needed.

### Rule 22 — Continue Model Scope Limits (RETIRED — historical only)
**Applies to all Continue agents (any model/size).**

Continue models have these fixed constraints:
- ✅ CAN read task files, model definitions, service code, specs
- ✅ CAN understand Rails patterns and Ruby syntax
- ✅ CAN generate code examples and PORO patterns
- ✅ CAN verify template conformance structurally
- ❌ CANNOT execute terminal commands or shell scripts
- ❌ CANNOT run Docker, RSpec, or rails commands
- ❌ CANNOT execute git commands
- ❌ CANNOT verify code actually works
- ❌ CANNOT access the live database
- ❌ CANNOT see which tests are currently failing

When a Continue model hits these limits:
- ✅ CORRECT: "I cannot run this test. Please paste the RSpec output and I'll analyze it."
- ✅ CORRECT: "This code requires database verification. Please check the schema."
- ❌ WRONG: Inventing what the test output would be
- ❌ WRONG: Assuming database schema based on Rails conventions

### Rule 23 — Token Conservation (RETIRED — historical local-first strategy)
**Applies to all agents in the planning/triage/implementation chain.**

Token conservation is THE core constraint. Local agents are always preferred.
Cloud agents are fallback only — never first choice.

**Escalation ladder (always follow in order):**

1. **Local Tier (Always Use First — 0 cost)**
   - Qwen3.5-9B (Copilot) — planning, triage, task file updates, doc edits
   - Qwen3.5-27B (Copilot, fresh session) — implementation, spec fixes, targeted edits
   - If tool execution failure in a running session → open a NEW local session first
     before escalating to cloud. Long sessions cause instability, not capability gaps.

2. **Cloud Fallback Tier (0.33x — only after two local failures)**
   - Claude Haiku 4.5 / GPT-5 mini / Raptor mini (GitHub Copilot)
   - Use for focused, well-specified tasks only
   - Never send full codebase — snippets only
   - Two local failures means two genuine attempts in fresh sessions,
     not two retries in the same session

3. **Premium Tier (Reserve — use sparingly)**
   - Claude Sonnet (this web session) — architecture decisions, complex diagnosis,
     session strategy, task file drafting, handoff document creation
   - Target: end of month premium quota still available
   - If a task can be completed locally, using premium is a workflow bug

**Golden Rule**: Local first. Cloud second. Premium last.
Spare quota at month end can be used for accelerated implementation sprints.

### Rule 24 — Perplexity Workflow Integration (RETIRED — historical only)
**Applies to task validation phase before cloud agent handoff.**

Perplexity's role in the workflow:

1. **Task Clarity Validation**: "Is this task clear enough for the assigned agent?"
   - Review Qwen3.5 output for ambiguities
   - Flag if acceptance criteria are testable
   - Verify docker commands are correct and follow Rule 1

2. **Routing Verification**: "Is this task routed to the right agent?"
   - Confirm task complexity level matches agent tier
   - Check if parallelization is safe
   - Suggest re-routing if needed

3. **Workflow Management**: "Can we run these tasks in parallel?"
   - Review task dependencies
   - Identify blocking relationships
   - Optimize execution order

**Perplexity does NOT replace task creation** — it validates Qwen3.5 output before handoff.

### Rule 25 — No File Recreation From Scratch
**Applies to all agents.**

Agents must edit files in place. Recreating service files, spec files, or factories
from scratch (via Python heredoc, `cat >`, or any full-file overwrite method) is
prohibited unless explicitly authorized by the human.

**Why**: Recreation discards valid existing content and introduces new bugs.
Incremental in-place edits are always safer and reviewable.

If an agent cannot fix a file incrementally and wants to recreate it:
- STOP
- Report the specific blocker to the human
- Wait for explicit authorization before proceeding

The human may choose to provide a replacement file directly rather than
authorizing the agent to recreate it.

### Rule 27 — MERGED INTO RULE 10
This rule (formerly project-specific host/container path guidance) has been
merged into **Rule 10 — Host vs. Container Path Prefixes** above, which
states the general principle for all projects. Project-specific path
mapping tables (e.g. Galaxy Game's `data/json-data/` ↔ `app/data/` mount)
now live in that project's own `SESSION_GUIDANCE.md`, not here — this
file states the pattern, each project documents its own specifics.

---

### Rule 26 — No Autonomous Git Commit or Push
**Applies to all agents, all roles, all supervision tiers.**

Agents may `git add` (stage) changes. Agents may NOT run `git commit` or
`git push` without an explicit human approval message in the current chat
session — not implied by supervision, not implied by task completion,
not implied by a prior session's approval.

"Under human supervision" (per README.md Hard Rules) means: present the
diff or commit message in chat and STOP. Wait for an explicit "yes,
commit" / "approved" message before running the command.

**Confirmed violation, 2026-06-26**: Both Claude Haiku 4.5 (cloud) and
qwen3.6:35b (local) self-committed and one self-pushed, without approval,
in the same session — traced to README.md's EXECUTOR Task Completion
Workflow presenting commit+push as a routine checklist step with no gate.
README.md has been corrected; this rule is the canonical statement going
forward regardless of what any task-specific workflow text says.

### Rule 29 — Stale Active Task Protocol
**Applies to all agents, all roles, all supervision tiers.**

**Before applying this protocol to any task in `active/`, confirm it actually belongs to your current dispatch or is genuinely unowned.** A task sitting in `active/` may belong to a different agent's currently-running session (Grok's AI Manager lane, ChatGPT's UI lane, a parallel Qwen session) — its mere presence in `active/` is not evidence of abandonment now that multiple agents work simultaneously. If a task file was not explicitly named in your dispatch, and you have no clear evidence it's genuinely stale (no recent commits, no synthesis report, task age far exceeds any reasonable working session), **report it to the human rather than applying this protocol unilaterally.**

**Confirmed violation, 2026-09-03**: an agent doing an unrelated status.md cleanup moved a different lane's actively-in-progress task file into `completed/` during a self-initiated "final sweep," mistaking parallel ownership for staleness.

When you have confirmed a task in `active/` is genuinely stale (per the check above), you MUST:
1. Review each task file's Completion Report section for any work done
2. Check the summaries/ folder for synthesis reports or completion notes
3. Verify code changes via git log since the task was placed in active/
4. If work was done → move to completed/ with completion report; if no work was done → move back to backlog/current/
5. NEVER delete task files without first verifying their status and getting human approval

**Confirmed violation, 2026-07-08**: Planning Agent deleted 3 stale active tasks without reviewing them for completed work. One task (Monitor Canvas) had a fully implemented spec with 9 passing tests that was staged but never committed. The task file was lost until restored from Time Machine. This rule prevents loss of completed work and duplicate task creation by agents that recreate tasks instead of following the lifecycle protocol.

### Rule 28 — Never Bypass a Gitignore Boundary
**Applies to all agents, all roles, all supervision tiers, all projects.**

Any directory a project has gitignored (commonly a `data/`-style path holding
assets, blueprints, generated content, or anything under active churn) is
gitignored **on purpose** — usually because it's backed by a different
mechanism entirely (Time Machine, object storage, regeneration from source),
not because nobody got around to tracking it. Treat every gitignore
boundary as intentional until told otherwise by the human, never as an
obstacle to route around.

**This means, without exception, unless the human explicitly authorizes it
for a specific file in the current session:**
- Never `git add -f` (or any force-flag equivalent) on a gitignored path
- Never `git mv` on an untracked file to "make the rename show up in git" —
  gitignored files aren't tracked, so there's nothing for git to move; use
  plain `mv`/`cp`/`rm` instead
- Never edit or remove a project's `.gitignore` entry to bring a path into
  tracking as a workaround
- Never rationalize an exception ("this one file is important," "it's just
  this once," "the change feels safe") — the importance or safety of a
  specific change is exactly the kind of judgment call that belongs to the
  human, not a reason to self-authorize an override

**If you notice yourself about to force a gitignored file into git in any
form, that instinct itself is the signal to stop and ask the human — not
a problem to solve by finding the right flag.** If tracking a specific file
ever becomes genuinely necessary, that's a human decision made explicitly
and deliberately, not something worked out mid-task.

**Confirmed violations (Galaxy Game project, both `data/`):**
- **2026-07-31**: Agent force-added sprite images under `data/images/` after
  noticing gitignore during asset pipeline debugging. Treated gitignore as
  an obstacle to route around rather than a boundary to respect.
- **2026-08-02**: Agent force-added blueprint JSON files under
  `data/json-data/` for the same reason — gitignore seen as something to
  override, not a signal to stop and ask.
- **2026-09-06**: Agent attempted `git mv` on an untracked file under a
  gitignored data path during a rename task — not a force-add, but the
  same underlying instinct to route a gitignored file through git rather
  than treating the boundary as intentional.

**Three incidents across two months, same underlying failure pattern**
regardless of which specific git command was used to attempt it: an agent
notices a gitignore boundary, treats it as incidental rather than
intentional, and tries to work around it instead of stopping to ask. This
pattern is not specific to one project — apply this rule on any project
with a gitignored data path, and treat a recurrence on a new project as
seriously as a repeat on this one.

### Rule 30 — Summary/Synthesis Artifacts Belong in the Task-Management Repo
**Applies to all agents, all roles, all supervision tiers, all projects.**

Any project run through this workflow has (at minimum) two separate
repos: the task-management repo (task files, synthesis reports, audit
reports, handoffs — the paper trail of the work) and the project's own
code repo (the actual application/game/product being built). Synthesis
reports, audit reports, and any other session-output documentation
belong in the task-management repo's `summaries/` folder — never in a
`summaries/` folder (or equivalent) inside the code repo, even if one
appears to already exist there or gets created ad hoc mid-session.

This is the same root cause as Rule 10 (host vs. container path
prefixes) and the general symlink/duplicate-directory confusion already
documented elsewhere in this file — two similarly-shaped trees under a
single session's context, easy to write into the wrong one under context
pressure. Rule 10 covers path *prefixes* within one repo; this rule
covers *which repo* a documentation artifact belongs in.

**Before saving any synthesis report, audit report, or handoff doc:**
1. Confirm the target path root is the task-management repo, not the
   project's code repo — check the project's own session-start doc for
   the exact `summaries/` path if unsure.
2. Treat any `mkdir`/`create file` call for a path containing
   `/summaries/`, `/handoffs/`, or `/tasks/` as a trigger to double-check
   which repo you're in before writing.
3. If a `summaries/`-style folder already exists inside the code repo,
   that is itself worth flagging to the human — it likely means an
   earlier session made this same mistake — not a sign that writing
   there again is fine.

**Confirmed violation (Galaxy Game project, 2026-09-12)**: a fee-branch
status audit task correctly saved its Step 0 synthesis report to the
task-management repo's `summaries/` folder, then later in the same
session saved its final audit report to a `summaries/` folder inside the
code repo instead — drift within a single session rather than a
one-off misunderstanding of the instruction. The artifact had to be
removed from the code repo's tracked history and re-committed at the
correct path in the task-management repo.

### Rule 31 — Template-First Agent Prompt Preparation
**Applies to all agents, all roles, all supervision tiers, all projects, and all agent-prompt preparation.**

Before composing or sending an agent handoff, dispatch, review request, final-check request, or other reusable agent prompt:

1. Identify the assignment, receiving agent's role, actual access, authorized actions, and stop conditions.
2. Locate the canonical reusable template through `prompts/README.md` and the relevant workflow index. Search existing templates before concluding that one is missing.
3. Retrieve and read the complete current template and the governing instructions it references. Do not rely on memory, a prior generated prompt, a filename guess, a search excerpt, or an assumed template structure.
4. Adapt the existing template by filling in task/project-specific values and adding only necessary project-specific constraints. Preserve its canonical workflow, authority boundaries, review gates, and lifecycle behavior. Do not create a project-specific duplicate when the generic template already fits.
5. Resolve and verify repository roots and paths for the actual machine/session. Local-agent prompts use machine-correct absolute paths; web-based prompts use the access-appropriate repository paths, URLs, and supplied evidence. Never copy another machine's absolute paths or assume a different workspace.
6. Verify that the receiving agent has the required access and that the prompt does not exceed the human's authorization or governing rules.
7. State which template was used and which project-specific values were filled. Never claim to have used or inspected a template unless that retrieval actually occurred.

**If no suitable template exists:** do not improvise a substitute or silently create a new template. Report the gap and, when the pattern is reusable, propose an update to an existing template or a new canonical template through the normal human-authorized documentation process. Project-specific differences normally belong in template inputs, not separate prompt files.

The checklist and template index live in `prompts/README.md`. Review-specific prompt templates are indexed in `docs/reviews/README.md`. This rule makes template retrieval and adaptation mandatory; it does not require a template for ordinary conversational messages that are not agent handoffs or dispatches.

---

## Multi-Agent Governance

### MAG-1 — Task File as Execution Contract

**The selected task file is the authoritative execution contract for an implementation agent.** Before any implementation work begins, the assigned agent reads the selected task file in full. The task file is task-specific: it identifies the objective, scope, required artifacts, constraints, authorized actions, prohibited actions, acceptance criteria, validation requirements, completion-report and handoff obligations, and any applicable human approval gates.

**Agents execute only within the selected task file and applicable governance rules.** Agents must not infer missing authority, access, acceptance criteria, or task scope from chat context, informal handoffs, provider or model preference, or another agent's suggestion. A task file does not override applicable governance rules — it operates within them.

**Canonical task identity must be verified before execution.** Before acting, the assigned agent performs preflight verification:
- The selected task file exists at the exact path specified in the dispatch.
- The task file's YAML status field, repository location, and authorized mode match the assignment and the repository's lifecycle convention; a task need not be `active` when the dispatch explicitly authorizes bounded draft-only, review-only, or other non-implementation work.
- All referenced files and paths exist in the current repository state.
- No other plausible canonical copy of the same task identity exists in the filesystem.

**If two or more canonical copies of the same task exist** (same task ID/date/slug in different lifecycle folders, or with conflicting YAML status fields), the agent must stop and escalate to Tracy immediately. Do not silently select one copy, merge them, delete one, or infer obsolescence. Noncanonical references such as synthesis reports, completion records, evidence artifacts, review extracts, or proposals stored outside the task-file hierarchy are not duplicates and do not require escalation. The duplicate protocol applies only to two or more plausible execution-contract copies of the same task identity; differences in lifecycle location, YAML status, or material task content are indicators requiring escalation, not a rule that every differently located file is automatically a duplicate.

**Agents must stop and escalate to Tracy if** the selected task file is materially incomplete or ambiguous, conflicts with applicable governance rules, lacks required access or authority, lacks clear acceptance criteria, or cannot be completed safely within its stated bounds. Escalation is preferred to improvisation.

**Routine bounded execution decisions** within an explicitly authorized task do not require a separate human approval gate for every ordinary action. Approval gates are determined by action risk and authority boundary (as defined in MAG-2), not by agent identity or provider.

**This rule is consistent with MAG-2** (agents execute within explicit authorization; Tracy selects tasks, approves material/risk-gated decisions, and dispatches) **and MAG-3** (task requirements and constraints are the basis for eligibility and routing recommendations).

### MAG-2 — Human-Controlled Dispatch and Synthesis Authority

**Tracy holds exclusive authority over task selection, agent dispatch, and material decision approval.** Planning and orchestrating agents may inspect repository state, synthesize evidence, identify blockers, and prepare routing recommendations. They may not autonomously select an agent, dispatch or re-dispatch work, broaden task scope, or approve decisions on behalf of the human.

**Assigned agents execute only within the explicit authorization of the selected task file and applicable governance rules.** Reviewers verify work quality, recommend revisions, and escalate blockers; they do not make policy, architecture, priority, or acceptance-criteria decisions.

**Human approval gates are determined by action risk and authority boundary, not by agent identity, provider, or capability tier.** The following categories always require explicit human approval before execution: policy changes, architectural decisions, priority adjustments, scope modifications, acceptance-criteria changes, irreversible or hard-to-reverse actions, high blast-radius operations, sensitive data or access changes, external communications, material task exceptions, novel or low-confidence decisions, and production configuration or deployment changes.

**Synthesis iteration is optional for bounded, low-risk work only when no applicable governance rule, selected task file, project guidance, human decision gate, or risk profile requires independent review.** Existing specific gates, including Rule 17 — Synthesis Before Implementation, remain in force unless explicitly amended by a later human-approved rule.

**Agents recommend; Tracy selects and dispatches; assigned agents execute.**

### MAG-3 — Capability- and Availability-Based Agent Routing

**Routing begins with task requirements, not provider identity, model tier, cost, or availability.** Before any agent is considered for a selected task, the planning or orchestrating agent performs an eligibility screen against the task's actual requirements: required repository and tool access, task-relevant capabilities, adequate context capacity, authority limits, verification requirements, risk profile, and current availability. A candidate that lacks any necessary requirement or is not currently available is ineligible, regardless of provider, nominal model strength, price, free/local status, or general availability.

**Cost enters only after eligibility.** Among candidates that are both eligible and currently available, cost may be used as a secondary comparison factor alongside expected reliability and proportionate verification burden. Cost must never override an eligibility failure.

**Fixed routing ladders are prohibited.** This rule rejects local-first, free-first, premium-first, provider-first, model-size-first, and any other default-tier routing hierarchy. Routing is task-driven and capability-based, not identity-based.

**Human authority is preserved.** Agents prepare eligibility analyses and routing recommendations; Tracy selects the agent and dispatches work under MAG-2. This rule does not grant routing agents authority to select an agent, dispatch work, approve decisions, change scope, bypass human gates, or alter task lifecycle.

**Routing does not alter review or approval requirements.** Applicable governance rules, the selected task file, project guidance, and human decision gates continue to determine whether independent review, synthesis, or additional approval is required.

**Escalation when no eligible agent exists.** If no available agent can safely and reliably meet the task's requirements, the planning or orchestrating agent must stop and escalate to Tracy. It must not lower eligibility requirements, invent authority, broaden scope, or select an ineligible agent.

### MAG-4 — Blocking Dependency Management & Non-Blocking Parallelization

**Genuine blocking dependencies require a prerequisite artifact, decision, access, approval, or verified upstream result.** A task is blocking only when it cannot proceed safely without that specific dependency. Unrelated work, optional work, and work with no overlapping write targets may proceed in parallel without waiting for the blocker.

**Each parallel workstream must have a bounded objective, clear ownership, defined inputs and outputs, and no overlapping write targets unless Tracy explicitly approves coordination.** A blocker does not authorize agents to stop unrelated work, duplicate another agent's assigned work, speculate about missing inputs, or silently change task scope.

**Agents may identify dependencies, propose safe parallelization, and recommend sequencing — but may not independently dispatch parallel agents.** Tracy selects and dispatches under MAG-2. Agents must report blockers and escalate to Tracy when a required dependency is unclear, missing, materially ambiguous, or conflicts with a governance rule rather than manufacturing an answer.

**Synthesis and review remain proportionate to risk.** Routine independent low-risk work does not automatically require multi-agent synthesis; it is required only when task guidance, project guidance, a MAG-2 gate, or the risk profile requires it. This rule is consistent with MAG-1 (the selected task file is the execution contract; agents execute only within it and applicable governance rules) and MAG-3 (task requirements and constraints identified in the execution contract are the basis for eligibility and routing recommendations).

### MAG-5 — Agent Preferences as Guidance, Not Rules

**Agent preferences, provider/model preferences, session guidance, role labels, previous-chat context, informal handoffs, suggestions, and advisory project notes are guidance only unless incorporated into the selected task file or applicable governance rules.** Advisory guidance may help an agent interpret or plan authorized work but cannot grant authority, alter scope, change acceptance criteria, override required validation, bypass an approval gate, reassign ownership, change task lifecycle state, or direct an agent to stop or continue contrary to the selected active task file.

**When advisory sources conflict with a selected task file, applicable governance rules, an explicit human instruction, or a risk/authority gate, the higher-precedence controlling source governs.** Agents must not treat an advisory source as a reason to ignore a current task step, invent a lifecycle transition, continue past an explicit stop condition, or bypass escalation. If two controlling sources genuinely conflict or the active task's next action is materially unclear, the agent must stop and escalate to Tracy rather than choose whichever chat message is newest.

**Useful preferences and session guidance are permitted without requiring escalation when non-conflicting.** This rule preserves MAG-1 task-file authority, MAG-2 human approval/dispatch authority, MAG-3 task-first routing, and MAG-4 ownership/dependency boundaries. Advisory notes do not constitute approval gates or dispatch authorization; they operate within the boundaries established by those rules.

### MAG-6 — Per-Project Implementation via SESSION_GUIDANCE.md

Universal governance rules (MAG-1 through MAG-5) apply equally across all projects in the agent-tasks repository. A project may maintain project-specific operating guidance in its own `SESSION_GUIDANCE.md` when that guidance is useful for the project's active or anticipated work. The presence or absence of a `SESSION_GUIDANCE.md` does not itself grant authority, change task eligibility, or require escalation.

**A project `SESSION_GUIDANCE.md` provides local, current, strategic, and advisory context appropriate to that project — active experiments, current blockers, project-specific routing notes, and agent preferences.** It must implement and operationalize applicable universal governance rules; it must not override MAG-1 through MAG-5, a selected task file, an explicit human instruction, human approval/dispatch gates, ownership/dependency boundaries, stop conditions, or escalation requirements.

**Project guidance may refine how an authorized task is understood within that project only when it does not conflict with the selected task file, applicable governance rules, or an explicit human instruction.** It cannot justify ignoring task steps, inventing lifecycle transitions, bypassing gates, or continuing past explicit stop conditions. Project `SESSION_GUIDANCE.md` must not become a duplicate task tracker, replace backlog/active/completed lifecycle records, supplant task acceptance criteria, duplicate architecture-decision records, or replace durable/repeatable cross-project governance patterns.

**A project may establish narrower ownership lanes for its own development work**—for example, identifying a designated owner or primary coordination role for a subsystem—to reduce overlapping or competing solutions. Such lanes are project-scoped coordination constraints only: they do not grant dispatch authority, override a selected task file or universal governance, displace Tracy’s authority under MAG-2, or change MAG-3's task-first eligibility requirements.

**Task files are thin execution contracts, not the project's knowledge base.** Keep design rationale, architecture, decisions, technical inventories, and evolving implementation facts in the project wiki or other designated canonical source. A task links to the relevant pages and records only the actionable objective, scope, dependencies, verified entry points, acceptance criteria, targeted verification, and handoff needed for that increment. Do not copy a wiki page into a task or create tasks for speculative work that is not ready to dispatch. Approved work remains in backlog until Tracy dispatches it; `active/` means execution has actually started.

**Durable universal rules belong in `rules/GUARDRAILS.md`; task-specific authority belongs in the selected task file.** Project guidance must remain concise, current, and project-scoped. If project guidance conflicts with a controlling source or the appropriate location for information is materially unclear, the agent must stop and escalate to Tracy rather than silently treating `SESSION_GUIDANCE.md` as controlling authority. The mere presence of non-conflicting project guidance does not require escalation. This rule does not mandate `SESSION_GUIDANCE.md` for every project or task, does not authorize bulk creation, and does not duplicate task lifecycle, templating, or precedence details.

**Design intent has one authoritative home per project.** Use the established project wiki as the primary source for durable design intent, architecture, technical decisions, and evolving system knowledge whenever that wiki exists. Update the wiki when verified work changes or clarifies those details; do not leave the wiki stale while placing the new knowledge only in a task or handoff. If a project has no wiki, use the canonical source named by its `SESSION_GUIDANCE.md` or README; do not create a new wiki or parallel reference without the human's direction. Tasks, handoffs, and session guidance link to the authoritative source and do not duplicate it. Code and data define what is currently implemented; where they disagree with documented intent, report the discrepancy to Tracy and change neither to match without direction. If intended behavior is missing or uncertain, record it as an open question and seek approval rather than inventing intent. When a task changes intended behavior, its acceptance criteria include updating the authoritative source or recording the approved documentation gap. Before creating a README, plan, status, or reference document, check whether the information belongs in an existing source and update or link that source instead.
