# Draft Review Prompt Template

**Applies To**: Any human or planning agent coordinating an independent draft-task review
**Purpose**: One standard prompt for every reviewer. Access instructions are selected by the actual session capabilities, not by model/provider name.
**Authority**: Procedure and report format live in the root `REVIEW_AGENT_GUIDE.md` § "Reviewing Draft Tasks for Scope Approval". Access-profile selection and optional ZIP packaging are explained in `REVIEWER_ACCESS_GUIDE.md` in this folder. This file supplies the dispatch prompt; it does not replace either guide.

---

## Rules (apply to every agent)

1. **One draft task per review.** Two drafts means two reviews, run in dependency order.
2. **Same three-file evidence set for every reviewer**, read from GitHub when the session has repository access or attached/pasted when it does not:
   1. the complete draft task
   2. the current root `TASK_TEMPLATE.md`
   3. the current applicable project guide (for GalaxyGame: `projects/galaxyGame/SESSION_GUIDANCE.md`)

   All three must come from the same agent-tasks commit. Repository-capable reviewers can read them at the GitHub paths; supplied-package-only reviewers must receive all three as actual attachments or pasted content. A Skill's bundled copy of `TASK_TEMPLATE.md` or `REVIEW_AGENT_GUIDE.md` is procedural support only and never substitutes for the current root template or current project guide. If a required current artifact is missing, the package is incomplete: ask for it and pause template certification. Do not silently downgrade to stale bundled references or issue a template-conformance PASS against them.

   For later review rounds, also supply every preceding review report whose findings the reviewer is asked to reconcile, plus a concise revision summary. These are supporting review-history artifacts, not replacements for the three required current files. In a third-stage review after Copilot and Perplexity, include both reports. Identify their source/date/revision in the package manifest or prompt. If a prior report is unavailable, the reviewer may assess the supplied draft independently but must say it cannot verify that review's findings; do not ask it to claim reconciliation.

   The review procedure, evidence rules, and report format are included in the prompt below, so `REVIEW_AGENT_GUIDE.md` is not a fourth upload. Do not add the general review workflow or report template to a draft-review package by default.
3. **The prompt is pasted into chat, never uploaded.** It does not count toward the three-file limit.
4. **Approval target is `backlog/`**, not `active/`. Moving to `active/` happens at dispatch, Step 0 of the Agent Dispatch Interface.
5. **Draft paths remain in place during review.** The task stays in `tasks/backlog/drafts/` with `status: draft` through all review rounds and the human final-pass handoff. Do not demand premature path rewrites. The designated final checker updates every path reference to the approved post-promotion location as part of promotion.
6. **Follow project-specific review order.** The project guide may define a sequential reviewer workflow. Do not send a later-round review until all mandatory findings from the preceding round have been incorporated into the draft and verified.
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

Tier A and B use the same package. The only difference is how much the reviewer may claim to have verified.

---

## Independence and evidence requirements

- The task creator normally stays out of follow-up reviews. It may revise the task, but its assessment does not count as independent review. If availability makes creator participation unavoidable, obtain the human's direction and disclose the overlap.
- Use separate agent instances for independent reviews; prefer distinct models where practical, without requiring a fixed lineup.
- Supply GitHub repository paths, branch names, and commit hashes for repository-capable reviewers. Uploads are unnecessary when they can read those files directly.
- For local VS Code/Copilot or Ollama sessions, state whether the review uses a local checkout or GitHub. Record exact checkout/branch/commit and whether uncommitted changes are visible.
- Copilot model availability, including premium access, is decided by Tracy; do not assume or auto-select premium models.

## Pre-send checklist (human or planning agent)

- [ ] Exactly one draft task is under review.
- [ ] The draft task, `TASK_TEMPLATE.md`, and applicable project guide are available from the same `[PACKAGE_COMMIT]` (directly in GitHub/local checkout or in the supplied package).
- [ ] Every `[PLACEHOLDER]` below is filled. Check: `grep -nE '\[[A-Z_]+\]' <prompt file>` returns nothing.
- [ ] Exactly one access profile kept, matching the actual session.
- [ ] Assigned skill preflight completed in this exact session; bundled skill references are not counted among the three current review artifacts.
- [ ] Confirmed all three required current artifacts are actually readable through the selected access method.
- [ ] Established decisions are separated from open questions.
- [ ] If this is a later review round, the prior review report is available and all mandatory findings are incorporated in the draft; the revised task revision/commit is identified.

---

## Optional supplied ZIP package

Use a ZIP only when the reviewer cannot access the repository in the actual session or when a single packaged upload is materially easier. ZIP is a transport option, not a separate review process. It must contain the same three required artifacts from one agent-tasks commit, plus a short manifest identifying the task, source repository, commit SHA, included files, and any optional supporting files with their own source/revision. Add supporting context only when it materially affects the assigned review; do not routinely include the full wiki, repository, or large code samples. The prompt is still pasted into chat and the reviewer uses Block B. A ZIP does not grant repository access or permit claims of live verification.

## THE PROMPT (copy from here)

```text
You are an INDEPENDENT REVIEW agent. The task creator normally does not participate in follow-up reviews. If you created or materially authored this task, stop and tell the coordinator; do not present your assessment as independent unless the human explicitly directs an exception, in which case disclose the overlap and do not count it as independent coverage. Task-specification review only. Do not execute the task, edit or create any file, commit, push, dispatch work, or write a replacement task. Return the review as text in this chat.

ASSIGNMENT
- Draft under review: [TASK_FILE] (path in repo: [TASK_PATH])
- Agent-tasks repository: trmccormick/agent-tasks
- Project: [PROJECT]; main application repo and branch: [APP_REPO_AND_BRANCH]
- Package commit (all three artifacts come from it): [PACKAGE_COMMIT]
- Review stage / sequence position: [ROUND_AND_REVIEWER_ROLE]
- Prior review reports and dispositions (include every preceding round whose findings must be reconciled): [ALL_PRIOR_REVIEW_REPORTS_OR_NONE]
- Mandatory prior findings incorporated before this review (if later round): [REVISION_SUMMARY_OR_NONE]
- Decision requested: is this draft ready for Tracy's consideration for promotion from drafts/ to backlog/?

SESSION SKILL PREFLIGHT — NOT PART OF THE REVIEW PACKAGE
- Assigned skill for this exact session: [EXACT SKILL NAME / NONE]
- Preflight status: [COMPLETED IN THIS SESSION / NOT COMPLETED]
- Before reviewing, confirm this session can load the assigned skill and all mandatory bundled references. Report exactly what was loaded. Never infer access from provider/model name, another session, or an earlier status check.
- If an assigned skill or mandatory reference is unavailable, STOP and report it to the coordinator.
- A pre-dispatch status check verifies skill access only; it is not the review.
- Skill-bundled references are procedural resources. They do not count as, or substitute for, the current task, root TASK_TEMPLATE.md, or current project guide required below. Verify each independently.

PACKAGE (available directly at the named repository paths/commit, in a local checkout, or attached as files/a ZIP; do not review from memory or from an unverified link)
1. [TASK_FILE]
2. TASK_TEMPLATE.md
3. [PROJECT_GUIDE_PATH]
4. [PRIOR_REVIEW_REPORTS, if this is a later round and reconciliation is requested; include all preceding reports]
5. [OTHER SUPPORTING CONTEXT, only when materially necessary; identify source/date/revision]

If any of the three current artifacts is missing, unreadable, or incomplete in the actual session, ask for it and STOP template certification; do not substitute a Skill-bundled copy. Do not claim an artifact was attached merely because the prompt lists it. For a later-round reconciliation, if a prior report is missing, explicitly limit the comparison and do not claim its findings were evaluated. A supplied-package-only reviewer is not expected to verify live Git, repository state, branches, commit existence, current alerts, or runtime state; a supplied commit hash is identification context unless the selected access profile actually permits verification. Lack of live repository access alone is not a STOP when the complete required review package is supplied. Do not use web search as a substitute for private repository evidence. The review procedure and required report format are specified below. Disposition is GO, REVISE or STOP only. State the package commit as supplied/verified according to the evidence actually available. Do not request a fourth copy of the general review guide.

REVIEW REQUIREMENTS
A. Template compliance (mandatory): Read the supplied/current TASK_TEMPLATE.md and compare every required section against the draft. Verify YAML fields (status, resume, priority, type, system_domain, mvp_alignment, local_worker_safe), DRAFT STATUS NOTE, HUMAN DRAFT REVIEW CHECKLIST, the full Agent Dispatch Interface, Task Readiness Checklist, review gate, and task-specific required sections. Distinguish required content from exact heading wording: report heading differences as mandatory only when the template requires that exact heading or the difference obscures/misplaces required content; otherwise classify them as optional consistency improvements. Flag missing or materially altered requirements as REVISE. Do not GO if the template is non-compliant.
B. Agent Dispatch Interface: compare the entire block line by line with the canonical template after authorized project/path substitutions. Draft-location paths are expected while status is draft and are NOT a defect. The final checker updates all path references during authorized promotion. Do not require path rewrites during review.
C. Content: assess technical correctness, bounded scope, dependencies, architecture alignment, contradictions, paths where accessible, testing strategy, gotchas, evidence capture, review gates, stop conditions, and closeout. Separate facts, supplied evidence, dated claims, assumptions, and human decisions.
D. Required package: the task, TASK_TEMPLATE.md, and project guide must come from the same agent-tasks commit. If one is unavailable, ask for it and stop.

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
4. Phase A — Template Conformance (PASS/FAIL with evidence)
5. Phase B — Content Assessment (area-by-area findings)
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
ACCESS: You may read GitHub repository trmccormick/agent-tasks (read-only) at the specified paths and package commit.
- Cross-check, at commit [PACKAGE_COMMIT] or later (say which): the project README.md, SESSION_GUIDANCE.md, status.md, NEEDS_REVIEW.md, active/backlog tasks for overlap, and paths the draft references.
- If any of this cannot be opened, say so under Evidence Boundary. Do not guess its contents.
- If the repo's current file differs from the attached package file, report the difference. Review the attached copy.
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
- Read the draft task, root TASK_TEMPLATE.md, and applicable project guide directly from the current local agent-tasks checkout. Read relevant project files directly from the corresponding local application checkout when the review requires them.
- Before reviewing, report the resolved absolute checkout paths, current branch, HEAD commit, and git status --short for each checkout. Identify any uncommitted changes that affect the files being reviewed.
- Treat the current local files as primary evidence. Do not ask the coordinator to attach files that are already available in the checkout.
- Do not assume the checkout matches origin or another machine. State whether you checked remotes/fetch state; do not fetch, pull, switch branches, or modify files unless separately authorized.
- If an expected checkout or required file is genuinely missing/unreadable, report the exact path and stop that repository-dependent portion. Do not silently fall back to stale attachments.
- Review remains read-only: do not edit, create, move, commit, push, or dispatch.
```

### Block B — supplied-package-only session

```text
ACCESS: You have no repository access in this session. Your evidence is limited to the three required review artifacts, this prompt, and any optional supporting files explicitly listed in the supplied package manifest.
- Describe conclusions as "review of supplied evidence." Do not claim to have checked file paths, status.md, other tasks, or the application repo.
- Mark every path, method name and cross-task dependency you cannot confirm as [FILL IN: needs repo check].
- If a finding depends on repo state you cannot see, list it under Evidence Boundary and identify the exact file or command the repository-aware final checker/implementer should check. Do not turn this limitation alone into a STOP disposition.
- Treat package commit hashes and repository paths as supplied identifiers unless they are included in accessible evidence. Do not claim to have verified them.
- Do not browse or search the web in place of the repo. Web results are not a substitute for the package commit.
```

---

## Re-review variant (after REVISE)

Per the guide, the planning agent fixes every mandatory item in place in `drafts/` before the next reviewer is dispatched. The coordinator verifies the revised draft and records the new revision/commit. The next reviewer receives the updated draft plus the prior report and a concise revision summary, then re-checks the mandatory items before assessing the task further. Do not advance to the next reviewer while mandatory findings remain unaddressed. Use the same package method (refresh the revised task, same template and guide; update the manifest/commit if using a ZIP) and replace ASSIGNMENT and the Phase instructions with:

```text
RE-REVIEW: Round [1 or 2]. Previous disposition: REVISE on [DATE], package commit [OLD_COMMIT]. Revised draft is from [NEW_COMMIT].
Re-check ONLY these listed items: [PASTE THE MANDATORY CORRECTIONS LIST]
For each: FIXED / NOT FIXED / NEW PROBLEM, with quoted evidence. Do not reopen accepted items or raise new optional improvements. Disposition: GO if all fixed, else REVISE for the remaining items. A second failed re-check means STOP: Tracy decides.
```

---

## After the review

- The reviewer returns the report in chat. The human or planning agent saves it to `projects/<project>/summaries/YYYY-MM-DD-REVIEW-<topic>.md`.
- Reviewer GO is not promotion authorization. The task remains in `drafts/` through all independent reviews and the human's final-pass handoff. During authorized promotion, the designated final checker updates the dispatch Task path, all Step 0 and verification paths, status note, footer, and any other references to the approved post-promotion location. After reviewing the consolidated findings and revised task, Tracy sends it to the designated final checker using `docs/reviews/FINAL_PROMOTION_PROMPT_TEMPLATE.md`. That handoff authorizes the checker to promote on PASS; the checker performs the `drafts/` → `backlog/` move. No second approval is required.
- Never use `git add .` or `git add -A` when committing the saved report.
