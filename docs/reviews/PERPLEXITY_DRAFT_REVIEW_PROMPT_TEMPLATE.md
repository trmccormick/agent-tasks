# Perplexity Draft-Task Review Prompt Template

**Reviewer:** Perplexity
**Session configuration:** The user's configured Perplexity Project and its reference files.
**Purpose:** Reusable prompt for Perplexity's independent supplied-package review of one GalaxyGame draft task.
**Authority:** Apply the shared review standards in `docs/reviews/DRAFT_REVIEW_PROMPT_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`, loaded from the configured Project references. This file is the Perplexity-specific dispatch wrapper; it does not replace the complete task draft.

---

## Package rule

The coordinator sends **only**:
1. This populated prompt.
2. The complete task draft as an attachment, with its exact filename.

Do not request or expect `TASK_TEMPLATE.md` or `REVIEW_AGENT_GUIDE.md) as attachments. They must already be present in the configured Perplexity Project references. Before reviewing, confirm that the Project references are accessible and load the current template and guide. Report their actual names and any available version/date. If either is missing, inaccessible, or evidently stale, STOP and report the configuration problem; do not silently reconstruct the reference or proceed with an incomplete review.

For a re-review, include the relevant prior report findings and a concise finding-by-finding revision summary in the populated prompt text. The task draft remains the only attachment.

## Task identity and scope lock

Every populated prompt must identify the target using its **complete exact filename**, including date, priority/type, descriptive basename, and `.md` extension. Confirm that the attached task's filename matches character-for-character and that its contents actually match the assignment. A matching filename alone is not sufficient if the task content and review focus describe different work.

If the filename, task content, project, or review questions conflict, STOP before reviewing and ask the coordinator to correct the package. Do not guess which instruction is authoritative and do not issue a disposition for a mismatched task.

## Copy-and-populate prompt

```text
You are the INDEPENDENT PERPLEXITY DRAFT REVIEWER for this GalaxyGame task. Perform the supplied-package specification review using the complete attached task, your configured Perplexity Project references, and your own technical knowledge.

TASK UNDER REVIEW — EXACT FILENAME: [EXACT_TASK_FILENAME.md]

First verify that the attached task's actual filename matches this exact filename character-for-character, including date, priority/type, descriptive basename, and .md extension. Confirm that the task contents match this assignment. If either check fails, STOP and ask the coordinator to correct the package. Do not review a substitute task.

1. PROJECT REFERENCE PREFLIGHT

- Use the configured Perplexity Project and load its current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` references.
- Report the exact reference names and any available version/date or other currency evidence.
- If either required reference is missing, inaccessible, or cannot be established as current, STOP and report the setup problem. Do not ask for template/guide attachments and do not reconstruct them from memory.
- The coordinator supplies only this populated prompt and the complete task draft. Do not request repository access or project files.

2. ASSIGNMENT

- Exact task filename: [EXACT_TASK_FILENAME.md]
- Project: GalaxyGame
- Review round: [INITIAL REVIEW / RE-REVIEW]
- Review purpose: determine whether this draft is technically reasonable and compliant with the current task template, and whether it is ready for human consideration.
- Task attachment: [EXACT ATTACHED FILENAME]

3. REVIEW HISTORY — [NONE / PRIOR REVIEW ROUND]

[For a re-review only, include the relevant prior mandatory findings and a concise finding-by-finding revision summary here. Otherwise write NONE.]

Independently compare each prior mandatory finding with the actual revised task. Do not accept the revision summary as proof. State whether each finding is adequately resolved, remains unresolved, or has introduced another issue. If necessary history is missing, state the precise limitation.

4. APPLY BOTH SHARED REVIEW STANDARDS

A. TEMPLATE COMPLIANCE

Compare the complete task against the current `TASK_TEMPLATE.md` loaded from the configured Project references. Assess required metadata, sections, dispatch interface, lifecycle notes, review/approval gates, readiness requirements, acceptance criteria, and completion/handoff structure. Distinguish mandatory omissions or material deviations from optional formatting preferences.

B. INDEPENDENT TECHNICAL REASONABLENESS

Use your own knowledge and expertise to assess:
- Technical correctness and plausibility of the proposed approach.
- Whether assumptions are explicit and justified.
- Scope, exclusions, deliverables, and feasibility.
- Dependencies, prerequisites, sequencing, and unresolved decisions.
- Whether acceptance criteria are measurable and verifiable.
- Whether the proposed tests and evidence would demonstrate those criteria.
- Risks, safety, data preservation, operational cautions, and stop conditions.
- Internal consistency across objective, scope, steps, permissions, criteria, and closeout.

Identify substantive claims that require later Git-aware project validation, but do not attempt that validation.

5. EVIDENCE AND REVIEW BOUNDARY

This is a read-only specification review based on:
- The complete attached task draft.
- The current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md` actually loaded from the configured Perplexity Project references.
- Any prior findings/revision summary included above.
- Your own technical knowledge.

Do not inspect or request GitHub repositories, local paths, branches, commits, SHAs, Git status, source files, project wiki, database, or runtime state. Do not claim live project verification. Clearly distinguish facts in the task, general technical knowledge, assumptions, and questions reserved for later Git-aware validation.

Do not edit files, create artifacts, implement work, dispatch agents, promote or move the task, commit, push, or make decisions reserved for the human. GO is a recommendation for human consideration, not approval or implementation authorization.

6. REQUIRED REPORT

Return the complete report in this chat:

# DRAFT TASK REVIEW

## Task Identification
- Exact task filename:
- Project: GalaxyGame
- Review date:
- Reviewer: Perplexity
- Review round:

## 1. Project Reference Preflight
- Configured Project confirmed:
- `TASK_TEMPLATE.md` reference loaded:
- `REVIEW_AGENT_GUIDE.md` reference loaded:
- Version/currency evidence:
- Missing or unverifiable references:

## 2. Disposition
GO | REVISE | STOP

Give a concise rationale. GO recommends the draft for human consideration; it does not authorize promotion, dispatch, or implementation.

## 3. Materials and Evidence Boundary
List the exact task attachment and references actually loaded. Separate direct inspection, task assertions, general technical knowledge, assumptions, and facts requiring later project validation.

## 4. Prior-Finding Reconciliation
For each supplied prior mandatory finding, state the correction, evidence in the revised task, and whether it is adequately resolved. Omit when not applicable.

## 5. Template Compliance
PASS | FAIL. Identify required sections checked and any material omissions/deviations, with evidence from the supplied task.

## 6. Independent Technical Reasonableness
Assess the technical approach, assumptions, scope, feasibility, dependencies, sequencing, acceptance criteria, verification, risks, and internal consistency.

## 7. Findings
For each finding include severity (Critical / Major / Minor / Informational), task section, evidence, why it matters, and a specific recommended correction.

## 8. Strengths
Identify what the task already handles well.

## 9. Acceptance Criteria and Verification
Assess whether each criterion is clear, measurable, complete, and appropriately verified.

## 10. Scope, Dependencies, and Open Decisions
Identify scope issues, missing prerequisites, contradictions, and decisions reserved for the human.

## 11. Recommended Changes
Separate mandatory corrections, optional improvements, and human decisions.

## 12. Final Recommendation
GO, REVISE, or STOP, with the specific next step. Do not promote, dispatch, or modify the task.
```

## Coordinator pre-send checklist

- [ ] The populated prompt names the complete exact task filename.
- [ ] The attached task filename matches character-for-character and its contents match the assignment.
- [ ] Only this populated prompt and the complete task draft are sent.
- [ ] The configured Perplexity Project contains the current `TASK_TEMPLATE.md` and `REVIEW_AGENT_GUIDE.md`; verify before dispatch.
- [ ] The prompt asks for both template compliance and independent technical reasonableness.
- [ ] Prior findings and a revision summary are included in prompt text when re-review reconciliation is needed.
- [ ] The prompt states the supplied-package evidence boundary and read-only authority.
- [ ] No Copilot reviewer is included in the GalaxyGame lane.
