# Human Workflow Guide
**Audience**: You, the human coordinating agents across projects and laptops
**Based on**: the original Galaxy Game `docs/agent/WORKFLOW_README.md` (March 2026), updated for the current agent-tasks workflow

> **Doc maintenance rule:** this guide uses role names only. Do not add model names here. Which model is good for what changes often; current notes live in `notes/AGENT_NOTES.md`.
> This is a reminder for you, not a rule file. If it disagrees with `rules/GUARDRAILS.md` or the closeout files, those win.

---

## Responsibilities and session assignments

Planning, research, implementation, technical review, specification review, Git-aware review, and final readiness checking describe **responsibilities or workflow checkpoints**, not exclusive agent identities. One agent or session may perform several responsibilities when it has the required capability, access, context, and authorization. Do not require a new session merely because the work moves to another responsibility.

Choose and combine available models to make effective use of their different strengths. Assignment should consider task requirements, actual tool/repository access, context capacity, availability, cost, reliability, and the amount of coordination or evidence handoff required. Model names and current preferences belong in dated notes, not as fixed workflow rules.

Reassess the assignment as the work progresses. The human may choose another model or tool based on the task's urgency, how quickly the result is needed, current availability, cost, or whether the assigned agent is making useful progress. If an agent— including a local model such as Qwen—repeatedly struggles, stalls, or produces weak results, treat that as a signal to change course rather than retry indefinitely. Possible responses include switching to a more capable or better-fitting model, moving to another tool/environment with the required access, giving the agent missing context, starting a clean session when context has become a problem, or splitting the work into smaller bounded tasks. Difficulty may indicate that the task is too broad, too complex for the local model currently being used, or dependent on expertise/context it does not have. Diagnose which is most likely; do not assume every stall is merely a context-window problem. The human makes the assignment and escalation decision.

Access changes the evidence an agent can independently inspect:
- An agent with local or Git access can inspect the checkout, paths, code, history, and repository guidance directly.
- An agent without Git access can still research, draft, reason about supplied code, review specifications, or perform technical analysis. It may need source files, excerpts, logs, or examples supplied and may require additional back-and-forth.
- Supplied material is evidence supplied to the agent, not proof that it independently inspected the live repository. State the boundary clearly and arrange a Git-aware verification when the task requires it.

Different review responsibilities may receive different dispositions because they assess different criteria and evidence. Preserve the distinct review coverage; do not treat the difference as a hierarchy of agent worth or a restriction on what an agent may do elsewhere in the workflow. Independent review must remain genuinely independent where required, but it does not impose a blanket one-role-per-session or one-agent-per-check rule.

---

## How a session works

```
You talk to the local planning agent (local)
  └─ Does research, reads status.md, prepares suggested work
  └─ Hands to web agent 1 (review/draft agent) for high-level review and task file draft
       └─ Web agent 1 drafts task files, reviews context, suggests improvements
       └─ You bring draft back to local planning agent
  └─ Local planning agent proofs the draft, adjusts for codebase accuracy, updates paths and context
       └─ (Optional) Hands adjusted draft to web agent 2 (final reviewer) for second opinion
       └─ Web agent 2 reviews the codebase-adjusted version
  └─ Local planning agent finalizes task and writes dispatch prompt
       └─ You dispatch to implementation agent (local with repo access, or web agent with commands)
            └─ Implementation agent does the work, commits/pushes or reports progress
            └─ You bring results back to planning agent
  └─ Local planning agent updates status and writes session handoff
  └─ You commit and push (from the laptop where work lives)
```

**Workflow pattern (illustrative, not mandatory):** Combine planning, drafting, research, reviews, repository verification, and implementation across whichever available sessions best meet the requirements. A single session may cover multiple steps; additional agents are useful when they add independent perspective, needed access, capacity, or specialist capability. A session without Git access may need supplied files and follow-up exchanges for code-level work. Keep evidence boundaries explicit and verify repository-dependent claims against the actual checkout.
---

## Starting a planning session

Give it, in this order:
1. The role: "local planning agent" or "planning agent" (same role, emphasizes it runs locally)
2. Which project.
3. It reads `PLANNING_AGENT_SESSION_START.md`, then `PLANNING_AGENT_CLOSEOUT.md`, then `notes/AGENT_NOTES.md`.
4. The most recent session handoff: `projects/<project>/handoffs/<agent>/<date>-<type>-CLOSEOUT.md`.
5. **Which web agents are available today** (including whether Copilot is available for WVU/Samvera work).
6. Your priority for the day.

**Local planning agent responsibilities:**
- Research and triage
- Read and curate `status.md`
- Prepare suggested work
- Coordinate with web agents for drafting and review (see "Drafting task files with web agents" below)
- Verify codebase context and paths (web agents may miss implementation details)
- Finalize tasks and write dispatch prompts
- Update `status.md` and session handoffs
- Track available agents and suggest pairings based on project and context needs

Before you start, check:
- `git status --short` and `git log --oneline origin/main..HEAD` on the machine running this session.
- Which laptop holds work that is not on origin (see "Several laptops" below).
- Project-specific startup is in `projects/<project>/SESSION_GUIDANCE.md`.
- See `docs/FREE_MODELS_EVALUATION.md` for available models and ongoing evaluation framework for open-source projects.

---

## Dispatching a task

- **You choose the agent at dispatch.** There is no fixed ladder. Pick by task size, cost, capability and how watched it needs to be.
  - **For WVU/Samvera projects:** Use Claude or web agents for primary drafting. Consider GitHub Copilot (experimental) as a **paired verification agent** if available: verification pass on task files before final dispatch, second opinions, codebase accuracy checks. This helps evaluate Copilot's capabilities.
  - **For open-source projects:** Use Claude (primary) or other web agents. Planning agent will research current model capabilities online (LLM Arena, HN, release notes, Reddit) and recommend trying new models as experiments, especially for complex reasoning or code analysis tasks. Track results in the evaluation log with both internal findings and external evidence.
  - **For other projects:** Use web agents (Claude preferred for drafting, others for review/brainstorming)
- Paste the prompt from `SIMPLE_HANDOFF_TEMPLATE.md` (or the task's own Agent Dispatch Interface), with the path placeholders filled for the machine that runs it.
  - Paste the **task file path, not its contents.**
- Step 0 of the prompt moves the task from `backlog/` to `active/`. If the task has `resume: true`, the agent reads its Progress / Resume block first and continues.
- The synthesis report is saved as a file in `summaries/` before any implementation, and chat is for questions.
- Two attempts at a fix, then stop and bring it back to the planning agent for re-diagnosis.

---

## Drafting task files with web agents

Task files are often drafted collaboratively: local planning agent researches, web agent drafts, local agent verifies codebase details.

**Pattern (typical):**
1. **Local planning agent** prepares context (problem, acceptance criteria, blockers, known gotchas)
2. **Web agent 1** (draft agent) creates initial task file from the context, filling in high-level structure
3. **Local planning agent** proofs the draft:
   - Verifies file paths exist and are accurate
   - Confirms method names, class names, and implementation details
   - Adjusts for codebase-specific conventions
   - Updates dispatch interface with correct paths
4. **(Optional) Web agent 2** (final reviewer) reviews the codebase-adjusted version for clarity and completeness
5. **Local planning agent** finalizes and is ready for dispatch

**Why this works:**
- Web agents are good at high-level structure and writing
- Local agents have repo access and catch path/name errors
- Two web agent passes (draft + review) catch writing and clarity issues
- Reduces back-and-forth and speeds up task file quality

**Commands for steps:**
- Web agents: You hand them text or pasted context; they draft
- Local agent: `git ls-files`, `grep`, `find` to verify paths; reads code to check names and conventions

---

## When a session ends

| Situation | What happens |
|---|---|
| Task finished (implementation agent) | Agent follows `SESSION_CLOSEOUT.md`: one Session Log entry in `status.md`, task moved to `completed/`, only its own files touched. Results come back to planning agent. |
| Stopping unfinished; someone else will pick it up | **Stop early** (`SESSION_CLOSEOUT.md` section 2a): agent updates task's Progress / Resume block, sets `resume: true`, moves it to `backlog/`, writes one `INCOMPLETE` line in `status.md`. Results come back to planning agent. |
| Paused at a usage limit and the same session will come back | Nothing moves. The task stays in `active/`. A missing closeout means paused, not abandoned. |
| Planning session (local planning agent) | `PLANNING_AGENT_CLOSEOUT.md`: inventory, research, prepare suggested work, coordinate with web agents, update `status.md`. Local agent commits and pushes changes. Handoff file created in `handoffs/haiku-copilot/` or agent-specific folder. |

A session never cleans up another session's files. The local planning agent does maintenance and curation, with the human's approval.

---

## Approved backlog organization

`tasks/backlog/current/` is the default destination for approved tasks that can be dispatched independently.

Use a separate workstream/phase folder only when several related tasks need to be grouped and dispatched in a deliberate sequence. Each such folder must have a `README.md` that defines its purpose, scope, prerequisites/dependencies, exact dispatch order, and deployment/release sequence or checkpoints. The README is the authority for sequencing; do not infer order from folder names, dates, priority, or listing order. Do not create a phase folder solely to categorize one standalone task.

**Every implementation task gets its own feature branch.** For repositories established on the standardized version-transition workflow, follow [`rules/BRANCH_LIFECYCLE.md`](rules/BRANCH_LIFECYCLE.md): create task branches from verified `develop`, integrate reviewed work into `develop` only after explicit human approval, and treat promotion to `main` as a separate release decision. For repositories not established on that workflow, follow the exact base and integration path documented in project guidance; do not require creation of `develop`, invent a transition, or assume `main` is the correct base merely because `develop` is absent. Record the exact base branch and SHA, integration target, and release target in the task, then re-verify before editing. A phase README may coordinate integration but does not replace per-task branch creation.

### Development and review paths

**Development and review path** — Implement every task on its own feature branch from the exact starting/base branch named in the task. The task and project guidance define the review environment and integration target; do not assume a standalone task may be implemented directly on `develop`. Verify locally, then follow the specified review path. Commit, push, merge, switch shared environments, or deploy only with the required human/project authorization. A phase README may coordinate integration, but it does not waive per-task branch isolation.

**Local development/test data is disposable by default.** Local development and test databases, Fedora repositories, Solr indexes, caches, and similar generated environment data may be cleared, recreated, or reimported when needed. Do not impose production-style backup, preservation, or restore requirements for data the project owner has identified as disposable. This does not authorize destructive operations against production, staging, shared environments, or another person's data, and it does not override an explicit task restriction against stopping/recreating a running stack or modifying its volumes. Verify the intended local environment before destructive operations.

Keep the implementation unit small. A self-contained change—such as a focused CSS fix—that can be implemented and verified independently belongs in `current/`, even if it contributes to a larger feature. A workstream/phase is how we keep a larger feature or area of work organized as a coherent whole; it is not one large assignment for a single implementation agent and it is not a batch-dispatch instruction. Keep related work together under a clear workstream README that explains the feature outcome, scope, architecture/context, dependencies, task sequence, integration and verification gates, and release sequence. Then split execution into small, focused tasks, each with one bounded objective, explicit files/scope and exclusions, concrete acceptance criteria, and its own verification commands. Each task must be independently executable and verifiable by one suitable agent (including Qwen/local execution) without requiring that agent to pair with another agent to finish it. If a task cannot be completed independently, narrow it or make the real prerequisite explicit; do not hide multi-agent coordination inside an oversized task. Dispatch one bounded task at a time, review its result, and then move to the next dependent task. Grouping tasks in one workstream does not mean dispatching them together. Only identify tasks for parallel dispatch when they are genuinely independent and the human deliberately chooses parallel execution.

GalaxyGame is the current example of phase-based grouping. This is not a requirement to use phases in every project. Other projects may use the same pattern when their work genuinely needs coordinated sequencing. Preserve an existing project's documented layout unless the owner approves changing it.

Drafts remain in `tasks/backlog/drafts/` through independent review and the human's final review. Reviewer GO is a recommendation, not promotion authorization. When satisfied with the revised task, the human sends it to the designated final checker with the final-pass prompt. The checker may be the planning-session agent or a separate session. **That handoff is the human's explicit approval to promote this task if it passes.** The final checker owns the readiness checklist and performs the `git mv` plus `status: draft` → `status: backlog` update on PASS. No second approval is required. If a genuine blocker remains, the task stays in drafts and the checker reports the exact issue. Reviewers do not promote tasks as part of their review assignment.

For the recommended review sequence and lessons, see [`workflows/task-review/README.md`](workflows/task-review/README.md). Mandatory authority, independence, and readiness gates remain in [`rules/GUARDRAILS.md`](rules/GUARDRAILS.md). For planner/subagent delegation, see [`rules/ORCHESTRATION.md`](rules/ORCHESTRATION.md).

## Task lifecycle

```
Planning agent writes the task      → backlog/drafts/ (status: draft)
Independent review + human review   → revised draft
Human final-pass handoff            → designated final check + promotion on PASS
                                     → backlog/current/ by default, or documented workstream/phase folder
Task is assigned                    → active/       (git mv, status: active)
Session stops unfinished            → original approved backlog folder (resume: true, Progress / Resume filled in)
Work finished and verified          → completed/    (completion report added)
```

Use `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md` for the final-pass handoff. The prompt's assignment fields must identify the exact task, project checkout, source, and destination.

Exactly one copy of a task file exists at any time. If you find two, nobody moves or deletes anything until you decide.

---

## Session handoffs

At the end of a long or important session, the planning agent (or web agent) writes one and **you commit it**, because a file that exists only in chat is invisible to your other laptops.

Path: `projects/<project>/handoffs/<agent>/<date>-<type>-CLOSEOUT.md` (`<agent>` is one subfolder per agent, for example `claude-free-web`)

A good handoff has: current state (verified or reported), what landed with commit hashes, what is open, decisions waiting on you, known pre-existing problems, files touched, and the first thing to do next session. Galaxy handoffs also carry the test baseline.

To start fresh: give the next session the handoff path, not a pasted copy.

---

## Several laptops

- Work lives in each laptop's clone until you push. Before trusting a status line, check `git log --oneline origin/main..HEAD` on the machine that did the work.
- Anything another session needs to read goes into the repo and is committed. Chat and downloads do not travel.
- Paths in prompts use `<agent-tasks>` and `<galaxyGame>` placeholders. Fill them for the machine that runs the task.

---

## How web agents hand you changes

Set out in `WEB_AGENT_SESSION_START.md`, "Handing over changes". In short: a whole file → a finished file; a small edit → one command or exact text; edits across files or needing the repo read → a prompt for an implementation agent. No scripts unless you ask. One request at a time, and you check `git diff --stat` before anything is committed.

---

## Request prefixes (carried over from the original guide)

Optional. They keep the planning agent focused. Not written down elsewhere in agent-tasks.

| Prefix | Use for | Example |
|---|---|---|
| `REVIEW:` | Analyze and give feedback | `REVIEW: backlog for overlaps` |
| `PLAN:` | Strategy or roadmap | `PLAN: next phase after the test restoration` |
| `CREATE TASK:` | A task file and its dispatch prompt | `CREATE TASK: fix shell printing spec` |
| `TRIAGE:` | Analyze a failure log | `TRIAGE: [paste output]` |
| `HANDOFF:` | Session handoff document | `HANDOFF: end of session` |

---

## Project-specific details (not repeated here)

- Galaxy Game: nightly full-suite run, test-log checks, the Docker host↔container paths and mount order, and the critical rules are in `projects/galaxy_game/SESSION_GUIDANCE.md`.
- Tool setup notes from the March 2026 guide (not re-checked): Copilot agent mode needs `chat.agent.enabled`, and an update can reset it. Agent terminal access is for local development only, never production or staging.

---

## Common mistakes

- **Skipping web agent review on task file drafts.** Two passes (draft + review) catch issues faster than one long back-and-forth.
- **Not verifying paths after web agent draft.** Web agents may use plausible paths that don't exist. Local agent must proof.
- **Skipping the handoff.** Context is lost and the next session starts from scratch.
- **Pasting a task's contents instead of its path.** The agent can read the file, and pasting wastes tokens.
- **Approving a fix without reading the synthesis report.** Read the risk section first.
- **Running the full test suite too early.** Targeted specs first; the full run only when they are green.
- **Writing documentation during an implementation task.** Flag the gap and make it a separate task.
- **A third fix attempt.** Two, then re-diagnose.
- **Letting `git add -A`, `git stash`, `git reset`, `git checkout` or a plain `git pull` on a dirty tree near a session's closeout.** They can sweep in or destroy other sessions' work.
- **Treating "complete" as pushed.** Check origin.
- **Treating responsibilities as exclusive agent roles.** Reuse a capable session across responsibilities when appropriate; start another session when it adds needed independence, access, context capacity, or a useful second perspective.
- **A web agent giving you two requests at once, or switching delivery methods mid-job.** Ask it to slow down and follow "Handing over changes".

---

## Where things are

| You want | File |
|---|---|
| Rules every agent follows | `rules/GUARDRAILS.md` |
| Planning session start and end | `PLANNING_AGENT_SESSION_START.md`, `PLANNING_AGENT_CLOSEOUT.md` |
| Research/implementation closeout | `SESSION_CLOSEOUT.md` |
| Web review agent start | `WEB_AGENT_SESSION_START.md` |
| Review procedures and access/package guidance | `REVIEW_AGENT_GUIDE.md`, `docs/reviews/GIT_AWARE_REVIEW_GUIDE.md`, `docs/reviews/README.md` |
| Task template and dispatch prompts | `TASK_TEMPLATE.md`, `SIMPLE_HANDOFF_TEMPLATE.md` |
| Current agent and model notes | `notes/AGENT_NOTES.md` |
| A project's paths and rules | `projects/<project>/SESSION_GUIDANCE.md` |
| What is waiting on a second opinion | `projects/<project>/NEEDS_REVIEW.md` |
| Current state of a project | `projects/<project>/status.md` |
