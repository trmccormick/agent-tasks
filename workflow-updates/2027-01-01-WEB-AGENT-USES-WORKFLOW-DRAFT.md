# Web Agent Uses and Coordination Workflow — Working Draft

**Status:** Exploratory working draft; not yet an adopted workflow  
**Date:** 2027-01-01  
**Scope:** How Free Web agents and other web-accessible agent sessions contribute to the user's wider agent workflow, coordinate with local Ollama and GitHub Copilot environments, and hand work between sessions.

> This document is a workflow proposal, not a rule. It describes useful ways of working and why they may help. The human chooses the approach for each task and may adapt or skip steps. It does not override agent rules, project guidance, permissions, or the workflow being developed separately for task review.

## 1. Why distinguish Web Agent sessions?

The same provider or model can be used through different products and environments. Those sessions may have different repository visibility, tools, permissions, context, skills, and ability to make changes. A provider name alone is therefore not enough to determine what a session can do.

The useful distinction is between:

- **Agent/provider:** for example ChatGPT, Gemini, Grok, Perplexity, Claude, or a local model such as Qwen.
- **Environment:** Free Web, GitHub Copilot web, GitHub Copilot in VS Code, or a local Ollama session.
- **Actual access and tools:** supplied material only, GitHub read, local workspace and terminal, or authorized GitHub write.
- **Assigned contribution:** research, planning, drafting, analysis, review, implementation, validation, coordination, or closeout.

These are separate dimensions. The human can assign different responsibilities to the same agent in different sessions when its access and capabilities support the work.

## 2. The working environments

The following describes the user's current setup as discussed on 2026-12-31 and 2027-01-01. It is a practical snapshot, not a permanent product capability matrix. Check the actual session before relying on any capability.

### Free Web sessions

The user works with ChatGPT, Gemini, Grok, and Perplexity as separate Free Web sessions. These sessions are used alongside local Ollama models and paid GitHub Copilot agents; they are not themselves the local Ollama runtime.

Potential contributions include:
- Independent research and synthesis.
- Second opinions and critique.
- Reading accessible GitHub repositories and documentation where the session supports it.
- Drafting workflow material, task descriptions, prompts, reports, and handoffs.
- Comparing competing explanations or recommendations.
- Identifying gaps, inconsistencies, and questions for a repository-aware agent or the human.

Actual repository access and write capability vary by session. Do not infer them from provider identity.

### ChatGPT with connected GitHub access

In the user's current setup, ChatGPT can read and directly create or update explicitly requested files in accessible personal repositories owned by `trmccormick`, including `agent-tasks`. A GitHub Contents API write creates a remote commit.

This creates a useful workflow option: when another Web Agent identifies a documentation or task-tracking change, ChatGPT can apply the requested change directly to the authorized personal repository. That can avoid routing straightforward repository text edits through a local implementation agent and preserve local capacity for work that needs a checkout, shell, Docker, or tests.

The boundary matters:
- A GitHub file write is a remote repository change, not a local working-tree edit.
- This session does not thereby gain a local checkout, shell, Docker, or test execution.
- The user's standing direct-write authority is limited to the personal repositories described in `rules/GUARDRAILS.md`; it does not extend to organization-owned repositories such as WVU/Samvera.
- This is a currently available workflow path, not a claim that every ChatGPT session or every provider has the same integration.

### GitHub Copilot sessions

GitHub Copilot is a separate environment from Free Web sessions, even when the same provider or model name is available in both. In particular, Copilot web and Copilot in VS Code should not be treated as interchangeable.

A Copilot VS Code session can use the configured workspace and its tools to inspect a local checkout and, where configured, work with the terminal and subagents. The workspace and tool configuration provide that access; the selected model name does not.

Paid Copilot agents can be useful for repository-aware work when the configured session has the required repository, tool, and authorization access. The exact model and tool availability should be checked at the time of assignment.

### Local Ollama sessions

The user runs local models, including Qwen, on selected machines. Local capabilities depend on the host, installed model, runtime, editor/agent integration, workspace, and tools exposed to the session.

Local sessions are especially useful when work needs:
- A local repository checkout and its current state.
- Shell commands, Git operations, or project-specific tooling.
- Docker, RSpec, or other local validation.
- Implementation against files that are not accessible through a web integration.
- Subagent orchestration, when the configured environment supports it.

Qwen is not restricted to implementation; it may plan, research, review, coordinate, or delegate when the task and its actual environment make that appropriate. The current preference is to preserve local capacity for work that benefits from local execution rather than spend it unnecessarily on simple text edits.

## 3. Choosing a useful contribution

A practical starting point is to ask what the work needs, then select a session with the matching access and strengths. The following are examples, not exclusive role assignments.

| Work need | Potentially useful contribution | Why this can help |
|---|---|---|
| Broad or independent research | One or more Free Web agents | Adds external information or a perspective separate from the local working context. |
| Compare approaches or challenge assumptions | Independent Web Agent opinions | Makes it easier to spot blind spots before committing to a direction. |
| Draft workflow or documentation | ChatGPT, Gemini, Grok, Perplexity, or another capable session | Web sessions can produce and refine structured written material without occupying a local execution environment. |
| Apply an authorized documentation change to a personal repo | ChatGPT with its connected GitHub integration, when available | Can make and verify the remote file change directly. |
| Inspect exact local code, paths, or uncommitted changes | Local Ollama or Copilot VS Code session with the correct checkout | The agent can inspect the actual working tree rather than reason from supplied excerpts. |
| Implement and run local checks | A suitable local/Copilot execution session | The work requires the project environment and executable tools. |
| Independent review or critique | A separate suitable session | An independent perspective can expose omissions; use the separately maintained review workflow for formal task-review stages. |
| Coordinate findings and prepare a handoff | A coordinator with sufficient context and access | Consolidates outputs and makes the next action clear. |

The best choice can change during a task. For example, a Web Agent may discover a code-level question that requires local inspection; a local agent may identify a documentation update that can be completed directly through GitHub. Reassigning a bounded part of the work is often better than forcing one session to do everything.

## 4. Example collaboration patterns

### A. Web research feeding local planning

1. The human or planning agent identifies a concrete research question.
2. A Free Web agent researches the question and records sources, uncertainty, and recommendations.
3. The planning agent evaluates the findings against the actual project state.
4. If the findings expose a repository-specific question, a session with repository access verifies it.
5. The human decides whether to turn the result into a task, documentation change, or further research.

Why: external research can proceed without occupying the local execution environment, while repository-dependent conclusions are still checked against the actual project.

### B. Independent opinions followed by synthesis

1. Give separate agents the same clearly bounded question and sufficient common context.
2. Avoid sharing one reviewer's conclusions with another when independent judgment is important.
3. Compare agreements, disagreements, evidence, and assumptions.
4. Have a coordinator synthesize the results without hiding unresolved differences.
5. Ask the human to resolve decisions that depend on project priorities or preferences.

Why: independent perspectives can find different problems. Agreement is useful evidence, but disagreement should be investigated rather than averaged away.

Formal task-review stages and reviewer-specific packet requirements belong to the separate review workflow, which is being developed independently. This draft does not redefine or duplicate that process.

### C. Web Agent finding to direct documentation update

1. A Web Agent identifies a documentation or tracking change and provides the rationale and exact proposed content.
2. The human asks ChatGPT to apply the change to a named file in an authorized personal repository.
3. ChatGPT fetches the current file, makes a focused edit, and verifies the resulting remote file and commit.
4. The handoff or report records the exact path and commit.
5. A local agent is involved only if local checkout state, tests, or related code work are needed.

Why: simple repository text changes do not need to consume the time or execution capacity of a local implementation session.

### D. Local implementation with Web Agent support

1. A local planning or implementation agent owns the repository-specific task and verifies its scope.
2. A Web Agent can independently research a narrow question, compare an API or design approach, or critique a supplied plan.
3. The local agent continues useful work while independent research is underway, when dependencies allow.
4. The local agent checks any consequential external finding against the repository and project constraints.
5. The implementation agent performs local validation and reports evidence from the actual environment.

Why: parallel research can reduce waiting, while the agent with the checkout retains responsibility for repository correctness and execution.

### E. Session closeout and continuation

1. Record what the session actually inspected and changed.
2. Distinguish reported findings from independently verified facts.
3. Record exact repository, branch or revision, paths, and commit when relevant.
4. Identify unresolved questions, blockers, and the next useful action.
5. Save a handoff in the environment-specific agent folder when the work needs to continue in another session.

Why: a handoff lets another session continue without assuming it shares the previous session's tools, access, or conversation context.

## 5. Keeping parallel work useful

Parallel agents are most helpful when each has a distinct, bounded contribution. Before starting parallel work, consider:
- Are the questions genuinely independent?
- Does each agent have enough context and access to do its part?
- Will one agent's result materially help another?
- Is there a clear owner for integrating the results?
- Could two agents edit the same file or make conflicting changes?
- Would coordination and reconciliation cost more than the parallel work saves?

Prefer parallel research, independent critique, or separate file ownership over multiple agents making simultaneous edits to the same artifact. When one agent returns, its result can be integrated and that agent can be given another bounded contribution; it is not necessary to wait for every agent if the work is dependency-aware.

The user remains the decision-maker for assignments, priorities, permissions, and changes to shared workflow.

## 6. Handoff identity: keep environments distinct

The same provider/model can be used in different environments. Handoff histories should preserve that distinction so the next session does not inherit incorrect assumptions about access or tools.

Current folder convention:
- Free Web sessions use an environment-qualified suffix, for example `chatgpt-free-web`, `gemini-free-web`, `grok-free-web`, or `perplexity-free-web`.
- A provider/model used through GitHub Copilot has a separate folder, for example `grok-github-copilot`.
- Local Ollama sessions use their own agent/environment folder as established by the project.
- Check the existing project handoff folders before choosing a path. Do not merge histories from different environments.

A useful handoff records:
- Provider/model and session environment.
- Actual access: supplied context, GitHub read, local workspace, or GitHub write.
- Project and exact repository.
- Branch/revision and commit, where relevant.
- Files changed and whether changes were remote GitHub writes or local working-tree edits.
- Findings, evidence, uncertainty, decisions, and next steps.
- Tests or checks actually run, by which environment.

Use the existing `TEMPLATE-SESSION-HANDOFF.md` as the reusable structure rather than copying its full contents into this workflow.

## 7. Evidence and access boundaries

When moving information between environments, preserve how it was obtained:
- A Web Agent's supplied-context analysis is not independent verification of the live repository.
- A GitHub read confirms only the repository content and revision actually inspected.
- A local checkout may contain uncommitted changes or differ from the remote branch; record its actual state.
- A remote GitHub Contents API write does not establish that a local checkout was updated.
- A test result is evidence only if the session actually ran the test in the relevant environment.
- A model or provider name does not prove the presence of a tool, skill, permission, or repository connection.

These distinctions help the next agent know what remains to be checked without repeating everything or trusting an unsupported claim.

## 8. Avoiding duplicated documentation

This working draft is intended to bring the Web Agent use patterns together. If the approach is accepted, the next step should be a careful consolidation pass—not copying this entire document into every existing guide.

Potential document responsibilities:

| Existing document | Keep its main purpose focused on |
|---|---|
| `HUMAN_WORKFLOW_GUIDE.md` | Human-facing overview of the overall work process and choices. It can link to this Web Agent workflow rather than repeat the environment details. |
| `WEB_AGENT_SESSION_START.md` | Concise instructions for a web session starting work: identify assignment, verify actual capabilities, read the right references, and respect evidence boundaries. |
| `docs/web-agents/WEB_AGENT_ROLES.md` | Role concepts and distinctions between role, environment, access, and authority. Avoid embedding a long routing playbook. |
| `rules/WEB_AGENT_HANDOFF.md` | Actual handoff mechanics and constraints. Workflow preferences and agent-allocation rationale should not become universal rules. |
| `TEMPLATE-SESSION-HANDOFF.md` | Reusable fields for recording a session's work and state. |
| `notes/AGENT_NOTES.md` | Dated, evidence-qualified observations about current model/session capabilities and preferences. Avoid turning snapshots into permanent workflow requirements. |
| `workflow-updates/` | Exploratory workflow proposals, experiments, rationale, and proposed consolidation changes while workflows are still being developed. |

This is a proposed division of documentation responsibilities, not an approved migration plan. Existing files should be edited only after comparing their current contents and deciding which information is authoritative, which is duplicated, and which is still needed for operational clarity.

## 9. Questions to resolve as the workflow develops

- Which Free Web sessions are most useful for different types of independent research and critique, based on observed results rather than assumed model rankings?
- Which sessions currently have GitHub visibility, and which have write capability? How should those observations be refreshed?
- When should ChatGPT apply a documentation change directly, and when should the change go through a local checkout because it is coupled to code or local validation?
- What is the preferred coordination pattern when several agents are working at once?
- Which handoff details are essential for each environment, and which are redundant with task files or status records?
- How should the general Web Agent workflow link to the separate review workflow without duplicating its review stages, packets, or reviewer instructions?
- Which parts of the existing guides should eventually be shortened, moved, or replaced with links?

## 10. Current scope boundary

This draft does not:
- Define or modify formal task-review stages, review packets, reviewer order, or review acceptance criteria.
- Change universal agent rules or grant new permissions.
- Establish a fixed model ranking or mandatory agent assignment.
- Change project-specific workflows, task lifecycle, or branch/commit requirements.
- Authorize changes to organization-owned repositories.
- Replace the current session-start, handoff, or agent-role documents.

The next useful step is to review this workflow proposal independently of the review-workflow work, then decide what should be incorporated into the stable human-facing workflow and what existing documentation can be simplified.
