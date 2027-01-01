# Agent Workspace — Generic Guides for Multi-Project Workflow
**Last Updated**: 2026-12-17

**Purpose**: Generic workflow guidance for ANY project (Galaxy Game, Samvera, WVU Libraries, etc.)  
**Shared Infrastructure**: Lives in `<agent-tasks>/` (rules, workflows, routing, task templates for all projects)

**Standard local checkout paths (all three MacBooks):** `~/Documents/git/agent-tasks` is the agent-tasks repository; project repositories are checked out under `~/Documents/git/<repository-name>`. Use these paths directly in local-agent prompts and shell commands. The `~` expands to the current Mac user's home directory, so never hard-code `/Users/<username>` or copy a path from another laptop. Verify the expected checkout exists before reading or changing files. `<agent-tasks>` is shorthand for `~/Documents/git/agent-tasks`; `<project-repo>` is the applicable project checkout under `~/Documents/git/`.

**Current operating authority (2026-12-18):** This README contains older role, model, tool, and task-workflow examples that were written for earlier environments. Those sections are retained as history/context, not as mandatory routing or execution policy. For current work, follow `rules/GUARDRAILS.md`, the selected task, and the project's `SESSION_GUIDANCE.md`. The current workflow is wiki-first, thin-task, backlog-first, and human-dispatched: update the established project wiki when verified knowledge changes; link tasks to it rather than duplicating it; keep approved work in backlog until dispatch; and move it to active only when execution starts. Select agents by actual capabilities, access, availability, urgency, cost, reliability, and evidence needs—not fixed model names or one-role-per-session rules. Final task promotion follows the human-authorized final-check handoff in the guardrails.

---

## 🚀 READ THIS FIRST — Quick Start for New Sessions

**Every session must follow the selected task/handoff and the applicable project guidance:**

1. Identify the requested outcome, responsibilities, authority, and stop conditions from the human's handoff and selected task.
2. For local agents started from a direct-session prompt, use the startup list in the applicable direct-session template; read a handoff only when the human or prompt names one. This direct-session exception does not change web-agent or formal task startup. For other sessions, read `rules/GUARDRAILS.md`, `rules/WIKI.md`, `rules/ORCHESTRATION.md`, and relevant workflow guides such as `workflows/task-review/README.md`; then read the project's `SESSION_GUIDANCE.md`, latest relevant handoff, and selected task or draft as applicable.
3. Confirm the actual tools, repository/local access, branch, and evidence available in this session. Never assume access from a model name.
4. Follow `rules/WIKI.md`: identify and read the established project wiki/docs before planning or implementation; update the canonical source when authorized work establishes verified durable knowledge.
5. Keep actionable work in the appropriate backlog until the human dispatches it. Move to `active/` only when execution actually starts.
6. Before composing any agent handoff or dispatch, follow the template-first procedure in `prompts/README.md` and GUARDRAILS Rule 31; retrieve and adapt the existing canonical template rather than improvising.
7. Perform only the authorized work, verify claims, preserve useful details, and record a concise handoff.

**This keeps you targeted and prevents scope creep.**

### Why This Matters
The agent-tasks repository is the **continuity and coordination system**. It preserves current project context, decisions, actionable work, ownership, evidence, and next steps. It must help prevent lost details and stale or duplicate tasks. Every project repository has its wiki at `docs/wiki/`; the root project README links to `docs/wiki/README.md`, which also indexes other documentation kept under `docs/`. The wiki is the long-lived source for design and technical knowledge; task files are thin execution records that link to it. Read the governing rules and the relevant task/handoff rather than assuming every legacy role section applies.

**Keep the boundary one-way for GalaxyGame and galaxy-game-ui:** `agent-tasks` is internal work tracking and agent orchestration, not part of either project's wiki/documentation architecture. Their `docs/wiki/` pages must never link to, name, or otherwise reference this workspace or its file paths. Work records in `agent-tasks` may point to the relevant project wiki pages; project wikis must remain self-contained and must not point back to work-tracking records.

---

## File Organization Pattern

### Shared Infrastructure Across Projects
**Location**: `<agent-tasks>/`  
**Scope**: Rules, reusable workflows, task templates, routing, and core coordination resources for ALL projects. Rules define mandatory agent behavior and authority; workflows describe recommended ways to organize recurring processes.  
**Workflow index**: [`workflows/README.md`](workflows/README.md) — shared process guidance, with project-specific workflows indexed under each project.

### Project-Specific Data (Managed Inside Individual Repositories)
**Location**: Look inside the respective project's documentation folder.  
**Scope**: Project baseline, session status, blockers, and domain-specific context.  
**Ownership**: Project-specific (updated during each development session).  
**Wiki entry point**: `docs/wiki/README.md` — required in every project repository, even when initially sparse. Session status and task progress belong in the project's designated task/handoff records unless project guidance explicitly establishes another current status file.

### Task Files (Shared Backlog Repository)

**Lifecycle and modernization:** New tasks are drafted in each project's `tasks/backlog/drafts/` folder with `status: draft`. Independent review and finding reconciliation follow the recommended sequence in `workflows/task-review/REVIEW_WORKFLOW.md`; after the human's final review, the human may authorize the designated final checker using `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes readiness verification and promotion on PASS. The checker completes evidence-supported readiness items, corrects safe in-scope defects, and moves the task to approved backlog. If a genuine blocker remains, the task stays in drafts. **Promotion does not dispatch implementation:** the approved task remains in backlog until the human separately dispatches it. Legacy tasks are modernized by recovering their core intent, updating canonical documentation, decomposing into bounded successor drafts where appropriate, and moving the original to `tasks/superseded/`. Superseded records are transitional and are cleaned up when no longer needed; they are not a permanent archive. See [TASK_MODERNIZATION_AND_RETIREMENT.md](TASK_MODERNIZATION_AND_RETIREMENT.md) and [the final promotion prompt](docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md).

**Location**: `<agent-tasks>/projects/[project_name]/tasks/backlog/` (with `drafts/`, default `current/`, and optional documented workstream/phase folders), plus project-level `tasks/active/` and `tasks/completed/`.  
**Scope**: Thin, actionable execution records linked to the project's authoritative wiki/docs and relevant evidence. Detailed design and technical rationale belong in the wiki, not duplicated in every task.  
**Status**: Drafts use `status: draft`; approved tasks use `status: backlog`; execution lifecycle is `backlog` ➔ `active` ➔ `completed`.

**Approved backlog placement:** `current/` is the default home for approved tasks. Use a separate folder only when it represents a meaningful workstream or phase containing related tasks that must be grouped and dispatched in a defined sequence. Every such folder MUST contain a `README.md` defining its purpose, scope, prerequisites/dependencies, task dispatch order, and deployment/release sequence or checkpoints. That README is the sequencing authority; folder names, task filenames, and inferred order are not. Do not create a phase/workstream folder just to categorize one standalone task. Projects with an existing documented task layout retain it until the project owner approves a change; consult that project's backlog README and `SESSION_GUIDANCE.md` before moving files.

**Agent-tasks branch rule (mandatory):** This coordination repository itself is main-only. No working, planning, review, or feature branches may be created or used here. Verify that this repository is on `main` before every write; if it is not, stop. See `projects/agent-tasks/README.md`. This exception does not change the branch rules for application repositories.

**Implementation branch rule:** In application repositories, every implementation task uses its own feature branch. For repositories established on the standardized version-transition workflow, follow [`rules/BRANCH_LIFECYCLE.md`](rules/BRANCH_LIFECYCLE.md): preserve the prior major baseline as `<technology><version>-deprecated`, keep the active supported baseline on `main`, integrate task branches into `develop` only after explicit human approval, and treat promotion to `main` as a separate release decision. For repositories not established on that workflow, follow explicit project guidance; do not infer a base or normalize branch topology automatically. Record the exact base branch/SHA, integration target, release target, and applicable lifecycle in each task. The executor re-verifies the live state before editing.

**Development and review path:** In application repositories, every task is implemented on its own feature branch created from the exact starting/base branch named in that task. The task/project guidance defines the review environment and integration target; do not assume every application uses `develop` or that a standalone task may edit it directly. Verify locally, then follow the specified review path. Commit, push, merge, switch shared environments, or deploy only with the required human/project authorization. A phase README may coordinate task order and integration, but each task still has its own feature branch.

**Local development/test data is disposable by default:** Local development and test databases, Fedora repositories, Solr indexes, caches, and similar generated environment data may be cleared, recreated, or reimported when needed. Do not impose production-style backup, preservation, or restore requirements for data the project owner has identified as disposable. This does not authorize destructive operations against production, staging, shared environments, or another person's data, and it does not override an explicit task restriction against stopping/recreating a running stack or modifying its volumes. Verify the target is the intended local development/test environment before destructive operations.

**Keep tasks thin and backlog-first:** `current/` is the approved queue, not an active-work queue. Approved tasks remain in backlog until the human dispatches them. A task should point to the wiki and include only its objective, scope, dependencies, verified entry points, acceptance criteria, targeted verification, and handoff. A workstream/phase README records genuine sequencing and integration details. Dispatch only the next ready task when authorized; do not move future tasks to `active/` merely because they are approved.

### Summaries Folder (Agent Session Data)
**Location**: `<agent-tasks>/projects/[project_name]/summaries/`  
**Scope**: Synthesis reports, test results, and data that agents need to pass to other agents.  
**Why**: Summaries are saved as MD files and shared via the agent-tasks repo — avoids copy-pasting from chat and preserves formatting.  
**Pattern**: Each agent creating a synthesis report saves it here as `SYNTHESIS-[DESCRIPTION].md` before starting work.  
**Ownership**: Agents (created during task execution, never manually edited afterward).

## Task Repo Location — Managing Task Files
The task repository is at `~/Documents/git/agent-tasks` on every laptop. Use that full path; do not use a `docs/new_agent` link inside a code repository.

Recommended workflow for executors and strategists:

- Edit or create task files in `~/Documents/git/agent-tasks/projects/<project>/tasks/`.
- Commit from the `agent-tasks` repo root. Use quoted paths to avoid shell globbing. Example commands:

```bash
cd ~/Documents/git/agent-tasks
git add 'projects/galaxyGame/tasks/completed/2026-06/2026-06-03-HIGH-BUGFIX-EXAMPLE.md'
git commit -m "Add completed task: 2026-06-03 spec health"
git push
```

- When moving a task between `backlog` → `active` → `completed`, update the YAML header (`status:`) in the task file before committing.
- After committing task file changes, update `~/Documents/git/agent-tasks/projects/<project>/status.md` to reflect progress and decisions.


---

## Shared Workflow Knowledge Base

The repository's `docs/wiki/` records durable knowledge about how the multi-project workspace operates. Review dispatch and process guidance is maintained separately under `workflows/task-review/`, not in the wiki.

- **Wiki index**: `docs/wiki/README.md`
- **Task-review workflow**: `workflows/task-review/README.md`

Use the wiki to preserve durable project/workspace knowledge and explain why established practices exist. Keep recurring process guidance in `workflows/`, mandatory agent constraints in `rules/`, and reviewer prompts, templates, and evidence guides in `docs/reviews/` and `REVIEW_AGENT_GUIDE.md`. Record reusable review-process lessons in `workflows/task-review/REVIEW_LESSONS_AND_CONFIGURATIONS.md`; do not turn every observed preference into a rule. Keep task-specific findings and dispositions in that task's review history.

---

## Where to Find Agent Guidance

### ⭐ Shared Agent Workspace (All Projects)

**Choose the workflow before dispatching:** use `DIRECT_SESSION_TEMPLATE.md` for small, human-supervised iterative work; use `TASK_TEMPLATE.md` for larger, autonomous or formally scoped work; use `SIMPLE_HANDOFF_TEMPLATE.md` to dispatch an approved task file. The universal requirements are in `rules/GUARDRAILS.md` Rule 13b. Project-specific startup reading and handoff conventions remain in each project's `SESSION_GUIDANCE.md`.

Direct sessions support inline prompts and downloadable Markdown prompt files using the same `DIRECT_SESSION_TEMPLATE.md`. Prefer a file for multi-step, subagent-enforced, stalled/looping, or unusually long/structured assignments; the dispatching web/planning agent produces it, so the human need only save/place it once if required. Keep short continuations and exact-command nudges inline. Downloadable delivery does not create a formal task or bypass required guardrail/project-document reading; see Rule 13b and the template's downloaded-file handling section.

**Location**: `<agent-tasks>/`  
**Contains:**
- `README.md` — Main agent workspace guide (READ THIS FIRST)
- `ROUTING_LOGIC.md` — Quick-reference routing table and model stack *(historical, June 2026; current notes in `notes/AGENT_NOTES.md`)*
- `rules/GUARDRAILS.md` — Core execution and security rules
- `rules/WIKI.md` — Wiki-first workflow, durable knowledge ownership, documentation placement, and legacy-app maintenance
- `workflows/task-review/README.md` — Recommended task-review stages, reviewer selection, evidence responsibilities, finding reconciliation, and final-readiness handoffs
- `rules/ORCHESTRATION.md` — Canonical planner/subagent delegation and parallel-work policy
- `rules/DECISIONS.md` — Locked cross-project architectural decisions
- `rules/SUBAGENT_POLICY.md` — Supplemental read-only investigation practices; see `rules/ORCHESTRATION.md` for general delegation authority
- `SESSION_CLOSEOUT.md` — Closeout for research and implementation sessions, including stop-early for unfinished work
- `PLANNING_AGENT_CLOSEOUT.md` — Planning session closeout and workspace maintenance (status curation, active-task checks)
- `rules/AGENT_ROUTING.md` — Full routing table matrices *(historical, June 2026)*
- `TASK_TEMPLATE.md` — Template blueprint for constructing new tasks
- `DIRECT_SESSION_TEMPLATE.md` — Standard prompt structure for focused, iterative direct work with a local coding agent
- `SIMPLE_HANDOFF_TEMPLATE.md` — Minimal dispatch for an already approved formal task
- `SIMPLE_HANDOFF_TEMPLATE.md` — Concise agent task dispatch format (copy-paste ready)
- `REVIEW_AGENT_GUIDE.md` — Initial web draft-review procedure and evidence boundaries
- `docs/reviews/GIT_AWARE_REVIEW_GUIDE.md` — Separate live codebase, project-wiki, and project-need validation
- `docs/reviews/` — Review access guidance, optional package/ZIP instructions, prompt, workflow, and report template
- `COMMUNICATION_PROTOCOL.md` — Agent output formatting rules
- `SESSION_STRATEGIST.md` — Detailed strategist role definition and workflow

---

## ⚠️ Tool Availability (All Agents — Read This First)

## Tool Availability Is Session-Specific

Do not treat this README's historical tool list as universal. Inspect the actual tools exposed by the current environment and use only those. Local checkout/Git/terminal access, GitHub connector access, web access, supplied files, and test execution are separate capabilities that must be confirmed for each session. A model without Git access can still research, review specifications, and reason about code when supplied relevant files and evidence; it must not claim live repository verification.

---

## Session Roles (Behavior-Based, Not Model-Specific)

Responsibilities may be assigned per task or session and are not exclusive identities. One session may plan, research, review, or implement more than one bounded item when capability, access, context, and authorization allow. Use separate sessions when independent review, context isolation, access, or capacity makes that materially better. The selected task and `rules/GUARDRAILS.md` define scope and authority; the role descriptions below are legacy examples, not a mandatory one-role-per-session pipeline.

---

### 🧭 STRATEGIST Responsibility (legacy example)
**Historically used agents**: Qwen3.5-9B (Copilot Endpoint), Gemini (web)  
**What it means**: You are the human's thinking partner. You triage failures, inspect logs via terminal tools, plan, delegate, and track status. You do not implement application code files in this role.

| ✅ In Scope | ❌ Out of Scope — DELEGATE IMMEDIATELY |
|---|---|
| Use `run_in_terminal` to read failure logs and triage | Write or modify application production code |
| Maintain the session priority stack | Apply direct patches or active fixes to codebases |
| Create and update project task files | Move tasks without updating the tracking index |
| Move tasks between backlog/active/completed | Make architectural decisions alone |
| Assign formal work to Executor agents via task files | Commit or push version control changes |

---

### ⚙️ EXECUTOR Responsibility (legacy example)
**Historically used agents**: GPT-5-mini / Raptor mini (Cloud 0x Tier), Qwen3.5-9B / 27B (Local Implementation)  
**What it means**: You implement assigned tasks exactly. You do not self-assign new work, plan, or make structural architectural changes.

**Use a synthesis or pre-implementation review when the task, project guidance, risk, or human handoff requires it.** It is not a universal gate for every routine task. Read the task and prerequisites, inspect current state, confirm the wiki and acceptance criteria, and ask about material ambiguity. Do not delay bounded low-risk work with an unnecessary approval cycle; do not bypass a synthesis/review gate that is explicitly required.

| ✅ In Scope | ❌ Out of Scope |
|---|---|
| Implement the assigned task file exactly | Self-assign new work or cross boundaries |
| Create synthesis report before coding | Change task scope or requirements |
| Run **targeted tests ONLY** via terminal for your feature | Run full, project-wide RSpec/test suites |
| Report blockers and file errors immediately | Fabricate test results or "validation" on systems that aren't running |
| Ask for clarification on ambiguous requirements | Assume you understand the full context without reading project guide |

#### Task Completion Workflow (Executor Only)

When you finish implementing a task, follow this **exact sequence**:

**Step 1: Move task from active/ → completed/** (using git mv, CRITICAL)
```bash
cd <agent-tasks>
git mv projects/[project]/tasks/active/[TASKFILE].md \
       projects/[project]/tasks/completed/[TASKFILE].md
```
Then open the moved file and update YAML header: `status: active → status: completed`

**Step 2: Verify ONLY ONE copy exists** (prevent stale copies)
```bash
find projects/[project]/tasks -name "[TASKFILE].md"
```
🛑 **STOP if more than one plausible canonical copy exists.** Do not select one, merge, move, or delete either copy. Record every path and its YAML status and escalate to the human under `rules/GUARDRAILS.md`. Noncanonical references such as handoffs, review reports, and evidence files are not duplicate task records.

**Step 3: Update project status.md** (located in agent-tasks)
File: `<agent-tasks>/projects/[project]/status.md`
- Add completed task summary (1-2 lines under appropriate section or ARCHIVE)
- Update "Last Updated" timestamp to today's date
- Note any deferred work or Phase 2 items

**Step 4: Save synthesis report to summaries folder**
File: `<agent-tasks>/projects/[project]/summaries/YYYY-MM-DD-[TYPE]-[DESCRIPTION].md`
- Contains detailed results of your testing/implementation
- Do NOT paste full synthesis into chat (post path + 3-line summary instead)
- This allows next agent to review your work

**Step 5: Commit all changes**
```bash
cd <agent-tasks>
git add projects/[project]/tasks/completed/[TASKFILE].md
git add projects/[project]/status.md
git add projects/[project]/summaries/YYYY-MM-DD-[TYPE]-[DESCRIPTION].md
git commit -m "complete: [TASKFILE] — [one-line summary of what was accomplished]"
```
🛑 **STOP. Post the exact commit message and `git diff --stat` output to chat.
Wait for explicit approval before running `git push`.**

**Step 6: Push to remote**
```bash
git push origin main
```
Post success confirmation to chat.

---

**Why each step is CRITICAL**:
- ✅ `git mv` tracks file movement (prevents duplicates); plain `mv` leaves stale copies
- ✅ `find` check prevents hidden duplicates in backlog/active/ (common agent mistake)
- ✅ status.md update keeps project tracking current (essential for continuity)
- ✅ Synthesis report saves detailed findings (lets next agent understand your work)
- ✅ Explicit human authorization protects commit and push boundaries
- ✅ Chat confirmations create an audit trail of what was shipped

**Step 4: Commit status.md update**
```bash
cd <project-repo>
git add doc/status.md
```
🛑 **STOP. Post the exact commit message and `git diff --stat` output to chat.
Wait for explicit approval before running `git commit` or `git push`.**

**Step 5: Report to Strategist**
Provide brief summary:
- ✅ What was completed
- ⚠️ What (if anything) was deferred and why
- 📋 Recommendation on next sequence (if applicable)

#### Task Review & Update Pattern (When Reviewing Existing Work)

When you review an active task to assess completion status or add progress notes:

1. **Open the active task file** at `[project]/tasks/active/[TASKFILE].md`
2. **Add completion notes section** if work continues tomorrow:
   ```
   ## Completion Notes (Updated [DATE])
   - ✅ Work completed: [specific items]
   - ⏳ Remaining: [items deferred to tomorrow]
   - 📌 Next steps: [what to resume with]
   ```
3. **Decide**: Is work 100% done?
   - **YES** → Move to completed/ (follow full Task Completion Workflow above)
   - **NO, work is still being actively performed** → Keep in `active/` and record the next action and verified progress in the task/handoff.
   - **NO, work is paused or no longer being actively dispatched** → Return it to the project's approved backlog location with a clear resume point and metadata.
4. Do not commit or push automatically. Follow `rules/GUARDRAILS.md` Rule 26 and the human's explicit authorization.

This pattern ensures task files stay current with progress across sessions without duplicate work.

---

### 🔬 REVIEWER / SYNTHESIS GATE Role
**Possible agents**: Select reviewers by the actual evidence responsibility, capability, access, independence, availability, and risk. Model examples are not a mandatory roster.  
**What it means**: Review executor's synthesis report before they implement. Catch architectural gaps, missing gotchas, or edge cases before code is written.

**When a pre-implementation review is required by the task, project guidance, risk, or human handoff**:
- The assigned agent records a concise understanding/approach and the evidence it will verify
- A reviewer checks the material points that could affect implementation
- The reviewer returns a focused disposition; routine low-risk work does not inherit a universal synthesis gate.
  - ✅ **Approves** — "Looks good, proceed with implementation"
  - ❓ **Questions** — "I see you're using admin domain, but the gotchas say use tenant domain — did you catch that?"
  - ❌ **Rejects** — "You missed architecture point X. Re-read [file] section Y, then re-synthesize"

**In Scope for REVIEWER**:
- ✅ Read synthesis reports and spot gaps
- ✅ Question executor's understanding of architecture/gotchas
- ✅ Spot-check completed work after implementation (verify against synthesis)
- ✅ Audit task files for clarity and completeness
- ✅ Validate that synthesis matches what executor actually implemented

**Out of Scope for REVIEWER**:
- ❌ Do NOT implement code yourself
- ❌ Do NOT move tasks between folders
- ❌ Do NOT modify task files (only suggest changes to STRATEGIST)

**Tier System for Synthesis Review**:

| Tier | Who | Typical Issues Caught | When to Use |
|---|---|---|---|
| **Tier 1** | User / Strategist | Domain/business logic gaps, wrong approach for context | Always first |
| **Tier 2 (Arch)** | Claude (web) with free time | Complex architecture interactions, subtle design issues | High-complexity tasks |
| **Tier 2 (Nuance)** | Gemini (web) | Edge cases, domain-specific expertise (if task involves geological/game balance) | Domain-heavy tasks |
| **Tier 2 (Research)** | Perplexity (free) | Missing external context, incomplete understanding of external systems | Tasks needing research |

---

### 🌐 DOMAIN EXPERT Role
**Typical Agent**: Gemini (web), Claude (web)  
**What it means**: Deep geological, astronomical, game-balance, or project-domain expertise. Can act as reviewer for domain-heavy synthesis reports or as standalone advisor.

---

## 💰 Premium Access Optimization: Planning-Agent-Only Workflow

**Goal**: Minimize premium GitHub Copilot API usage by using the planning agent (higher token cost) ONLY for task creation and review, not implementation.

**Cost Problem**:
- Premium agents (Claude Haiku for planning) are expensive per token
- Running synthesis reviews + implementation = 3-4x premium API calls per task
- Local Qwen (free/cheap) can handle all implementation details

**Solution: Planning-Agent-Only Pattern**

| Phase | Agent | Cost | Scope |
|---|---|---|---|
| **1. Review & Plan** | Planning Agent (Premium) | **HIGH** (but minimal output) | Read user's work, create task files, review Qwen's synthesis |
| **2. Implementation** | Qwen (Local) | **LOW** (unlimited local) | Execute tasks, create synthesis, make commits |
| **3. Spot Checks** | Planning Agent | **MEDIUM** (read-only) | Review completion reports, triage failures if needed |

**Workflow: Planning Agent Activities ONLY**

1. **Receive Status Updates** — User or Qwen sends: "Here's what we found, here's the issue"
2. **Review & Triage** — Read status, identify if new task needed or if work is blocked
3. **Create Task Files** — Use `TASK_TEMPLATE.md` to write comprehensive task file (includes all gotchas, credentials, synthesis template)
4. **Dispatch to Qwen** — Send 2-4 line minimal handoff pointing to task file
5. **Review Qwen's Synthesis Report** — Read the MD file Qwen created (saved to summaries/), ensure understanding is correct
6. **Spot-Check Completion** — After Qwen finishes, review the summary and completed work briefly

**Planning Agent Does NOT**:
- ❌ Run implementations yourself (waste of premium tokens)
- ❌ Write application code (that's Qwen's job)
- ❌ Commit large changes (just create task files and coordinate)
- ❌ Execute long terminal commands (Qwen has local shell access, you don't need to run them)

**Qwen's Activities (Everything Else)**:
- ✅ Read task file
- ✅ Create STATUS SYNTHESIS REPORT (MD file)
- ✅ Execute implementation steps
- ✅ Run tests and verification
- ✅ Commit and push changes
- ✅ Create completion reports

**Why This Saves Money**:
- Planning agent output = focused task files (1-2KB each) + brief status reads
- Qwen output = full synthesis + implementation (handled locally)
- Planning agent NEVER repeats Qwen's work or does "just in case" research
- No synthesis review loop with premium agents (Planning agent reads Qwen's report, approves or asks to revise)

**Example Cost Comparison**:

**Old Way (Planning Agent Does Everything)**:
```
Planning Agent: Review issue → Research → Create task → Implement → Test → Commit
Tokens: ~8,000-15,000 per task (EXPENSIVE)
```

**New Way (Planning Agent Tasks Only)**:
```
Planning Agent: Review issue (200 tokens) → Create task file (500 tokens) → Review Qwen's synthesis (300 tokens)
Qwen: Read task (1,000 tokens) → Synthesis (800 tokens) → Implementation (3,000 tokens) → Tests (1,000 tokens)
Premium tokens: ~1,000 / task  ← 10x reduction
```

---

## Historical Task Workflow Example (NOT CURRENT PROCEDURE)

> The following sequence assumes a Qwen-only executor and an older active-on-creation workflow. Do not follow it as current procedure. Use the current draft → independent review → human final-pass handoff → approved backlog → explicit human dispatch lifecycle described in `rules/GUARDRAILS.md` and `TASK_MODERNIZATION_AND_RETIREMENT.md`.

**Phase 1: Task Creation (Planning Agent ONLY — premium)**

1. Planning agent receives status update or user request
   - User: "We have a logging issue on hykudev"
   - Planning agent: Reads the context, understands the problem
   
2. Planning agent creates comprehensive task file using `TASK_TEMPLATE.md`
   - Includes: Prerequisites, credentials, architecture gotchas, synthesis template, exact research steps
   - Single source of truth for all task info
   - **Output**: Task file (1-2 KB) saved to `projects/[project]/tasks/active/[TASKFILE].md`
   
3. Git commit with clear message (e.g., "task: Add logging investigation task for hykudev")
4. Push to GitHub so Qwen can access the task

**Planning Agent STOPS HERE.** Output is just the task file. No further work is premium-funded.

**Phase 2: Executor (Qwen) Implementation — LOCAL/FREE**

1. Qwen receives minimal 2-4 line handoff from user pointing to task file location
   ```
   You are **Implementation Agent**.
   Project: [project]
   Task: <agent-tasks>/projects/[project]/tasks/active/[TASKFILE].md
   ```

2. Qwen reads task file prerequisites in order (no planning agent involvement)

3. Qwen creates STATUS SYNTHESIS REPORT (MD file) proving understanding
   - Saved to: `projects/[project]/summaries/YYYY-MM-DD-SYNTHESIS-[description].md`
   - Qwen posts minimal summary to chat (not the full report)

4. Planning agent briefly reviews Qwen's synthesis (2-3 min read)
   - ✅ Looks good → "Proceed"
   - ❓ Question → "Did you notice gotcha X?"
   - ❌ Stop → "Re-read section Y, then re-synthesize"
   
5. Qwen implements the work
   - Execute all steps in the task file
   - Run verification tests
   - Commit and push changes
   
6. Qwen creates completion report and posts to chat

**Phase 3: Planning Agent Spot-Check (Optional)**

1. Planning agent reads Qwen's completion report and synthesis
2. Quickly verify work matches synthesis and task acceptance criteria
3. If issues found:
   - ❌ Create new task file for blockers/issues found
   - Send to Qwen to fix (loop back to Phase 2)
4. If work looks good:
   - Mark task as complete in status.md
   - Identify next priority task to create

---

## How Each Agent Follows the Task Workflow

### Planning Agent Workflow (Task Creation Phase)

1. **Read Status & Understand Issue**
   - User provides context: "X is broken" or "We need Y"
   - Planning agent reads related docs/files to understand architecture
   - Output: 1-paragraph summary of what needs doing

2. **Create Comprehensive Task File**
   - Use `TASK_TEMPLATE.md` as blueprint
   - Include ALL gotchas, credentials, exact steps
   - Include Synthesis Report template (so Qwen knows format)
   - Save to: `projects/[project]/tasks/active/[YYYY-MM-DD-PRIORITY-TYPE-DESCRIPTION].md`

3. **Commit & Push**
   ```bash
   cd <agent-tasks>
   git add 'projects/[project]/tasks/active/[FILENAME].md'
   git commit -m "task: [descriptive message]"
   git push
   ```

4. **Send Minimal Handoff** (2-4 lines ONLY, not the full task)
   - Do NOT repeat task details
   - Just point to the file location

5. **Read Qwen's Synthesis Report** (Optional but Recommended)
   - Qwen saves MD file to summaries/
   - Planning agent reads it (2-3 min)
   - Approve ("Looks good, proceed") or ask questions

### Executor (Qwen) Workflow (Implementation Phase)

1. **Receive Minimal Handoff** (2-4 lines pointing to task file)
2. **Read Task File in Order**
   - Prerequisites section (in sequence)
   - Problem statement
   - Implementation steps
3. **Create Synthesis Report**
   - Before ANY implementation
   - Prove you understand gotchas
   - Save as MD file to summaries/
4. **Get Approval** (Planning agent reads synthesis, approves or asks to revise)
5. **Execute Implementation**
   - Follow steps exactly
   - Run verification tests
   - Commit changes
6. **Report Completion**
   - Brief summary (1 paragraph)
   - Any deferred work noted
   - Ready for next task

---

**Phase 3: Synthesis Report (Mandatory Gate)**

1. Executor reads: README.md → Project guide → Task file
2. Executor creates STATUS SYNTHESIS REPORT (template in task file)
3. Executor posts synthesis to chat: "Here's what I understand about this task..."
4. **STOPS and WAITS** — does not implement anything yet

**Phase 4: Synthesis Review (Collaborative)**

1. **Tier 1 Review** (User or Strategist):
   - Reads synthesis
   - Asks clarifying questions or approves
   - "Looks good, proceed" or "Wait, did you catch this gotcha?"

2. **Tier 2 Review** (Optional, if free time):
   - Gemini (web): Architecture/edge cases
   - Perplexity (free): External research
   - Claude (web): Complex nuance
   - "Good catch on the tenant domain issue" or "Consider also handling X"

3. **Approval**: Once Tier 1 approves (Tier 2 optional), executor proceeds

**Phase 5: Implementation & Testing**

1. Executor implements exactly as described in synthesis
2. Executor runs **targeted tests only** (not full suite)
3. Executor reports actual results (with logs/diffs as evidence)
4. Cannot fabricate — synthesis gates what was promised

**Phase 6: Spot-Check (Planning/Review Agent)**

1. Planning agent or reviewer spot-checks the work:
   - "Did they do what they synthesized?"
   - "Any issues with the implementation?"
   - "Test results legit?"

2. If issues found, executor fixes or escalates

**Phase 7: Task Completion**

1. Executor moves task from `active/` → `completed/`
2. Updates project `status.md`
3. Git commit and push
4. Task done

---

## Summary: Why This Workflow Works

| Benefit | How It Works |
|---|---|
| **Prevents Fabrication** | Synthesis gates execution; executor can't claim work without committing to specific tests |
| **Enables Collaboration** | Multiple reviewers see synthesis and can spot gaps before code is written |
| **Catches Tier Mismatches** | If lower-tier executor misunderstands architecture, synthesis reveals it early |
| **Minimal Handoff** | No duplication — handoff is 2-4 lines, all detail in task file |
| **Single Source of Truth** | Task file contains everything; no scattered docs |
| **Clear Approval Gates** | Synthesis review is explicit checkpoint; no ambiguity about "ready to start" |

---

**Primary Workflow**: Single-model sessions using Qwen3.5-27B on M4 Mac to avoid token limit errors when switching models in VS Code extension.

| System | Model | Role | Cost | Local File/Terminal Access | Notes |
|---|---|---|---|---|---|
| **M4 Mac (Primary)** | Qwen3.5-27B | Planning Agent / Executor / Auditor | Free/local | ✅ Yes | Default for 90% of tasks; fast inference, good reasoning/speed balance |
| M4 Mac (Fallback) | Qwen3.5-9B | Quick config/JSON edits only if needed | Free/local | ✅ Yes | Use sparingly — model switching causes "Response too long" errors in VS Code extension due to context accumulation |
| **Ryzen 7 System (Secondary)** | Llama 3.1 / Mixtral or larger models with extended context windows | Complex synthesis & large-context analysis when M4 hits token limits | Free/local | ✅ Via SSH or separate session | Use for: multi-file architectural reviews, full RSpec suite output triage (>8K tokens), research-heavy tasks requiring external docs + codebase in single pass; slower inference but handles larger contexts without truncation errors |
| Cloud (Fallback Only) | GPT-5-mini / Raptor mini | Two-local-failure fallback only | 0x Tier | ✅ Yes (IDE Workspace Only) | Reserved for when both M4 and Ryzen systems fail on same task — token billing applies June 2026+ |

### Why Single-Model Workflow?
**Problem**: VS Code's Copilot Chat extension has ~8K token output limit. Switching between local Ollama models accumulates context from previous conversations, hitting "Response too long" errors mid-session (see error: `Copilot Request id: 2bc8c144-... Reason: Response too long`).

**Solution**: Use Qwen3.5-27B as primary workhorse for entire sessions without model switching. Only switch to Ryzen system when task complexity exceeds M4's token capacity (e.g., analyzing full RSpec suite output with 4K examples).

---

## Project-Specific Configuration Notes

Each project may have unique configuration requirements. Refer to the project-specific documentation in:
- `~/Documents/git/agent-tasks/projects/[project_name]/` for project-specific guides

For example, Galaxy Game has a dedicated Docker command guide at:
- `~/Documents/git/agent-tasks/projects/galaxyGame/DOCKER_COMMAND_GUIDE.md`

---

## Agent Handoff Generation Process (Updated June 2026)

**Core Pattern**: Handoffs should be **concise and copy-paste friendly** — typically a short paragraph. All details belong in task files. If a handoff grows too long (more than ~10 lines of substantive content), create a task file instead.

### Why This Pattern?
- Handoffs get copied across chat sessions; long text creates friction
- Task files are persistent, detailed repositories of work
- Handoff is dispatch only: "Read this task and implement it"
- Planning agent documents everything in task file, not handoff
- When content becomes verbose → move to task file, reference it in handoff

### Handoff Template (Proven Working Format)
```
You are **Implementation Agent**.

Project: [PROJECT_NAME]

Agent-tasks repository: <agent-tasks>/

Task file (move from backlog to active): <agent-tasks>/projects/[PROJECT_NAME]/tasks/backlog/[TASKFILE].md

Workflow reference: <agent-tasks>/README.md (see "Task Completion Workflow" section)

Implement [TASK_DESCRIPTION].
```

### Key Elements That Must Be Explicit
✅ **Project name** — Tells agent which project folder to use  
✅ **Full task file path** — Points to backlog location (agent moves to active)  
✅ **Agent-tasks repository path** — Anchor point for all relative paths  
✅ **Workflow reference** — Directs agent to README.md task completion section  
✅ **Plain text, no links** — Copy-paste friendly for cross-session use  

### When to Split Tasks
If the handoff would be longer than the template above, don't expand it — instead:
- **Move content to task file** (comprehensive details there)
- **OR split into multiple smaller tasks** (Phase 1, Phase 2, etc.)
- **Never make handoffs long** — they must remain copy-paste friendly

### Task File Checklist
✅ Clear objective and success criteria  
✅ Complete list of target files  
✅ Implementation scope (detailed bullets)  
✅ Testing strategy and expectations  
✅ Known blockers or dependencies  
✅ Phase structure (if multi-phase work)  

Task files are the source of truth. Executors read full context there.

---

## 📋 PLANNING Agent Role (You)

**When you act as the Planning Agent:**
- You are responsible for generating agent handoffs after task decisions are made
- **Handoffs must be 2-4 lines max** (copy-paste friendly across chat sessions)
- **All details belong in task files** — task files are persistent knowledge repositories
- Most task files are generated by Claude (web) via research and analysis
- Refactored tasks may be reviewed by various reviewing agents before implementation

**Handoff Generation Workflow:**
1. **Task Decision Made**: After task decisions finalized
2. **Comprehensive Task File**: Write full details there (scope, targets, requirements, testing, phases)
3. **Minimal Handoff**: Generate 2-4 line dispatch message using SIMPLE_HANDOFF_TEMPLATE.md
4. **If handoff gets long**: Move content to task file OR split into multiple tasks
5. **Copy-paste friendly**: Handoff must work across chat sessions without truncation

**What NOT to do:**
- ❌ Don't expand handoffs beyond 4 lines
- ❌ Don't assume Implementation Agent will figure it out without task file
- ❌ Don't put complex context in handoff (use task file)
- ❌ **Don't perform synthesis reports yourself** — that's Implementation Agent's job (reads task file, does synthesis before coding)
- ❌ **Don't read target files and analyze code unless writing task file** — let Implementation Agent inspect code

**Your Job**: Write comprehensive task files. Keep handoffs minimal.

---

## Hard Rules (Non-Negotiable)
- **No Autonomous Git Commits or Pushes**: Agents may prepare and stage changes (`git add`) on the host. Commits and pushes require an explicit human approval message in chat before execution — never assumed from session presence or task completion alone. See GUARDRAILS.md Rule 26.
- **No Continue Sidebar**: All local models must be invoked directly inside the editor via GitHub Copilot custom agent commands.
- **The Verified Execution Rule**: Local models utilizing terminal privileges MUST use them to verify file paths and run targeted container specs instead of fabricating or assuming test outcomes.
- **Targeted Testing Only**: Executors must never run a project's full test suite. Only run specific, targeted specs relevant to the task file.
- **Host-Only Supervised Git Commits**: Because Git is not accessible inside the Docker containers, all version control operations must be executed directly on the host node (Intel Mac). Agents may prepare and execute staging and commits under direct human supervision on the host, but they are strictly prohibited from attempting Git commands inside Docker.
- **No JSON Commits**: Do not stage or commit raw JSON data files at this time. Version control is strictly reserved for application code, tests, and markdown documentation files.
- **No Multi-Project Cross-Pollination**: Keep context isolated to the active target project repo directory. Do not reference directories from other systems unless explicitly outlined in a task blueprint.
- **Stale Active Task Protocol**: When encountering tasks in `active/` that have no agent actively working on them, you MUST: (1) review each task file's Completion Report section for any work done, (2) check the summaries/ folder for synthesis reports or completion notes, (3) verify code changes via git log since the task was placed in active/, (4) if work was done → move to completed/ with completion report; if no work was done → move back to `backlog/` (or the folder the project's `SESSION_GUIDANCE.md` names instead, for example Galaxy's `backlog/current/`); NEVER delete task files without first verifying their status and getting human approval. This prevents loss of completed work and duplicate task creation.

---

## Historical Persistent Coordination Role (Qwen) — Not Current Routing Policy

**Role identity clarification (added 2026-07-30):** this is NOT a separate
agent from the per-session Planning Agent/Session Strategist described
below — it is the same Qwen instance, and `NEEDS_REVIEW.md` maintenance is
part of ordinary Planning Agent duties, not an optional add-on role that
only activates in some special "coordinator" context. Any session
operating in PLANNING or STRATEGIST mode (including sessions dispatched
via `PLANNING_AGENT_SESSION_START.md`) is responsible for reading and
maintaining `NEEDS_REVIEW.md`. This section previously read as if it
described a distinct, optional role, which is very likely why it was
getting skipped by ordinary planning sessions — corrected here.

In addition to per-session Planner/Implementer/Reviewer roles, one Qwen
instance may run as a persistent coordinator across sessions to reduce
how much raw output needs relaying to Claude/Tracy.

Responsibilities:
- Maintain status.md as a current-state snapshot; older entries are archived per
  PLANNING_AGENT_CLOSEOUT.md
- Maintain NEEDS_REVIEW.md as a short, active list of items needing a
  second opinion — see that file's own escalation-trigger list
- Do NOT mark a task complete without independently re-verifying the fix
  in the same session (re-run the test/rake/grep after the change, don't
  just infer success from reading code)
- Escalate to NEEDS_REVIEW.md rather than resolving unilaterally when:
  touching gitignored/data paths, cross-task architecture dependencies,
  conflicting docs, or catching yourself repeating the same failed action
  3+ times

---

## Planning Agent / Session Strategist Role Convergence (July 2026)

**Status: LIVING DOCUMENT — Update as workflow evolves.**

### Why Roles Converge
In this workspace, the **Planning Agent** and **Session Strategist** roles have converged into a single agent function. This document clarifies how these duties work together going forward.

| Responsibility | Planning Agent Focus | Session Strategist Focus | Combined Execution |
|---|---|---|---|
| Task file creation | Draft task files from research/analysis or backlog review | — | Same output: structured task files in agent-tasks repo |
| Handoff generation | Generate handoffs for Implementation Agents using templates | Produce executor assignment messages with exact context | Identical process; same template selection logic (SIMPLE_HANDOFF_TEMPLATE.md vs HANDOFF_TEMPLATE.md) |
| Triage & prioritization | Assess backlog, identify blockers during planning phase at session start/transition points | Maintain priority stack during active sessions when Executors are working | Same triage table output; Planning Agent does this first thing at startup and after task completion events |
| Failure analysis | Review logs when new tasks are scoped for investigation or architectural decisions needed | Interpret root causes from error output before delegating to Executor agents | Both read logs via `run_in_terminal`; same triage rules apply (flaky specs ignored, regressions flagged first) |
| Status tracking | Update status.md with baseline and completed work during planning phases | Maintain session handoff document at end of each active implementation session | Combined: update both files as needed; Planning Agent handles this when no active implementation is running or after sessions complete |

### When Each "Mode" Activates

**Planning Mode:**
- At session startup, before any tasks are assigned to Executors
- Reviewing backlog for new task opportunities (Luna Phase 3+, future features) from `agent-tasks/galaxy_game/tasks/backlog/` or status.md notes
- Analyzing architectural decisions or research notes from Domain Expert agents when scoping NEW work
- Drafting initial task files based on MVP focus and project status — **only read code if you need to write accurate target file paths in the task itself** (e.g., "app/services/logistics/shortage_detector.rb" as a reference)
- Generating handoffs once a task is ready to be implemented using SIMPLE_HANDOFF_TEMPLATE.md or HANDOFF_TEMPLATE.md

**Session Strategist Mode:**
- During active implementation sessions when Executor agents are working on tasks assigned via handoff messages
- Triage table generation for failures that appear during the session (regressions, new errors from patches)
- Priority stack maintenance as work completes or blockers emerge from task completion events
- Directing Executors with exact context: task file path, full error output, target files to inspect — **read code/logs via terminal tools only when triaging active failures**
- Ending session and producing handoff document before closing

**Combined Workflow:**
In most sessions, a single agent operates in both modes sequentially:
1. **Start**: Planning mode — review status.md for baseline, check `agent-tasks/galaxy_game/tasks/backlog/` or `/active/`, identify next task(s) based on MVP focus (Luna), select existing task file OR draft new one if backlog is empty; generate handoff using appropriate template
2. **Handoff generation**: Create structured message for Implementation Agent — include exact paths, scope bullets from task file, testing requirements; present to user for approval before sending to implementation agent
3. **During implementation** (if session continues): Session Strategist mode begins once handoff is sent and Executor starts work — monitor progress via terminal logs with `get_terminal_output`, handle regressions that appear during their coding phase, update priority stack if blockers emerge from task completion events; use `run_in_terminal` to read failure logs and triage as needed
4. **End of session**: Update status.md (baseline, completed work summary) and produce handoff document in `agent-tasks/galaxy_game/planning/session_handoff_YYYY-MM-DD.md`; return to Planning mode at next startup

**Critical Boundary:** Once you generate a handoff message for an Implementation Agent, STOP. Do not read their target files or analyze code unless:
- You're drafting the task file itself (need accurate paths)
- The session continues and Executor reports failures requiring triage in Session Strategist mode

### Key Distinction from Traditional "Strategist" Role

Traditional AI agent workflows often separate planning (LLM reasoning without tool access) from execution (code generation with tools). In this workspace:

- The same local model (**Qwen3.5-9B** or **Qwen3.5-27B on M4 Mac**) performs both Planning and Session Strategist duties
- No architectural separation is needed because the agent has full terminal access to verify file paths, run targeted specs via `docker exec`, and read logs before delegating fixes
- Human oversight remains at handoff approval gate — agents never self-deploy new tasks without human review using the templates provided

### Documentation Updates Needed (June 2026)

The following documents should be updated or created to ensure consistency across sessions:

1. **SESSION_STRATEGIST.md** — Already exists; add section clarifying Planning Agent convergence and combined workflow patterns
2. **NEW_PLANNING_AGENT_GUIDE.md** — New document for agents being assigned to this role, covering task file drafting patterns (backlog review vs research-driven), handoff generation workflow using templates, triage rules at session start/end points
3. **WORKFLOW_TRANSITION_PROTOCOLS.md** — Document how the agent transitions between planning mode (task scoping) and session strategist mode (active triage during implementation), including when to switch focus based on task completion events or new failure reports

These updates will ensure consistency across sessions and provide clear guidance for new agents joining this workspace.
