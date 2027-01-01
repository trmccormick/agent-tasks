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

This workflow is being developed and tested in the user's personal `agent-tasks` repository. Its purpose is to improve practical coordination while staying informed by established Samvera development practices, because the user contributes to Samvera/Hyku work professionally. It is an experimental proving ground, not an institutional workflow or a replacement for Samvera guidance. If parts prove useful for WVU work, they must be deliberately adapted to the relevant WVU repository, ownership, permissions, and established practices. WVU repositories must not depend on this personal repository, its links, credentials, remotes, or automation.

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

The current local-agent operating model distinguishes same-host delegation from cross-host work. A Qwen-led planning session may use named agent profiles for subagents when those profiles route to the same host as the planner. The same principle applies whichever machine is hosting the lead session: keep automatically spawned subagents on that host. Profile filenames should make host identity unambiguous; Ryzen-targeted profiles use a -ryzen suffix, following the convention already used for review profiles.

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

Prefer continuous, dependency-aware orchestration over a rigid dispatch-then-wait sequence. Planning and implementation agents should identify useful independent work, delegate bounded research, review, or isolated implementation, and continue their own work while those agents run. When a subagent returns, integrate its result, check dependencies, and reuse that agent for the next useful bounded contribution rather than waiting for every other agent to finish. Implementation agents may also delegate bounded work while retaining ownership of their assigned implementation.

Keep each delegation small and explicit: one objective, a defined scope and output, relevant context, file ownership or read-only boundaries, dependencies, and a stopping point. Avoid parallel edits to the same files unless coordination and merge responsibility are explicit. Do not create parallel work merely to keep agents busy; if coordination and reconciliation cost more than the benefit, keep the work serial.

The user remains the decision-maker for assignments, priorities, permissions, and changes to shared workflow.

### Current local orchestration model and experimental cross-host validation

Keep three operating modes distinct:

1. **Same-host named-profile delegation — current standard.** The lead Qwen planner may use named .agent.md profiles and spawn subagents when the profiles target the same host. This supports parallel contributions and context buildup within the active machine. Do not treat every named profile as experimental; determine its target from its configuration and filename.
2. **Manual cross-host dispatch — available operating method.** The planner may prepare a self-contained prompt for a person to send to a profile on the other machine. For example, an M4 planning session can prepare a bounded research prompt for a Ryzen Research agent while continuing independent work. The human performs the dispatch and brings the result back for integration.
3. **Automatic cross-host spawning/routing — experimental only.** A Planning-to-Ryzen Research delegation completed successfully in an observed December 31, 2026 test, with the user also observing the model launch on the Ryzen host. This is evidence that the route can work, not proof that it is repeatable or reliable enough for routine automatic planner use. Keep automatic cross-host spawning out of the standard planner workflow until repeated validation demonstrates reliable discovery, model selection, endpoint routing, tool use, and result return. Do not assume that selecting a remote model or profile proves the request reached the intended host.

#### Ryzen provider/model selection experiment

A proposed GitHub Copilot provider configuration separates the Ryzen custom endpoint from the M4 Ollama provider. The Ryzen entries explicitly point to http://10.6.186.50:11434; the M4 provider remains separately configured at http://10.6.186.161:11434. The current proposed Ryzen dropdown shortlist is:

| Model ID | Display name | Intended comparison |
|---|---|---|
| gemma4:26b | gemma4:26b (Ryzen) | Existing baseline; retain as the comparison profile. |
| qwen3.6:35b | qwen3.6:35b (Ryzen) | Test Qwen on the Ryzen independently of the M4 instance. |
| gpt-oss:20b | gpt-oss:20b (Ryzen) | First new model-family experiment; confirm it is installed on the Ryzen. |
| gemma4:12b | gemma4:12b (Ryzen) | Lightweight option for narrow research/lookups; confirm installation. |

This is a proposed test configuration, not a verified capability statement. Provider entries make models selectable but do not install them or guarantee that Copilot will route correctly. Keep the M4 provider separate and preserve known-good profiles while testing. Do not replace existing profiles or use aliases as a routing workaround. Confirm actual model IDs against ollama list on the target host before testing.

#### Suggested validation sequence

Test the capabilities independently before combining them:

1. **Dropdown/provider discovery:** confirm the intended Ryzen models appear as selectable entries and the M4 options remain distinct.
2. **Basic connection and endpoint routing:** select one Ryzen model and verify that the request actually executes on the Ryzen, rather than inferring routing from the dropdown label or a successful response.
3. **Tool calling:** test a small, safe tool-using request and verify the expected tools work through the custom endpoint.
4. **Repeated connection reliability:** repeat requests and note connection failures, timeouts, wrong-host execution, or inconsistent model identity.
5. **Model comparison:** compare gemma4:26b, gpt-oss:20b, and gemma4:12b on appropriately bounded tasks; include Ryzen qwen3.6:35b where useful. Record task quality, completion, latency, resource use, and tool behavior rather than assuming advertised context/output limits are guaranteed.
6. **Named profile execution:** after direct model routing works, test each corresponding -ryzen agent profile and verify the selected model and host.
7. **Planner-assisted manual dispatch:** ask the planner to identify independent research, prepare a complete prompt for the Ryzen profile, and continue its own work. Manually dispatch the prompt, then assess whether the planner can incorporate the returned result without losing ownership or duplicating work.
8. **Automatic cross-host delegation:** only as a separate experiment after the preceding pieces work; do not promote it to standard based on a single successful run.

For each test, record the selected provider/model and profile, intended and observed host, actual task/tool outcome, timing or failure, and evidence used to verify routing. Distinguish a configured endpoint, a selected dropdown item, and a request proven to have executed on that endpoint. Keep experimental observations dated and evidence-qualified; a one-off success is not proof of reliability.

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
| `workflows/` | The canonical home for shared workflow material, including clearly labelled working drafts and proposals. New workflow work should be created and maintained here on `main`, not in a separate `workflow-updates/` staging area. |

This is a proposed division of documentation responsibilities, not an approved migration plan. Existing files should be edited only after comparing their current contents and deciding which information is authoritative, which is duplicated, and which is still needed for operational clarity.

## 9. Relationship to Samvera and possible WVU use

Use Samvera's established development practices as the primary external reference when this workflow touches code contribution, review, branching, CI, integration, or release. Hyku-specific guidance can supplement that reference where relevant. Do not invent a competing lifecycle in this personal workflow repository.

The workflow remains experimental until it has been exercised and refined through real work. Any future WVU adaptation is a separate piece of work: identify the institutional need, compare the proposed practice with current Samvera/WVU guidance, remove personal-repository assumptions, and document the adapted process in the appropriate WVU-owned repository. Do not copy this mixed personal workflow wholesale into an institutional project.

## 10. Questions to resolve as the workflow develops

- Which Free Web sessions are most useful for different types of independent research and critique, based on observed results rather than assumed model rankings?
- Which sessions currently have GitHub visibility, and which have write capability? How should those observations be refreshed?
- When should ChatGPT apply a documentation change directly, and when should the change go through a local checkout because it is coupled to code or local validation?
- What is the preferred coordination pattern when several agents are working at once?
- Which handoff details are essential for each environment, and which are redundant with task files or status records?
- How should the general Web Agent workflow link to the separate review workflow without duplicating its review stages, packets, or reviewer instructions?
- Which parts of the existing guides should eventually be shortened, moved, or replaced with links?

## 11. Current scope boundary

This draft does not:
- Define or modify formal task-review stages, review packets, reviewer order, or review acceptance criteria.
- Change universal agent rules or grant new permissions.
- Establish a fixed model ranking or mandatory agent assignment.
- Change project-specific workflows, task lifecycle, or branch/commit requirements.
- Authorize changes to organization-owned repositories.
- Replace the current session-start, handoff, or agent-role documents.

The next useful step is to review this workflow proposal independently of the task-review workflow, then decide what should be incorporated into the stable human-facing workflow and what existing documentation can be simplified. Keep the proposal in `workflows/` on `main` while it is being evaluated; preserve older `workflow-updates/` material only where it has historical or explanatory value, rather than continuing that directory as an active workflow destination.
