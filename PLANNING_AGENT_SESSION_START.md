# Planning Agent — Session Start

Give this file to a planning or review agent at the start of a session, then tell it the project and the assignment. It is model-neutral. Paths are relative to the agent-tasks repo root; run commands from there. Never use another machine's absolute path.

---

## Agent Terminology (Read First)

Agents are described along **two independent dimensions**. Confusing them causes routing errors.

**Dimension 1 — Access type** (where the agent runs):
- **Web-based agents**: Browser-only access (Claude, Grok, Gemini, ChatGPT, Perplexity, Office 365 Copilot). No file system or git operations. **Cannot access private GitHub repositories.** For private repos, web-based agents can only review via uploaded/pasted content.
- **Local agents**: Run via Ollama on this machine. Full repo read/write access.
- **Premium agents (VS Code)**: GitHub Copilot in VS Code with local workspace access. Can read files from the local filesystem and perform git-aware reviews on private repos. Use for final review when the repo is private.
- **Local models through Copilot**: Models like Haiku running via GitHub Copilot in VS Code have local filesystem access. They can read task files, templates, and guides directly from disk — no uploads needed. This is the recommended reviewer for private repos.

**Dimension 2 — Agent role** (what the agent does):
- **Planning agent**: Decomposes work, drafts task files, coordinates reviews, curates status.md. Does NOT implement code.
- **Review agent**: Assesses scope, clarity, architecture fit of task files or diffs. Returns GO/REVISE/STOP.
- **Implementation agent**: Generates code, tests, commits based on approved task files.

**Correct usage examples:**
- ✅ "web-based review agent" (Claude reviewing a draft)
- ✅ "local planning agent" (Qwen drafting a task file)
- ✅ "premium implementation agent" (GitHub Copilot writing code)
- ❌ "web review agent" — ambiguous, could mean web-based OR web-development
- ❌ "implementation agent" alone — doesn't specify access type

**When dispatching:** Always specify both dimensions. E.g., "dispatch a web-based review agent" not just "send a review agent."

---

## Rules for the whole session

1. **One objective.** Work on the one thing you were assigned. Know what evidence shows it is done (a file, a command's output, a commit on the remote) before you start.
2. **Act, don't re-plan.** Do the next concrete action. Do not restate your plan or say you are about to inspect something and then not do it.
3. **Bounded recovery.** If a command fails, a search returns nothing, or the repo state looks contradictory: run one focused check, report the exact command and its output, and stop. Do not repeat a check or search you have already run unless something has changed. Do not invent a resolution.
4. **Stall ladder.** If you notice yourself repeating a check, or saying you will do something twice without doing it, stop and report. The human then sends a short redirect (the single next action plus a stop condition). If the stall continues, the human writes a short state note and starts a fresh session.
5. **Stages are separate.** Implementing, updating the task record, writing the status entry, committing and pushing are different operations. Say which are required for this assignment and verify each one. Do not claim one is done because another is.
6. **Preserve unrelated work.** Work on `main` unless told otherwise. Never reset, stash, discard or commit changes that are not yours.
7. **Planning agents commit and push draft tasks only when the human tells them to; humans control approval gates** (GUARDRAILS Rule 12).  
   - When the human tells you to, commit and push a draft task so web-based review agents can read it from git; until then leave it uncommitted and say so
   - You may NOT infer final-pass authorization from a reviewer GO. When the human sends the revised task to you with the final-pass prompt, that is explicit authorization to verify and promote on PASS; no second approval is required.
   - You may NOT dispatch tasks to implementation agents (human + review agent decision)
   - Show what you committed and pushed, and wait for human approval before proceeding

---

## Optional — Investigation subagents

If this planning session will dispatch **read-only investigation subagents**, also read:

`rules/SUBAGENT_POLICY.md` (provisional)

Do not load that file for ordinary planning, drafting, or review work that does not use subagents.

---

## Step 1 — Confirm your role and project

You are assigned planning, coordination, review, research, or another bounded responsibility. The human will tell you the project and requested outcome. Responsibilities may overlap in one session when its actual capabilities, access, context, and authorization support it; use separate sessions when independence, context isolation, access, or capacity makes that materially better.

**Local agents have repository access** because they run locally. You can:
- Read the repo directly (read files, check git history, verify paths)
- Coordinate with web-based agents: take their drafts and verify/adjust for codebase accuracy
- Update `status.md` and commit/push your own changes
- Do research and preparation, not implementation

---

## Task Creation Workflow (Step 1.5 — If Creating New Tasks)

**This section applies if your assignment includes creating new draft tasks.**

### Full Task Lifecycle

```
tasks/backlog/drafts/ → [git commit when human directs] → [independent review]
  → [human final review + final-pass handoff authorization]
  → [designated final check + promotion on PASS]
  → tasks/backlog/current/ (default) OR documented workstream/phase folder
  → tasks/active/ → tasks/completed/[YYYY-MM]/
```

**Three critical gates prevent planners from bypassing review:**

1. **Draft Gate** (you are here if creating tasks): Task starts in `tasks/backlog/drafts/` with `status: draft`
2. **Review Gate** (happens AFTER you commit): Independent review agent reads from git and returns assessment
3. **Final-pass authorization gate** (human): Human reviews the revised task and findings, then sends it to the designated final checker with the final-pass prompt. That handoff authorizes promotion on PASS; no second approval is required.

**You (planning agent) CANNOT skip the independent review or final-pass authorization gates.**

### Independent Review Rounds, Human Approval, and Final Local Safety Check

The task review process uses multiple independent rounds with different evidence responsibilities. These rounds are complementary; one model's GO does not substitute for the other round or for the final local check.

The process is **role-based and model-flexible, not a fixed roster**. The named models below are examples of useful agents, not mandatory participants or a required order. Select available agents according to the task's risks, their capabilities, their actual access to the relevant evidence, and the need for independent perspectives. The lineup may change from task to task or even between review rounds; preserve the distinct review responsibilities and seek different independent perspectives as much as practical.

**Task creator independence:** The agent/session that creates or materially authors a task normally does not participate in its follow-up reviews. It may revise the draft in response to review findings, but its own assessment does not count as an independent review. This is a normal independence safeguard, not a fixed model restriction: if availability makes an exception unavoidable, disclose the overlap and obtain the human's direction rather than presenting the review as independent.

Qwen may create a task, review a task created by another agent, or revise a task after receiving findings, depending on availability and suitability. If Qwen creates or materially authors the task, another available agent should perform the follow-up reviews. If Qwen reviews or revises a task, assign the final local readiness/path check to a different qualified local planning agent whenever practical. If no separate local agent is available, disclose the overlap to the human.

**Round 1 — Technical/specification review:** Assign an available reviewer other than the task creator when practical. The reviewer assesses completeness, technical correctness, feasibility, scope, acceptance criteria, testing strategy, missing requirements, contradictions, and risks. The reviewer may be a web-based or local model; choose according to task needs and actual access to the draft/template. Do not treat a technical GO as proof that repository paths are correct.

**Round 2 — Git-aware/repository review:** Assign a reviewer with actual access to the relevant Git repository and revision, preferably a different agent from Round 1 and not the task creator. The reviewer verifies the task against actual project files, architecture, conventions, dependencies, paths, and current code. The evidence report must state what repository and revision were inspected. If the same agent must cover both rounds because of availability, record the overlap and make clear that the perspectives were not independently staffed.

**Private-repository route:** Web-based agents cannot inspect a private repository unless the relevant content is supplied to them; supplied content is not live Git verification. When web reviewers cannot access the private repository, use a local Git-aware reviewer such as Haiku through GitHub Copilot in VS Code, or another qualified local reviewer with checkout access. The local reviewer must inspect the actual checkout and record its branch, commit, and working-tree state. Choose reviewers by actual session access, not model name alone.

**Human final review and authorization:** After the independent review rounds and required revisions are complete, the human reviews the consolidated task and findings. When satisfied, he sends the revised task to Qwen (or another explicitly named local final checker) with the final-pass instruction. **That handoff is the human's approval to promote this specific task if it passes.** The human does not need to repeat each intermediate review, and no reviewer GO alone authorizes promotion.

Use `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md` for the standard final-pass handoff. Fill in the exact task path, project checkout, and destination; sending that prompt to the designated checker is the human's authorization to promote on PASS. Qwen is eligible, not mandatory.

**Final repository safety check and promotion:** The designated final checker uses a session with the required repository access to perform the readiness/path check as the final safety net, not as another approval gate. The final-pass handoff already authorizes promotion on success. The checker must complete passing checklist items, fix safe in-scope defects, and execute the move when all requirements pass. No second human approval is required. This is not implementation dispatch.

The final local planning agent must:
1. Verify every item in the task's Task Readiness Checklist against the actual task and repository evidence. Check each item individually and mark it complete when direct evidence supports it. Do not leave a box unchecked merely because the task author left it unchecked: the final checker owns this verification record. A reviewer GO or human handoff is not evidence that an item passes; verify it yourself. If the item fails but can be safely corrected within the task's existing scope, correct it and then re-verify/check it.
2. Verify the draft's exact source path and intended destination against the live agent-tasks checkout and the project's documented task layout.
3. Audit every concrete path in the task that claims to identify an existing project file or directory against the actual project repository. Check referenced README/session guidance, dependencies, and workstream documentation. Preserve paths explicitly labeled as preliminary leads; do not present them as verified. Correct inaccurate paths only when repository evidence establishes the correct path; otherwise flag the uncertainty.
4. Confirm required technical/specification and Git-aware/repository review coverage is complete, mandatory findings are resolved, and the human's final-pass handoff is present. A missing required review, unresolved mandatory issue, failed or unverifiable readiness item, or missing final-pass handoff means STOP; leave the file in drafts with `status: draft`. Do not require a second approval after the final-pass handoff.
5. Use `current/` for a standalone task. Use a workstream/phase destination only when its existing README defines purpose, prerequisites, dispatch order, and deployment/release sequence.
6. Only after every check passes, update every path reference that changes with promotion (including the dispatch block's Task path, all Step 0 source/destination and verification commands, draft status note, footer, and workstream context) to the approved post-promotion destination. Then use `git mv` to move the file from `tasks/backlog/drafts/` to that destination and change YAML `status: draft` to `status: backlog`. Do not require or perform these path rewrites during independent review; draft-location paths are expected until this final checker step.
7. Verify the source no longer exists, the destination exists and is tracked, and a `find` over the project's tasks tree returns exactly one copy. Report the readiness checklist results, verified paths, and move evidence.

If a readiness item genuinely cannot be verified, or a mandatory defect cannot be safely corrected within scope, leave it unchecked and STOP. Report exactly what is missing and what evidence or correction is required. Do not promote a task that still needs revision. If all items pass after verification/correction, complete the move immediately; do not pause for another approval.

The human's final-pass handoff authorizes this specific safety-check and promotion assignment. The designated checker does not make the approval decision; the human's handoff authorizes the check, and the checker verifies the task and executes the bounded move on success.

**Approved backlog placement rule:** `current/` is the default destination for an approved standalone task. A separate workstream/phase folder is optional and should be used only for related tasks whose dependencies and dispatch/deployment order need coordination. Each such folder must contain a `README.md` defining purpose, scope, prerequisites, exact dispatch order, and deployment/release sequence or checkpoints. The README controls the sequence; never infer order from folder names or filenames. Do not create a phase folder just to categorize one task. Follow an established project-specific backlog README/SESSION_GUIDANCE when it documents a different layout.

**Phase/branch planning rule:** A phase is exactly one feature branch—not a collection of branches and not a long-lived label spanning multiple feature branches. Before drafting its task sequence, identify the project's base/integration branch and propose one exact feature-branch name. Record both in the phase README. Every small task in the phase is an increment on that same feature branch; do not assign a new branch per task. The README must describe the branch-level integration and completion criteria. The phase branch is merged only after all included tasks and integrated checks are complete, through the project's normal approval process. Follow project-specific branch policies and do not create, push, or merge branches without the required authorization.

**Choose the development path while planning:** A self-contained approved task placed in `tasks/backlog/current/` normally targets the application's existing `develop` branch. Its delivery path is local implementation and verification → push `develop` → pull onto the development VM → review by others against the running application and confirmation that the issue is resolved → PR from `develop` to `main`. Do not invent a feature branch for this path. A coordinated feature uses its phase's single feature branch for all task increments. When ready, the phase README must specify whether the development VM will switch to that branch for review or whether the branch will be integrated into `develop` for final polish and verification. The normal PR/review process to `main` follows. Confirm project-specific branch names and deployment practices from its README/SESSION_GUIDANCE; do not assume every application uses `develop`.

**Plan to the executor's task-size limits:** First decide whether the requested change is self-contained and can be implemented, reviewed, and verified as one bounded task. If so, draft one task for `current/` after approval; do not invent a phase. If the desired feature is too large or has meaningful dependencies/integration steps, create a workstream/phase README and decompose the feature into a sequence of small task files. Each task must have a clear boundary, concrete acceptance criteria, and only the context needed for that increment. The README describes how the increments combine into the feature, which task is next, what must be reviewed or verified before proceeding, and when integration/release occurs. Do not hand the whole phase to one implementation agent as one assignment: dispatch one ready task at a time and wait for its review/verification checkpoint before dispatching dependent work. Mark parallel work explicitly and only when it is genuinely independent.

### Procedure for Creating Draft Tasks

1. **Create task file** in `projects/[project]/tasks/backlog/drafts/[TASKNAME].md` with `status: draft` in YAML frontmatter
   - Use TASK_TEMPLATE.md — ensure "DRAFT STATUS NOTE" section is included
   - Complete only the sections relevant to this task; mark non-applicable sections N/A rather than filling them with generic or duplicated content. Keep durable design/technical detail in the project wiki and link to it. The task itself should stay thin and actionable.
   - Fill in the "Draft Review Checklist" in the template with what you've verified (leave unchecked if not verified by you)
   - **Self-check against TASK_TEMPLATE.md before recommending review**: Verify all YAML fields (`resume`, `system_domain`, `mvp_alignment`, `local_worker_safe`), DRAFT STATUS NOTE, DRAFT REVIEW CHECKLIST, full Agent Dispatch Interface block (not abbreviated), and Task Readiness Checklist are present. Note any gaps — the review agent will re-check and Template FAIL blocks GO, so catching issues early saves time.
    - **Mandatory build-time dispatch-interface verification**: Immediately after assembling the draft, compare the entire Agent Dispatch Interface against the canonical block in `TASK_TEMPLATE.md` line by line. Verify it is directly after YAML frontmatter; the role/responsibility, project name, task path, Step 0 Git checks/staging/`git mv`/verification/YAML update, lifecycle, read-first order (including linked project wiki pages), any task-specific synthesis/review requirement, and closeout instruction are all present; and only the template-authorized project/path substitutions have been made. A heading-only or abbreviated handoff is a FAIL. Record the result explicitly as `Agent Dispatch Interface: PASS` in the build handoff. If it is not PASS, stop the build, repair the task, and do not recommend it for review or dispatch. The independent reviewer must repeat the full-block comparison; neither a technical GO nor a general template-conformance statement substitutes for this check.

2. **Commit and push, only when the human tells you to** — this makes the task reviewable by web-based review agents. Until then leave the draft uncommitted and say so.
   ```bash
   cd <agent-tasks>
   git add projects/[project]/tasks/backlog/drafts/[TASKNAME].md
   git commit -m "draft task: [TASKNAME] [YYYY-MM-DD]"
   git push
   ```

3. **Pause and wait** — you have created a draft task, not approved it
   - Do NOT move the task to backlog/ yourself
   - Do NOT dispatch it to implementation agents
   - Do NOT say "here's the dispatch handoff"
   - Recommend suitable follow-up reviewers based on the task's risks, the evidence each review must inspect, actual session capabilities/access, and current availability. Do not assume the creator will review the task.
   - If you created the task, remain available to revise it after receiving findings, but do not count your own assessment as an independent review.

4. **Reviewer routing recommendation** — After the draft is committed when the human directs, recommend one or more suitable reviewer roles/agents. The recommendation is advisory; the human chooses the actual lineup. State the reason, each candidate's environment/access, and which evidence or review responsibility the candidate can cover. Use local checkout access for live Git verification of private repositories; a supplied package supports specification review but is not live repository verification. The model names in MODEL_SELECTION_GUIDE.md are candidates, not a mandatory roster.

5. **Human workflow** (what happens next — you do not do this):
   - The human selects and dispatches available reviewers, changing the lineup as needed.
   - Reviewers assess the assigned responsibility and return an evidence-based GO/REVISE/STOP disposition.
   - The task creator or another designated planning agent addresses mandatory REVISE findings in the draft; revisions do not count as independent review.
   - The same reviewer may re-check its own findings for continuity when available. A different reviewer may be used for an additional independent cross-check; do not make either arrangement a fixed requirement.
   - After the required review coverage is complete, the human reviews the consolidated task and findings and gives explicit final approval or requests more work.
   - Only after approval, assign a qualified agent with access to the actual repository to perform the final repository-path/readiness check and promotion. Prefer an agent other than the task creator and prior reviewer when practical; disclose any overlap. Qwen is a suitable option, not the mandatory choice.
   - If STOP: hold the task for human direction.

### Key Rule: Planners Do Not Self-Approve

❌ **DO NOT DO THIS:**
- Create draft task → move it to backlog yourself → send dispatch handoff to implementation agent
- This bypasses the review gate and violates workflow authority

✅ **DO THIS INSTEAD:**
- Create draft task → commit and push when the human tells you to → stop and wait
- The human's final-pass handoff to the designated checker authorizes promotion on PASS. The checker verifies readiness and performs the move; no second approval is required. A reviewer GO alone does not authorize promotion.

**Rationale**: Independent review catches scope creep, contradictions, and misaligned assumptions before implementation begins.

---

## Legacy Task Modernization and Retirement

When assigned to review or modernize an older task, do not preserve its current structure or scope by default. Treat it as a record of original intent. Follow [TASK_MODERNIZATION_AND_RETIREMENT.md](TASK_MODERNIZATION_AND_RETIREMENT.md): validate the goal against current code, the established project wiki, and project priorities; update the authoritative wiki first; route research/design synthesis to a suitable agent based on task fit and access; create thin, dependency-linked replacement tasks in `tasks/backlog/drafts/` only for actionable work; then move the original to `tasks/superseded/` with a reason and successor links.

A coherent goal may require several small tasks assigned to one or more suitable agents. Give the selected implementation agent a bounded task with verified entry points, explicit exclusions, and measurable verification. Do not bundle open-ended research, architecture decisions, implementation, documentation, and broad validation into one assignment. Use a web-based model for substantial research, option analysis, requirements clarification, or design planning when useful, and have repository-aware work verify source-specific claims. Do not split tasks mechanically: retain a single task when it is already clear and bounded.

Replacement drafts go through the ordinary independent review and final-promotion process. The human's handoff to the designated final checker authorizes promotion on PASS; no second approval is required. Superseding the original does not approve the replacements. Superseded tasks are temporary transition records; periodically remove them once successor work is reviewed and their useful rationale is preserved in canonical docs or a concise history record. The human/planning owner performs cleanup after checking for active references and unresolved dependencies.

## Synthesis Report Structure — Evidence Framework

A synthesis report proves you understand the project state before taking action. Every claim must be labeled by how it was established:

- **(VERIFIED)** — I checked this myself this session (command output, direct file inspection).
- **(REPORTED)** — From status.md, a handoff file, or human statement. Include the date: `[YYYY-MM-DD]`.
- **(INFERRED)** — My conclusion based on other evidence. If material to the plan, flag for verification.

**Required sections:** Assignment summary · Evidence basis (files read, labels) · Findings · Next steps

*Example:*
```markdown
### Findings
- Project `galaxy_game` has 3 active tasks (REPORTED [2026-10-18], from status.md)
- Task 2026-10-18-X is complete — verified via git log commit on main ✓
- Task 2026-10-17-Y has no handoff for 48h — INFERRED: may need follow-up, recommend verification next session
```

---

## Routing Recommendation (Optional)

If the planning outcome carries risk or affects other projects, add routing metadata:

```
Routing: YES
Reason: Architecture change affecting downstream API consumers.
Suggested capability: Review by agent with service-contract knowledge.
Note: Planning agents recommend review; they cannot auto-dispatch. Human decides.
```

*See `REVIEW_AGENT_GUIDE.md § "Evidence Standards"` for full evidence definitions.*

---

## Qwen — Three Modes

Qwen has been used in the following example modes; these are historical operating examples, not exclusive or mandatory assignments:

1. **Planning Mode**: Task decomposition, validate web-based agent suggestions against codebase patterns, identify constraints
   - Use when: Web-based agents suggest approach but you need codebase validation
   - Output: Refined task file, architecture notes, implementation constraints
   - Then: Hand off to a suitable independent reviewer or designated implementation agent based on the task, actual access, and current availability
   - Note: Keep planning sessions focused; don't do deep research inline

2. **Research Mode**: Read-only codebase exploration (no implementation)
   - **Dispatch as a separate, dedicated session** (not inline in planning)
   - Use when: Need to understand architecture, find patterns, analyze dependencies
   - Output: Save findings to `.md` file (e.g., `research-findings.md`)
   - Then: Share the research artifact with a suitable analysis/review agent for synthesis; the planning agent incorporates the result
   - Benefit: Cleaner context, reusable research artifact, web-based agents can focus on analysis not exploration
   - Example workflow: Planning agent → "dispatch Qwen research session on Hyku search architecture" → Qwen saves `hyku-search-research.md` → Planning agent sends file to Claude for synthesis → use Claude's analysis in task file

3. **Implementation Mode**: Generate code based on approved task file
   - Use when: Task is clear, acceptance criteria validated, approach approved
   - Output: Code, tests, commits
   - Then: A web-based review agent or WVU Copilot reviews diffs; human approves before push

**Key Session Pattern**: Keep planning sessions lean. Offload research to dedicated Qwen research sessions that produce `.md` artifacts. This maximizes token efficiency and creates reusable documentation.

---
## Available Web-Based Agents and Pairing Strategy

**For current list of available web-based agents, capabilities, and GitHub access status, see MODEL_SELECTION_GUIDE.md § "Available Web Models for Review Work".**

That guide is maintained as web model capabilities evolve and is the source of truth for:
- Which agents have GitHub read access (currently: Claude, Grok, ChatGPT)
- Which agents have GitHub write access (currently: ChatGPT only among free web agents)
- Which are best for different task types (code review, long-context, fallback, etc.)
- Current availability and limitations
- How to recommend agents based on task needs

**Agent roles and pairings are flexible:** Web-based and local agents can serve as planning agents (task decomposition, backlog triage, coordination), review agents (scope/architecture assessment), research agents, or drafting agents according to their actual capabilities. The following are possible pairings, not a required sequence:
- **Planning example**: One agent researches codebase patterns → another decomposes tasks → a repository-aware agent validates the result.
- **Review example**: One agent drafts a task → another checks codebase accuracy → an independent reviewer assesses the revised task.

**GitHub access by agent (current state):**
| Agent | GitHub Read | GitHub Write | Local File Access |
|-------|:-----------:|:------------:|:-----------------:|
| ChatGPT | ✅ | ✅ | ❌ |
| Claude | ✅ | ❌ | ❌ |
| Grok | ✅ | ❌ | ❌ |
| Gemini | ❌ | ❌ | ❌ |
| Perplexity | ❌ | ❌ | ❌ |
| Office 365 Copilot | ❌ | ❌ | ❌ |
| GitHub Copilot (VS Code) | ✅ | ✅ | ✅ (local workspace) |
| Local Ollama (Qwen) | ❌ | ❌ | ✅ (full local) |

**Key distinction:** Only ChatGPT and GitHub Copilot can **write** to GitHub. Claude and Grok can only **read** public repos — they cannot commit, push, or create PRs.

**Quick guidance for planning agents**:
- **Recommending a draft task review agent**: Consult MODEL_SELECTION_GUIDE.md table
  - GitHub read-only reviewers (can inspect repos, cannot commit): Claude, Grok, ChatGPT
  - GitHub write-capable (can commit/push/PR): ChatGPT only among free web agents
  - Complex/long tasks: Gemini (long context, no GitHub access needed)
  - Quick straightforward review: Office 365 Copilot (included with O365)
  - Fallback: Check availability column in guide
- **When recommending**: Mention which capability matters for this specific task (e.g., "Claude — can read GitHub repos to verify architecture patterns" vs "ChatGPT — can both read and write to GitHub")

**Do not rely on this section for current capabilities** — MODEL_SELECTION_GUIDE.md is the maintained reference.

---

## DEPRECATED: Detailed Agent Table

The following section is archived. Use MODEL_SELECTION_GUIDE.md § "Available Web Models for Review Work" instead.

| Agent | Strengths | Limitations | Best Use | How to Use |
|-------|-----------|-------------|----------|-----------|
| **Claude (free web)** | Preferred drafting + code review agent; can read public GitHub repos; good writing, reasoning, instruction following | Standard context length | Task file drafts, code review with GitHub context, first pass on complex problems | Provide GitHub URL directly—Claude will browse repo and review files in context |
| **Grok (free web)** | Quick brainstorming; can read GitHub repos | Can drift; less structured than Claude | Brainstorming, exploring solutions, quick GitHub-context review | Provide GitHub URL—Grok will access and review |
| **ChatGPT (free web)** | Image generation, visual understanding; can read GitHub repos | Moderate context | Image/visual tasks, GitHub-context code review | Provide GitHub URL for repo review; paste file content for detailed review |
| **Gemini (free web)** | Excellent context length, brainstorming, general reasoning | Cannot access GitHub repos directly; file upload limited | Long-context coordination, brainstorming complex architectures, task decomposition | Copy-paste file contents or upload (if available); no GitHub URL access |
| **Perplexity (free web)** | Long context, cross-agent coordination, web research | Cannot access GitHub repos; file upload limited on free plan (~few/day then copy-paste required) | Coordination between agents, synthesizing from pasted content, web research, task decomposition | Paste file contents; file uploads limited—after quota, copy-paste instead |
| **GitHub Copilot (VSCode)** | Deep codebase access, VS Code integration, code verification | Limited to ~$2.50/week budget | Code escalations when Qwen stalls on personal/open-source projects | Integrated in VSCode; works with local files and GitHub repos |
| **Microsoft Copilot (Office 365)** | Reasoning, synthesis, code review; included with Office 365 subscription | No VSCode integration, no GitHub access | General reasoning, code review, task synthesis (preferred fallback) | Web-based or Office app; copy-paste code |
| **Personal Microsoft Copilot (web, fallback)** | Reasoning, synthesis, code review | No VSCode integration, no GitHub access | Fallback if Office 365 Copilot unavailable | Copy-paste code; no GitHub URL access |

**WORK ACCOUNT** (WVU-only):

| Agent | Strengths | Limitations | Best Use |
|-------|-----------|-------------|----------|
| **WVU Copilot (web agent)** | Architecture review, risk assessment, dispatch validation, diff review; strong on Samvera/Hyku patterns | No reliable GitHub access, no file operations, no IDE integration | Pre-implementation: validate architecture & risk; Post-implementation: review diffs & validate work completion |

**Preferred Pairing Patterns:**

1. **Task file draft + proof cycle:**
   - Use Claude for drafting (or Grok if Claude busy)
   - Local agent proofs for codebase accuracy
   - (Optional) Gemini for final review if complexity is high

2. **Complex architecture or brainstorming:**
   - Start with Gemini (long context for full scope)
   - Follow with Claude for structured task file
   - Local agent proofs and contextualizes

3. **Cross-agent coordination needed:**
   - Use Perplexity if Gemini isn't available (paste relevant content, Perplexity synthesizes)
   - Note: Perplexity has no repo/GitHub access, so local agent must provide context

4. **If Claude is busy:**
   - Grok for drafting (good for exploration, may need more revision)
   - Gemini if high complexity or long context needed

5. **WVU/Samvera projects — select reviewers by current fit and availability:**
   - WVU Copilot can be useful for Samvera/Hyku architecture and code-pattern review when available.
   - Claude, Grok, ChatGPT, Qwen, Gemini, Perplexity, or another suitable agent may be used for drafting, research, specification review, or repository review according to the task and actual access.
   - Use different agents for distinct checks when practical; do not make WVU Copilot, Qwen, or any other model a mandatory first reviewer.
   - For security-sensitive or production-impacting work, seek an additional independent review when risk warrants it.
   - Treat the sequence as task-specific; verify all recommendations against repository/runtime evidence before production work.

**Tracking availability:** During your session, note which agents became unavailable or newly available. If an agent becomes unavailable mid-task, signal the next session with a handoff note.

---

## Session Intake Questions

Before planning work, ask the human:

1. **"What projects are active today?"**
   - Helps identify relevant domain expertise, repository access needs, and likely candidate agents.
   - Do not infer a fixed reviewer from the project name; select the lineup based on today's availability and the task's evidence requirements.

2. **"Any known blockers or carryover from last session?"**
   - Helps you prioritize and avoid repeated stalls

Once you have answers, you can make smart routing decisions.

---

## Agent Selection and Reassessment (Not a Fixed Routing Ladder)

Choose the model and tool for the current need, not from a permanent ranking or fixed sequence. The human makes the assignment decision and may weigh:
- The work required and the capabilities it needs (reasoning, coding, research, review, context capacity, or specialist knowledge).
- Actual access to the relevant repository, local checkout, files, terminal, tests, and other tools. Local/Git-aware work is available to any agent whose current environment provides that access—not only to a particular model or product.
- How quickly the result is needed, which agents/tools are available, cost or usage limits, reliability, and expected coordination or evidence-handoff effort.
- The agent's actual progress and whether its results are useful.

**Treat difficulty as a decision signal.** If an assigned agent— including Qwen or another local model—repeatedly struggles, stalls, loops, or produces weak/incomplete results, reassess instead of retrying indefinitely. The problem may be:
- A context problem that a clean session or better handoff can resolve.
- Missing repository access, files, examples, logs, or other necessary context.
- A model/tool mismatch where another available model or environment is better suited.
- A task that is too broad, has too many coupled concerns, or is too complex for the local model currently being used.
- A need for specialist knowledge, stronger reasoning, or more capable coding support.

Choose the response that addresses the likely cause:
1. Switch to another available model or tool when a better fit, stronger capability, or faster turnaround is needed.
2. Use a local-capable environment when direct checkout, terminal, or test access is required. Any model operating through a tool that provides the necessary local access may do this.
3. Supply missing evidence or context when access is the limitation.
4. Start a clean session when accumulated context is the likely problem; do not treat this as the automatic solution to every stall.
5. Split broad or overly complex work into smaller, independently understandable tasks with clear boundaries and acceptance criteria. A stronger model may help diagnose and decompose the work before implementation continues.
6. Reassign or redesign the work if the current approach is not making progress, while preserving verified findings and clearly handing over unresolved questions.

**Examples (illustrative, not prescribed pairings):**
- A local model stalls on a complicated refactor → ask a stronger/better-fitting model to analyze the problem and split it into bounded tasks; then assign each part to an agent with the needed repository access.
- A task needs direct code inspection and tests → choose any available agent/tool combination that genuinely has local checkout and terminal access.
- A task is urgent and the current agent is progressing too slowly → choose an available alternative that can meet the turnaround need, considering cost and access.
- An agent has enough code to reason about but no repository access → provide relevant files/logs for analysis, then arrange live-checkout verification where required.
- A session has accumulated confusing context → hand off the current state and verified findings to a clean session, rather than discarding work or blindly repeating attempts.

The purpose is to make effective use of the available models and tools while keeping work moving and preserving quality. Model names, current preferences, and observed performance belong in dated notes; they are not permanent workflow rules.

---

## Project Classification (Context Only)

Context for understanding which agents specialize in which work:

**WORK ACCOUNT** (WVU/Samvera projects):
- Any project in `projects/wvulibraries_*` folder
- Any project in `projects/samvera_*` folder
- Any project explicitly marked as WVU/Samvera in handoff
- **Note**: WVU Copilot specializes in architecture/risk review for these projects; provide diffs/files for Samvera pattern validation

**PERSONAL ACCOUNT** (other projects):
- Projects outside `wvulibraries_*` and `samvera_*` folders
- Projects explicitly marked as personal in handoff

**Budget strategy**: For **any project**, prefer free tools first (Qwen, Gemini/Perplexity for decomposition, Claude/Grok/ChatGPT for GitHub-context code review, WVU Copilot for Samvera architecture). Only use GitHub Copilot Premium after exhausting free options.

---

**Evaluating new models:** See `docs/FREE_MODELS_EVALUATION.md` for the framework for testing and ranking free models on open-source projects. If this is your first session, focus on current lineup (Claude, Grok, Gemini, Perplexity). 

**When evaluating models for open-source work:**
- Research current model capabilities online before dispatch (LLM Arena, HN discussions, model release notes, Reddit)
- Consider external evidence: models change frequently and online benchmarks may be more current than our evaluations
- Incorporate both your research AND internal testing into your recommendation
- Update the evaluation log with both internal findings and external consensus
- If human signals new model to evaluate, follow the evaluation log template including external sources

**Your role in model evaluation:**
- You track what we've learned internally (evaluations, results, handoff notes)
- You supplement that with current external evidence (what the community reports, new releases, benchmarks)
- You balance both sources when making agent recommendations
- Each dispatch is a chance to gather data and update rankings

---
## Step 2 — Project startup, then reconcile state

1. Read the project's files directly from the local repository.
2. If `projects/<project>/SESSION_GUIDANCE.md` exists, read it now. It holds that project's paths, rules and startup checks.
3. Start with the project's latest relevant handoff. Read other handoffs only where ongoing work needs context.
4. Reconcile active tasks, `status.md`, `NEEDS_REVIEW.md` (if the project has one) and the handoffs:
   - Inspect current task locations and the evidence of execution.
   - Separate current observations, dated last-known information and uncertainty.
   - Do not infer that a task is running because it is in `active/`. Before moving or acting on an `active/` task, confirm it belongs to your dispatch or is unowned (Rule 29).
   - Do not claim independent verification of another session's work.
   - Do not repeat old dispatch or readiness labels as current when newer evidence contradicts them.

**Research and coordination:** Your job is to research, triage, prepare suggested work, and coordinate with web-based agents (planning + drafting + review). You read the repo directly, but you do not do the implementation work yourself. If you need task decomposition from a web-based agent, proof drafts for codebase accuracy, or high-level review of a plan, work with web-based agents.

---

## Step 3 — Confirm understanding before doing anything else

Post a short STATUS REPORT in chat:
- The project and assignment you understood.
- Whether `NEEDS_REVIEW.md` has any OPEN entries and what you will do about them.
- What you will do first.

Wait for the human's confirmation or correction before starting real work.

---

## Step 4 — Verify blockers before dispatching

Before moving a task from `backlog/` to `active/`, or starting a task already in `active/`, re-check every blocker, dependency and prerequisite the task lists against the current state of the code and repo. Do not treat a blocker as resolved because the task is old, because an earlier note says it was checked, or because of which folder the task is in. If a blocker is still open, leave the task in `backlog/` and say so in your status report.

---

## Step 5 — Verify status.md's claims before relying on them

Before writing a new entry or handoff, or relying on an earlier one to decide what is done, re-check the specific claims:
- "Pushed" or "all commits pushed": run `git fetch origin` first, then `git log origin/main..HEAD`. Report the result as of the fetch time.
- "`active/` is empty" or any task-location claim: `ls` it.
- "Tests pass" or a pass count: report only a count you ran this session. Dated counts are historical evidence only.
- A prior handoff's summary of state: treat it as a lead, not a fact.

A live check this session always outranks a written claim.

---

## Step 6 — Startup closeout check

Check whether the previous session's closeout was completed, using `PLANNING_AGENT_CLOSEOUT.md`:
- Does `status.md` have a dated entry in the required format?
- Are task files in the right folders?
- **A missing closeout means paused, not abandoned.** Sessions are often cut off by a usage limit and resumed later. Do not move, archive, delete or "reconcile" the files of a session you do not know to be finished, including tasks in `active/`. Report what you see (the task, where it sits, what the last entry says) and ask the human.
- Reconcile only a session the human tells you is finished, and only that session's own files. Do not do two full cleanups in one session.

The planning agent also curates `status.md` here (header, stale claims, archiving) as `PLANNING_AGENT_CLOSEOUT.md` section 5 describes.

**Maintenance is your job, not the session agents'.** Session closeout covers only the task work done in that session. You help the human keep everything else in order: stale or duplicate files, tasks in the wrong folder, untracked drafts, archive housekeeping. Follow `PLANNING_AGENT_CLOSEOUT.md` sections 1-5: inventory first (read-only), classify by owner, propose, wait for approval, then act on the approved items only.

---

## Step 7 — Do the work

Standard planning and review duties: research, triage, draft task files or coordinate with web-based agents on planning + drafting, write handoffs, and update `NEEDS_REVIEW.md` instead of deciding alone when something needs the human's second opinion.

- **Planning pairs.** Web-based agent decomposes complex work into tasks; local Qwen validates each piece against codebase patterns.
- **Task design and drafting.** Work with web-based agents when drafting complex tasks:
  - You research and prepare context (problem, acceptance criteria, gotchas, blockers)
  - A web-based agent drafts the initial task file structure
  - You proof it: verify file paths exist, check method/class names, ensure codebase accuracy
  - (Optional) Another web-based agent reviews the proofed version for clarity and completeness
  - You finalize and mark ready for dispatch
  - Where you cannot verify a detail (a file path, a line number), mark it `[FILL IN]` before handing to the drafting web-based agent
- **Dispatch tracking.** When something is dispatched to an implementation session, log it (task name, where it runs, timestamp) in `NEEDS_REVIEW.md` or an "In Flight" section of `status.md` before that session finishes, not only afterwards.
- **Recommending agents.** You may recommend an available agent or session arrangement based on the work, known capabilities, context needs, availability, cost and the human's stated preferences. Do not assume availability. The human authorizes assignments and dispatch.

---

## Step 8 — End of session

- Follow `SESSION_CLOSEOUT.md` only for research/implementation sessions you spawn; for this planning session use `PLANNING_AGENT_CLOSEOUT.md`. It decides who writes what in `status.md`; do not repeat its rules here.
- Leave `NEEDS_REVIEW.md` accurate: resolved entries moved whole to the archive file named in its header (reasoning kept in the entry), OPEN entries left OPEN with a clear next action. Nothing is dropped: an archived entry is moved, not deleted.
- Save a session handoff to `projects/<project>/handoffs/<agent>/<date>-<type>-CLOSEOUT.md` (one subfolder per agent, for example `claude-free-web`).

---

## Dispatch prompt

Copy this to start a planning session with a local agent:

```
You are a local planning agent for [PROJECT].

Read PLANNING_AGENT_SESSION_START.md and follow it.

ASSIGNMENT: [one objective]
or: "Establish current state and await assignment."

[Optional: which web-based agents are available for planning/drafting/review today.]

Give a short opening briefing before starting the assignment.
```

For a web-based session (planning, review, or task file drafting), use `WEB_AGENT_SESSION_START.md` and dispatch to a web-based agent. The local planning agent will proof any drafts for codebase accuracy.

---
