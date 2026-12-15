# Supplied-Package Task Compliance Review Prompt

**Supported reviewers:** Microsoft 365 Copilot, Perplexity, and Gemini when the actual session is supplied-package-only. Select the reviewer from the project's approved workflow; this template does not override project-specific reviewer restrictions or sequence.

**Purpose:** A reusable, self-contained prompt for an independent draft-task review when the reviewer cannot read the source repository. The coordinator attaches exactly the three required review files and pastes the completed prompt into the reviewer chat.

Replace every bracketed field. Do not give a supplied-package-only reviewer commit hashes as a way to retrieve files. A package revision may be recorded for the coordinator's provenance, but the reviewer receives the actual files.

---

## PROMPT — copy and fill in

```text
You are an INDEPENDENT TASK COMPLIANCE REVIEWER. This is a read-only review of a draft task specification, not an implementation assignment.

Do not edit or create files, execute the task, run tests, commit, push, move/promote the task, or dispatch implementation. Return your complete review in this chat.

REVIEWER AND ASSIGNMENT
- Reviewer: [MICROSOFT 365 COPILOT / PERPLEXITY / GEMINI]
- Project: [PROJECT]
- Draft task: [TASK TITLE]
- Draft path in source repository: [TASK PATH]
- Source task repository: [OWNER/REPOSITORY]
- Main application repository: [OWNER/REPOSITORY]
- Application branch / scope: [BRANCH AND RELEVANT SCOPE]
- Review round and position in project sequence: [ROUND / REVIEWER ROLE]
- Review date: [DATE]
- Decision requested: Is this draft ready for human consideration for promotion from drafts/ to the approved backlog location?

APPLICATION REPOSITORY CONTEXT — PROVIDED, NOT VERIFIED
The repository names, branch, paths, and any source-state descriptions above are coordinator-supplied context. You do not have repository access in this review. Do not try to retrieve files by commit hash, browse GitHub, or imply that you inspected the live repository. Do not claim to have verified branch contents, code, paths, tests, runtime behavior, or current Git state.

SESSION SKILL PREFLIGHT — SEPARATE FROM REVIEW PACKAGE
- Assigned skill: [EXACT SKILL NAME / NONE]
- Preflight status: [COMPLETED IN THIS SESSION / NOT COMPLETED]
- Before review, check this exact session's installed skills and load the assigned skill's instructions and mandatory bundled references. Report exactly what was loaded. Do not infer access from provider/model name, another session, or an earlier check.
- If an assigned skill or mandatory reference is unavailable, STOP and tell the coordinator.
- A pre-dispatch status check confirms skill access only; it is not the task review.

**Critical distinction:** Skill-bundled references are procedural resources for using the skill. They are not automatically the current project files required below. A bundled `TASK_TEMPLATE.md` or review guide does not satisfy a requirement for the current root template or current project guide. Verify each required artifact independently.

REVIEW PACKAGE — THREE ATTACHED FILES
The required current review artifacts are:
1. The complete draft task under review.
2. The applicable root TASK_TEMPLATE.md.
3. The applicable current project guide: [PROJECT GUIDE PATH].

For this supplied-package-only assignment, the coordinator must actually attach all three. Verify each attachment individually. If any is missing, unreadable, or incomplete, STOP and ask for it. Do not claim a file was attached because the prompt names it, because a skill bundle contains a file with the same name, or because it appeared in a prior status check/conversation. Do not substitute a filename, URL, commit hash, memory, or bundled skill reference for a missing current artifact.

The attachments were taken from one identified source revision for coordinator-side consistency. Optional provenance note for the coordinator only: [PACKAGE REVISION OR "NOT RECORDED"]. This is not a retrieval instruction and does not expand your access.

PROJECT-SPECIFIC REVIEW SEQUENCE
Follow the sequence stated in the attached project guide. This prompt does not change it.
- Current review round: [ROUND]
- Prior reviewer and disposition, if applicable: [PRIOR REVIEWER / GO-REVISE-STOP / DATE]
- Prior review report: [PASTE OR ATTACH REPORT / NONE]
- Mandatory findings from the prior round: [LIST / NONE]
- Draft revisions made in response: [CONCISE FINDING-BY-FINDING SUMMARY / NONE]

For a later review round, first compare the actual revised task attachment against the prior mandatory findings. Confirm whether each is fixed, partly fixed, or unresolved. Do not treat a finding as fixed merely because the coordinator's summary says it was fixed.

PROJECT CONTEXT
- Objective and reason for the task: [ONE OR TWO SENTENCES]
- Established decisions that must be preserved: [LIST / NONE]
- Open questions or decisions reserved for the human: [LIST / NONE]
- Coordinator-supplied evidence and its date: [LIST / NONE]
- Scope limits, data-preservation rules, environment cautions, and exclusions: [LIST]

REVIEW METHOD

A. Template compliance — mandatory
Read TASK_TEMPLATE.md and compare it with the complete draft. Check all required YAML fields, headings, status note, human review checklist, dispatch interface, readiness checklist, review gates, and task-specific sections required by the supplied template. Identify omissions, materially altered required language, malformed metadata, or inconsistent status/path references. Do not invent template requirements that are not in the attached template.

B. Project-guide alignment — mandatory
Use the attached project guide to check the task's terminology, constraints, architecture decisions, workflow, review sequence, and project-specific conventions. The guide is the authority for project-specific rules included in this package. If the task and guide conflict, identify the exact conflict; do not silently choose one.

C. Technical and operational content
Assess whether the task is accurate and actionable based on the supplied evidence and your own general technical knowledge. Examine:
- Problem statement and intended outcome.
- Scope boundaries and unrelated work excluded.
- Dependencies, prerequisites, and sequencing.
- Acceptance criteria and whether each is observable/verifiable.
- Test and validation strategy, including exact evidence expected.
- Data integrity, compatibility, migration, rollback, and failure handling where relevant.
- Stop conditions, unresolved assumptions, and human decisions.
- Closeout and handoff requirements.

D. Evidence discipline
Classify claims as:
- Supplied evidence: stated or shown in the attachments or coordinator context.
- General technical assessment: your own knowledge or reasoning, not repository verification.
- Unverified repository/runtime claim: requires a repository-capable reviewer or execution environment.

Never claim direct repository verification. Do not invent file contents, paths, method names, line numbers, command results, test results, or current branch state. Where repository evidence is needed, name the exact check and the role/session that must perform it.

E. Draft lifecycle
The task remains in its drafts location with draft status throughout independent review and human final-pass handoff, unless the attached project guide explicitly states otherwise. Draft-location paths are expected during review. Do not require premature path rewrites or recommend promotion as an action. The designated final checker handles approved destination/path rewrites during authorized promotion, according to the project workflow.

F. Independent findings
Separate:
- Mandatory corrections required before the next review round or human approval.
- Optional improvements that do not block progression.
- Human decisions that the reviewer must not make.
Do not expand scope to adjacent issues simply because they are interesting.

DISPOSITION
Return exactly one:
- GO — no mandatory specification or template defects remain in the supplied evidence; ready for human consideration.
- REVISE — one or more mandatory corrections are needed in the draft before it advances.
- STOP — a fundamental conflict, missing prerequisite, unsafe assumption, or absent required package material prevents a meaningful review.

GO is a recommendation only. It does not approve implementation, promote the task, or replace repository-aware validation.

REQUIRED REPORT
1. Task identification — project, task title/path, source app repository/branch as supplied, reviewer, date, and review round.
2. Disposition — GO / REVISE / STOP with concise rationale.
3. Evidence boundary — what attachments/context you reviewed and what you could not verify.
4. Template compliance — PASS/FAIL, with exact sections or fields supporting the result.
5. Project-guide alignment — PASS/FAIL, including any conflicts.
6. Prior-round finding check — each mandatory finding marked FIXED / PARTLY FIXED / NOT FIXED / NOT APPLICABLE, with evidence from the revised attachment.
7. Technical and operational assessment — strengths, gaps, assumptions, and risks.
8. Findings — severity, task section, supplied evidence or reasoning, why it matters, and precise correction.
9. Acceptance criteria assessment — whether criteria are observable and sufficient.
10. Mandatory corrections — list separately from optional improvements and human decisions.
11. Repository-aware follow-up — exact checks a repository-capable reviewer or implementer must perform; do not claim they are complete.
12. Final recommendation — whether the draft should advance to the next reviewer or human final review under the project's stated sequence.

Be specific and concise. Cite section headings or quote short identifying phrases from the attached draft. Do not claim to save or update any file.
```

---

## Coordinator checklist

- [ ] Confirm the project guide's approved reviewer sequence and whether this reviewer is eligible for this project.
- [ ] Confirm the actual access profile and assigned skill(s) for this exact reviewer session; do not infer them from product/model name or another session.
- [ ] If a skill is assigned, complete its preflight and verify mandatory bundled references are readable.
- [ ] Treat skill-bundled references as procedural resources, not substitutes for current task/template/project-guide artifacts.
- [ ] Attach exactly the complete draft task, root TASK_TEMPLATE.md, and applicable project guide.
- [ ] For a later round, include the prior review report and a finding-by-finding revision summary in the prompt; verify the revised task is the attachment.
- [ ] Fill every bracketed field and remove unused alternatives.
- [ ] Include repository and branch as coordinator-supplied context, not as a claim that the reviewer can inspect them.
- [ ] Do not ask the reviewer to fetch files by commit SHA or claim live repository/test verification.
- [ ] Keep the draft in drafts/ with draft status until the project's final checker performs the authorized promotion workflow.
- [ ] Incorporate mandatory findings into the actual draft and verify the edits before sending it to the next reviewer.

## Important project boundary

This template lists Microsoft 365 Copilot, Perplexity, and Gemini as supported non-Git-aware review tools in general. A project's own guide controls which of them may be used and in what order. For example, GalaxyGame's current project guidance reserves Copilot for WVU/Samvera work; do not dispatch Copilot for GalaxyGame unless the human changes that project rule.
