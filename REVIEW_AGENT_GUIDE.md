# Web Draft Review Agent Guide

> **Policy authority:** `rules/TASK_REVIEW.md` defines the canonical cross-project review requirements, independence, evidence, finding reconciliation, and readiness/promotion boundaries. This guide describes the initial task-specification review performed from supplied materials. It does not replace the separate Git-aware project validation.

**Last Updated**: 2026-12-20  
**Applies To**: Initial draft reviewers working from the supplied review package without direct access to the application's live Git repository  
**Purpose**: Provide one shared, consistent procedure for web reviewers, including task-template compliance, independent reasonableness, evidence boundaries, reporting, and reviewer authority.

## Initial Review Responsibilities

Every initial draft reviewer independently applies both shared standards in the same review:

1. **Template compliance:** Read the current `TASK_TEMPLATE.md` and assess the draft's required structure, sections, metadata, dispatch interface, lifecycle notes, and readiness requirements.
2. **Independent reasonableness:** Use your own knowledge and expertise to assess whether the task's technical approach, assumptions, investigation, scope, dependencies, acceptance criteria, verification strategy, risks, and proposed work make sense and are sufficiently complete and feasible.

Do not divide these standards among reviewers. A reviewer-specific skill may add small setup or reference-loading steps, but must not narrow the review to only one standard.

A web review is based on the task and reference materials actually supplied. You may challenge technical assumptions using your expertise and supplied evidence, but must not claim to have verified live repository contents, current code paths, branches, commits, runtime state, or wiki accuracy unless you actually have authorized direct access and inspected them. The separate Git-aware review is responsible for that verification.

## Independent Reviews and Dispositions

The task creator normally does not participate in follow-up reviews. The creator may revise the task in response to findings, but that work does not count as independent review. This is a practical independence default, not an absolute model ban: if no suitable alternative is available, disclose the overlap and ask the human how to proceed rather than claiming independence.

Use the configured independent reviewers for the initial draft-review cycle. They all apply the same two standards; the only permitted differences are small accommodations for their actual skills, reference setup, and session capabilities. Repeat the configured sequence after substantive revisions only while no initial reviewer has issued GO; one independent GO is sufficient, and unanimous GO is not required. Once GO is issued, send a distinct follow-up assignment to an independent Git-aware agent with direct application-repository and project-wiki access. This second stage validates codebase accuracy, wiki accuracy, and whether the proposed work meets current project needs. Do not count the initial review as Git-aware coverage or collapse the two stages. Record each disposition and the exact evidence inspected.

The coordinator records each reviewer/creator/reviser/final-checker role, model/provider when known, environment, actual access, evidence inspected, and disposition. Do not assume a model has a capability merely because another session using it had that capability.

## Reviewing Draft Tasks for Scope Approval

**When assigned**: You are assigned by the human or review coordinator to review a draft. The task creator is normally a different agent/session; if you discover you created or materially authored the task, disclose that and do not present your assessment as independent. Review only the responsibility and evidence access assigned to your session.

**Your role**: Assess whether the draft task is ready for human approval to move from `tasks/backlog/drafts/` to `tasks/backlog/current/` by default, or to a documented workstream/phase folder. You provide a GO/REVISE/STOP disposition that informs human approval decision.

### Exact task identity and scope consistency (mandatory preflight)

The coordinator and reviewer must identify the task by its **complete exact filename**, including date, priority/type, descriptive basename, and extension. A shortened title or repository path alone is insufficient. The path may be included in addition to the filename.

Before dispatch and again before review, verify that:

1. The filename in the assignment exactly matches the attached/pasted artifact or the directly inspected repository file.
2. The prompt title, background, objective, evaluation questions, project/repository, task filename, and requested disposition all refer to the same task and workstream.
3. The supplied task's actual purpose and scope support the review criteria. Do not attach the correct task file to a prompt whose background or questions describe a different task.
4. Every prior report offered for reconciliation names this same complete task filename and identifies the reviewed revision. A mis-scoped report is an audit artifact only; it does not count as a completed review and cannot supply findings about this task without independent validation.
5. The prompt clearly identifies the review stage: initial independent specification review, later-round finding reconciliation, or Git-aware project validation.

If any check fails or cannot be confirmed, stop before reviewing and ask the coordinator to correct the assignment. Do not infer the intended task from whichever filename appears last in the prompt. The reviewer must report the exact filename it actually inspected.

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

### Review restrictions

This is a **task-specification review only**. Do not execute the task, modify the draft or project files, dispatch an implementation agent, commit, or push. Do not invent missing facts or assume the draft is correct because it reflects previous handoffs.

For each concern, explain why it matters and propose a precise correction. Separate mandatory corrections, optional improvements, and human decisions. Do not decide unresolved scope, authority, architecture, or workflow choices unilaterally.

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
  - No unintended bracketed placeholders remain in the block. Inspect the complete supplied dispatch block for placeholders; if shell access to the supplied file is available, run the documented `grep -nE` check and include its raw output. Otherwise quote every matching line from the supplied text and state that the check was performed by inspection. Expected: exactly one line, the "One allowed substitution" sentence at the head of the block. Any other line is a FAIL (a leftover `[FILL IN]` means the fill pass was skipped). Only `<agent-tasks>` may remain until dispatch.
  - READ FIRST lists `rules/GUARDRAILS.md`, the project's `README.md` and `SESSION_GUIDANCE.md` (if the project has one), then the task file. A task drafted before 2026-11-05 that still has the earlier one-line READ FIRST passes this item; a new draft must use the current block
- **Task Readiness Checklist** section present

### Backlog Placement Check (required before GO)

- Confirm the project uses the standard `tasks/backlog/drafts/` → approved backlog structure, or identify its documented project-specific alternative.
- Recommend `tasks/backlog/current/` for a standalone approved task.
- Recommend an existing workstream/phase folder only when the task belongs to a coordinated sequence and that folder contains a `README.md` defining purpose, scope, prerequisites, dispatch order, and deployment/release sequence/checkpoints.
- If the README is absent or the sequence is unclear, flag it as a workflow defect; do not invent an order or create a folder.
- A GO disposition is only a recommendation for human approval. Reviewers never move tasks, change status, or dispatch work.

### Phase B — Independent Reasonableness Assessment

Assess all applicable areas using the task and supplied materials. Clearly distinguish general technical knowledge from facts that require live repository verification.

- **Acceptance criteria:** Are they clear, measurable, specific, and verifiable?
- **Task scope:** Is the task appropriately bounded? Does it overlap with known active/backlog tasks or imply unapproved scope?
- **Dependencies:** Are prerequisites and known blocked/blocks relationships identified? Mark anything that cannot be verified from supplied materials.
- **Technical and architectural reasonableness:** Does the proposed approach make sense based on your expertise and supplied context? Identify assumptions that require Git-aware validation.
- **Contradictions:** Do task instructions, gotchas, acceptance criteria, permissions, test requirements, and closeout steps agree?
- **Referenced files and paths:** Are references internally consistent and plausible? Do not certify live path existence without repository access.
- **Testing methodology:** Are proposed tests appropriate to behavior and risk? Are baselines, controls, repeatability, and environment constraints adequate?
- **Gotcha completeness:** Are critical warnings, data-preservation rules, scope boundaries, lifecycle constraints, prerequisites, and environment/version precautions explicit?
- **Evidence preservation:** Are required commands and evidence-capture instructions complete, reproducible, and copy/paste ready?
- **Review gates and authority:** Are reviewer GO and separate human authorization for later actions clear?
- **Stop conditions and closeout:** Are escalation conditions, completion movement, documentation updates, and handoff requirements actionable and consistent?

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
State what was directly inspected and what was supplied in the package or prompt. If any GitHub or repository content was accessible and actually inspected, identify it; otherwise state that live repository contents were not verified. Do not describe supplied evidence as independent verification.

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

## Reviewer Authority

A GO is a recommendation that the draft is ready for human consideration; it does not approve backlog movement, authorize implementation, or authorize Git operations. Reviewers do not move tasks, change status, dispatch work, modify project files, or commit/push.

The task creator normally does not participate in follow-up reviews. If you discover that you created or materially authored the task, disclose the overlap and do not present the assessment as independent.

## Evidence Standards

Distinguish:
- **Direct verification:** what you personally inspected in the current session (for web reviewers this will normally be the supplied package and accessible reference materials).
- **Supplied evidence:** pasted logs, diffs, handoffs, screenshots, or other content provided to you. Describe conclusions as review of supplied evidence, not independent live-repository verification.
- **Dated claims:** last-known information from status files or prior handoffs. Label them as dated and identify when they were last confirmed, if known.

## Output and Escalation

Return the complete report in your response if you do not have an authorized writable workspace. Do not claim to have saved a report. The human or planning agent may preserve it in the appropriate review location.

Escalate consequential risks and decisions, including architectural conflicts, material scope changes, ownership conflicts, unresolved safety risks, or choices requiring human judgment. Do not escalate ordinary wording differences or cosmetic preferences.

## Related Procedures

- `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` — required review package, supporting history, transport options, and dispatch prompt.
- `docs/reviews/REVIEWER_ACCESS_GUIDE.md` — selecting the appropriate access profile for the actual session.
- `docs/reviews/GIT_AWARE_REVIEW_GUIDE.md` — separate follow-up assignment for live application-codebase and project-wiki validation.
- `rules/TASK_REVIEW.md` — canonical review policy.
