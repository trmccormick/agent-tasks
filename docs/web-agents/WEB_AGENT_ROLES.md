# Web Agent Roles and Responsibilities

**Purpose:** Define the distinct roles a web-based agent may be assigned in the agent-tasks workflow. This guide is role and responsibility authority; it does not replace the operational session-start instructions, review standards, prompt templates, or project-specific guidance.

## Core principle

"Web agent" describes the session environment, not one uniform job. Assignments must identify the role, evidence boundary, required access, permitted actions, and expected output. Do not make every web agent follow the coordinator's startup checklist or assume every reviewer can access the same materials.

## Environment and access profiles

Environment, repository access, and assigned role are separate dimensions. Do not use a provider/model name as a proxy for capability.

### Environments

- **Free Web sessions:** ChatGPT, Gemini, Grok, and Perplexity web sessions. These are separate from GitHub Copilot sessions and local Ollama execution. Their actual GitHub visibility and connected tools vary by session.
- **GitHub Copilot:** Distinguish Copilot's web experience from the VS Code/plugin environment. A VS Code session may have a local checkout and tools; verify the active workspace and permissions.
- **Local Ollama agents:** Local model sessions, commonly used through the configured Copilot/Ollama setup. Their repository, shell, test, and subagent capabilities depend on the machine and integration actually connected.

The same provider or model may be available in more than one environment. Keep handoff histories separate when the environment differs (for example, grok-free-web versus a Grok session through GitHub Copilot).

### Access profiles

| Profile | Meaning | What the agent may claim |
|---|---|---|
| Supplied-context only | Can use only the task, files, and context supplied to the session. | Findings are based on supplied evidence; no live repository verification. |
| GitHub read | Can inspect the named repository and relevant public/project documentation through GitHub or web access. | May cite the exact repository revision and paths actually inspected. |
| Local workspace | Can inspect a specific local checkout and use the tools exposed in that workspace. | Must report resolved path, branch, HEAD, and working-tree state; distinguish local changes from origin. |
| GitHub write | Has an authorized connected integration that can create/update files in the target repository. | May perform only the explicitly authorized file changes and must verify the resulting commit and file. |

Access must be checked for the exact session and target repository. Read access does not imply write access; local workspace access does not imply remote write permission; write access does not imply shell, Docker, test, branch, or deployment capability.

**ChatGPT with its connected GitHub integration is a documented write-capable exception in this workflow.** Even on the Free tier, this session can directly create or update authorized files in accessible personal repositories owned by trmccormick, including agent-tasks. A clear request naming the repository, file, and change authorizes that file-level GitHub Contents API write and its inherent commit under GUARDRAILS Rule 26. This is not a local working-tree edit and does not provide shell, Docker, or test execution. It does not grant write authority over organization-owned repositories such as WVU/Samvera.

Other Free Web agents, including Grok and Claude web sessions, must be treated as read-only for repository work unless a specific session exposes and is authorized to use a write integration. Do not infer write access from GitHub read access, a prior Copilot entitlement, or the model/provider name. When a read-only web agent identifies a documentation or tracking change, ChatGPT may apply the explicitly requested change directly to the personal repository. This can avoid spending a local implementation agent such as Qwen on simple repository-documentation edits, preserving local execution capacity for code work, tests, and tasks requiring the local workspace.

## Roles

### 1. Independent supplied-package draft reviewer

**Purpose:** Independently assess one draft task's specification quality and technical reasonableness using the supplied review package.

**Typical assignment:** Initial draft review and later-round re-check of the actual revised task.

**Required evidence and access:**
- The complete task draft being reviewed.
- The current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` loaded from the reviewer's configured Project/Skill references (not attached).
- The applicable reviewer skill and only the supporting references required by that skill or the canonical review prompt.
- No GitHub access, application-repository checkout, project `SESSION_GUIDANCE.md`, or agent-tasks repository access is required for this role.

**Responsibilities:**
- Assess both compliance with the task template and independent technical reasonableness.
- Stay within the supplied evidence boundary; distinguish verified supplied content from claims that cannot be checked.
- For later rounds, verify the actual revised draft against the specific prior findings.
- Identify findings, rationale, severity, and concrete corrections in the required review format.

**Must not:**
- Demand repository or project-session files that are not part of this role's package.
- Investigate or request repository paths, local paths, branches, commits, source files, runtime state, or live project verification.
- Modify the task, coordinate other reviewers, promote it, or dispatch implementation.

Reviewer-specific skills and reference bundles may differ. The common review standards do not require identical skill setup. **For GalaxyGame, Perplexity and Gemini are the two initial supplied-package reviewers.** Each applies the supplied task, the current task template and review guide loaded from its own configured Project/Skill references, and its own knowledge. Send only the populated prompt and complete task draft; do not attach the template or guide. Do not copy one reviewer's configuration to another. Other projects may define a different reviewer lane.

### 2. Git-aware follow-up reviewer

**Purpose:** Independently validate task claims and proposed work against the actual application repository, project wiki, and relevant project guidance.

**Typical assignment:** The distinct repository-aware follow-up after the initial specification-review gate.

**Required evidence and access:**
- Actual access in the current session to the named application repository and the relevant project wiki/guidance.
- The exact branch, commit, or local checkout revision specified by the assignment.
- `docs/reviews/GIT_AWARE_REVIEW_GUIDE.md` and the access rules in `docs/reviews/REVIEWER_ACCESS_GUIDE.md`.

**Responsibilities:**
- Verify relevant paths, code structures, architecture, dependencies, existing behavior, and project constraints against live evidence.
- Identify unsupported assumptions, conflicts with existing implementation, and missing investigation needed before approval.
- Record the exact repository/revision and evidence inspected.

**Must not:**
- Describe a supplied-package-only review as Git-aware validation.
- Infer access from a model or provider name.
- Modify files, commit, push, promote, or dispatch work as part of a review assignment.

For public application repositories, Grok (web) and Claude (web) are the preferred Git-aware web reviewers when actual repository and project-wiki access is confirmed. If those sessions are unavailable, GitHub Copilot (VS Code) is an eligible Git-aware reviewer using the pulled local checkout; any model available through that plugin may be selected. The local workspace, not the selected model name, supplies repository access. Review scope includes uncommitted local changes when present, and the reviewer must record branch, HEAD, working-tree status, and resolved checkout path.

If the required repository or wiki access is unavailable, report the limitation and stop or request reassignment; do not silently downgrade and present the result as Git-aware.

### 3. Coordinator / planning web agent

**Purpose:** Prepare and coordinate work across task authors, independent reviewers, Git-aware reviewers, and implementation agents.

**Typical assignment:** Prepare review packages and prompts, check task identity, reconcile reviewer findings, draft or revise task documents when asked, prepare handoffs, or coordinate a separately authorized final-promotion step.

**Required evidence and access:**
- `rules/WEB_AGENT_HANDOFF.md`.
- A confirmed access profile appropriate to the operation. ChatGPT may directly perform explicitly requested file-level updates in authorized trmccormick personal repositories; other sessions must use their confirmed read/write capabilities.
- The exact canonical prompt, task, or workflow template for the requested operation.
- Applicable project `SESSION_GUIDANCE.md` and relevant project/task history when coordinating project work.
- Access appropriate to the specific operation; do not assume that a coordinator can inspect local working-tree state.

**Responsibilities:**
- Select the correct workflow and template before preparing a prompt.
- Verify the exact task filename, task contents, prompt scope, repository, review stage, revision, and prior reports all identify the same work item.
- Track reviewer independence, actual access, evidence boundaries, findings, and dispositions.
- Keep unresolved decisions visible for the human; distinguish recommendations from approvals.
- Deliver complete prompt/file artifacts using the established handoff procedure.

**Must not:**
- Implement application changes merely because it coordinates implementation.
- Treat an initial supplied-package review as a substitute for Git-aware validation.
- Count a mis-scoped report toward a task's review requirements.
- Promote, dispatch, commit, or push without the exact authorization required by the governing workflow.

## Assignment preflight

Before starting, establish:

1. **Role:** Which of the three roles above is assigned?
2. **Target:** What exact task or artifact is in scope? For saved tasks, state the complete exact filename, including date, priority/type, descriptive basename, and extension.
3. **Stage:** Is this an initial review, later-round re-check, Git-aware follow-up, coordination, or final-promotion handoff?
4. **Evidence boundary:** Which task, current template, skill references, and prior reports are actually supplied? For Git-aware follow-up, use the separate Git-aware access instructions.
5. **Authority:** Is the assignment read-only, drafting/revision, coordination, or an explicitly authorized lifecycle action?
6. **Output:** What report, prompt, revised artifact, or handoff is required?
7. **Environment and access profile:** Is this Free Web, Copilot web, Copilot VS Code, or local Ollama? Is access supplied-context-only, GitHub read, local workspace, or authorized GitHub write? Record what was actually verified.

If the prompt's title, background, objective, questions, repository, attachment, or prior reports refer to different tasks, stop and correct the assignment before proceeding. The complete filename is necessary but not sufficient to establish scope.

## Governing documents

- `WEB_AGENT_SESSION_START.md` — operational startup and session conduct.
- `rules/WEB_AGENT_HANDOFF.md` — file delivery and implementation-agent handoff.
- `workflows/task-review/REVIEW_WORKFLOW.md` — recommended review stages and evidence process; mandatory independence and lifecycle authority remain in `rules/GUARDRAILS.md`.
- `docs/reviews/README.md` — review procedures and canonical review materials.
- `prompts/README.md` — prompt/template index and template-first procedure.
- Project `SESSION_GUIDANCE.md` — project-specific constraints and reviewer sequence when the assignment requires project coordination or Git-aware validation.

Role-specific requirements in this guide determine which of these materials a session must read. Do not impose the coordinator's reading list on an independent supplied-package reviewer.
