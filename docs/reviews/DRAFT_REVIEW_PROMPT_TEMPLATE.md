# Supplied-Package Draft Review Prompt Template

**Applies to:** Initial independent draft reviewers and later-round re-reviewers working from supplied materials.
**Purpose:** Define the small, complete package and dispatch prompt for a technical/specification review.
**Authority:** Initial reviewers assess task-template compliance and technical reasonableness using their own knowledge. They do not perform repository validation.

## Review purpose and boundary

The first review is a technical review of the task as a specification. The coordinator sends only:
1. The complete draft task, with its exact filename.
2. The populated review prompt.

The reviewer's configured Project references or installed Skill must provide the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`. The reviewer loads and reports those references during preflight; they are not attachments.

For later-round reconciliation, also supply the relevant prior review reports and a concise finding-by-finding revision summary. These are supplemental history, not additional project-access requirements.

Do not include or request application-repository paths, local filesystem paths, branch names, commit SHAs, Git status, worktree details, or repository access. The first reviewers cannot act on those details, and they do not improve this review. Do not ask reviewers to verify source files, live paths, project wiki accuracy, runtime behavior, or current implementation. Those checks belong to the separate Git-aware follow-up after an initial GO, where that follow-up is required.

The reviewer must:
- Assess both template compliance and independent technical reasonableness.
- Use the task's technical context and their own knowledge and expertise.
- Identify assumptions and claims that need later project validation without trying to perform that validation.
- Return GO, REVISE, or STOP with evidence from the supplied materials and concrete recommendations.
- Remain read-only and leave all approval, promotion, and implementation decisions to the human.

## Package and coordination rules

1. **One task per review.** Identify it by the complete exact filename, including date, priority/type, descriptive basename, and `.md` extension. Ensure the prompt and supplied task describe the same work.
2. **Required materials:** complete task draft and populated review prompt. `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` are loaded from the reviewer's configured Project/Skill references, not attached.
3. **Later-round reconciliation:** include every prior report whose findings must be reconciled, plus a finding-by-finding revision summary. If a report is unavailable, tell the reviewer and limit reconciliation claims.
4. **Reviewer independence:** the task creator normally does not review their own work. Disclose any exception and do not count it as independent coverage unless the human explicitly directs otherwise.
5. **Reviewer sequence:** follow the applicable project guidance. The first independent GO ends the initial review cycle unless the human requests more coverage.
6. **Draft lifecycle:** the task remains in `tasks/backlog/drafts/` with `status: draft` throughout review. Reviewers do not promote, dispatch, or edit it.
7. **Do not convert project-access limitations into defects.** A reviewer may flag a task assertion as requiring later validation, but must not request repository access or stop merely because it is unavailable.

## Upload-limited transport: single-file combined review packet

The standard package is two items: the populated prompt and the complete task draft. Some external reviewers have a small attachment/upload limit. When that makes two separate uploads inconvenient or impossible, use one **combined Markdown review packet** instead:

1. Put the complete populated review prompt first.
2. Follow it with a clearly marked delimiter and the complete task draft, without truncation or edits.
3. Preserve the task's exact filename in the prompt and repeat it in the embedded-task heading.
4. Keep the prompt's evidence boundary and reviewer instructions unchanged. The embedded task is the sole task under review.
5. If later-round reconciliation is requested, include the prior finding summary and revision summary in the prompt text. Attach/include the actual prior report only when available and required; disclose when only a summarized handoff is available.
6. Do not append unrelated tasks, repository snapshots, source files, or Git-aware review materials.

Suggested structure:

```markdown
[COMPLETE POPULATED REVIEW PROMPT]

---

# ATTACHED TASK — [EXACT_TASK_FILENAME.md]

[COMPLETE TASK DRAFT, VERBATIM]
```

This is a transport accommodation only. It does not change the review standards, required reviewer references, evidence boundary, independence rules, or authority limits. The reviewer must confirm that the embedded task's complete exact filename matches the prompt before reviewing.

## Optional ZIP transport

A ZIP is not needed for the standard reviewer package. Prefer the combined Markdown packet above when an upload-limited reviewer needs the prompt and task in one upload. Use ZIP only when multiple required files genuinely cannot be represented in that single Markdown packet; keep the package minimal and follow the same exact-filename and evidence-boundary rules.

## Coordinator pre-send checklist

- [ ] One task is under review.
- [ ] The complete exact task filename is stated near the beginning of the prompt.
- [ ] The attached/pasted task has that exact filename and its contents match the assignment.
- [ ] The complete task draft is attached. The reviewer’s configured Project/Skill references provide the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`; confirm they load and report their identity/version.
- [ ] If re-review reconciliation is requested, include prior findings and a concise revision summary in the prompt text; no extra reference attachments are required.
- [ ] The reviewer is independent of the task creator, or any exception is disclosed and handled as directed by the human.
- [ ] The prompt asks for both template compliance and independent technical reasonableness.
- [ ] No repository paths, local paths, branch names, commit SHAs, Git-state checks, or source-inspection expectations are included.
- [ ] The prompt makes clear that this is a read-only specification review and does not authorize promotion or implementation.

## Copy-and-populate prompt

```text
You are an INDEPENDENT SUPPLIED-PACKAGE DRAFT REVIEWER. Review the task as a technical specification using the complete supplied task, the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` loaded from your configured Project/Skill references, and your own knowledge and expertise.

TASK UNDER REVIEW — EXACT FILENAME: [EXACT_TASK_FILENAME.md]
Confirm that the supplied task artifact has this exact filename, including date, priority/type, descriptive basename, and .md extension. If it does not match or cannot be confirmed, STOP and ask the coordinator to correct the package.

ASSIGNMENT
- Exact task filename: [EXACT_TASK_FILENAME.md]
- Project: [PROJECT NAME]
- Review round: [INITIAL REVIEW / RE-REVIEW ROUND]
- Review sequence position: [REVIEWER ROLE]
- Decision requested: Is this draft ready for human consideration to move from drafts to approved backlog?

MATERIALS
- Complete task draft: [ATTACHED — exact filename verified]
- TASK_TEMPLATE.md and REVIEW_AGENT_GUIDE.md: [loaded from configured Project/Skill references; report exact references]
- Prior review reports, if reconciliation is requested: [ATTACHED / INCLUDED / NONE]
- Finding-by-finding revision summary, if reconciliation is requested: [INCLUDED / NONE]

If the complete task is missing, STOP and request it. If the configured Project/Skill references do not contain or cannot load the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`, STOP and report the missing reference; do not ask the coordinator to attach them as a workaround.

REVIEW REQUIREMENTS

1. TEMPLATE COMPLIANCE
Compare the complete task against the current `TASK_TEMPLATE.md` loaded from your configured Project/Skill references. Assess all required metadata, sections, dispatch interface, lifecycle rules, review gates, readiness checklist, and task-specific requirements. Distinguish mandatory omissions or material deviations from optional formatting preferences.

2. INDEPENDENT TECHNICAL REASONABLENESS
Using your own knowledge and expertise, assess:
- Technical correctness and plausibility of the proposed approach.
- Whether assumptions are explicit and justified.
- Scope, exclusions, deliverables, and feasibility.
- Dependencies, prerequisites, sequencing, and unresolved decisions.
- Whether acceptance criteria are measurable and verifiable.
- Whether the proposed tests and evidence would demonstrate those criteria.
- Risks, safety, data preservation, operational cautions, and stop conditions.
- Internal consistency across objective, scope, steps, permissions, criteria, and closeout.

3. PRIOR-FINDING RECONCILIATION (when applicable)
Independently check each prior mandatory finding against the actual revised task. State whether it is adequately resolved, unresolved, or introduces another issue. Do not treat the revision summary as proof. If a prior report is missing, state the precise limitation.

REVIEW BOUNDARY
This is a technical/specification review based only on the supplied task, current template, supplied review history, and your own knowledge. Do not request or investigate repository paths, local filesystem paths, branches, commits, SHAs, Git status, worktrees, source files, project wiki, database, or runtime. Do not claim live project verification. Identify any material claims that should be checked in the separate Git-aware follow-up, but do not attempt that follow-up here.

Do not edit files, implement work, dispatch agents, promote or move the task, commit, or push. Do not make decisions reserved for the human.

REPORT

# DRAFT TASK REVIEW

## Task Identification
- Exact task filename:
- Project:
- Review date:
- Reviewer:
- Review round:

## 1. Disposition
GO | REVISE | STOP

Give a concise rationale. GO recommends the draft for human consideration; it is not human approval.

## 2. Materials Reviewed
List the complete task, current template, and any prior reports actually supplied and read.

## 3. Template Compliance
PASS | FAIL. Identify required sections checked and any material omissions/deviations, with evidence from the supplied text.

## 4. Independent Technical Reasonableness
Assess the applicable areas above. Separate general technical knowledge, statements made by the task, assumptions, and questions reserved for later project validation.

## 5. Prior-Finding Reconciliation
For each supplied prior mandatory finding, state the correction, evidence in the revised task, and whether it is adequately resolved. Omit if not applicable.

## 6. Findings
For each finding include severity (Critical / Major / Minor / Informational), task section, evidence, why it matters, and a specific recommended correction.

## 7. Strengths
Identify what the task already handles well.

## 8. Acceptance Criteria and Verification
Assess each criterion for clarity, measurability, completeness, and appropriate verification.

## 9. Scope, Dependencies, and Open Decisions
Identify scope issues, missing prerequisites, contradictions, or decisions requiring the human.

## 10. Recommended Changes
Separate mandatory corrections, optional improvements, and human decisions.

## 11. Final Recommendation
GO, REVISE, or STOP, with the specific next step. Do not promote, dispatch, or modify the task.
```

## Authority boundary

An initial GO establishes only that the supplied specification is suitable for human consideration. Where the workflow requires it, a separate Git-aware reviewer then validates the task against the actual application codebase, project wiki, and current project needs using `GIT_AWARE_REVIEW_GUIDE.md`. That separate assignment has its own instructions and evidence requirements; do not include them in this first-review prompt.
