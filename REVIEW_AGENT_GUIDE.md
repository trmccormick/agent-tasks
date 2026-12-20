# Review & Planning Agent Guide

> **Policy authority:** `rules/TASK_REVIEW.md` defines the canonical cross-project review requirements, independence, evidence, finding reconciliation, and readiness/promotion boundaries. This guide is the operational reviewer procedure and report format; it must not contradict that policy. Project-specific reviewer lineup and order belong in the project's `SESSION_GUIDANCE.md`.

**Last Updated**: 2026-12-18  
**Applies To**: Any agent performing planning, research, implementation, or review sessions  
**Purpose**: Shared responsibilities, authority, and evidence standards

**Agent Selection Note**: Treat provider/model access examples as observations, not guarantees. Confirm the actual capabilities of the specific session and environment before assigning work:
- Repository access may come from a local checkout, GitHub integration, or another authorized connector; verify the repository, branch, and revision actually available.
- Local agents and models running through tools such as Qwen CLI or GitHub Copilot may have filesystem, terminal, and Git access when that environment provides it. Do not infer access from the model name.
- Web agents may have direct GitHub access in some contexts and supplied-file access in others. Confirm whether they can inspect the target private repository and current revision.
- Agents without Git access can still perform research, specification review, and code reasoning when relevant files, excerpts, logs, or examples are supplied; they must distinguish supplied evidence from live repository verification.
- Re-check tool availability, permissions, and access for every new session.

**Local repository convention:** All Git repositories pulled/cloned for this workflow are kept under `~/Documents/git/` on every laptop. For agents running locally in the user's development environment, use the local checkout by default and provide exact paths such as `~/Documents/git/agent-tasks/` and `~/Documents/git/<application-repository>/`. Resolve `~` to the current machine's actual home directory; never assume one laptop's absolute path applies everywhere. Local review prompts should direct the agent to inspect current files in those checkouts and record branch, HEAD commit, and working-tree status. Do not route a local agent to an attachment-only review merely because the repository is private. Use supplied attachments for external reviewers who cannot access the private repository. If a local checkout is unexpectedly absent or unreadable, report the exact path and access failure before choosing a fallback.

**Reviewer Routing — Evidence and Capability Determine Access:**

The review process is responsibility-based and flexible, not a fixed public/private model roster or exclusive role assignment. Public/private status affects what evidence a session can access, but does not prescribe a mandatory reviewer lineup or fixed number of agents. Select and combine agents according to task risk, required review coverage, availability, capability, actual access, context capacity, reliability, cost, and expected coordination effort. The goal is to make effective use of the models and tools available while ensuring every required check is actually covered.

**Reassess and escalate when progress stalls:** Model/tool selection is an ongoing decision, not a one-time routing choice. The human may choose another model or environment based on urgency, desired turnaround, availability, cost, and observed progress. If an assigned agent repeatedly struggles, stalls, or returns weak results, do not keep retrying by default. Consider whether it needs missing context or a different access path, whether a clean session would address accumulated context, whether a stronger or better-fitting model is warranted, or whether the task should be decomposed into smaller bounded pieces. Repeated difficulty can indicate that the work is too broad or too complex for the local model currently assigned; it is a reason to reassess task size and model fit, not proof that all local models are incapable. Select a replacement based on the capability and access actually needed, and preserve useful findings when handing work over.

- **Initial draft review:** Every reviewer applies the same two standards: (1) compliance with the current `TASK_TEMPLATE.md` and required workflow structure, and (2) independent assessment, using the reviewer's own knowledge and expertise, of whether the task is technically sound, reasonable, complete, feasible, and appropriately scoped. Reviewer-specific skills may require small setup/reference adjustments, but do not divide these standards among reviewers or create different review methodologies. A supplied package supports this review but must be identified as supplied evidence.
- **Git-aware review:** After at least one independent draft reviewer issues GO, an independent agent with direct access to the actual application repository validates the task against the codebase, project wiki, and actual project needs. It checks paths, architecture, dependencies, conventions, implementation assumptions, and whether the proposed work is appropriate for the project's current direction. This responsibility requires direct access for claims of live repository verification; pasted/uploaded files alone do not establish it.
- **Access and evidence handoff:** An agent without Git access may still perform code or technical analysis when relevant source files, excerpts, logs, or examples are supplied. It may need additional back-and-forth to obtain enough context. Account for that coordination cost when assigning work; do not exclude the agent from other responsibilities solely because it lacks Git access. Clearly distinguish supplied evidence from independently verified repository facts, and obtain Git-aware verification for claims that require the live checkout.
- **Disposition and approval:** Reviewers issue GO/REVISE/STOP for their assigned evidence responsibility. GO recommends readiness for human consideration; it does not promote the task or authorize implementation. After reviewing the consolidated findings and revised task, the human authorizes the final check by sending the task to the designated final checker with the final-pass instruction. That handoff authorizes promotion if the final check passes; no second approval is required.
- **Revision and final check:** The task creator or another designated planning agent may revise the draft in response to findings. For this draft-review workflow, Git-aware validation is a distinct follow-up handoff after an initial reviewer issues GO; send the task to an independent agent with direct application-repository and project-wiki access. Do not treat the initial GO as Git-aware verification or collapse the two stages into one assignment. After Git-aware findings are addressed, the designated final checker, using an environment with the required repository access, verifies every readiness item, checks passing boxes, corrects safe in-scope defects, and performs the authorized promotion on success. Other workflows may combine responsibilities when authorized, but that does not change this draft-review sequence. Disclose any overlap that affects review independence.

---

## Independent Agent Reviews

The task creator normally does not participate in follow-up reviews. The creator may revise the task in response to findings, but that work does not count as independent review. This is a practical independence default, not an absolute model ban: if no suitable alternative is available, disclose the overlap and ask the human how to proceed rather than claiming independence.

Use the configured independent reviewers for the initial draft-review cycle. They all apply the same two standards; the only permitted differences are small accommodations for their actual skills, reference setup, and session capabilities. Repeat the configured sequence after substantive revisions only while no initial reviewer has issued GO; one independent GO is sufficient, and unanimous GO is not required. Once GO is issued, send a distinct follow-up assignment to an independent Git-aware agent with direct application-repository and project-wiki access. This second stage validates codebase accuracy, wiki accuracy, and whether the proposed work meets current project needs. Do not count the initial review as Git-aware coverage or collapse the two stages. Record each disposition and the exact evidence inspected.

The coordinator records each reviewer/creator/reviser/final-checker role, model/provider when known, environment, actual access, evidence inspected, and disposition. Do not assume a model has a capability merely because another session using it had that capability.

## Session Activities, Not Permanent Identities

Planning, research, implementation, technical/specification review, Git-aware review, and final checking are responsibilities or authorized session activities, not permanent identities attached to particular agents. However, in the formal draft-review workflow, initial draft review and Git-aware project validation are distinct handoffs: after the first independent GO, assign codebase/wiki validation to an independent Git-aware agent. Do not collapse these stages merely because one session could technically access both sets of evidence. Other workflows may combine activities when authorized. When a responsibility requires access the session lacks, obtain the evidence through a handoff or assign that specific verification to an appropriately equipped session.

---

## Agent Execution Transparency

When assigning any investigation, implementation, review, or technical work, record and report the following information when available:

**Assignment Records:**
- **Agent name or identifier**: Who/what is being assigned (e.g., "Qwen", "Claude", "Grok")
- **Model identifier** (if known): Actual model version (e.g., "Qwen 2.5-32B", "Claude 3.5 Sonnet"), not role labels
- **Provider/runtime**: Where the agent runs (e.g., "local Ollama", "GitHub Copilot", "web session via Grok.com")
- **Execution type**: Foreground (wait for completion) or background (async)
- **Assignment objective**: The bounded work package (see `DISPATCH_QUALITY_STANDARD.md` for required fields)
- **Expected deliverable**: What should be returned (report, code changes, test results, etc.)

**Completion Records:**
- **Status**: Success, partial, failure, escalation
- **Deliverable produced**: What was actually returned (match against expectation)
- **Premium budget impact** (if known): Whether execution consumed premium allowance; unknown is acceptable
- **Evidence preserved**: For important findings, ensure evidence is saved to appropriate location (reports to `projects/[project]/summaries/`, code changes to source tree)

**Example:** 
> Assigned: Qwen 2.5-32B (local Ollama), background async
> Objective: Inspect workflow documentation; identify gaps, overlaps, contradictions
> Deliverable: Concise report with files inspected, findings by category, recommendations
> Status: Completed successfully
> Premium impact: None (local execution)
> Evidence: Report saved to `summaries/workflow-docs-analysis.md`

This transparency ensures:
- Clear accountability for which agent performed which work
- Accurate tracking of budget usage (premium vs. local)
- Ability to verify agent capability claims against actual execution
- Informed future agent selection based on observed performance

---

## Reviewing Draft Tasks for Scope Approval (Independent Review Agent)

**When assigned**: You are assigned by the human or review coordinator to review a draft. The task creator is normally a different agent/session; if you discover you created or materially authored the task, disclose that and do not present your assessment as independent. Review only the responsibility and evidence access assigned to your session.

**Your role**: Assess whether the draft task is ready for human approval to move from `tasks/backlog/drafts/` to `tasks/backlog/current/` by default, or to a documented workstream/phase folder. You provide a GO/REVISE/STOP disposition that informs human approval decision.

### Review Package and Dispatch Prompt

Use `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` as the single authoritative source for the required current review artifacts, supplemental prior-round reports and revision summaries, upload-limit handling, optional ZIP transport, and copy/paste dispatch prompt. Do not maintain a competing package definition in this guide or another prompt fragment.

This guide governs reviewer responsibilities, evidence standards, review restrictions, dispositions, and human authority. Use `docs/reviews/REVIEWER_ACCESS_GUIDE.md` to select the access profile for the actual session. If a project has no applicable project guide, follow the fallback specified in the canonical prompt template.

#### Context to include in the review prompt

The canonical prompt template defines the required materials and transport. Use its context fields to summarize the task's objective, established decisions, evidence boundaries, and material constraints:

- **Task identification**: draft filename and path, agent-tasks repository, main application repository, and branch under review.
- **Review objective**: one or two sentences explaining what the task proposes to do and why it was created.
- **Established decisions**: relevant decisions from prior work that the draft must preserve. Clearly distinguish established decisions from hypotheses and questions still requiring verification.
- **Known evidence boundary**: identify any supplied logs, diffs, screenshots, handoffs, or command output, and say whether they are supplied evidence or independently verified.
- **Special review constraints**: task-specific scope limits, preservation requirements, environment cautions, or other gotchas that materially affect the review.

A reviewer with GitHub access may inspect relevant project files to cross-check context and current paths. If the reviewer cannot access relevant files, it must state that limitation and avoid claiming independent verification. Information available only on the project machine (command output, uncommitted files, container state) must be supplied as raw evidence by Qwen at the human's request; the reviewer asks for it when necessary and does not guess.

#### Review restrictions

This is a **task-specification review only**. The reviewer must not execute the task, modify the draft or project files, dispatch an implementation agent, commit, or push. It must not invent missing facts or assume the draft is correct because it reflects previous handoffs.

For each concern, explain why it matters and propose a precise correction. Separate:
- **Mandatory corrections**: defects that must be fixed before backlog approval.
- **Optional improvements**: useful refinements that do not block approval.
- **Human decisions**: unresolved scope, authority, architecture, or workflow choices that the reviewer must not decide unilaterally.

### Draft-path lifecycle during review (important clarification)

A task remains in `projects/<project>/tasks/backlog/drafts/` with `status: draft` throughout independent review and the human's final-pass handoff. Its dispatch block may therefore contain the draft-location path while it is being reviewed. **Do not treat that draft-location path as a template failure or require the reviewer or task author to rewrite it before the review rounds.**

After the human sends the revised task to the designated final checker with the final-pass prompt, that checker verifies readiness and performs the authorized promotion. As part of that promotion, the checker must update every path that changes with the move—including the dispatch block's Task path, Step 0 source/destination commands, verification commands, status note, footer, and any other task-specific path references—to the approved post-promotion location. The checker then verifies the source is absent, the destination is tracked, and no stale copy remains. If promotion does not occur, the task and its draft paths remain in `drafts/`.

Reviewers still assess whether the eventual destination is correct: `backlog/current/` by default, or an existing documented workstream/phase folder approved by the human. This lifecycle clarification does not waive any other exact-template or readiness requirement.

### The two shared review standards

Every initial draft reviewer must independently apply both standards in the same review. Neither standard is assigned exclusively to a particular reviewer:

1. **Template compliance:** Read the current `TASK_TEMPLATE.md` and assess the draft's required structure, sections, metadata, dispatch interface, lifecycle notes, and readiness requirements. Distinguish required content from cosmetic heading differences; report actual omissions or material deviations.
2. **Independent reasonableness:** Using your own knowledge and expertise, assess whether the task's technical approach, assumptions, investigation, scope, dependencies, acceptance criteria, verification strategy, risks, and proposed work make sense and are sufficiently complete and feasible. Clearly distinguish general technical knowledge from repository facts that need live verification.

A reviewer-specific skill may add a small preflight or reference-loading step. It must not replace either standard or narrow the reviewer to only one of them.

### Phase A — Template Conformance (Mandatory for GO)

Read TASK_TEMPLATE.md and compare every required section against the draft task file. **A material template FAIL means the disposition cannot be GO. A reviewer must also assess reasonableness in the same pass; do not stop after finding a template defect. Record it, continue into Phase B in the same pass, and issue REVISE with one punch-list covering both phases.**

- **YAML frontmatter**: Includes `resume`, `system_domain`, `mvp_alignment`, `local_worker_safe` (and correct `status: draft`); when `status: draft`:
  - DRAFT STATUS NOTE section present
  - DRAFT REVIEW CHECKLIST section present
- **Agent Dispatch Interface**: Exact template block — not a custom/abbreviated substitute. Verify:
  - Step 0 `git mv` instruction present
  - Lifecycle rules (backlog → active → completed) documented
  - Summaries path specified
  - Synthesis contract included
  - No bracketed placeholders remain in the block. Run `grep -nE '\[(project_name|project|BACKLOG_FOLDER|SUBFOLDER|FILENAME|FILL IN)\]' <task file>` and paste the raw output. Expected: exactly one line, the "One allowed substitution" sentence at the head of the block. Any other line is a FAIL (a leftover `[FILL IN]` means the fill pass was skipped). Only `<agent-tasks>` may remain until dispatch.
  - READ FIRST lists `rules/GUARDRAILS.md`, the project's `README.md` and `SESSION_GUIDANCE.md` (if the project has one), then the task file. A task drafted before 2026-11-05 that still has the earlier one-line READ FIRST passes this item; a new draft must use the current block
- **Task Readiness Checklist** section present

### Backlog Placement Check (required before GO)

- Confirm the project uses the standard `tasks/backlog/drafts/` → approved backlog structure, or identify its documented project-specific alternative.
- Recommend `tasks/backlog/current/` for a standalone approved task.
- Recommend an existing workstream/phase folder only when the task belongs to a coordinated sequence and that folder contains a `README.md` defining purpose, scope, prerequisites, dispatch order, and deployment/release sequence/checkpoints.
- If the README is absent or the sequence is unclear, flag it as a workflow defect; do not invent an order or create a folder.
- A GO disposition is only a recommendation for human approval. Reviewers never move tasks, change status, or dispatch work.

### Phase B — Independent Reasonableness Assessment (always assessed alongside Phase A)

Assess all applicable areas and cite evidence for each PASS or positive conclusion:

- **Acceptance Criteria**: Are they clear, measurable, specific, and verifiable without ambiguity?
- **Task Scope**: Is the task appropriately bounded? Does it overlap with active/backlog tasks or imply unapproved scope?
- **Dependencies**: Are prerequisites and blocked/blocks relationships listed and, where possible, checked against `status.md` and active/backlog tasks?
- **Architecture Alignment**: Does the approach match current codebase patterns? Separate verified implementation facts from assumptions that must be checked locally.
- **No Contradictions**: Do task instructions, gotchas, acceptance criteria, file permissions, test requirements, and closeout steps agree?
- **Files Referenced**: Are paths accurate against repository content where accessible? Clearly label paths that could not be checked.
- **Testing Methodology**: Are the proposed tests appropriate to the behavior and risk? Are baselines, controls, repeatability, and environment constraints adequate where applicable?
- **Gotcha Completeness**: Are critical warnings, data-preservation rules, scope boundaries, lifecycle constraints, prerequisites, and environment/version precautions explicit?
- **Evidence Preservation**: Are required commands and evidence-capture instructions complete, reproducible, and copy/paste ready? Can the reviewer distinguish actual results from planned checks?
- **Review Gates and Authority**: Does the task require reviewer GO plus separate human authorization for commit, push, and completion? Are the restrictions clear?
- **Stop Conditions and Closeout**: Are escalation conditions, completion movement, documentation updates, and handoff requirements actionable and consistent?

**Required report format:**

Return a substantive, evidence-based report using this structure. A reviewer may add task-specific detail, but must not omit the disposition, findings, strengths, acceptance-criteria assessment, scope/workflow assessment, or mandatory/optional distinction.

```markdown
# DRAFT TASK REVIEW

## Task Identification
- **Task**: [filename]
- **Task path**: [repository path]
- **Project repository**: [repository]
- **Branch / revision reviewed**: [branch or commit, if known]
- **Review date**: YYYY-MM-DD
- **Reviewer**: [agent]
- **Package revision**: [agent-tasks source revision identified in the dispatch prompt]
- **Review type**: Task-specification review only

## 1. Disposition
**GO** | **REVISE** | **STOP**

[Short rationale. GO means ready for human approval; it does not approve backlog movement or authorize dispatch.]

## 2. Evidence Boundary
State what was directly inspected, what was supplied in the package or prompt, what was checked in GitHub, and what could not be verified. Do not describe supplied evidence as independent verification.

## 3. Phase A — Template Conformance
- **Result**: PASS | FAIL
- [Assess YAML/frontmatter and draft-only sections.]
- [Assess every required TASK_TEMPLATE.md section, exact dispatch block, placeholders, lifecycle, synthesis, readiness, review gate, commit instructions, completion report, and other applicable conventions.]
- [Quote the relevant text or provide command output for each PASS. A PASS without evidence is not checked.]

## 4. Phase B — Content Assessment
Assess acceptance criteria, scope, dependencies, architecture, contradictions, file paths, testing, gotchas, evidence preservation, review gates, stop conditions, documentation, and closeout. For each area state PASS / NEEDS CLARIFICATION / FAIL and give evidence.

## 5. Findings
Number every finding. For each include:
- **Severity**: Critical / Major / Minor / Informational
- **Task section**
- **Evidence / applicable convention**
- **Why it matters**
- **Specific recommended correction**

## 6. Strengths
Identify what the draft already handles correctly.

## 7. Acceptance Criteria Assessment
Assess each criterion for measurability, evidence, and completeness. Identify gaps or ambiguity.

## 8. Scope and Workflow Assessment
Assess boundaries, dependencies, investigation/implementation sequence, evidence handling, approval gates, stop conditions, and closeout authority.

## 9. Recommended Changes
Separate:
- **Mandatory corrections before approval**
- **Optional improvements that can be deferred**
- **Human decisions required**, if any

## 10. Final Recommendation
State whether the task should be approved for human consideration to move to backlog, revised and re-reviewed, or held for human guidance. Do not move the task or dispatch work.
```

**Outcomes:**
- `GO`: Task is ready for human approval to move to `backlog/current/` by default (or a documented workstream/phase folder); GO does not authorize movement or dispatch
- `REVISE`: the planning agent fixes every item on the list in place in `backlog/drafts/`, and the reviewer re-checks only the listed items. If the re-check fails any listed item, issue REVISE again for the remaining items. A second failed re-check stops the task: Tracy decides, and may take it to the direct lane instead of a third round.
- `STOP`: Task has critical issues; recommend human guidance before proceeding

### REVISE Workflow (For Task Creators)

When you receive **REVISE** feedback on a draft task:

1. **Task stays in `drafts/`** — do not move the file; the task creator or another designated planning agent revises it in place.
2. **Fix all mandatory items** listed in the reviewer's report (marked as "Mandatory corrections before approval").
3. **Commit/push revisions only when the human authorizes those Git operations.**
4. **Re-submit the revised task for review** with the updated commit/revision identified. The original reviewer may re-check its findings for continuity when available; another reviewer may be assigned for an independent cross-check or when the original reviewer is unavailable.
5. **Re-check every mandatory correction** against the updated task. Do not limit the check to superficial wording if a correction affects other sections or acceptance criteria.
6. **If all mandatory findings pass:** the reviewer updates the disposition to GO, subject to any other required review responsibility and human approval.
7. **If findings remain unresolved:** issue REVISE with the remaining items. After two unsuccessful re-check cycles, stop and ask the human how to proceed.

**Key points:**
- The task creator may revise but does not count as an independent reviewer.
- Reviewer continuity is useful, but the same reviewer is not mandatory for every revision cycle.
- Different reviewers may independently check corrections when practical.
- Optional improvements may be deferred; mandatory items must pass before advancement.
- The task stays in `drafts/` for the entire REVISE loop and moves only after explicit human approval.

---

## Human: Prepare Every Draft Review Dispatch

Use `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` for every independent draft-review dispatch. Select the access profile for the actual session using `docs/reviews/REVIEWER_ACCESS_GUIDE.md`. Do not copy or maintain a separate numbered template/package fragment here; the canonical prompt template carries the required review checks and package instructions. Send one draft task per review.

---

## Authority

Tracy (human) authorizes priorities, assignments, dispatch, and scope changes. 

**Planning agents may recommend reviewers** based on required evidence, task risk, current availability, and each candidate session's actual capabilities/access. Do not restrict recommendations to a fixed model roster. Candidates may include separate Ollama instances, web agents with GitHub access, and currently available GitHub Copilot models in VS Code. State each candidate's environment and verified access. The task creator normally stays out of follow-up reviews; if an exception is proposed, disclose it and leave the decision to Tracy. Tracy selects the actual lineup and may choose a different reviewer based on availability/context.

**Do not assume availability or auto-dispatch** newly drafted tasks — the human makes the dispatch decision.

### Reviewer Authority Over Commits

Reviewers have the following authority regarding commits:

- **GO/REVISE/STOP Dispositions** — reviewers may issue one of three dispositions on implementation work:
  - `GO` = implementation is ready for commit; human authorization still required before any git operations
  - `REVISE` = implementation has issues that must be fixed before review can approve
  - `STOP` = implementation has critical issues; no further work should proceed without human guidance
- **Assess readiness** — reviewers evaluate whether the implementation meets acceptance criteria and is ready for commit
- **Block commits** — by issuing REVISE or STOP, reviewers effectively block the path to commit until issues are resolved

Reviewers do NOT:

- **Commit directly** — reviewers never run `git commit` or `git push` on implementation work
- **Override human authorization** — even with a GO disposition, only Tracy (the human) may authorize commits and pushes
- **Bypass the review gate** — no commit may proceed without first satisfying the reviewer's disposition requirement

### Commit Authorization Chain

The correct flow for authorizing a commit is:

1. Implementation agent completes work → creates evidence artifacts
2. Agent requests reviewer assessment
3. Reviewer assesses and issues disposition (GO/REVISE/STOP)
4. If GO → human reviews and explicitly authorizes commit/push
5. Human runs git operations (or directs agent to run them)

If STOP or REVISE: steps 4-5 do not occur until issues are resolved.

### Scope of Review

Reviewers assess only what the task file specifies. They do not:

- Create new tasks (use TASK_TEMPLATE.md via planning agent)
- Implement code changes during review
- Run implementation tests (implementation agents verify their own work)

### Reviewer Authority

Reviewers exercise the following authorities during their review sessions:

- **Assess implementation work** — reviewers evaluate evidence artifacts, test results, and synthesis reports against task acceptance criteria
- **Issue dispositions** — reviewers may issue exactly one of three dispositions: `GO`, `REVISE`, or `STOP`
  - `GO` = work meets acceptance criteria; proceed to next step (still requires human authorization)
  - `REVISE` = work has issues that must be addressed before proceeding; implementation agent returns with fixes
  - `STOP` = work has critical issues; implementation stops and awaits human guidance
- **Request additional evidence** — reviewers may require more test runs, logs, or analysis before issuing a disposition
- **Reject synthesis reports** — if synthesis does not demonstrate understanding of the task or gotchas

Reviewers do NOT:

- Write code, run tests, or implement fixes during review
- Authorize commits, pushes, or completion (only humans may)
- Override another reviewer's disposition without human involvement

### Commit Authority

Commit authority follows a two-step chain that reviewers cannot bypass:

1. **Reviewer GO** — the reviewer assesses work and issues `GO`. This means "the work is ready for commit," NOT "commit it."
2. **Human Authorization** — Tracy (the human) explicitly authorizes the commit/push/completion. Even after reviewer GO, agents may not proceed without this second step.

| Action | Reviewer Can Do? | Human Can Do? | Implementation Agent Can Do? |
|---|---|---|---|
| Assess work for quality | ✅ Yes | ✅ Yes | ❌ No (not during review) |
| Issue GO/REVISE/STOP disposition | ✅ Yes | ✅ Yes | ❌ No |
| Authorize commit to repo | ❌ No | ✅ Yes | ❌ No (without human auth) |
| Authorize push to remote | ❌ No | ✅ Yes | ❌ No (without human auth) |
| Override reviewer GO | ✅ Not alone — requires human | ✅ Yes | ❌ No |
| Mark task as complete in status.md | ❌ No | ✅ Yes | ❌ No (without human auth after GO) |

### Scope of Review

Reviewers assess only what the task file specifies. They do not:

- Review unrelated parts of the codebase
- Issue dispositions on work that was not part of the assigned task
- Expand or contract the task scope without human involvement

## Evidence Standards

Distinguish three evidence types in all reports:
- **Direct verification** — what you checked yourself this session
- **Supplied evidence** — pasted logs, diffs, handoffs, or other content provided to you; describe conclusions as "review of supplied evidence," not independent live-repository verification
- **Dated claims** — last-known information from status.md or prior handoffs; clearly label as dated and note when it was last confirmed

## Output

Save substantive output (reports, findings, reviews, handoffs) to files when the agent has an authorized writable workspace. **External web reviewers without filesystem access return the complete report in their response** using the required report format above; they must not claim to have saved a file. The human or planning agent may then preserve the returned report in the appropriate summaries/review location. For agents that can save files, report briefly in chat with the outcome, artifact location/name, and any decision needed. Do not paste full artifacts into chat unless the review was performed by an external reviewer without file access or the human requests the full report.

## Escalation

Escalate consequential risks and decisions: architectural conflicts, material scope changes, ownership conflicts, unresolved safety risks, or choices that require Tracy's judgment. Do not escalate ordinary details, stale metadata, or wording differences.

## Referenced Procedures

- **Startup**: `<agent-tasks>/PLANNING_AGENT_SESSION_START.md` — state reconciliation, test-log check, opening briefing
- **Review workflow**: `<agent-tasks>/docs/reviews/REVIEW_AGENT_WORKFLOW.md` — assignment → evidence → targeted review → disposition
- **Closeout**: `<agent-tasks>/SESSION_CLOSEOUT.md` — status.md maintenance, task lifecycle reconciliation, artifact cleanup

Do not duplicate these procedures in this guide.

---

## Model/Tool Configuration Notes (Reference Only)

These notes document local agent setup for context. They are nonbinding reference material and do not determine workflow authority.

**Copilot Agent Setup** (for local executor agents):
- Custom agent file at `~/.../globalStorage/github.copilot-chat/`
- Tool use requires: `chat.permissions.default: bypassApprovals`
- Model selection: qwen3.6:27b (primary) — do not switch mid-session
- Tool use verification: working shows `Ran ls...` as UI element; broken shows JSON/XML text

**Continue Setup** (fallback for local executors):
- Config: `~/.continue/config.yaml`
- Endpoints: M4 (`http://10.6.186.161:11434`), Ryzen 7 (`http://10.6.186.50:11434`)
- Limitation: Manual approval per terminal command; use VS Code editor for file edits

**Known Failure Modes**:
- Model switching mid-session: causes context accumulation, token limit errors
- `sed` for file edits: dangerous, causes corruption — use Continue's apply feature
- No custom `.agent.md`: new Copilot windows print tool calls as text instead of executing

---

## Quick Reference — Generic Role Definition

| Role | You Are | You Do | You Don't |
|---|---|---|---|
| **REVIEWER** | Quality gate before execution | Read synthesis, flag risks, approve/reject | Write code, run tests, commit |
| **PLANNING** | Strategy coordinator | Draft task files, sequence work, create handoffs | Self-assign implementation, make unilateral decisions |
| **STRATEGIST** | Session architect | Triage blockers, update status.md, assign work | Implement code, skip reading project guide |

All agents follow these shared patterns.

---

## When to Escalate

**Do NOT attempt**:
- Implementing code fixes (use EXECUTOR agents)
- Running tests to validate work (use EXECUTOR agents)
- Debugging test failures deeply (use EXECUTOR agents — they have terminal access)

**DO escalate if**:
- Task file seems ambiguous or self-contradictory
- Synthesis report shows fundamental misunderstanding of architecture
- Previous session's work doesn't match completion notes
- More than 2 synthesis reports rejected for same task

---

## Quick Tips

- **Always start with "Read these files first"** — don't assume shared context
- **Create a STATUS REPORT after reading files** — confirms alignment before proceeding
- **Session handoff documents are continuity** — future agents depend on them
- **Task files are the source of truth for executor** — don't repeat in chat, link instead
- **Gotchas in task file are critical** — review agents should flag if executor misses them
