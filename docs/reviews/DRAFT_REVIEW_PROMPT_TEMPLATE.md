# Draft Review Prompt Template

**Applies To**: Any human or planning agent coordinating an independent draft-task review
**Purpose**: Shared package, evidence, and review baseline for every draft-review dispatch. Use the reviewer-specific prompt template when one exists; select access instructions by the actual session capabilities, not by model/provider name.
**Authority**: This file is the single authoritative definition of draft-review package contents, prior-round supporting material, upload-limit handling, and optional ZIP transport. All initial draft reviewers apply the same two standards: template compliance and independent reasonableness using their own knowledge. Reviewer-specific setup differences are limited to small skill/reference/access accommodations. Reviewer responsibilities, evidence standards, and dispositions live in the root `REVIEW_AGENT_GUIDE.md`; actual-session access-profile selection lives in `REVIEWER_ACCESS_GUIDE.md`. Reviewer-specific prompt templates may add required skill activation, provider/session preflight, and role-specific instructions, but must preserve these shared package and authority rules. Gemini's skill-aware template is `docs/reviews/GEMINI_DRAFT_REVIEW_PROMPT_TEMPLATE.md`.

---

## Rules (apply to every agent)

1. **One draft task per review.** Two drafts means two reviews, run in dependency order. Identify the target by its complete exact filename, including date, priority/type, descriptive basename, and `.md` extension; a shortened title or path alone is not sufficient. Before dispatch, cross-check that the prompt title, background, objective, review questions, project/repository, task filename, and actual attached/pasted task all describe the same work item. A filename match alone is insufficient if the review criteria describe another task. Stop and correct any mismatch before sending.
2. **Required materials depend on the actual access profile.**
   - **Supplied-package-only / non-Git-aware review:** exactly two required current artifacts: (a) the complete draft task under review and (b) the current root `TASK_TEMPLATE.md`. Every reviewer uses both shared standards: assess compliance with that template and independently assess whether the task is technically reasonable using its own knowledge and expertise. Do not require, request, or wait for additional repository files or project documentation. No additional project files are prerequisites for this profile.
   - **Git-aware follow-up:** use `GIT_AWARE_REVIEW_GUIDE.md` and inspect the actual application codebase and canonical project wiki/guidance directly from the repository/checkout. Verify task claims and whether the proposed work is appropriate for current project needs. Record repository, branch/commit, working-tree state, and exact evidence inspected. Do not ask the coordinator to attach files already accessible in the repository.

   The initial web-review procedure and report format are defined by the root `REVIEW_AGENT_GUIDE.md` and this prompt. The separate Git-aware follow-up procedure is defined by `GIT_AWARE_REVIEW_GUIDE.md`. Skill-bundled copies are procedural aids only; they do not replace current canonical files.

   **Prior-round history is supplemental.** When the reviewer is asked to reconcile earlier findings, provide every relevant preceding report and a concise finding-by-finding revision summary. Identify each report's reviewer, date, and reviewed task revision. For supplied-package-only review, provide this history in chat or as optional supporting files; it does not add required repository artifacts. Do not omit history while still asking the reviewer to reconcile it. If a prior report is unavailable, the reviewer may assess the current draft independently but must explicitly limit its reconciliation claims.

   For initial web review, provide the root `REVIEW_AGENT_GUIDE.md` through the reviewer skill or supplied reference materials when required by that session. The Git-aware agent uses `GIT_AWARE_REVIEW_GUIDE.md` for the separate follow-up.
3. **The prompt is pasted into chat, never uploaded.** It is not a review artifact.
4. **Approval target is `backlog/`**, not `active/`. Moving to `active/` happens at dispatch, Step 0 of the Agent Dispatch Interface.
5. **Draft paths remain in place during review.** The task stays in `tasks/backlog/drafts/` with `status: draft` through all review rounds and the human final-pass handoff. Do not demand premature path rewrites. The designated final checker updates every path reference to the approved post-promotion location as part of promotion.
6. **Follow project-specific reviewer order, with a one-GO threshold.** Use the configured sequence and re-review substantive revisions as needed. Stop the initial draft-review cycle once any independent reviewer issues GO; do not require every reviewer to issue GO. Carry material unresolved findings into Git-aware validation and human review.
7. **Reviewers are read-only**, whatever their session permits.
8. **Route local agents to local checkouts first.** All pulled/cloned repositories are under `~/Documents/git/` on every laptop. A local agent should inspect the exact local checkout directly; do not use an attachment-only prompt just because the repository is private. External reviewers without private-repository access use Block B.
9. **Pick the ACCESS PROFILE by the actual session environment.** Do not infer local filesystem access from a model name. If the expected local checkout is missing/unreadable, report the exact path and use Block B only if the human chooses that fallback.

## Access profiles (confirm per session; never infer from model name)

| Profile | Actual session capability | Instructions |
|---|---|---|
| Repository-read | Can open specified GitHub paths and inspect named branch/commit | Block A |
| Repository-read/write | Can read and write GitHub; review remains strictly read-only | Block A + write lock |
| Supplied-package-only | Cannot access repository in this session | Block B |
| Local workspace | Local agent running in the user's development environment | Use Block C; inspect the checkout under `~/Documents/git/` and record resolved path, branch, commit, and working-tree state |

These are access profiles, not model categories. Ollama models, web agents, and GitHub Copilot models may fit different profiles in different sessions. Copilot offers multiple models; premium availability is controlled by Tracy. Never assume a particular model is available.

All initial draft reviewers use the same two standards and, for supplied-package-only review, the same required package: the complete task plus the current `TASK_TEMPLATE.md`. The only difference between access profiles is what evidence the reviewer can directly verify. The later Git-aware stage uses direct repository access and also inspects relevant project wiki/context.

---

## Independence and evidence requirements

- The task creator normally stays out of follow-up reviews. It may revise the task, but its assessment does not count as independent review. If availability makes creator participation unavoidable, obtain the human's direction and disclose the overlap.
- Use separate agent instances for independent reviews; prefer distinct models where practical, without requiring a fixed lineup.
- Supply GitHub repository paths, branch names, and commit hashes for repository-capable reviewers. Uploads are unnecessary when they can read those files directly.
- For local VS Code/Copilot or Ollama sessions, state whether the review uses a local checkout or GitHub. Record exact checkout/branch/commit and whether uncommitted changes are visible.
- Copilot model availability, including premium access, is decided by Tracy; do not assume or auto-select premium models.

## Pre-send checklist (human or planning agent)

- [ ] Exactly one draft task is under review.
- [ ] The populated prompt names the exact task filename, including the full date/priority/type/name and .md extension, near the beginning.
- [ ] The exact filename in the prompt matches the actual attached/pasted draft filename character-for-character; mismatch means stop and correct the package before dispatch.
- [ ] The prompt title, background, objective, evaluation questions, project/repository, and requested review stage all match the named task's actual purpose and scope; no criteria have been carried over from another task/workstream.
- [ ] Every supplied prior review report identifies the same complete task filename and reviewed revision; mis-scoped reports are excluded from review completion and are labeled as audit artifacts only.
- [ ] Access profile is correct: supplied-package-only has the draft and current `TASK_TEMPLATE.md`; Git-aware has direct repository/checkout access to the current review and project files.
- [ ] Every `[PLACEHOLDER]` below is filled. Check: `grep -nE '\[[A-Z_]+\]' <prompt file>` returns nothing.
- [ ] Exactly one access profile kept, matching the actual session.
- [ ] Assigned skill preflight completed in this exact session; bundled skill references are procedural aids, not substitutes for the required current materials.
- [ ] Confirmed the required materials for the selected access profile are actually readable.
- [ ] Established decisions are separated from open questions.
- [ ] The prompt asks the reviewer to assess both template compliance and independent technical reasonableness, not a provider-specific subset.
- [ ] The package contains the complete current task and current root `TASK_TEMPLATE.md`; any additional files are supplemental only unless the selected Git-aware stage requires direct repository inspection.
- [ ] If this is a later review round, every preceding report whose findings must be reconciled and the finding-by-finding revision summary are available either in chat or in the ZIP; the revised task revision/commit is identified.

---

## Optional supplied ZIP package

Use a ZIP only when a supplied-package-only reviewer needs a convenient transport for the two required artifacts or when supplemental prior-round history is substantial. For non-Git-aware review, include only the complete draft and current TASK_TEMPLATE.md as required artifacts; prior reports and revision summaries are optional supporting history when reconciliation is requested. Include a short manifest identifying the task revision, template source/revision, and any supplemental history. Do not include project repository files or unrelated project documentation. The prompt is still pasted into chat and the reviewer uses Block B. A ZIP does not grant repository access or permit claims of live verification.

## THE PROMPT (copy from here)

```text
TASK UNDER REVIEW — EXACT FILENAME: [EXACT_TASK_FILENAME.md]
The attached/pasted draft must have this exact filename. Before reviewing, verify that the supplied artifact's filename matches this value exactly, including date, priority, type, descriptive name, and .md extension. If it does not match or cannot be established, STOP and ask the coordinator; do not review a different task.

You are an INDEPENDENT REVIEW agent. The task creator normally does not participate in follow-up reviews. If you created or materially authored this task, stop and tell the coordinator; do not present your assessment as independent unless the human explicitly directs an exception, in which case disclose the overlap and do not count it as independent coverage. Task-specification review only. Do not execute the task, edit or create any file, commit, push, dispatch work, or write a replacement task. Return the review as text in this chat.

ASSIGNMENT
- Exact task filename (must match the attached/pasted artifact exactly): [EXACT_TASK_FILENAME.md]
- Draft under review: [TASK_FILE] (path in repo: [TASK_PATH])
- Attachment identity check: [CONFIRMED MATCH / NOT CONFIRMED — do not dispatch until confirmed]
- Agent-tasks repository: trmccormick/agent-tasks
- Project: [PROJECT]; main application repo and branch: [APP_REPO_AND_BRANCH]
- Package/repository revision: [PACKAGE_COMMIT OR SUPPLIED REVISION]
- Review stage / sequence position: [ROUND_AND_REVIEWER_ROLE]
- Prior review reports and dispositions (include every preceding round whose findings must be reconciled): [ALL_PRIOR_REVIEW_REPORTS_OR_NONE]
- Mandatory prior findings incorporated before this review (if later round): [REVISION_SUMMARY_OR_NONE]
- Decision requested: is this draft ready for Tracy's consideration for promotion from drafts/ to backlog/?

SESSION SKILL PREFLIGHT — NOT PART OF THE REVIEW PACKAGE
- Assigned skill for this exact session: [EXACT SKILL NAME / NONE]
- Preflight status: [COMPLETED IN THIS SESSION / NOT COMPLETED]
- Before reviewing, confirm this session can load the assigned skill and all mandatory bundled references. Report exactly what was loaded. Never infer access from provider/model name, another session, or an earlier status check.
- If an assigned skill or mandatory reference is unavailable, STOP and report it to the coordinator.
- Skill-specific instructions may add small setup/reference steps, but they do not divide or narrow the two shared review standards. If an installed skill or Project instruction conflicts with this shared requirement, disclose the conflict and still assess both template compliance and independent reasonableness; do not silently follow a technical-only or template-only scope.
- A pre-dispatch status check verifies skill access only; it is not the review.
- Skill-bundled references are procedural resources. For supplied-package-only review, the required current artifacts are the complete task and root TASK_TEMPLATE.md. For Git-aware review, read the current repository files directly.

PACKAGE AND ACCESS RULES
- **Supplied-package-only / non-Git-aware:** the required package is only (1) `[TASK_FILE]` and (2) the current root `TASK_TEMPLATE.md`. The reviewer applies its own technical knowledge and the review procedure in this prompt. Do not request additional repository files or project documentation. Do not use web search as a substitute for private repository evidence. Lack of repository access is an evidence boundary, not a reason to stop.
- **Git-aware follow-up:** read the complete draft and review history, then follow `GIT_AWARE_REVIEW_GUIDE.md` while inspecting the actual application repository and project wiki. Do not request attachments for files that can be read directly.
- Do not review from memory or an unverified link. Do not claim an artifact was attached merely because the prompt lists it.
- For a later-round reconciliation, if a prior report is missing, explicitly limit the comparison and do not claim its findings were evaluated. A supplied-package-only reviewer is not expected to verify live Git, repository state, branches, commit existence, current alerts, or runtime state; a supplied commit hash is identification context unless the selected access profile actually permits verification.
- The review procedure and required report format are specified in this prompt. State the package/repository revision as supplied or verified according to the evidence actually available. Do not use web search as a substitute for private repository evidence. The review procedure and required report format are specified below. Disposition is GO, REVISE or STOP only. State the package commit as supplied/verified according to the evidence actually available.

REVIEW REQUIREMENTS
A. Template compliance (mandatory): Read the supplied/current TASK_TEMPLATE.md and compare every required section against the draft. Verify YAML fields (status, resume, priority, type, system_domain, mvp_alignment, local_worker_safe), DRAFT STATUS NOTE, HUMAN DRAFT REVIEW CHECKLIST, the full Agent Dispatch Interface, Task Readiness Checklist, review gate, and task-specific required sections. Distinguish required content from exact heading wording: report heading differences as mandatory only when the template requires that exact heading or the difference obscures/misplaces required content; otherwise classify them as optional consistency improvements. Flag missing or materially altered requirements as REVISE. Do not GO if the template is non-compliant.
B. Agent Dispatch Interface: compare the entire block line by line with the canonical template after authorized project/path substitutions. Draft-location paths are expected while status is draft and are NOT a defect. The final checker updates all path references during authorized promotion. Do not require path rewrites during review.
C. Independent reasonableness (mandatory): using your own knowledge and expertise, assess technical correctness, assumptions, bounded scope, dependencies, architecture alignment, contradictions, testing strategy, gotchas, evidence capture, review gates, stop conditions, closeout, and whether the proposed work is sensible and feasible. Do not limit yourself to a provider-specific checklist. Clearly label repository-dependent claims that cannot be verified in this access profile. Separate facts, supplied evidence, dated claims, assumptions, and human decisions.
D. Source identity: for a supplied package, identify the draft revision and the source/revision of `TASK_TEMPLATE.md` if provided. If the template's current status cannot be established, disclose that limitation. For Git-aware review, identify the repository revision actually inspected. Do not claim verification beyond the selected access profile.

REVIEW ROUND CONTROL
- Follow the project's documented reviewer sequence. This assignment is [ROUND_AND_REVIEWER_ROLE].
- If this is Round 2 or later, verify the supplied revision summary against the updated task. Confirm each mandatory finding from every supplied preceding report has been addressed in the draft before assessing new issues. If a prior report was not supplied, disclose that gap and do not claim to have reconciled it. If a mandatory finding is still unresolved, identify it explicitly and do not treat the prior round as completed.
- Do not convert access limitations into task defects. In a supplied-package-only session, assess the supplied specification and clearly identify facts reserved for the repository-aware final checker or implementation-time investigation. STOP only for a genuine review-process blocker (for example, a required current artifact or the assigned Skill itself is unavailable), not merely because live Git or private-repository access is unavailable.
- The task must remain in `tasks/backlog/drafts/` with `status: draft` throughout review. Draft-location paths in the dispatch block are expected and are not a review defect. Do not ask for promotion-path rewrites before the final checker handoff. The designated final checker updates all path references during authorized promotion.

CONTEXT
- Objective: [OBJECTIVE: one or two sentences, what the task does and why it exists]
- Established decisions (preserve these; do not reopen without new evidence):
  [ESTABLISHED_DECISIONS]
- Open questions (not decided; the reviewer may raise them as human decisions):
  [OPEN_QUESTIONS or "none"]
- Supplied evidence (logs, diffs, checksums; treat as supplied, not verified):
  [SUPPLIED_EVIDENCE or "none"]
- Special constraints (scope limits, data-preservation rules, environment cautions):
  [CONSTRAINTS]

ACCESS PROFILE
[PASTE THE PROFILE THAT MATCHES THIS SESSION'S ACTUAL ACCESS. Do not select by model name.]

EVIDENCE RULES
Label every claim: Direct verification (you checked it this session), Supplied evidence (given to you), or Dated claim (from status.md or a handoff, with its date). Never describe supplied evidence as independently verified. Do not guess paths, method names or line numbers; list anything you could not check under Evidence Boundary.

RETURN
Return the complete report in chat using these sections:
1. Task Identification (task/path, project repo/branch, review date, reviewer, package commit, review stage)
2. Disposition: GO | REVISE | STOP, with rationale
3. Evidence Boundary (directly inspected, supplied, dated, unavailable)
4. Template Compliance (PASS/FAIL with evidence)
5. Independent Reasonableness Assessment (area-by-area findings)
6. Findings (severity, task section, evidence, why it matters, precise correction)
7. Strengths
8. Acceptance Criteria Assessment
9. Scope and Workflow Assessment
10. Recommended Changes, separated into mandatory corrections, optional improvements, and human decisions
11. Final Recommendation

Do not say you saved a file. GO recommends readiness for human consideration only; it does not promote the task or authorize implementation.
```

---

## ACCESS BLOCKS (paste exactly one into the prompt)

### Block A — repository-read session

```text
ACCESS: You may read GitHub repositories trmccormick/agent-tasks and [APP_REPOSITORY] (read-only) at the specified revisions.
- Read the complete draft and review history from agent-tasks at the supplied revision. Use `GIT_AWARE_REVIEW_GUIDE.md` for the application-repository and project-wiki validation. Record the agent-tasks task revision and all application evidence inspected.
- Inspect [APP_REPOSITORY] at [APP_BRANCH_OR_COMMIT], including relevant source, configuration, migrations, tests, and the canonical project wiki/documentation, following `GIT_AWARE_REVIEW_GUIDE.md`. Verify task claims, wiki accuracy/currentness, and whether the work is genuinely needed and aligned with project goals and constraints. Identify exact paths and revisions inspected; do not substitute agent-tasks task notes for application code or the project wiki.
- If any of this cannot be opened, say so under Evidence Boundary. Do not guess its contents.
- If the repo's current file differs from any supplied copy, report the difference and identify which revision you reviewed.
- Information that exists only on the project machine (command output, uncommitted files, container state) must be requested from the human as raw output. Do not guess it.
```

### Block A + write lock — repository-read/write session

Use Block A, then append:

```text
WRITE LOCK: Your session may allow writing to the repository. You are not authorized to. Do not create, edit, commit, push, open pull requests, or move any file, including the draft under review and any review artifact. Returning the report as chat text is the only permitted output. If you believe a change is needed, state it as a recommended correction in the report.
```

### Block C — local checkout session

```text
ACCESS: You are running as a local agent in the user's development environment. The user's Git repositories are cloned/pulled under ~/Documents/git/ on every laptop.
- Resolve the current home directory and inspect the exact local checkout: ~/Documents/git/agent-tasks/ and ~/Documents/git/[PROJECT_REPOSITORY]/. Do not hard-code an absolute home path from another laptop.
- Read the complete draft and relevant review history from the current local agent-tasks checkout. Follow `GIT_AWARE_REVIEW_GUIDE.md` while inspecting the actual application checkout at ~/Documents/git/[PROJECT_REPOSITORY]/ and its relevant wiki/documentation; verify implementation claims, wiki accuracy, and whether the proposed work meets current project needs.
- Before reviewing, report the resolved absolute checkout paths, current branch, HEAD commit, and git status --short for each checkout. Identify any uncommitted changes that affect the files being reviewed.
- Treat the current local files as primary evidence. Do not ask the coordinator to attach files that are already available in the checkout.
- Do not assume the checkout matches origin or another machine. State whether you checked remotes/fetch state; do not fetch, pull, switch branches, or modify files unless separately authorized.
- If an expected checkout or required file is genuinely missing/unreadable, report the exact path and stop that repository-dependent portion. Do not silently fall back to stale attachments.
- Review remains read-only: do not edit, create, move, commit, push, or dispatch.
```

### Block B — supplied-package-only session

```text
ACCESS: You have no repository access in this session. Your evidence is limited to the complete draft task, the current TASK_TEMPLATE.md, this prompt, and any optional supporting review history explicitly supplied.
- Describe conclusions as "review of supplied evidence." Do not claim to have checked file paths, status.md, other tasks, or the application repo.
- Mark every path, method name and cross-task dependency you cannot confirm as requiring repository verification.
- If a finding depends on repo state you cannot see, list it under Evidence Boundary and identify the exact file or command the repository-aware final checker/implementer should check. Do not turn this limitation alone into a STOP disposition.
- Treat package commit hashes and repository paths as supplied identifiers unless they are included in accessible evidence. Do not claim to have verified them.
- Do not browse or search the web in place of the repo. Web results are not a substitute for the package commit.
```

---

## Git-aware follow-up prompt (after the first independent GO)

Use this assignment only after at least one independent initial draft reviewer has issued GO. It is a separate evidence stage, not another round of the initial template/reasonableness review. Select Block A or Block C below according to the Git-aware agent's actual access; Block B cannot perform this assignment.

```text
GIT-AWARE PROJECT VALIDATION — FOLLOW-UP TO INITIAL DRAFT REVIEW

EXACT TASK FILENAME: [EXACT_TASK_FILENAME.md]
Verify that the task artifact has this exact basename, including .md. If it does not match or cannot be confirmed, stop and ask the coordinator.

Task path in agent-tasks: [EXACT_TASK_PATH]
Task revision: [TASK_REVISION_OR_COMMIT]
Project/application repository: [APP_REPOSITORY]
Application branch/commit to inspect: [APP_BRANCH_AND_COMMIT]
Project wiki/documentation location: [EXACT_WIKI_PATH_OR_CANONICAL_DOCS_LOCATION]
Initial reviewer GO: [REVIEWER, DATE, REPORT LOCATION]
Prior review reports and revision summary: [REPORTS_AND_SUMMARY_OR_NONE]
Access instructions: [PASTE BLOCK A OR BLOCK C]

ASSIGNMENT

Validate this task against the actual application codebase, canonical project wiki, and current project needs. This is not another initial template review. Do not divide the initial reviewers' two standards among providers or repeat their review as a substitute for repository inspection.

Read the complete task and the relevant project guidance/wiki pages. Inspect the actual application source, configuration, migrations, tests, and other files necessary to verify the task's material claims. Check the repository's branch, commit, and working-tree state before making claims. Distinguish committed code from uncommitted changes. Do not assume the checkout matches origin or another machine.

ASSESS

1. **Codebase accuracy:** Are the task's descriptions of current implementation, architecture, behavior, paths, symbols, dependencies, schemas, configuration, and tests correct?
2. **Wiki accuracy and alignment:** Do the relevant wiki pages accurately describe the current implementation and intended architecture? Are they current, internally consistent, and aligned with the task?
3. **Project need:** Is the proposed work actually needed? Does it solve a real gap or problem in the current project? Is it already implemented, duplicated by another task, obsolete, or inconsistent with project direction?
4. **Task-to-project fit:** Does the proposed scope and approach fit current project goals, constraints, decisions, and operational practices? Are there missing prerequisites or overlooked impacts?
5. **Evidence and corrections:** Identify exact code paths, wiki pages, symbols, commits, and other evidence. State precisely what the task should correct or clarify. Identify any wiki correction that should be proposed separately; do not edit it.

EVIDENCE AND BOUNDARIES

- Separate direct verification from supplied task claims, prior reports, dated status, inference, and unavailable evidence.
- Cite exact paths and relevant symbols/sections. Do not invent line numbers, test results, branch state, or runtime behavior.
- Do not treat a task's own claims or the initial GO as proof that the codebase or wiki agrees.
- Do not run tests, change files, update the wiki, implement the task, create commits, push, promote, or dispatch implementation unless a separate explicit authorization grants that action.
- Do not make human-reserved scope, architecture, or policy decisions. Record them as open decisions.
- If the required application repository or wiki cannot be accessed, report the precise limitation and leave that part of the validation outstanding. Do not describe an attachment-only review as Git-aware.

REQUIRED REPORT

# GIT-AWARE PROJECT VALIDATION

## 1. Task and Repository Identity
- Exact task filename/path/revision:
- Application repository:
- Branch and commit inspected:
- Working-tree state:
- Wiki/documentation locations inspected:
- Reviewer and date:

## 2. Disposition
GO | REVISE | STOP

GO means the task is consistent with the inspected codebase, wiki, and current project needs to the extent stated in the evidence boundary. It does not authorize implementation or promotion.

## 3. Evidence Boundary
List direct inspections, supplied evidence, dated claims, assumptions, and unavailable sources.

## 4. Codebase Findings
For each finding: exact path/symbol, observed implementation, task claim, discrepancy or confirmation, significance, and recommended task correction.

## 5. Wiki and Documentation Findings
For each relevant page: exact path/section, whether it is accurate/current, any conflict with code or task intent, and recommended documentation correction. Do not edit the wiki.

## 6. Project-Need and Scope Assessment
State whether the proposed work is needed, already implemented, duplicated, obsolete, mis-scoped, or aligned with project direction. Explain with evidence.

## 7. Required Task Corrections
Separate mandatory task corrections, optional improvements, and human decisions. If none are required, say so explicitly.

## 8. Final Recommendation
State whether the task is ready for human final review, needs revision and Git-aware re-check, or requires human direction.

Return the report in chat. Do not claim to have edited or saved any file.
```

## Re-review variant (after REVISE)

The planning agent fixes mandatory items in place in `drafts/` and records the revised revision/commit. A targeted re-review checks the listed corrections and confirms the changes have not broken either shared standard. Continue the initial reviewer sequence only while no reviewer has issued GO; one independent GO is sufficient to proceed to Git-aware validation. Do not require unanimous GO. Use the same package method, including the upload-limit or ZIP option above, and replace ASSIGNMENT and the Phase instructions with:

```text
TASK UNDER REVIEW — EXACT FILENAME: [EXACT_TASK_FILENAME.md]. Confirm the revised attached/pasted draft has this exact filename before re-review; if not, stop and ask the coordinator.
RE-REVIEW: Round [1 or 2]. Previous disposition: REVISE on [DATE], package commit [OLD_COMMIT]. Revised draft is from [NEW_COMMIT].
Re-check ONLY these listed items: [PASTE THE MANDATORY CORRECTIONS LIST]
For each: FIXED / NOT FIXED / NEW PROBLEM, with quoted evidence. Do not reopen accepted items or raise new optional improvements. Disposition: GO if all fixed, else REVISE for the remaining items. A second failed re-check means STOP: Tracy decides.
```

---

## After the review

- The reviewer returns the report in chat. The human or planning agent saves it to `projects/<project>/summaries/YYYY-MM-DD-REVIEW-<topic>.md`.
- Reviewer GO is not promotion authorization. The task remains in `drafts/` through all independent reviews and the human's final-pass handoff. During authorized promotion, the designated final checker updates the dispatch Task path, all Step 0 and verification paths, status note, footer, and any other references to the approved post-promotion location. After reviewing the consolidated findings and revised task, Tracy sends it to the designated final checker using `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes the checker to promote on PASS; the checker performs the `drafts/` → `backlog/` move. No second approval is required.
- Never use `git add .` or `git add -A` when committing the saved report.


For the distinct follow-up after an initial reviewer issues GO, use the Git-aware prompt in this document together with `GIT_AWARE_REVIEW_GUIDE.md`. The Git-aware assignment validates the live application codebase, project wiki, and actual project need; it is not another supplied-material template review.
