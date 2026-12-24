# Task Review Policy

**Status:** Canonical cross-project policy  
**Scope:** Specification reviews, repository-aware reviews, finding reconciliation, and final readiness/promotion checks for formal tasks.

This file defines what a task review must establish. The practical sequence, examples, reviewer prompts, package handling, and report formats live in `docs/wiki/REVIEW_PROCESS.md` and `docs/reviews/`. All draft reviewers apply the same two standards: (1) compliance with the current task template and required workflow structure, and (2) independent assessment, using the reviewer's own knowledge and expertise, of whether the task is technically sound, reasonable, complete, feasible, and appropriately scoped. Reviewer-specific skills may require small setup or reference-handling adjustments, but do not create different review methodologies or divide these two standards among reviewers. The standard initial sequence is Perplexity then Gemini for non-WVU/Samvera projects, and Copilot then Perplexity then Gemini for WVU/Samvera projects. Repeat the applicable review cycle after substantive revisions only while no reviewer has issued GO; one independent reviewer GO is sufficient to proceed to Git-aware review when required. A project may document an explicit variation. Project `SESSION_GUIDANCE.md` may specify a documented project-specific variation; the human may explicitly direct an assignment-specific adjustment.

## 1. Review purpose and authority

A review tests whether a task is clear, bounded, feasible, evidence-based, consistent with project practice, and safe to execute. Reviewers provide findings and a disposition; they do not approve the task, change its lifecycle status, promote it, or dispatch implementation.

A reviewer disposition means:
- **GO:** no mandatory review finding prevents the task from being presented for human approval.
- **REVISE:** identified defects should be corrected and the changed draft re-reviewed where substantive.
- **STOP:** a material ambiguity, risk, missing decision, access limitation, or contradiction requires human direction before review can proceed.

A reviewer GO is a recommendation, not human approval.

## 2. Review stages

Apply stages proportionately to task risk and project requirements; do not add ceremonial reviews that do not improve confidence.

1. **Supplied-package specification review:** assess the complete task against the current task template and the reviewer's own technical knowledge. The required coordinator-supplied inputs are the complete task and populated reviewer prompt. The reviewer loads the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` from its configured Project/Skill references. Include prior findings and a concise revision summary in the prompt text only when reconciliation is requested. Do not ask first reviewers to inspect repository/local paths, branches, commits, source files, project wiki, or runtime state; these are outside this stage.
2. **Git-aware project validation:** after at least one independent draft reviewer issues GO, follow `docs/reviews/GIT_AWARE_REVIEW_GUIDE.md` to inspect the actual application repository and relevant project wiki/guidance at a named branch/commit or checkout state. Verify whether task claims match the code, whether the wiki is accurate and current, and whether the proposed work is needed and aligned with project goals, architecture, and constraints. Verify paths, symbols, conventions, dependencies, configuration, and feasibility. This is a distinct follow-up handoff after the initial draft-review cycle reaches GO. Do not treat an initial reviewer's GO as completing Git-aware validation or collapse the two stages into one assignment.
3. **Revision and reconciliation:** the task author or designated editor addresses findings. Track every material finding to a disposition; substantive changes that affect scope, architecture, dependencies, safety, or acceptance criteria require another review of the changed material.
4. **Human approval:** present the revised task and consolidated review record to the human. Only the human decides whether to authorize final readiness/promotion.
5. **Final readiness check and promotion:** only after the human explicitly sends the revised task to a designated final checker with the final-pass instruction may that checker perform the authorized readiness check and promote the existing draft on PASS. The final checker verifies evidence, completes supported checklist items, corrects safe in-scope defects, and leaves the task in drafts if a genuine blocker remains.
6. **Dispatch:** promotion places the task in approved backlog; it does not itself dispatch implementation. Human dispatch is a separate authorization and lifecycle action.

The exact gates for a particular task may be stricter in the task or project guidance. A reviewer must not waive a required gate.

## 3. Independence and reviewer selection

- The task creator normally does not count as an independent reviewer. The creator may revise the task in response to findings.
- Select reviewers for relevant expertise, actual access, ability to inspect the required evidence, independence, availability, and risk coverage. Determine repository-aware eligibility from the specific repository's visibility and the reviewer's actual access—not from a broad project label such as WVU or Samvera. Apply the established initial sequence: non-WVU/Samvera projects use Perplexity → Gemini; WVU/Samvera projects use Copilot → Perplexity → Gemini. Re-review substantive revisions as needed until at least one independent draft reviewer issues GO. Do not require unanimous GO or GO from every reviewer in the sequence. Resolve or explicitly carry forward material findings for the Git-aware review and human decision; a GO is a recommendation, not approval. Other reviewers may be added selectively when their expertise, access, or perspective would materially improve confidence. Optional candidates include Claude, Grok, GitHub Copilot models (including Haiku), and Qwen. They supplement rather than silently replace the preferred sequence; choose them based on the task and available capabilities, not as a mandatory lineup. The human may request an additional reviewer or an assignment-specific change.
- The initial draft-review cycle and Git-aware review are distinct evidence stages. The initial reviewers all apply the same two standards; the later Git-aware reviewer validates the task against the actual codebase, project wiki, and project needs. One session may cover both stages only when it has the required direct access, capability, and independence, and the evidence for both stages is clearly reported.
- A delegated subagent or implementation participant does not count as an independent reviewer merely because it is a separate invocation.
- If the creator must participate in a review due to availability constraints, disclose the overlap and ask the human how to handle it.
- A project's `SESSION_GUIDANCE.md` may document an explicit variation or specialist reviewer, but must not silently contradict the standard lane sequences above. Optional reviewers such as Claude, Grok, GitHub Copilot models (including Haiku), or Qwen may be added when useful; they are not required on every task and do not replace the preferred reviewers unless the human explicitly directs that change.

## 4. Evidence and access

### Repository visibility and Git-aware reviewer eligibility

Repository visibility is a property of the individual application repository, not its project category or organization. Some WVU repositories (for example, the public `wvu_knapsack` Hyku setup) are open source; other WVU repositories are private. Most Samvera ecosystem work is open source, but verify the specific repository rather than assuming. Use these eligibility rules:

- **Local Haiku and Qwen:** eligible for Git-aware review when the repository is present in the local checkout and the assigned agent can inspect it. This includes private repositories; local availability must still be confirmed.
- **Claude, Grok, and ChatGPT:** eligible when the specific repository is public and accessible to that session, or when the session has authorized access to a private repository. Do not claim Git-aware review from a URL or supplied files alone.
- **Any reviewer:** must be independent of the task creator and must identify the exact repository, branch/commit, and working-tree state or other evidence boundary inspected.

If no independent reviewer can access the repository, use a local eligible reviewer or explicitly record that repository-aware verification remains outstanding. Do not treat attachment-only review as a substitute.


For supplied-package specification review, identify the complete exact task filename and report the task supplied plus the current template and review guide actually loaded from configured references; list prior findings included for reconciliation. Distinguish task statements, general technical knowledge, assumptions, and questions reserved for later project validation. Do not require repository paths, local paths, branches, commits, or live verification in this report. Git-aware follow-up separately records the repository revision and evidence it inspects.

A supplied file, pasted excerpt, screenshot, or repository URL is not proof of live repository inspection. The first supplied-package review is deliberately a specification/technical review only; it does not claim Git-aware verification. Repository-aware review requires an actual checkout or equivalent direct access, whether the repository is public or private. Public repositories may be accessible to external reviewers; private repositories require authenticated access or a local checkout. Local Haiku and Qwen agents can perform Git-aware review when the relevant repository has been pulled locally and the assigned session can inspect that checkout. Claude, Grok, and ChatGPT can perform Git-aware review when the specific repository is public or they otherwise have authorized access. Do not assume all WVU repositories are private or all Samvera/WVU repositories are public; check the individual repository.

Reviewers should cite concrete paths, symbols, commands, or task sections. Do not invent line numbers, file paths, test results, or repository state. If evidence cannot be inspected, say so and assess whether the gap is material.

### Task identity and review-scope integrity

Before any review is counted toward a task's required review coverage, the coordinator and reviewer must verify the task's **complete exact filename**, including date, priority/type, descriptive basename, and extension. The filename in the prompt must match the actual attachment or directly inspected repository file character-for-character. They must also verify that the prompt title, background, objective, review criteria, project/repository, requested review stage, task contents, and any prior reports all refer to that same work item. A filename match alone does not establish that the review assignment is correctly scoped.

If the prompt mixes tasks/workstreams, or if a prior report concerns a different task or revision, stop and correct the assignment. A mis-scoped report may be retained as an audit artifact but does not count as review coverage and cannot satisfy a review gate. Do not infer intent from a path, a nearby task, or whichever filename appears last in the prompt. Use the complete filename in all review and final-pass handoffs; include the repository path only as additional location information.

## 5. Required assessment areas

Assess what is applicable to the task, including:

- Objective, expected outcome, scope, exclusions, and bounded deliverables.
- Measurable acceptance criteria and evidence required to demonstrate each one.
- Dependencies, prerequisites, sequencing, and conflicts with other active/backlog work.
- Alignment with current project architecture, conventions, wiki, and operational constraints.
- Accuracy of referenced files, paths, symbols, versions, configuration, and commands.
- Appropriate targeted verification, baseline/control needs, test data, and environment assumptions.
- Safety, data handling, destructive actions, security, deployment, and rollback/stop conditions.
- Required decisions, authorization boundaries, lifecycle transitions, and closeout/documentation obligations.
- Internal consistency: instructions, acceptance criteria, permissions, testing, and handoff must not contradict one another.
- Task size: implementation work should be bounded and independently reviewable where practical.

Do not demand irrelevant checklist items. Explain why a requirement applies when it is not obvious.

## 6. Findings and reconciliation

Each material finding should state:
- Identifier and severity (Critical / Major / Minor / Informational).
- Exact task section or repository evidence.
- Why it matters.
- Required correction or decision.
- Whether it is mandatory before GO or optional.

Maintain a disposition for every material finding: **fixed and verified**, **accepted by human**, **deferred with rationale**, **not applicable with rationale**, or **open**. Do not silently drop findings or convert disagreement into consensus. Preserve competing claims and the evidence used to resolve them.

A material revision must be checked against the relevant finding. Do not require a full repeat of unrelated review work when only a narrow correction changed.

## 7. Final readiness and promotion contract

The final checker is not a substitute for the independent review stages or human decision. The final checker must:

1. Confirm the human's explicit final-pass handoff for this specific draft.
2. Verify required review coverage and dispositions; confirm mandatory findings are resolved or explicitly accepted by the human.
3. Read the current task, project guidance, and relevant wiki; verify repository paths and destination against current evidence.
4. Independently assess every readiness checklist item. Complete unchecked items when evidence supports completion; an unchecked box alone is not a blocker.
5. Correct safe, in-scope task/readiness/path defects and re-verify them. Do not expand approved scope or redo the substantive review.
6. Stop and leave the task in drafts for a genuine blocker: missing required review coverage, unresolved mandatory finding, failed criterion, essential unverifiable evidence, contradictory repository state, or invalid/undocumented destination.
7. On PASS, promote the existing file to the approved backlog location, update status and all location-dependent references/indexes, and verify exactly one canonical task file remains.
8. Report the final path, completed checklist, finding dispositions, and verification evidence.

The final-pass handoff authorizes promotion on PASS; no redundant approval is needed after a successful check. **Promotion does not authorize implementation.** The human separately dispatches the approved task, at which point it moves to active under the dispatch instructions.

## 8. Relationship to other guidance

- `rules/GUARDRAILS.md` defines universal authority, safety, and task lifecycle boundaries.
- `rules/ORCHESTRATION.md` defines planner/subagent delegation boundaries.
- `TASK_TEMPLATE.md` defines the task record and readiness checklist.
- `docs/wiki/REVIEW_PROCESS.md` explains the practical workflow and lessons.
- `REVIEW_AGENT_GUIDE.md` contains the initial web-review procedure; `docs/reviews/GIT_AWARE_REVIEW_GUIDE.md` contains the separate live codebase/wiki validation procedure; the remaining files in `docs/reviews/` contain reusable prompts and supporting procedures.
- Project `SESSION_GUIDANCE.md` defines project-specific reviewer preferences, order, expertise, and access.

If guidance conflicts, follow the controlling authority hierarchy in `rules/GUARDRAILS.md`; project-specific reviewer preferences cannot weaken this policy's independence, evidence, or human-approval requirements.
