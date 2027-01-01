# Operational Guardrails
**Last Updated**: 2026-12-20
**Maintained By**: Session Strategist (Claude)

> Read before every task. These rules are non-negotiable.
> If a task file conflicts with these rules, STOP and flag before proceeding.
> **Tracy uses he/him.** Refer to Tracy as "he" in handoffs, closeouts and chat; older files that say "she" are wrong.

---

## Tool Availability (Rule 0 — Session-Specific)

Use only tools actually exposed and usable in the current session. Verify the available tool names and capabilities from the current session's tool list or authoritative runtime documentation.

Never infer tool access from a model, provider, product name, editor, or another session's capabilities. If a required tool is unavailable, state the limitation and identify what authorized access or evidence is needed. Do not invent tool names, claim access that has not been verified, or assume that asking the human to enable a tool will make it available.
---

## Core Execution Rules

### Rule 1 — Project-Defined Execution Environments

Use the execution environment required by the selected task and the project's current `SESSION_GUIDANCE.md`. Do not assume that commands belong on the host, in a container, on a remote machine, or in a particular IDE/runtime. If project guidance requires a designated environment, run the command there rather than substituting another environment.

The project guide owns environment-specific command syntax, service/container names, working directories, environment variables, and exceptions. Do not copy those details into this cross-project file.

### Rule 1a — Execution-Environment Lifecycle Safety

Do not start, stop, restart, rebuild, recreate, or tear down a project's containers, services, environments, or persistent volumes unless the selected task or an explicit human instruction authorizes that operation. These actions can disrupt shared development environments and other active sessions.

If an operation fails, use only the read-only diagnostics permitted by the project's guidance. Do not attempt lifecycle changes as an improvised fix; report the failure and evidence to the human.

Read-only status and log commands are permitted when they do not change environment or application state and are allowed by the project's guidance.

### Rule 2 — Schema and Data Migrations

Create, modify, or run schema/data migrations only when they are within the selected task's scope and authorization. Follow the project's documented migration-generation and execution workflow; do not assume a framework, generator, command, environment, or sequencing convention.

If a migration becomes necessary but is outside the selected task's scope or authorization, stop and report it before proceeding. Project-specific migration procedures belong in the project's `SESSION_GUIDANCE.md` and task instructions.

### Rule 3 — Targeted Test Execution

Agents should run tests targeted to the behavior changed by the task. Do not run a full test suite, broad test selection, or background test process unless the task or an explicit human instruction authorizes it.

If full-suite or broader validation is needed but is not authorized, stop and ask the human. Follow the project's documented test commands, environment, selection conventions, and any quarantine or sequencing policy.

### Rule 3a — Mandatory Test Preflight

Before running a test command, explicitly identify:

```
TEST EXECUTION CHECK:
- Exact command:
- Scope: [specific test | file | focused directory | full suite]
- Targeted to this task: YES | NO
- Execution environment:
- Full suite: YES | NO
- Authorized by task/project guidance/human: YES | NO
- Ready to execute: YES | NO
```

If the command is broad, its scope is unclear, or authorization is missing, stop and ask the human before proceeding. Never disguise a full-suite run by redirecting its output, running it in the background, or using broad exclusion patterns.

### Rule 7 — Test Output and Evidence

Preserve the relevant failure messages, stack traces, and test summary when reporting test results. Do not truncate or summarize away evidence needed to diagnose a failure unless explicitly asked. For large outputs, use the project's documented logging/capture approach; do not assume a particular path, command, or test framework.

Never claim a test passed or failed unless the result was observed in the current session or supplied as evidence. Distinguish direct execution from analysis of pasted output or another agent's report under Rule 20a.

---

### Rule 10 — Execution-Context Path Awareness
**Applies to all agents on all projects.**

A file may appear at different paths depending on whether a command runs on the host, inside a container, on a remote machine, or in a restricted workspace. Do not assume that one path convention applies everywhere.

**Before citing or acting on a file path:**
1. Confirm the execution context in which the command or file operation will run.
2. Check the selected project's `SESSION_GUIDANCE.md` for any documented path mappings, mounts, remote locations, or workspace boundaries.
3. Use paths valid in that context consistently; do not mix host, container, and remote prefixes.
4. Confirm which context runs Git operations and use paths valid there.

If a search or file lookup returns no result, verify that you searched the correct execution context and path before concluding that the file is missing.

Project-specific path maps, mount tables, and command examples belong in the applicable project's `SESSION_GUIDANCE.md`, not in this cross-project file.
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

**Optional workstream/phase folders:** A task may instead be approved into an existing folder such as the project's documented workstream/phase folder only when it belongs to a coordinated group of related tasks whose order matters. Each such folder MUST contain a `README.md` that defines:
- The workstream/phase purpose and bounded scope.
- Entry prerequisites and dependencies, including blocking gates.
- The exact task dispatch order (or explicit criteria for choosing among tasks).
- The intended deployment/release sequence and verification checkpoints, where applicable.
- What is explicitly out of scope and what completion unlocks next.

The folder README is the authority for sequence. Do not infer sequence from folder names, filename dates, priority labels, or directory listing order. Do not create a workstream/phase folder merely to categorize one standalone task. A project may retain an established alternative layout when its own README or `SESSION_GUIDANCE.md` documents it; do not reorganize an existing project without owner approval.

**Application branch lifecycle:** Follow [`rules/BRANCH_LIFECYCLE.md`](BRANCH_LIFECYCLE.md) as the canonical procedure for repositories established on the standardized version-transition workflow. It defines version-specific deprecated branch names, active `main`, integration `develop`, task branch creation, human-approved integration, separate release promotion, establishment/exception handling, and mandatory Git preflight. Do not duplicate or improvise that topology. Repositories not yet established on the workflow must follow explicit project guidance; do not normalize them automatically. The task must record the exact verified base branch and SHA. All branch operations remain subject to the preservation and human-authorization guardrails in this file.

**Local development/test data is disposable by default:** Local development and test databases, search indexes, caches, and similar generated environment data may be cleared, recreated, or reimported when needed. Do not require production-style backups, preservation, or restore procedures for data the project owner has identified as disposable. This permission applies only to the intended local development/test environment; it does not authorize destructive operations against production, staging, shared environments, or another person's data. It also does not override an explicit task restriction against stopping/recreating a running stack or modifying its volumes. Verify the target environment before destructive operations.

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
- When independent review is required, the reviewer must be independent of the task creator and implementation participant; a separate subagent invocation alone does not establish independence. A reviewer GO is a recommendation, not approval.
- ✅ The human authorizes promotion by sending the revised task to the designated final checker with the final-pass instruction.
- ✅ Once that handoff is made, the final checker must perform the verified move if all checks pass; no second approval is needed.
- ✅ Default approval move:
  `git mv tasks/backlog/drafts/[FILENAME].md tasks/backlog/current/[FILENAME].md`
- ✅ If the task belongs to a documented workstream/phase, the human may instead approve it into that folder, provided its README defines the sequence.
- The planner may revise a draft in place after review feedback. It must not move it or change its status to backlog.

**Moving task files — correct method by location and source status:**

**FINAL READINESS + PROMOTION:** Use the recommended handoff sequence in `workflows/task-review/REVIEW_WORKFLOW.md` and the reusable final-promotion prompt, while following the mandatory authority and lifecycle constraints in this file. Required independent review coverage and the human's explicit final-pass handoff must be present. The final checker verifies evidence, completes supported checklist items (unchecked boxes alone are not blockers), corrects safe in-scope defects, and promotes the existing draft on PASS. If a genuine blocker remains, leave it in drafts and report the evidence gap.

**PROMOTION IS NOT DISPATCH:** Successful promotion moves the task into approved backlog with `status: backlog`. It does not authorize implementation, create a feature branch, or move the task to `active/`. The human separately dispatches the approved task; only then does the assigned implementation agent move it to `active/` and begin execution. Do not treat promotion and dispatch as automatically consecutive or infer dispatch from the final-pass handoff.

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

Keep handoffs minimal:
- Role + project + exact task file path + required read order + required synthesis gate.
- Use the canonical handoff template and keep it within its documented length.
- Do not duplicate project-specific context, gotchas, prerequisites, or implementation details in the handoff; put them in the task or the project's `SESSION_GUIDANCE.md`.

**Anti-pattern:** adding project-specific technical notes or commands to an otherwise minimal dispatch message.

**Correct pattern:** identify the project and task using paths resolved for the receiving machine, direct the agent to the applicable project guidance and task, and state only the lifecycle actions explicitly authorized by the dispatch. Use the generic task-management repository path conventions and preserve the project's documented lifecycle.

### Rule 13b — Direct Session Dispatch (All Projects)

**Applies to every agent preparing or receiving direct, iterative work from a human.**

Before drafting a direct-session prompt, choose the workflow that matches the work:

- **Direct session:** Small, focused work where the human collaborates with the coding agent and reviews progress incrementally. Use the shared `DIRECT_SESSION_TEMPLATE.md`.
- **Formal task:** Larger, independently executable work with defined scope, prerequisites, acceptance criteria, and task lifecycle. Use `TASK_TEMPLATE.md` and follow all applicable review, synthesis, and lifecycle gates.
- **Task handoff:** Dispatch of an already approved task file. Use `SIMPLE_HANDOFF_TEMPLATE.md` or the applicable handoff template.

A direct session may be delivered as an inline conversational prompt or as a downloadable Markdown prompt file. Downloadable delivery is only a transport method: it does not create a formal task, change the direct-session authority boundaries, or waive required safeguards. Use the same `DIRECT_SESSION_TEMPLATE.md` for both methods; do not create a competing template. Prefer the file for more than a few steps, required subagents, a prior stall/loop, or instructions too long or structured for reliable chat; the dispatching web/planning agent produces the artifact, and the human saves/places it once if needed. Keep short continuations and exact-command nudges inline. If a substantial inline job stalls or loops, use a new session and downloadable prompt rather than resending the full job. See `DIRECT_SESSION_TEMPLATE.md` and `rules/WEB_AGENT_HANDOFF.md`.

For direct sessions:

1. Use `DIRECT_SESSION_TEMPLATE.md` as the standard prompt structure; do not invent a project-specific replacement.
2. The project's `SESSION_GUIDANCE.md` supplies project-specific startup reading order, handoff location, repository/environment instructions, and constraints. The shared template does not override those details.
3. A fresh receiving agent must independently read the applicable global guardrails and project startup documents before editing. At minimum, follow the project's documented startup sequence, including `rules/GUARDRAILS.md`, `rules/WIKI.md`, the project README, and `SESSION_GUIDANCE.md` when present. Read `workflows/task-review/REVIEW_WORKFLOW.md` and/or `rules/ORCHESTRATION.md` when the work invokes formal review or subagent delegation. Project-specific guidance may require additional documents or a different order. A prompt file is not a substitute for reading authoritative guidance. Continuations do not repeat startup reading when it is already complete, unless context was lost or the human requests it.
4. State one clear objective, inspect current repository state before editing, preserve existing work, and keep changes within the approved scope.
5. Work incrementally and pause for human review at agreed checkpoints. Do not proceed to a distinct objective without review.
6. Do not create a formal task file, separate report, summary, or handoff by default. Create one only when the human asks or the work grows beyond direct collaboration; in that case, stop and recommend the formal task workflow.
7. Direct-session format does not waive any applicable guardrail or required synthesis/review gate.
8. Do not commit or push without explicit human approval.
9. For downloadable prompt files, the receiving agent must read only the exact file identified by the dispatch, retain it while work is incomplete or blocked, and remove only that file from Downloads after successful completion and preparation of the final report. Never clean unrelated Downloads contents. If safe deletion cannot be verified, leave the file and report that fact. The final report states whether cleanup was verified.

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

## Project-Specific Domain Rules

### Rule 15 — Domain Constants and Decisions

Do not place one project's financial constants, domain assumptions, or calculation rules in this cross-project guardrails file. Read the selected project's authoritative decisions/wiki and `SESSION_GUIDANCE.md`; project-specific values and implementation conventions belong there. Do not invent, copy, or silently carry domain constants from another project.

## Safety Rules

### Rule 16 — No Parallel Test Runners
Only ONE implementation agent runs the project's tests at a time unless the human or project guidance explicitly authorizes parallel execution.
Task creation, documentation, and research can run in parallel when their work is otherwise independent.

### Rule 17 — Project-Defined Synthesis Gates

Mandatory synthesis or pre-implementation review triggers must be defined by the selected task or the applicable project's `SESSION_GUIDANCE.md`. Do not apply one project's codebase-specific trigger to another project, and do not bypass a documented project/task gate.

### Rule 18 — Project-Defined Test Quarantines

Test quarantine, exclusion, and sequencing policies are project-specific. Follow the selected task and the project's current testing guidance; do not assume that a failing integration/system spec is automatically quarantined or will self-resolve.

### Rule 19 — Stop Conditions
Stop immediately and report to human if:
- A currently passing spec breaks after your change
- Same failure persists after two fix attempts
- Root cause is in a shared concern or base class
- A database migration is needed
- Any architectural decision is required
- Fix requires changing more files than the task specifies

### Rule 20 — No Fabricated Execution or State
**Applies to all agents, regardless of model, provider, or runtime.**

Never report command output, test results, Git state, file contents, database state, or other observations that were not actually observed in the current session or supplied as evidence.

- Do not invent test failures from filenames, code patterns, or assumptions.
- Do not infer runtime behavior or successful execution solely from reading source code.
- If you cannot execute a required command, say so and request the output or an authorized session that can run it.
- Distinguish static inspection from execution and verification.
- Tool and execution capabilities are session-specific; verify them under Rule 0.

Fabricated output that looks real is more dangerous than an obvious limitation.

### Rule 20b — Unresolved Source and Instruction Conflicts

When the task, prompt, project guidance, and inspected source disagree, inspect the complete relevant source and applicable guidance. If the discrepancy remains unresolved, stop and report the conflicting statements, their locations, and the evidence needed to resolve them. Never implement against an unresolved assumption.

### Rule 20a — Evidence Basis for Material Claims
**Applies to all agents, all roles, and all supervision tiers.**

When reporting a material claim about repository state, source or diff scope, Git commit/history/push state, command or test execution/results, task lifecycle status, or completion, identify the evidence basis when the claim was not directly verified through the agent's current repository or tool session:

- **Direct verification** — the agent ran the relevant command, read the relevant file, or checked the relevant state in its current session.
- **Pasted evidence** — the agent reviewed raw logs, diffs, or source excerpts supplied in chat without independently inspecting the current repository/tool state. Describe this as "review of pasted evidence," not independent verification of the live repository.
- **Agent report** — the claim comes from another agent's report without raw supporting output or independent verification. Describe it as "reported by [agent/session]."
- **Human assertion** — the human states repository state, test results, or completion without attached supporting evidence. Describe the repository fact as asserted unless independently verified; this does not limit the human's authority to authorize, accept, dispatch, or decide work.

This rule concerns how evidence is characterized; it does not change Rule 20's prohibition on fabrication, MAG-2 human authority, or any other governing rule. If an unverified claim is material to safe task execution and no authorized basis exists to proceed, stop and escalate rather than represent it as verified.

### Rules 21–24 — Retired Model/Tool Routing

The former model-specific tool limits, fixed local/cloud escalation ladder, and provider-specific review-routing instructions are retired. They are not current policy and must not be used to assign work, infer capabilities, or prescribe a reviewer sequence.

Select agents for each task using the requirements, actual session capabilities and access, evidence needs, risk, availability, reliability, coordination cost, and budget. The human controls assignment and approval. Consult current selection guidance where useful; do not treat historical model names or examples in archived records as current routing instructions.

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
states the general principle for all projects. Project-specific path mapping tables now live in the applicable project's
`SESSION_GUIDANCE.md`, not here — this file states the general pattern,
and each project documents its own paths and mount mappings.

---

### Rule 26 — No Autonomous Git Commit or Push
**Applies to all agents, all roles, all supervision tiers.**

For shell-based Git operations, agents may `git add` (stage) changes.
Agents may NOT run `git commit` or `git push` without an explicit human
approval message in the current chat session — not implied by supervision,
not implied by task completion, not implied by a prior session's approval.

**Specific exception — authorized GitHub file-content API writes:**
ChatGPT's connected GitHub integration may create or update an exact file
in a repository owned by Tracy's personal GitHub account (`trmccormick`)
when Tracy explicitly requests that file-level change and identifies the
repository/path (or the target is unambiguous in the current request).
The GitHub Contents API necessarily creates a commit. The explicit request
to create/update that named file is sufficient authorization for this
specific API operation and its inherent commit; do not ask for a redundant
second "yes, commit" confirmation. This exception is limited to the named
file(s) and the personal-account repository. It does not authorize a
separate push, branch creation, deployment, application implementation,
or unrelated edits.

This exception does **not** apply to WVU, Samvera, employer, client, or
other organization-owned repositories. Those require explicit
repository-specific authorization in the current chat for the requested
write. Never infer authority from access alone.

A GitHub API file write is a committed remote change, not an uncommitted
local working-tree edit. Report the repository, exact path(s), commit SHA,
and verify the resulting file after writing. If the user requests an
uncommitted local edit, explain that the GitHub connector cannot create
one; do not substitute a remote commit.

"Under human supervision" for shell-based Git work means: present the
diff or commit message in chat and STOP. Wait for explicit approval before
running the command.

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

Project-specific incident histories and examples belong in the affected
project's `SESSION_GUIDANCE.md` or project wiki. This cross-project rule
states the required behavior without embedding one project's incident
narrative.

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

Keep project-specific incident histories in the affected project's
`SESSION_GUIDANCE.md` or project wiki. This cross-project rule states the
required behavior without embedding one project's incident narrative.

### Rule 31 — Template-First Agent Prompt Preparation
**Applies to all agents, all roles, all supervision tiers, all projects, and all agent-prompt preparation.**

Before composing or sending an agent handoff, dispatch, review request, final-check request, or other reusable agent prompt:

1. Identify the assignment, receiving agent's role, actual access, authorized actions, and stop conditions.
2. Locate the canonical reusable template through `prompts/README.md` and the relevant workflow index. Search existing templates before concluding that one is missing.
3. Retrieve and read the complete current template and the governing instructions it references. Do not rely on memory, a prior generated prompt, a filename guess, a search excerpt, or an assumed template structure.
4. Adapt the existing template by filling in task/project-specific values and adding only necessary project-specific constraints. Preserve its canonical workflow, authority boundaries, review gates, and lifecycle behavior. Do not create a project-specific duplicate when the generic template already fits.
5. Resolve and verify repository roots and paths for the actual machine/session. On the user's three MacBooks, local checkouts use `~/Documents/git/<repository-name>/`; the shared task repository is `~/Documents/git/agent-tasks/`. Use this tilde-based path directly in local-agent prompts and shell commands; it expands for the current Mac user and avoids username-specific paths. Never substitute `/Users/tam0013`, `/Users/tracymccormick`, or another machine's home path. Before proceeding, verify the expected checkout and required files exist. If a required path is missing or unreadable, stop and report the exact path; do not guess alternate roots. Web-based prompts use access-appropriate repository paths, URLs, and supplied evidence.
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

**The human retains exclusive authority over top-level task selection, assignment, material decisions, and consequential approvals.** An assigned planning agent may coordinate and dispatch bounded subagent work packages within the human-authorized assignment when the assignment or governing project/task instructions authorize planning/orchestration. This does not require a separate human dispatch for every subagent invocation.

The planner may select eligible subagents, sequence or parallelize disjoint work, and synthesize results only within the assigned objective and scope. It may not autonomously create unrelated work, broaden scope, change priorities or acceptance criteria, make reserved policy/architecture decisions, bypass required review, or authorize consequential actions. If orchestration authority is unclear, the planner asks the human before delegating.

**Human approval gates are determined by action risk and authority boundary, not by agent identity, provider, or capability tier.** Policy changes, material architectural decisions, priority adjustments, scope or acceptance-criteria changes, irreversible or high-blast-radius actions, sensitive data/access changes, external communications, material task exceptions, and production configuration/deployment changes require explicit human approval before execution.

Reviewers recommend; the human owns top-level authority and material approvals; planners coordinate only within delegated bounds; subagents execute only their bounded assignments. See `rules/ORCHESTRATION.md`.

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

**An assigned planner/orchestrator may dispatch bounded parallel work packages within the authorization defined by MAG-2 and `rules/ORCHESTRATION.md`.** Work packages must have clear ownership, defined inputs/outputs, explicit dependencies and stop conditions, and non-overlapping write targets unless the human explicitly approves coordination. This authority does not permit top-level task dispatch or scope expansion outside the human-authorized assignment.

**Synthesis and review remain proportionate to risk.** Routine independent low-risk work does not automatically require multi-agent synthesis; it is required only when task guidance, project guidance, a MAG-2 gate, or the risk profile requires it. Independent review should use the recommended process in `workflows/task-review/REVIEW_WORKFLOW.md` where applicable. Any mandatory review coverage or approval gate comes from this file, the selected task, applicable project guidance, or explicit human direction—not from treating a preferred reviewer lineup as a universal rule. Subagent execution is not automatically a substitute for independent review.

### MAG-5 — Agent Preferences as Guidance, Not Rules

**Agent preferences, provider/model preferences, session guidance, role labels, previous-chat context, informal handoffs, suggestions, and advisory project notes are guidance only unless incorporated into the selected task file or applicable governance rules.** Advisory guidance may help an agent interpret or plan authorized work but cannot grant authority, alter scope, change acceptance criteria, override required validation, bypass an approval gate, reassign ownership, change task lifecycle state, or direct an agent to stop or continue contrary to the selected active task file.

**When advisory sources conflict with a selected task file, applicable governance rules, an explicit human instruction, or a risk/authority gate, the higher-precedence controlling source governs.** Agents must not treat an advisory source as a reason to ignore a current task step, invent a lifecycle transition, continue past an explicit stop condition, or bypass escalation. If two controlling sources genuinely conflict or the active task's next action is materially unclear, the agent must stop and escalate to Tracy rather than choose whichever chat message is newest.

**Useful preferences and session guidance are permitted without requiring escalation when non-conflicting.** This rule preserves MAG-1 task-file authority, MAG-2 human approval/dispatch authority, MAG-3 task-first routing, and MAG-4 ownership/dependency boundaries. Advisory notes do not constitute approval gates or dispatch authorization; they operate within the boundaries established by those rules.

### MAG-6 — Per-Project Implementation via SESSION_GUIDANCE.md

Universal governance rules (MAG-1 through MAG-5) apply equally across all projects in the agent-tasks repository. A project may maintain project-specific operating guidance in its own `SESSION_GUIDANCE.md` when that guidance is useful for the project's active or anticipated work. The presence or absence of a `SESSION_GUIDANCE.md` does not itself grant authority, change task eligibility, or require escalation.

**A project `SESSION_GUIDANCE.md` provides local, current, strategic, and advisory context appropriate to that project — active experiments, current blockers, project-specific routing notes, and agent preferences.** It must implement and operationalize applicable universal governance rules; it must not override MAG-1 through MAG-5, a selected task file, an explicit human instruction, human approval/dispatch gates, ownership/dependency boundaries, stop conditions, or escalation requirements.

**Project guidance may refine how an authorized task is understood within that project only when it does not conflict with the selected task file, applicable governance rules, or an explicit human instruction.** It cannot justify ignoring task steps, inventing lifecycle transitions, bypassing gates, or continuing past explicit stop conditions. Project `SESSION_GUIDANCE.md` must not become a duplicate task tracker, replace backlog/active/completed lifecycle records, supplant task acceptance criteria, duplicate architecture-decision records, or replace durable/repeatable cross-project governance patterns.

**A project may establish narrower ownership lanes for its own development work**—for example, identifying a designated owner or primary coordination role for a subsystem—to reduce overlapping or competing solutions. Such lanes are project-scoped coordination constraints only: they do not grant dispatch authority, override a selected task file or universal governance, displace Tracy’s authority under MAG-2, or change MAG-3's task-first eligibility requirements.

**Project wiki and durable-knowledge workflow:** The established project wiki is the primary home for durable project knowledge when one exists; task files remain thin execution contracts, and project guidance links to rather than duplicates that knowledge. Agents consult relevant wiki pages before work and update them with verified, reusable findings produced by authorized work. Do not create a parallel wiki or ad hoc application-repository documentation structure. The detailed wiki-first, documentation-placement, quality, maintenance, and legacy-migration rules are defined in [`rules/WIKI.md`](WIKI.md). This reference does not change human approval gates or require creation of a wiki where no canonical documentation home has been designated.
